-- StarterPlayer/StarterPlayerScripts/BSSInterface (LocalScript)
-- Новый интерфейс в стиле Bee Swarm Simulator:
--   * настоящий инвентарь (вкладки Items / Bees / Gear): яйца, лакомства, собранные предметы (сохраняются)
--   * зажать ЛКМ на предмете и перетащить: на соту своего улья (яйцо / желе / лакомство) или на свободное место
--     экрана (использование предмета: баффы по Bee Swarm Simulator Wiki)
-- Старая панель вкладок BeeSwormClient скрывается.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

local BeeRemotes = ReplicatedStorage:WaitForChild("BeeSwormRemotes", 60)
local ActionRemote = BeeRemotes and BeeRemotes:WaitForChild("ActionRemote", 30)
local StateRemote = BeeRemotes and BeeRemotes:WaitForChild("StateRemote", 30)
local GetState = BeeRemotes and BeeRemotes:WaitForChild("GetState", 30)
local BSSRemotes = ReplicatedStorage:WaitForChild("BSSRemotes", 60)
local UseItemRemote = BSSRemotes and BSSRemotes:WaitForChild("UseItem", 30)



local state = nil

-- ======================================================================
-- Стиль
-- ======================================================================
local C = {
	Cream = Color3.fromRGB(246, 236, 200),
	Cream2 = Color3.fromRGB(232, 217, 172),
	Brown = Color3.fromRGB(88, 60, 28),
	Honey = Color3.fromRGB(246, 190, 40),
	Dark = Color3.fromRGB(38, 28, 16),
}
local RARITY = {
	Common = Color3.fromRGB(165, 108, 56), Rare = Color3.fromRGB(190, 196, 208), Epic = Color3.fromRGB(245, 205, 50),
	Legendary = Color3.fromRGB(40, 235, 195), Mythic = Color3.fromRGB(220, 105, 255), Event = Color3.fromRGB(115, 240, 95),
}

local function fmt(n)
	n = math.floor(tonumber(n) or 0)
	local s = tostring(math.abs(n)):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "")
	return (n < 0 and "-" or "") .. s
end

local function corner(i, r) local c = Instance.new("UICorner") c.CornerRadius = UDim.new(0, r or 8) c.Parent = i return c end
local function stroke(i, col, th) local s = Instance.new("UIStroke") s.Color = col or C.Brown s.Thickness = th or 2 s.Parent = i return s end
local function label(parent, text, size, color, font)
	local l = Instance.new("TextLabel")
	l.BackgroundTransparency = 1
	l.Text = text
	l.TextSize = size or 16
	l.TextColor3 = color or C.Dark
	l.Font = font or Enum.Font.FredokaOne
	l.Parent = parent
	return l
end

local ICONS = {
	{ "egg", "🥚" }, { "royaljelly", "🍯" }, { "treat", "🍬" }, { "blueberry", "🫐" }, { "strawberry", "🍓" },
	{ "pineapple", "🍍" }, { "sunflower", "🌻" }, { "honey", "🍯" }, { "oil", "🛢️" }, { "glue", "🧴" },
	{ "glitter", "✨" }, { "dice", "🎲" }, { "ticket", "🎟️" }, { "gumdrop", "🍬" }, { "coconut", "🥥" },
	{ "extract", "🧪" }, { "potion", "🧪" }, { "smoothie", "🥤" }, { "enzyme", "⚗️" }, { "drink", "🍹" },
	{ "stinger", "🗡️" }, { "wax", "🕯️" }, { "planter", "🪴" }, { "balloon", "🎈" }, { "jelly", "🫙" },
	{ "bean", "🫘" }, { "charm", "🌙" }, { "snow", "❄️" }, { "bell", "🔔" }, { "drive", "💾" }, { "vial", "🧫" },
}
local function iconFor(name)
	local n = string.lower((tostring(name):gsub("[^%w]", "")))
	for _, e in ipairs(ICONS) do
		if string.find(n, e[1], 1, true) then return e[2] end
	end
	return "📦"
end

-- ======================================================================
-- Корневой GUI
-- ======================================================================
local gui = Instance.new("ScreenGui")
gui.Name = "BSSInterface"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = false
gui.DisplayOrder = 15
gui.Parent = PlayerGui

