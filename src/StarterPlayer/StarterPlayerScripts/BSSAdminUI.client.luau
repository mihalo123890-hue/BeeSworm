-- StarterPlayer/StarterPlayerScripts/BSSAdminUI (LocalScript)
-- Единая админ-панель (F2). Объединяет:
--   Players   - просмотр/правка прогресса ЛЮБОГО игрока (онлайн и оффлайн), стирание, примерка на себе
--   Cheats    - множители, скорость, баффы, Honey Hammer (из старой панели BeeSwormAdminPanel)
--   Tokens    - спавн/очистка токенов, выдача предметов (из старой панели)
--   Commands  - чат-команды сервера (;honey ;egg ;gear ;bees ...) (из вкладки Admin старого меню)
--   Gear      - выдача экипировки из серверного каталога

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

local BeeRemotes = ReplicatedStorage:WaitForChild("BeeSwormRemotes", 60)
local OldAdminRF = BeeRemotes and BeeRemotes:WaitForChild("BeeSwormAdmin", 30)
local ActionRemote = BeeRemotes and BeeRemotes:WaitForChild("ActionRemote", 30)
local BSSRemotes = ReplicatedStorage:WaitForChild("BSSRemotes", 60)
local AdminRF = BSSRemotes and BSSRemotes:WaitForChild("BSSAdminRF", 30)

local RunService = game:GetService("RunService")
local C = {
	Bg = Color3.fromRGB(32, 28, 22), Panel = Color3.fromRGB(48, 42, 32), Panel2 = Color3.fromRGB(64, 56, 42),
	Honey = Color3.fromRGB(246, 190, 40), Text = Color3.fromRGB(240, 232, 214), Dim = Color3.fromRGB(170, 160, 140),
	Red = Color3.fromRGB(200, 70, 60), Green = Color3.fromRGB(80, 170, 95), Blue = Color3.fromRGB(70, 130, 220),
}

local function corner(i, r) local c = Instance.new("UICorner") c.CornerRadius = UDim.new(0, r or 6) c.Parent = i end
local function mk(class, props, parent)
	local o = Instance.new(class)
	for k, v in pairs(props) do o[k] = v end
	o.Parent = parent
	return o
end

local gui = mk("ScreenGui", { Name = "BSSAdminUI", ResetOnSpawn = false, DisplayOrder = 100, Enabled = false }, PlayerGui)
local win = mk("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(820, 560), BackgroundColor3 = C.Bg }, gui)
corner(win, 12)
local scale = mk("UIScale", {}, win)
local function resize()
	local viewport = gui.AbsoluteSize
	scale.Scale = math.clamp(math.min((viewport.X-18)/820, (viewport.Y-18)/560), 0.3, 1)
end
gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(resize)
resize()
mk("UIStroke", { Color = C.Honey, Thickness = 2 }, win)
mk("TextLabel", { BackgroundTransparency = 1, Text = "BeeSworm   /   Admin     F2", Font = Enum.Font.FredokaOne, TextSize = 22, TextColor3 = C.Honey, Position = UDim2.fromOffset(14, 6), Size = UDim2.fromOffset(300, 30), TextXAlignment = Enum.TextXAlignment.Left }, win)
local closeB = mk("TextButton", { Text = "X", Font = Enum.Font.GothamBold, TextSize = 18, TextColor3 = C.Text, BackgroundColor3 = C.Red, Position = UDim2.new(1, -42, 0, 8), Size = UDim2.fromOffset(30, 28) }, win)
corner(closeB, 6)
closeB.MouseButton1Click:Connect(function() gui.Enabled = false end)

-- перетаскивание окна за заголовок
do
	local dragging, startPos, startMouse
	local bar = mk("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, -60, 0, 40) }, win)
	bar.InputBegan:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 then
			dragging, startPos, startMouse = true, win.Position, UserInputService:GetMouseLocation()
		end
	end)
	UserInputService.InputEnded:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end
	end)
	UserInputService.InputChanged:Connect(function(i)
		if dragging and i.UserInputType == Enum.UserInputType.MouseMovement then
			local d = UserInputService:GetMouseLocation() - startMouse
			win.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
		end
	end)
end

local tabsFrame = mk("Frame", { Position = UDim2.fromOffset(10, 46), Size = UDim2.fromOffset(120, 464), BackgroundColor3 = C.Panel }, win)
corner(tabsFrame, 8)
mk("UIListLayout", { Padding = UDim.new(0, 6), HorizontalAlignment = Enum.HorizontalAlignment.Center }, tabsFrame)
mk("UIPadding", { PaddingTop = UDim.new(0, 8) }, tabsFrame)

local content = mk("ScrollingFrame", { Position = UDim2.fromOffset(140, 46), Size = UDim2.fromOffset(670, 464), BackgroundColor3 = C.Panel, BorderSizePixel = 0, ScrollBarThickness = 8, AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = UDim2.new() }, win)
corner(content, 8)
mk("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }, content)
mk("UIPadding", { PaddingTop = UDim.new(0, 8), PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8), PaddingBottom = UDim.new(0, 8) }, content)

local logL = mk("TextLabel", { Position = UDim2.fromOffset(10, 516), Size = UDim2.fromOffset(800, 36), BackgroundColor3 = C.Panel, Text = "Готово.", Font = Enum.Font.GothamMedium, TextSize = 14, TextColor3 = C.Text, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left }, win)
corner(logL, 6)
mk("UIPadding", { PaddingLeft = UDim.new(0, 8) }, logL)
local function log(ok, msg) logL.TextColor3 = ok and C.Text or Color3.fromRGB(255, 130, 120) logL.Text = tostring(msg) end

-- ======================================================================
-- Хелперы форм
-- ======================================================================
local order, generation = 0, 0
local function clearContent()
	generation += 1
	content.CanvasPosition = Vector2.zero
	for _, c in ipairs(content:GetChildren()) do
		if c:IsA("GuiObject") then c:Destroy() end
	end
	order = 0