-- Баннер примерки (админ)
local tryOn = label(gui, "", 18, Color3.new(1, 1, 1))
tryOn.AnchorPoint = Vector2.new(0.5, 0)
tryOn.Position = UDim2.new(0.5, 0, 0, 52)
tryOn.Size = UDim2.fromOffset(420, 28)
tryOn.BackgroundColor3 = Color3.fromRGB(190, 40, 40)
tryOn.BackgroundTransparency = 0.15
tryOn.Visible = false
corner(tryOn, 8)

-- Левая колонка кнопок
local sidebar = Instance.new("Frame")
sidebar.AnchorPoint = Vector2.new(0, 0.5)
sidebar.Position = UDim2.new(0, 10, 0.5, 0)
sidebar.Size = UDim2.fromOffset(64, 200)
sidebar.BackgroundTransparency = 1
sidebar.Parent = gui
local sl = Instance.new("UIListLayout")
sl.Padding = UDim.new(0, 8)
sl.Parent = sidebar

local panel
local tab = "Items"
local render

local function sideButton(icon, text, which)
	local b = Instance.new("TextButton")
	b.Size = UDim2.fromOffset(64, 64)
	b.BackgroundColor3 = C.Cream
	b.Text = ""
	b.AutoButtonColor = true
	b.Parent = sidebar
	corner(b, 12)
	stroke(b, C.Brown, 3)
	local i = label(b, icon, 28)
	i.Size = UDim2.new(1, 0, 0, 40)
	local t = label(b, text, 12, C.Dark)
	t.Position = UDim2.new(0, 0, 1, -20)
	t.Size = UDim2.new(1, 0, 0, 18)
	b.MouseButton1Click:Connect(function()
		if panel.Visible and tab == which then
			panel.Visible = false
		else
			tab = which
			panel.Visible = true
			render()
		end
	end)
	return b
end

-- ======================================================================
-- Панель инвентаря
-- ======================================================================
panel = Instance.new("Frame")
panel.Name = "InventoryPanel"
panel.AnchorPoint = Vector2.new(0, 0.5)
panel.Position = UDim2.new(0, 86, 0.5, 0)
panel.Size = UDim2.fromOffset(560, 400)
panel.BackgroundColor3 = C.Cream
panel.Visible = false
panel.Parent = gui
corner(panel, 14)
stroke(panel, C.Brown, 4)

local title = label(panel, "Inventory", 24, C.Dark)
title.Position = UDim2.fromOffset(16, 6)
title.Size = UDim2.fromOffset(300, 34)
title.TextXAlignment = Enum.TextXAlignment.Left

local closeBtn = Instance.new("TextButton")
closeBtn.Text = "X"
closeBtn.Font = Enum.Font.FredokaOne
closeBtn.TextSize = 20
closeBtn.TextColor3 = Color3.new(1, 1, 1)
closeBtn.BackgroundColor3 = Color3.fromRGB(205, 65, 58)
closeBtn.Position = UDim2.new(1, -44, 0, 8)
closeBtn.Size = UDim2.fromOffset(34, 30)
closeBtn.Parent = panel
corner(closeBtn, 8)
closeBtn.MouseButton1Click:Connect(function() panel.Visible = false end)

local tabRow = Instance.new("Frame")
tabRow.BackgroundTransparency = 1
tabRow.Position = UDim2.fromOffset(16, 44)
tabRow.Size = UDim2.new(1, -32, 0, 32)
tabRow.Parent = panel
local trl = Instance.new("UIListLayout")
trl.FillDirection = Enum.FillDirection.Horizontal
trl.Padding = UDim.new(0, 8)
trl.Parent = tabRow
local tabButtons = {}
for _, t in ipairs({ { "Items", "Items" }, { "Bees", "Bees" }, { "Gear", "Gear" } }) do
	local b = Instance.new("TextButton")
	b.Size = UDim2.fromOffset(100, 32)
	b.Text = t[2]
	b.Font = Enum.Font.FredokaOne
	b.TextSize = 18
	b.TextColor3 = C.Dark
	b.BackgroundColor3 = C.Cream2
	b.Parent = tabRow
	corner(b, 8)
	stroke(b, C.Brown, 2)
	b.MouseButton1Click:Connect(function() tab = t[1] render() end)
	tabButtons[t[1]] = b
end

local hint = label(panel, "", 14, Color3.fromRGB(110, 80, 40), Enum.Font.GothamMedium)
hint.Position = UDim2.new(0, 16, 1, -28)
hint.Size = UDim2.new(1, -32, 0, 22)
hint.TextXAlignment = Enum.TextXAlignment.Left

local scroll = Instance.new("ScrollingFrame")
scroll.Position = UDim2.fromOffset(12, 84)
scroll.Size = UDim2.new(1, -24, 1, -118)
scroll.BackgroundColor3 = C.Cream2
scroll.BorderSizePixel = 0
scroll.ScrollBarThickness = 8
scroll.CanvasSize = UDim2.new()
scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
scroll.Parent = panel
corner(scroll, 10)
local grid = Instance.new("UIGridLayout")
grid.CellSize = UDim2.fromOffset(92, 104)
grid.CellPadding = UDim2.fromOffset(8, 8)
grid.SortOrder = Enum.SortOrder.LayoutOrder
grid.Parent = scroll
local pad = Instance.new("UIPadding")
pad.PaddingTop = UDim.new(0, 8)
pad.PaddingLeft = UDim.new(0, 8)
pad.Parent = scroll

-- ======================================================================
-- Перетаскивание
-- ======================================================================
local drag = nil -- { Kind, Name, Ghost }
local hoverBox = Instance.new("SelectionBox")
hoverBox.LineThickness = 0.06
hoverBox.SurfaceTransparency = 0.7
hoverBox.Parent = gui

local function cellUnderMouse()
	if not (state and state.HiveName) then return nil end
	local hives = Workspace:FindFirstChild("Honeycombs")
	local hive = hives and hives:FindFirstChild(state.HiveName)
	if not hive then return nil end
	local m = UserInputService:GetMouseLocation()
	local cam = Workspace.CurrentCamera
	local ray = cam:ViewportPointToRay(m.X, m.Y)
	local params = RaycastParams.new()
	params.FilterDescendantsInstances = { LocalPlayer.Character }
	params.FilterType = Enum.RaycastFilterType.Exclude
	local hit = Workspace:Raycast(ray.Origin, ray.Direction * 600, params)
	if not hit then return nil end
	local inst = hit.Instance
	while inst and inst ~= hive do
		if inst.Parent and inst.Parent.Name == "Cells" and inst.Parent.Parent == hive then
			return inst
		end
		inst = inst.Parent
	end
	return nil
end

local function overPanel(pos)
	if not panel.Visible then return false end
	local p, s = panel.AbsolutePosition, panel.AbsoluteSize
	return pos.X >= p.X and pos.X <= p.X + s.X and pos.Y >= p.Y and pos.Y <= p.Y + s.Y
end

local function validOnCell(meta, cell)
	if not (meta and cell) then return false end
	local occupied = state.HiveCells and state.HiveCells[cell.Name] ~= nil
	if meta.Kind == "Egg" then return not occupied end
	return occupied
end

local function startDrag(kind, name, iconText, input)
	if drag then return end
	local g = Instance.new("TextLabel")
	g.Size = UDim2.fromOffset(64, 64)
	g.AnchorPoint = Vector2.new(0.5, 0.5)
	g.BackgroundColor3 = C.Cream
	g.BackgroundTransparency = 0.1
	g.Text = iconText
	g.TextSize = 38
	g.ZIndex = 50
	g.Parent = gui
	corner(g, 12)
	stroke(g, C.Honey, 3)
	drag = { Kind = kind, Name = name, Ghost = g }
end

local function endDrag()
	if not drag then return end
	local d = drag
	drag = nil
	d.Ghost:Destroy()
	hoverBox.Adornee = nil
	local m = UserInputService:GetMouseLocation()
	local guiPos = Vector2.new(m.X, m.Y - 36)
	if overPanel(Vector2.new(m.X, m.Y - 36)) then return end -- отпустили над инвентарём: отмена
	if d.Kind == "Inventory" then
		local meta = state and state.Catalogs and state.Catalogs.Items and state.Catalogs.Items[d.Name]
		local cell = cellUnderMouse()
		if cell and validOnCell(meta, cell) and ActionRemote then
			ActionRemote:FireServer("UseItemOnCell", d.Name, cell.Name)
		end
	elseif d.Kind == "Collectable" then
		if UseItemRemote then UseItemRemote:FireServer(d.Name) end
	end
end