end
local function row(height)
	order = order + 1
	local r = mk("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, height or 30), LayoutOrder = order }, content)
	mk("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 6), VerticalAlignment = Enum.VerticalAlignment.Center, SortOrder = Enum.SortOrder.LayoutOrder }, r)
	return r
end
local function text(parent, t, w, color, size)
	return mk("TextLabel", { BackgroundTransparency = 1, Text = t, Font = Enum.Font.GothamMedium, TextSize = size or 14, TextColor3 = color or C.Dim, Size = UDim2.fromOffset(w or 90, 28), TextXAlignment = Enum.TextXAlignment.Left, TextWrapped = true }, parent)
end
local function box(parent, w, default, placeholder)
	local b = mk("TextBox", { Size = UDim2.fromOffset(w or 90, 28), BackgroundColor3 = C.Panel2, Text = default or "", PlaceholderText = placeholder or "", Font = Enum.Font.GothamMedium, TextSize = 14, TextColor3 = C.Text, PlaceholderColor3 = C.Dim, ClearTextOnFocus = false }, parent)
	corner(b, 5)
	return b
end
local function button(parent, t, w, color, fn)
	local b = mk("TextButton", { Size = UDim2.fromOffset(w or 90, 28), BackgroundColor3 = color or C.Blue, Text = t, Font = Enum.Font.GothamBold, TextSize = 13, TextColor3 = Color3.new(1, 1, 1) }, parent)
	corner(b, 5)
	b.MouseButton1Click:Connect(fn)
	return b
end
local function header(t)
	order = order + 1
	mk("TextLabel", { BackgroundTransparency = 1, Text = t, Font = Enum.Font.FredokaOne, TextSize = 18, TextColor3 = C.Honey, Size = UDim2.new(1, 0, 0, 26), TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = order }, content)
end

local function callOld(action, data)
	local ok, a, b = pcall(function() return OldAdminRF:InvokeServer(action, data) end)
	if not ok then log(false, a) return false end
	if type(b) ~= "table" then log(a, b) end
	return a, b
end
local function callNew(action, data)
	local ok, a, b, c = pcall(function() return AdminRF:InvokeServer(action, data) end)
	if not ok then log(false, a) return false end
	return a, b, c
end

-- ======================================================================
-- Вкладка Players
-- ======================================================================
local selectedUid, selectedProfile
local tabPlayers

local function showProfile(p)
	selectedProfile = p
	tabPlayers(true)
end

local function loadProfile(uid)
	local ok, res = callNew("GetProfile", { UserId = uid })
	if ok then selectedUid = uid showProfile(res) else log(false, res) end
end

local function edit(args)
	args.UserId = selectedUid
	local ok, msg, prof = callNew("Edit", args)
	log(ok, msg)
	if ok and prof then showProfile(prof) end
end

function tabPlayers(keep)
	clearContent()
	header("Игроки")
	local r = row()
	local nameBox = box(r, 220, "", "Имя или UserId (даже оффлайн)")
	button(r, "Открыть", 90, C.Green, function()
		local ok, uid = callNew("ResolveName", { Name = nameBox.Text })
		if ok then loadProfile(uid) else log(false, uid) end
	end)
	button(r, "Обновить", 90, C.Blue, function() tabPlayers(false) end)

	if not keep then selectedProfile = nil end
	local current = generation
	local ok, ov = callNew("Overview", {})
	if current ~= generation then return end
	if ok and type(ov) == "table" and not selectedProfile then
		header("Онлайн")
		for _, p in ipairs(ov.Online) do
			local rr = row()
			button(rr, p.Name, 160, C.Panel2, function() loadProfile(p.UserId) end)
			text(rr, string.format("пчёл: %d  улей: %s%s", p.Bees, tostring(p.Hive or "-"), p.TryOn and ("  [примеряет " .. p.TryOn .. "]") or ""), 400)
		end
		header("Недавно сохранённые (в т.ч. оффлайн)")
		for _, p in ipairs(ov.Known) do
			local rr = row()
			button(rr, p.Name, 160, C.Panel2, function() loadProfile(p.UserId) end)
			text(rr, os.date("%Y-%m-%d %H:%M", p.Saved or 0), 200)
		end
	end

	local p = selectedProfile
	if not p then return end
	header(string.format("%s  (%s)  %s", p.Name, p.UserId, p.Online and "ОНЛАЙН" or "оффлайн"))
	local r1 = row()
	button(r1, "Примерить на себе", 140, C.Green, function()
		local ok2, msg = callNew("TryOn", { UserId = p.UserId })
		log(ok2, msg)
	end)
	button(r1, "Вернуть мой прогресс", 150, C.Blue, function()
		local ok2, msg = callNew("StopTryOn", {})
		log(ok2, msg)
	end)
	local wipeArmed = false
	local wb
	wb = button(r1, "СТЕРЕТЬ прогресс", 140, C.Red, function()
		if not wipeArmed then
			wipeArmed = true
			wb.Text = "Нажми ещё раз!"
			task.delay(3, function() wipeArmed = false if wb.Parent then wb.Text = "СТЕРЕТЬ прогресс" end end)
			return
		end
		edit({ Op = "Wipe" })
	end)

	text(row(), string.format("Мёд: %s    Пчёл: %d    Куплено яиц: %d", tostring(math.floor(p.Honey)), p.BeeCount, p.BasicEggsBought), 600, C.Text)
	local r2 = row()
	local honeyBox = box(r2, 160, tostring(math.floor(p.Honey)))
	button(r2, "Задать мёд", 100, C.Blue, function() edit({ Op = "SetHoney", Value = honeyBox.Text }) end)

	header("Инвентарь (яйца/лакомства)")
	for k, v in pairs(p.Inventory) do text(row(22), string.format("%s = %d", k, v), 300, C.Text) end
	local r3 = row()
	local iName, iCnt = box(r3, 150, "", "BasicEgg / Treat…"), box(r3, 70, "1")
	button(r3, "Задать кол-во", 110, C.Blue, function() edit({ Op = "SetItem", Name = iName.Text, Value = iCnt.Text }) end)

	header("Собранные предметы (Collectables)")
	local list = {}
	for k, v in pairs(p.Collectables) do table.insert(list, k .. " x" .. v) end
	table.sort(list)
	text(row(48), #list > 0 and table.concat(list, ", ") or "пусто", 640, C.Text)
	local r4 = row()
	local cName, cCnt = box(r4, 150, "", "Blueberry…"), box(r4, 70, "1")
	button(r4, "Задать кол-во", 110, C.Blue, function() edit({ Op = "SetCollectable", Name = cName.Text, Value = cCnt.Text }) end)

	header("Пчёлы в улье")
	local bl = {}
	for _, b in ipairs(p.Bees) do table.insert(bl, string.format("%s: %s Lv%d%s", b.Slot, tostring(b.BeeType), b.Level or 1, b.Gifted and " (gifted)" or "")) end
	text(row(60), #bl > 0 and table.concat(bl, "   ") or "нет пчёл", 640, C.Text)
	local r5 = row()
	local sB, tB, rB, lB = box(r5, 70, "C1,1"), box(r5, 140, "", "Bumble"), box(r5, 90, "", "Rarity"), box(r5, 50, "1")
	button(r5, "Задать пчелу", 110, C.Blue, function() edit({ Op = "SetBee", Slot = sB.Text, BeeType = tB.Text, Rarity = rB.Text, Level = lB.Text }) end)
	button(r5, "Удалить", 80, C.Red, function() edit({ Op = "RemoveBee", Slot = sB.Text }) end)

	header("Экипировка (владение)")
	for cat, eq in pairs(p.Equipped) do
		local owned = {}
		for n, v in pairs(p.Owned[cat] or {}) do if v then table.insert(owned, n) end end
		table.sort(owned)
		text(row(36), string.format("%s [надето: %s]: %s", cat, tostring(eq), table.concat(owned, ", ")), 640, C.Text)
	end
	local r6 = row()
	local gc, gn = box(r6, 110, "Collectors", "Категория"), box(r6, 150, "", "Honey Hammer…")
	button(r6, "Выдать", 70, C.Green, function() edit({ Op = "SetOwned", Cat = gc.Text, Name = gn.Text, Value = true }) end)
	button(r6, "Забрать", 70, C.Red, function() edit({ Op = "SetOwned", Cat = gc.Text, Name = gn.Text, Value = false }) end)
	button(r6, "Надеть", 70, C.Blue, function() edit({ Op = "SetEquipped", Cat = gc.Text, Name = gn.Text }) end)
	text(row(22), "Категории: Backpacks Collectors Masks Boots LeftGuards RightGuards Belts Parachutes", 640)
end

-- ======================================================================
-- Вкладка Cheats
-- ======================================================================
local flying = false
local flySpeed = 50.00
local flyVel, flyAtt
local setFlyLabel

local function stopFly()
	flying = false
	if flyVel then flyVel:Destroy() flyVel = nil end
	if flyAtt then flyAtt:Destroy() flyAtt = nil end
	local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
	if hum then hum.PlatformStand = false end
	if setFlyLabel then setFlyLabel() end
end

local function startFly()
	local char = LocalPlayer.Character
	local hrp = char and char:FindFirstChild("HumanoidRootPart")
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	if not (hrp and hum and hum.Health > 0) then return end
	flying = true
	flyAtt = Instance.new("Attachment")
	flyAtt.Name = "AdminFlyAtt"
	flyAtt.Parent = hrp
	flyVel = Instance.new("LinearVelocity")
	flyVel.Name = "AdminFly"
	flyVel.Attachment0 = flyAtt
	flyVel.RelativeTo = Enum.ActuatorRelativeTo.World
	flyVel.MaxForce = 1e9
	flyVel.VectorVelocity = Vector3.zero
	flyVel.Parent = hrp
	hum.PlatformStand = true
	if setFlyLabel then setFlyLabel() end
end

local function toggleFly()
	if flying then stopFly() else startFly() end
end

RunService.RenderStepped:Connect(function()
	if not flying then return end
	local char = LocalPlayer.Character
	local hrp = char and char:FindFirstChild("HumanoidRootPart")
	if not (hrp and flyVel and flyVel.Parent) then
		stopFly()
		return
	end
	local cam = workspace.CurrentCamera
	local dir = Vector3.zero
	if not UserInputService:GetFocusedTextBox() then
		if UserInputService:IsKeyDown(Enum.KeyCode.W) then dir += cam.CFrame.LookVector end
		if UserInputService:IsKeyDown(Enum.KeyCode.S) then dir -= cam.CFrame.LookVector end
		if UserInputService:IsKeyDown(Enum.KeyCode.D) then dir += cam.CFrame.RightVector end
		if UserInputService:IsKeyDown(Enum.KeyCode.A) then dir -= cam.CFrame.RightVector end
		if UserInputService:IsKeyDown(Enum.KeyCode.Space) then dir += Vector3.yAxis end
		if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or UserInputService:IsKeyDown(Enum.KeyCode.Q) then dir -= Vector3.yAxis end
	end
	flyVel.VectorVelocity = dir.Magnitude > 0.01 and dir.Unit * flySpeed or Vector3.zero
	local look = cam.CFrame.LookVector
	local flat = Vector3.new(look.X, 0, look.Z)
	if flat.Magnitude > 0.01 then
		hrp.CFrame = CFrame.lookAt(hrp.Position, hrp.Position + flat)
	end
end)

LocalPlayer.CharacterRemoving:Connect(stopFly)

local function tabCheats()
	clearContent()
	header("Множители админа")
	local r = row()
	text(r, "Пыльца", 55) local mp = box(r, 60, "1")
	text(r, "Конверт", 55) local mc = box(r, 60, "1")
	text(r, "Вмест.", 50) local mcap = box(r, 60, "1")
	button(r, "Применить", 90, C.Blue, function() callOld("SetMults", { Pollen = mp.Text, Convert = mc.Text, Capacity = mcap.Text }) end)

	header("Скорость ходьбы • пустое поле сбрасывает скорость")
	local r2 = row()
	local target = box(r2, 180, "me", "Игрок")
	local sp = box(r2, 110, "", "Скорость")
	button(r2, "Применить", 110, C.Blue, function() callOld("SetWalkSpeed", { Target = target.Text, Speed = sp.Text }) end)
	header("Полёт • F    WASD / Пробел / Ctrl")
	local air = row()
	local speed = box(air, 110, tostring(flySpeed))
	button(air, "Сменить скорость", 150, C.Blue, function()
		local v = tonumber(speed.Text)
		if not v or not (v > 0 and v <= 1000) then log(false, "Скорость от 0.01 до 1000") return end
		flySpeed = math.max(0.01, math.round(v * 100) / 100)
		speed.Text = tostring(flySpeed)
		log(true, "Скорость полёта " .. speed.Text)
	end)
	local toggle = button(air, "", 150, C.Green, toggleFly)
	setFlyLabel = function()
		if toggle.Parent then toggle.Text = flying and "Завершить полёт" or "Начать полёт" end
	end
	setFlyLabel()

	header("Бафф")
	local r3 = row()
	text(r3, "Игрок", 45) local bt = box(r3, 90, "me")
	text(r3, "Имя", 35) local bn = box(r3, 110, "Debug")
	text(r3, "Сек", 30) local bd = box(r3, 60, "60")
	local r4 = row()
	text(r4, "Стат", 40) local bs = box(r4, 130, "Pollen")
	text(r4, "Режим", 45) local bm = box(r4, 70, "mult")
	text(r4, "Знач.", 40) local bv = box(r4, 60, "2")
	button(r4, "Дать бафф", 90, C.Green, function()
		callOld("AddBuff", { Target = bt.Text, Name = bn.Text, Duration = bd.Text, Effects = { { Stat = bs.Text, Mode = bm.Text, Value = bv.Text } } })
	end)
	button(r4, "Очистить", 80, C.Red, function() callOld("ClearBuffs", { Target = bt.Text }) end)
	text(row(22), "Статы: RedPollen BluePollen WhitePollen Pollen Capacity ConvertRate InstantConvert BondFromTreats HoneyFromTokens MovementCollection. Режимы: mult div pct add", 640)

	header("Honey Hammer")
	local r5 = row()
	text(r5, "Игрок", 45) local ht = box(r5, 90, "me")
	button(r5, "Выдать", 80, C.Green, function() callOld("GiveHammer", { Target = ht.Text }) end)
	button(r5, "Забрать", 80, C.Red, function() callOld("RemoveHammer", { Target = ht.Text }) end)
	local r6, r7 = row(), row()
	text(r6, "Слои", 40) local hl = box(r6, 45, "1")
	text(r6, "Форма", 45) local hs = box(r6, 80, "Square")
	text(r6, "W", 18) local hw = box(r6, 45, "5")
	text(r6, "D", 18) local hd = box(r6, 45, "5")
	text(r6, "N поля", 50) local hf = box(r6, 60, "0")
	text(r7, "Пыльца", 50) local hpm = box(r7, 80, "Natural")
	local hpv = box(r7, 70, "1")
	text(r7, "Конверт", 55) local hcm = box(r7, 80, "Normal")
	local hcp = box(r7, 50, "100")
	button(r7, "Сохранить молот", 120, C.Blue, function()
		callOld("SetHammer", { Config = { Layers = hl.Text, Shape = hs.Text, W = hw.Text, D = hd.Text, FieldCount = hf.Text, PollenMode = hpm.Text, PollenValue = hpv.Text, ConvertMode = hcm.Text, ConvertPct = hcp.Text } })
	end)
	text(row(22), "Форма: Sphere/Square/Field. Пыльца: Natural/Fixed/Multiply/Divide/Add. Конверт: Normal/Instant/Percent", 640)
end

-- ======================================================================
-- Вкладка Tokens
-- ======================================================================
local function searchRows()
	local field = box(row(), 400, "", "Поиск по названию или категории")
	local rows = {}
	field:GetPropertyChangedSignal("Text"):Connect(function()
		local query = field.Text:lower():gsub("%s+", "")
		for frame, key in pairs(rows) do
			frame.Visible = key:find(query, 1, true) ~= nil
		end
	end)
	return function(name)
		local frame = row()
		rows[frame] = name:lower():gsub("%s+", "")
		return frame
	end
end

local function tabTokens()
	clearContent()
	local current = generation
	local ok, st = callOld("State", {})
	if not ok or current ~= generation then return end
	header("Tokens   /   " .. #st.Items .. " предметов   •   " .. #st.Abilities .. " способностей")
	local r = row()
	text(r, "Игрок", 50)
	local target = box(r, 146, "me")
	text(r, "Поле", 42)
	local field = box(r, 194, "Sunflower Field")
	text(r, "Кол-во", 58)
	local count = box(r, 62, "1")
	local r2 = row()
	button(r2, "Следующее поле", 150, C.Blue, function()
		if #st.Fields == 0 then return end
		local index = 0
		for i, info in ipairs(st.Fields) do if info.Name == field.Text then index = i end end
		field.Text = st.Fields[index % #st.Fields + 1].Name
	end)
	button(r2, "Убрать все токены", 160, C.Red, function() callOld("ClearTokens", {}) end)
	text(r2, "0 при спавне заполняет всё поле", 288)
	local addRow = searchRows()
	local function entries(kind, names)
		for _, name in ipairs(names) do
			local entry = addRow(kind .. " " .. name)
			text(entry, kind, 80, kind == "Item" and C.Honey or Color3.fromRGB(135,202,255))
			text(entry, name, 240, C.Text)
			local function execute(action)
				local n = tonumber(count.Text)
				if not n or n % 1 ~= 0 or (action == "SpawnTokens" and n < 0) then
					log(false, "Проверь количество") return
				end
				callOld(action, { Target = target.Text, Kind = kind, Name = name, Field = field.Text, Count = n })
			end
			button(entry, "Спавн", 128, C.Blue, function() execute("SpawnTokens") end)
			if kind == "Item" then
				button(entry, "Выдать", 128, C.Green, function() execute("GiveCollectable") end)
			end
		end
	end
	entries("Ability", st.Abilities)
	entries("Item", st.Items)
end

-- Вкладка Commands
-- ======================================================================
local function tabCommands()
	clearContent()
	header("Команды сервера")
	local r = row()
	local cmd = box(r, 420, "", ";addhoney 1000000")
	button(r, "Выполнить", 100, C.Green, function()
		if ActionRemote and cmd.Text ~= "" then ActionRemote:FireServer("RunCommand", cmd.Text, true) log(true, "Отправлено: " .. cmd.Text) end
	end)
	for _, q in ipairs({ ";cmds", ";addhoney 1000000", ";bees 10", ";egg BasicEgg 5", ";gear Glider", ";gear Honey Hammer", ";speed 40", ";clearbees", ";reset" }) do
		local rr = row(26)
		button(rr, q, 200, C.Panel2, function() if ActionRemote then ActionRemote:FireServer("RunCommand", q, true) log(true, "Отправлено: " .. q) end end)
	end
	text(row(40), "Ответ сервера приходит всплывающим сообщением. Те же команды работают в чате с ';' или '/'.", 640)
end

-- ======================================================================
local function tabGear()
	clearContent()
	local current = generation
	local ok, catalog = callOld("Gear", {})
	if not ok or current ~= generation then return end
	header("Gear   /   выдача снаряжения")
	local r = row()
	text(r, "Получатель", 97)
	local target = box(r, 200, "me", "Имя игрока")
	text(r, "me — себе, ник — игроку на сервере", 313)
	local addRow = searchRows()
	for _, category in ipairs({"Collector","Backpack","Mask","Boots","LeftGuard","RightGuard","Belt","Parachute"}) do
		for _, name in ipairs(catalog[category]) do
			local alias = name == "Coconut Canister" and " Coconut Backpack" or ""
			local entry = addRow(category .. " " .. name .. alias)
			text(entry, category, 100, C.Honey)
			text(entry, name, 210, C.Text)
			local function give(equip)
				callOld("GiveGear", { Target = target.Text, Category = category, Name = name, Equip = equip })
			end
			button(entry, "Выдать", 104, C.Green, function() give(false) end)
			button(entry, "Выдать и надеть", 155, C.Blue, function() give(true) end)
		end
	end
end

local TABS = {
	{ "Players", function() tabPlayers(false) end },
	{ "Cheats", tabCheats },
	{ "Tokens", tabTokens },
	{ "Commands", tabCommands },
	{ "Gear", tabGear },
}
local tabBtns = {}
local function selectTab(i)
	for j, b in ipairs(tabBtns) do
		b.BackgroundColor3 = (j == i) and C.Honey or C.Panel2
		b.TextColor3 = (j == i) and C.Bg or C.Text
	end
	TABS[i][2]()
end
for i, t in ipairs(TABS) do
	local b = mk("TextButton", { Size = UDim2.fromOffset(104, 34), BackgroundColor3 = C.Panel2, Text = t[1], Font = Enum.Font.FredokaOne, TextSize = 16, TextColor3 = Color3.new(1, 1, 1) }, tabsFrame)
	corner(b, 8)
	b.MouseButton1Click:Connect(function() selectTab(i) end)
	tabBtns[i] = b
end

local allowed
UserInputService.InputBegan:Connect(function(input, processed)
	local key = input.KeyCode
	if key ~= Enum.KeyCode.F2 and key ~= Enum.KeyCode.F then return end
	if UserInputService:GetFocusedTextBox() or (processed and key == Enum.KeyCode.F) then return end
	if allowed == nil then
		local ok, access = pcall(function() return AdminRF:InvokeServer("Access", {}) end)
		if not ok then log(false, access) return end
		allowed = access == true
	end
	if not allowed then return end
	if key == Enum.KeyCode.F then toggleFly() return end
	gui.Enabled = not gui.Enabled
	if gui.Enabled then resize() selectTab(1) end
end)