UserInputService.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		endDrag()
	end
end)

RunService.RenderStepped:Connect(function()
	if drag then
		local m = UserInputService:GetMouseLocation()
		drag.Ghost.Position = UDim2.fromOffset(m.X, m.Y - 36)
		local meta = state and state.Catalogs and state.Catalogs.Items and state.Catalogs.Items[drag.Name]
		if drag.Kind == "Inventory" and meta then
			local cell = cellUnderMouse()
			if cell then
				hoverBox.Adornee = cell:FindFirstChild("Backplate") or cell
				hoverBox.Color3 = validOnCell(meta, cell) and Color3.fromRGB(80, 255, 120) or Color3.fromRGB(255, 85, 80)
			else
				hoverBox.Adornee = nil
			end
		end
	end
end)

-- ======================================================================
-- Карточки
-- ======================================================================
local function card(order, iconText, name, count, color, onPress)
	local f = Instance.new("TextButton")
	f.AutoButtonColor = false
	f.Text = ""
	f.LayoutOrder = order
	f.BackgroundColor3 = C.Cream
	f.Parent = scroll
	corner(f, 10)
	stroke(f, color or C.Brown, 3)
	local i = label(f, iconText, 36)
	i.Size = UDim2.new(1, 0, 0, 52)
	i.Position = UDim2.fromOffset(0, 4)
	local n = label(f, name, 12, C.Dark, Enum.Font.GothamBold)
	n.Position = UDim2.new(0, 2, 1, -44)
	n.Size = UDim2.new(1, -4, 0, 40)
	n.TextWrapped = true
	n.TextYAlignment = Enum.TextYAlignment.Center
	if count then
		local c = label(f, "x" .. fmt(count), 14, Color3.new(1, 1, 1))
		c.AnchorPoint = Vector2.new(1, 0)
		c.Position = UDim2.new(1, -3, 0, 3)
		c.Size = UDim2.fromOffset(40, 18)
		c.BackgroundColor3 = C.Brown
		corner(c, 9)
	end
	if onPress then f.MouseButton1Down:Connect(function() onPress(f) end) end
	return f
end

local GEAR_CATS = {
	{ "Backpack", "Backpacks", "OwnedBackpacks", "EquippedBackpack", "🎒" },
	{ "Collector", "Collectors", "OwnedCollectors", "EquippedCollector", "🥄" },
	{ "Mask", "Masks", "OwnedMasks", "EquippedMask", "🎭" },
	{ "Boots", "Boots", "OwnedBoots", "EquippedBoots", "👢" },
	{ "LeftGuard", "LeftGuards", "OwnedLeftGuards", "EquippedLeftGuard", "🛡️" },
	{ "RightGuard", "RightGuards", "OwnedRightGuards", "EquippedRightGuard", "🛡️" },
	{ "Belt", "Belts", "OwnedBelts", "EquippedBelt", "🎗️" },
	{ "Parachute", "Parachutes", "OwnedParachutes", "EquippedParachute", "🪂" },
}

function render()
	for _, ch in ipairs(scroll:GetChildren()) do
		if ch:IsA("GuiObject") then ch:Destroy() end
	end
	for k, b in pairs(tabButtons) do
		b.BackgroundColor3 = (k == tab) and C.Honey or C.Cream2
	end
	title.Text = (tab == "Items" and "Inventory") or (tab == "Bees" and "My Bees") or "Gear"
	if not state then hint.Text = "Загрузка…" return end
	local order = 0
	if tab == "Items" then
		hint.Text = "Зажми ЛКМ на предмете и перетащи: яйцо / желе / лакомство — на соту своего улья, остальное — на свободное место экрана."
		local metaAll = state.Catalogs and state.Catalogs.Items or {}
		local keys = {}
		for k, v in pairs(state.Inventory or {}) do if v > 0 then table.insert(keys, k) end end
		table.sort(keys)
		for _, k in ipairs(keys) do
			order = order + 1
			local meta = metaAll[k]
			local col = meta and (meta.Kind == "Egg" and Color3.fromRGB(240, 200, 70) or Color3.fromRGB(120, 200, 120)) or C.Brown
			card(order, iconFor(k), (meta and (meta.Name or k)) or k, state.Inventory[k], col, function()
				startDrag("Inventory", k, iconFor(k))
			end)
		end
		local folder = LocalPlayer:FindFirstChild("Collectables")
		if folder then
			local list = folder:GetChildren()
			table.sort(list, function(a, b) return a.Name < b.Name end)
			for _, v in ipairs(list) do
				if v:IsA("IntValue") and v.Value > 0 then
					order = order + 1
					card(order, iconFor(v.Name), v.Name, v.Value, Color3.fromRGB(90, 150, 230), function()
						startDrag("Collectable", v.Name, iconFor(v.Name))
					end)
				end
			end
		end
		if order == 0 then hint.Text = "Инвентарь пуст. Подбирай токены с предметами на полях!" end
	elseif tab == "Bees" then
		hint.Text = state.HiveName and "Пчёлы твоего улья." or "Встань на круг у улья и нажми E, чтобы занять улей."
		local keys = {}
		for k in pairs(state.HiveCells or {}) do table.insert(keys, k) end
		table.sort(keys)
		for _, k in ipairs(keys) do
			local b = state.HiveCells[k]
			order = order + 1
			card(order, "🐝", string.format("%s\nLv %d", b.BeeType or "?", b.Level or 1), nil, RARITY[b.Rarity or "Common"])
		end
	else
		hint.Text = "Нажми на предмет, чтобы надеть. Нажми на надетый — снять."
		for _, cat in ipairs(GEAR_CATS) do
			local owned = state[cat[3]] or {}
			local names = {}
			for n, v in pairs(owned) do if v then table.insert(names, n) end end
			table.sort(names)
			for _, n in ipairs(names) do
				order = order + 1
				local eq = state[cat[4]] == n
				local f = card(order, cat[5], n .. (eq and "\n(надето)" or ""), nil, eq and C.Honey or C.Brown)
				f.MouseButton1Click:Connect(function()
					if not ActionRemote then return end
					if eq then ActionRemote:FireServer("UnequipGear", cat[1]) else ActionRemote:FireServer("EquipGear", cat[1], n) end
				end)
			end
		end
	end
end

sideButton("🎒", "Items", "Items")
sideButton("🐝", "Bees", "Bees")
sideButton("🧰", "Gear", "Gear")

-- ======================================================================
-- Обновление
-- ======================================================================
if StateRemote then
	StateRemote.OnClientEvent:Connect(function(kind, payload)
		if kind == "Sync" and type(payload) == "table" then
			state = payload
			if panel.Visible then render() end
		end
	end)
end
task.spawn(function()
	if not GetState then return end
	local ok, data = pcall(function() return GetState:InvokeServer() end)
	if ok and type(data) == "table" then
		state = data
		if panel.Visible then render() end
	end
end)

local function watchCollectables(folder)
	folder.ChildAdded:Connect(function(c)
		if c:IsA("IntValue") then c.Changed:Connect(function() if panel.Visible and tab == "Items" then render() end end) end
		if panel.Visible and tab == "Items" then render() end
	end)
	folder.ChildRemoved:Connect(function() if panel.Visible and tab == "Items" then render() end end)
	for _, c in ipairs(folder:GetChildren()) do
		if c:IsA("IntValue") then c.Changed:Connect(function() if panel.Visible and tab == "Items" then render() end end) end
	end
end
task.spawn(function()
	local f = LocalPlayer:WaitForChild("Collectables", 60)
	if f then watchCollectables(f) end
end)

-- Скрываем старый интерфейс BeeSwormClient (панель вкладок, баннер); магазин и тосты остаются
local function hideLegacy()
	local old = PlayerGui:FindFirstChild("BeeSwormUI")
	if not old then return end
	for _, n in ipairs({ "TabBar", "MenuPanel", "PlaceBanner" }) do
		local g = old:FindFirstChild(n)
		if g and g:IsA("GuiObject") then g.Visible = false end
	end
end
task.spawn(function()
	while true do
		hideLegacy()
		local name = LocalPlayer:GetAttribute("BSSTryOn")
		tryOn.Visible = name ~= nil
		if name then tryOn.Text = "Примерка прогресса: " .. tostring(name) .. "  (F2 → Players → Stop)" end
		task.wait(0.4)
	end
end)

UserInputService.InputBegan:Connect(function(input, processed)
	if processed then return end
	if input.KeyCode == Enum.KeyCode.I then
		panel.Visible = not panel.Visible
		if panel.Visible then render() end
	end
end)
