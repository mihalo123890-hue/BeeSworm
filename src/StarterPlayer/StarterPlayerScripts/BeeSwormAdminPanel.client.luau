if true then return end -- заменено единой панелью BSSAdminUI (F2)
-- StarterPlayerScripts/BeeSwormAdminPanel (LocalScript)
-- Админ-панель v2. Открыть: кнопка «⚙ Админ» или F2. Полёт: F (скорость вводится с точностью до сотых).
-- Вкладки: Полёт/Скорость, Множители, Баффы, Honey Hammer, Токены, Выдача.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local remotes = ReplicatedStorage:WaitForChild("BeeSwormRemotes", 60)
local RF = remotes and remotes:WaitForChild("BeeSwormAdmin", 60)
if not RF then return end

local state
local function refreshState()
	local ok, res = pcall(function() return RF:InvokeServer("State") end)
	if ok and type(res) == "boolean" and res == true then
		-- InvokeServer возвращает (true, table); pcall отдаёт только первое значение – берём второе отдельно
	end
end

do
	local okCall, a, b = pcall(function() return RF:InvokeServer("State") end)
	if not okCall or a ~= true or type(b) ~= "table" then return end -- не админ
	state = b
end

refreshState = function()
	local okCall, a, b = pcall(function() return RF:InvokeServer("State") end)
	if okCall and a == true and type(b) == "table" then state = b end
end

-- ======================================================================
-- Полёт
-- ======================================================================
local flying = false
local flySpeed = 50.00
local flyVel, flyAtt
local setFlyLabel

local function stopFly()
	flying = false
	if flyVel then flyVel:Destroy() flyVel = nil end
	if flyAtt then flyAtt:Destroy() flyAtt = nil end
	local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
	if hum then hum.PlatformStand = false end
	if setFlyLabel then setFlyLabel() end
end

local function startFly()
	local char = player.Character
	local hrp = char and char:FindFirstChild("HumanoidRootPart")
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	if not (hrp and hum) then return end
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
	local char = player.Character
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
		if UserInputService:IsKeyDown(Enum.KeyCode.Space) or UserInputService:IsKeyDown(Enum.KeyCode.E) then dir += Vector3.yAxis end
		if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or UserInputService:IsKeyDown(Enum.KeyCode.Q) then dir -= Vector3.yAxis end
	end
	flyVel.VectorVelocity = dir.Magnitude > 0.01 and dir.Unit * flySpeed or Vector3.zero
	local look = cam.CFrame.LookVector
	local flat = Vector3.new(look.X, 0, look.Z)
	if flat.Magnitude > 0.01 then
		hrp.CFrame = CFrame.lookAt(hrp.Position, hrp.Position + flat)
	end
end)

player.CharacterAdded:Connect(function()
	flying = false
	flyVel, flyAtt = nil, nil
end)

-- ======================================================================
-- UI-помощники
-- ======================================================================
local C_BG = Color3.fromRGB(26, 28, 36)
local C_PANEL = Color3.fromRGB(38, 41, 54)
local C_BTN = Color3.fromRGB(62, 68, 92)
local C_ACC = Color3.fromRGB(255, 190, 45)

local gui = Instance.new("ScreenGui")
gui.Name = "BeeSwormAdminPanel"
gui.ResetOnSpawn = false
gui.DisplayOrder = 60
gui.Parent = playerGui

local function corner(o, r) local c = Instance.new("UICorner") c.CornerRadius = UDim.new(0, r or 8) c.Parent = o end

local openBtn = Instance.new("TextButton")
openBtn.Size = UDim2.fromOffset(100, 32)
openBtn.Position = UDim2.new(1, -112, 0, 8)
openBtn.BackgroundColor3 = C_ACC
openBtn.TextColor3 = Color3.fromRGB(20, 20, 24)
openBtn.Font = Enum.Font.GothamBold
openBtn.TextSize = 14
openBtn.Text = "⚙ Админ (F2)"
openBtn.Parent = gui
corner(openBtn)

local main = Instance.new("Frame")
main.Visible = false
main.Size = UDim2.fromOffset(560, 470)
main.Position = UDim2.new(0.5, -280, 0.5, -235)
main.BackgroundColor3 = C_BG
main.Active = true
main.Draggable = true
main.Parent = gui
corner(main, 12)

local title = Instance.new("TextLabel")
title.BackgroundTransparency = 1
title.Size = UDim2.new(1, -50, 0, 30)
title.Position = UDim2.fromOffset(14, 6)
title.Font = Enum.Font.GothamBold
title.TextSize = 18
title.TextColor3 = C_ACC
title.TextXAlignment = Enum.TextXAlignment.Left
title.Text = "BeeSworm — админ-панель"
title.Parent = main

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.fromOffset(28, 28)
closeBtn.Position = UDim2.new(1, -36, 0, 8)
closeBtn.BackgroundColor3 = Color3.fromRGB(190, 60, 60)
closeBtn.Text = "X"
closeBtn.TextColor3 = Color3.new(1, 1, 1)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.Parent = main
corner(closeBtn, 6)

local tabsBar = Instance.new("Frame")
tabsBar.BackgroundTransparency = 1
tabsBar.Size = UDim2.new(1, -20, 0, 30)
tabsBar.Position = UDim2.fromOffset(10, 40)
tabsBar.Parent = main
local tl = Instance.new("UIListLayout")
tl.FillDirection = Enum.FillDirection.Horizontal
tl.Padding = UDim.new(0, 4)
tl.Parent = tabsBar

local content = Instance.new("ScrollingFrame")
content.Size = UDim2.new(1, -20, 1, -118)
content.Position = UDim2.fromOffset(10, 76)
content.BackgroundColor3 = C_PANEL
content.BorderSizePixel = 0
content.ScrollBarThickness = 6
content.CanvasSize = UDim2.new()
content.AutomaticCanvasSize = Enum.AutomaticSize.Y
content.Parent = main
corner(content, 8)
local cl = Instance.new("UIListLayout")
cl.Padding = UDim.new(0, 6)
cl.SortOrder = Enum.SortOrder.LayoutOrder
cl.Parent = content
local cp = Instance.new("UIPadding")
cp.PaddingTop, cp.PaddingLeft, cp.PaddingRight, cp.PaddingBottom = UDim.new(0, 8), UDim.new(0, 8), UDim.new(0, 8), UDim.new(0, 8)
cp.Parent = content

local status = Instance.new("TextLabel")
status.BackgroundTransparency = 1
status.Size = UDim2.new(1, -20, 0, 32)
status.Position = UDim2.new(0, 10, 1, -38)
status.Font = Enum.Font.Gotham
status.TextSize = 13
status.TextWrapped = true
status.TextXAlignment = Enum.TextXAlignment.Left
status.TextColor3 = Color3.fromRGB(170, 255, 190)
status.Text = "Готово."
status.Parent = main

local function say(ok, msg)
	status.TextColor3 = ok and Color3.fromRGB(170, 255, 190) or Color3.fromRGB(255, 160, 150)
	status.Text = tostring(msg or "")
end

local order = 0
local function nextOrder() order += 1 return order end

local function label(text)
	local l = Instance.new("TextLabel")
	l.BackgroundTransparency = 1
	l.Size = UDim2.new(1, 0, 0, 20)
	l.Font = Enum.Font.GothamBold
	l.TextSize = 14
	l.TextColor3 = C_ACC
	l.TextXAlignment = Enum.TextXAlignment.Left
	l.Text = text
	l.LayoutOrder = nextOrder()
	l.Parent = content
	return l
end

local function hint(text)
	local l = Instance.new("TextLabel")
	l.BackgroundTransparency = 1
	l.Size = UDim2.new(1, 0, 0, 30)
	l.Font = Enum.Font.Gotham
	l.TextSize = 12
	l.TextColor3 = Color3.fromRGB(190, 195, 215)
	l.TextWrapped = true
	l.TextXAlignment = Enum.TextXAlignment.Left
	l.Text = text
	l.LayoutOrder = nextOrder()
	l.Parent = content
	return l
end

local function row(height)
	local f = Instance.new("Frame")
	f.BackgroundTransparency = 1
	f.Size = UDim2.new(1, 0, 0, height or 30)
	f.LayoutOrder = nextOrder()
	f.Parent = content
	local l = Instance.new("UIListLayout")
	l.FillDirection = Enum.FillDirection.Horizontal
	l.Padding = UDim.new(0, 6)
	l.VerticalAlignment = Enum.VerticalAlignment.Center
	l.Parent = f
	return f
end

local function button(parent, text, w, cb, color)
	local b = Instance.new("TextButton")
	b.Size = UDim2.fromOffset(w or 120, 28)
	b.BackgroundColor3 = color or C_BTN
	b.TextColor3 = Color3.new(1, 1, 1)
	b.Font = Enum.Font.GothamMedium
	b.TextSize = 13
	b.Text = text
	b.Parent = parent
	corner(b, 6)
	b.MouseButton1Click:Connect(cb)
	return b
end

local function field(parent, caption, default, w)
	local wrap = Instance.new("Frame")
	wrap.BackgroundTransparency = 1
	wrap.Size = UDim2.fromOffset(w or 150, 30)
	wrap.Parent = parent
	local cap = Instance.new("TextLabel")
	cap.BackgroundTransparency = 1
	cap.Size = UDim2.new(0.5, 0, 1, 0)
	cap.Font = Enum.Font.Gotham
	cap.TextSize = 12
	cap.TextColor3 = Color3.new(1, 1, 1)
	cap.TextXAlignment = Enum.TextXAlignment.Left
	cap.Text = caption
	cap.Parent = wrap
	local box = Instance.new("TextBox")
	box.Size = UDim2.new(0.5, -2, 1, -2)
	box.Position = UDim2.new(0.5, 0, 0, 1)
	box.BackgroundColor3 = Color3.fromRGB(20, 22, 30)
	box.TextColor3 = Color3.new(1, 1, 1)
	box.Font = Enum.Font.Gotham
	box.TextSize = 13
	box.ClearTextOnFocus = false
	box.Text = tostring(default or "")
	box.Parent = wrap
	corner(box, 6)
	return box
end

-- Кнопка-переключатель по списку значений. Возвращает таблицу {Get=fn, Set=fn}
local function cycle(parent, caption, options, default, w)
	local idx = 1
	for i, o in ipairs(options) do if o == default then idx = i end end
	local b
	local function upd() b.Text = caption .. ": " .. tostring(options[idx]) end
	b = button(parent, "", w or 170, function()
		idx = idx % #options + 1
		upd()
	end)
	upd()
	return {
		Get = function() return options[idx] end,
		Set = function(v) for i, o in ipairs(options) do if o == v then idx = i end end upd() end,
	}
end

local function call(action, data)
	local ok, a, b = pcall(function() return RF:InvokeServer(action, data) end)
	if not ok then say(false, "Ошибка запроса: " .. tostring(a)) return nil end
	if a == true then say(true, type(b) == "string" and b or "OK") else say(false, tostring(b)) end
	return a, b
end

-- ======================================================================
-- Вкладки
-- ======================================================================
local tabs = {}
local activeTab

local function clear()
	for _, c in ipairs(content:GetChildren()) do
		if not c:IsA("UIListLayout") and not c:IsA("UIPadding") then c:Destroy() end
	end
	order = 0
end

local function targetField(parent)
	return field(parent, "Игрок (me)", "me", 190)
end

tabs["Полёт"] = function()
	label("Полёт")
	hint("Клавиша F включает/выключает полёт. W/A/S/D — по взгляду камеры, Space/E вверх, Ctrl/Q вниз.")
	local r = row()
	local speedBox = field(r, "Скорость полёта", string.format("%.2f", flySpeed), 220)
	button(r, "Применить", 100, function()
		local v = tonumber(speedBox.Text)
		if v and v >= 0 then
			flySpeed = math.floor(v * 100 + 0.5) / 100
			speedBox.Text = string.format("%.2f", flySpeed)
			say(true, "Скорость полёта: " .. string.format("%.2f", flySpeed))
		else
			say(false, "Введите число, например 37.55")
		end
	end)
	local r2 = row()
	local flyBtn
	flyBtn = button(r2, "", 180, function() toggleFly() end, Color3.fromRGB(70, 120, 200))
	setFlyLabel = function() if flyBtn.Parent then flyBtn.Text = flying and "Полёт: ВКЛ (F)" or "Полёт: ВЫКЛ (F)" end end
	setFlyLabel()

	label("Скорость ходьбы")
	local r3 = row()
	local wsBox = field(r3, "Скорость (0 = обычная)", state.Me and state.Me.WalkSpeed or "0", 230)
	button(r3, "Применить", 100, function() call("SetWalkSpeed", { Speed = tonumber(wsBox.Text) or 0 }) end)
end

tabs["Множители"] = function()
	label("Глобальные множители (для вашего профиля)")
	local me = (state.Me and state.Me.Admin) or { Pollen = 1, Convert = 1, Capacity = 1 }
	local r1 = row()
	local pollen = field(r1, "Сбор пыльцы x", me.Pollen, 230)
	local r2 = row()
	local conv = field(r2, "Конвертация (rate) x", me.Convert, 230)
	local r3 = row()
	local cap = field(r3, "Вместимость x", me.Capacity, 230)
	local r4 = row()
	button(r4, "Применить множители", 190, function()
		call("SetMults", { Pollen = tonumber(pollen.Text), Convert = tonumber(conv.Text), Capacity = tonumber(cap.Text) })
	end, Color3.fromRGB(60, 150, 90))
	button(r4, "Сбросить (x1)", 130, function()
		pollen.Text, conv.Text, cap.Text = "1", "1", "1"
		call("SetMults", { Pollen = 1, Convert = 1, Capacity = 1 })
	end)
	hint("Значения могут быть дробными (0.5, 2.25 …) и очень большими (1e9).")
end

tabs["Баффы"] = function()
	label("Создать бафф (иконка случайная, для тестов)")
	local r0 = row()
	local target = targetField(r0)
	local bname = field(r0, "Название", "Test Buff", 190)
	local r1 = row()
	local dur = field(r1, "Длительность, сек", "60", 200)
	local stat = cycle(r1, "Стат", state.Stats or { "Pollen" }, "Pollen", 200)
	local r2 = row()
	local mode = cycle(r2, "Режим", { "mult", "pct", "add", "div" }, "mult", 150)
	local val = field(r2, "Значение", "2", 170)
	hint("mult = xN (x10), pct = ±N% (+10 / -10), add = +N / -N, div = /N. Instant Convert: базовая 10%, итог ограничен 0-100%.")
	local pending = {}
	local list = Instance.new("TextLabel")
	list.BackgroundTransparency = 1
	list.Size = UDim2.new(1, 0, 0, 44)
	list.Font = Enum.Font.Gotham
	list.TextSize = 12
	list.TextColor3 = Color3.new(1, 1, 1)
	list.TextWrapped = true
	list.TextXAlignment = Enum.TextXAlignment.Left
	list.TextYAlignment = Enum.TextYAlignment.Top
	list.Text = "Эффекты бафа: (пока пусто)"
	list.LayoutOrder = nextOrder()
	list.Parent = content
	local function redraw()
		local t = {}
		for _, e in ipairs(pending) do table.insert(t, string.format("%s %s %s", e.Stat, e.Mode, tostring(e.Value))) end
		list.Text = "Эффекты бафа: " .. (#t > 0 and table.concat(t, "; ") or "(пока пусто)")
	end
	local r3 = row()
	button(r3, "+ Добавить эффект", 150, function()
		local v = tonumber(val.Text)
		if not v then say(false, "Значение должно быть числом") return end
		table.insert(pending, { Stat = stat.Get(), Mode = mode.Get(), Value = v })
		redraw()
	end)
	button(r3, "Очистить эффекты", 140, function() pending = {} redraw() end)
	local r4 = row()
	button(r4, "СОЗДАТЬ БАФФ", 150, function()
		if #pending == 0 then
			local v = tonumber(val.Text)
			if v then table.insert(pending, { Stat = stat.Get(), Mode = mode.Get(), Value = v }) redraw() end
		end
		call("AddBuff", { Target = target.Text, Name = bname.Text, Duration = tonumber(dur.Text) or 60, Effects = pending })
		pending = {}
		redraw()
	end, Color3.fromRGB(60, 150, 90))
	button(r4, "Убрать все баффы", 150, function() call("ClearBuffs", { Target = target.Text }) end, Color3.fromRGB(170, 70, 70))
end

tabs["Молот"] = function()
	label("Honey Hammer (только админ)")
	local h = (state.Me and state.Me.Hammer) or {}
	local r0 = row()
	local target = targetField(r0)
	button(r0, "Выдать молот", 120, function() call("GiveHammer", { Target = target.Text }) end, Color3.fromRGB(60, 150, 90))
	button(r0, "Забрать", 80, function() call("RemoveHammer", { Target = target.Text }) end, Color3.fromRGB(170, 70, 70))
	hint("По умолчанию молот копает 0×0 и ничего не выкапывает. Настройки ниже действуют на ваш профиль.")

	label("Копание")
	local r1 = row()
	local layers = field(r1, "Слои цветка (0-5)", h.Layers or 0, 210)
	local shape = cycle(r1, "Форма", { "Square", "Sphere", "Field" }, h.Shape or "Square", 170)
	local r2 = row()
	local w = field(r2, "Ширина W", h.W or 0, 150)
	local d = field(r2, "Глубина D", h.D or 0, 150)
	local fc = field(r2, "Цветков (0=все)", h.FieldCount or 0, 190)
	hint("Square — прямоугольник WxD (линия: 1x6). Sphere — круг диаметром W. Field — всё поле под игроком (или N ближайших цветков).")

	label("Выдача пыльцы")
	local r3 = row()
	local pm = cycle(r3, "Режим", { "Natural", "Fixed", "Multiply", "Divide", "Add" }, h.PollenMode or "Natural", 190)
	local pv = field(r3, "Значение", h.PollenValue or 1, 170)
	hint("Natural — сколько выкопано (с баффами). Fixed — ровно N за удар. Multiply xN, Divide /N, Add ±N (можно отрицательное).")

	label("Конвертация")
	local r4 = row()
	local cm = cycle(r4, "Режим", { "Normal", "Instant", "Percent" }, h.ConvertMode or "Normal", 190)
	local cpct = field(r4, "% сразу в мёд", h.ConvertPct or 100, 190)
	hint("Normal — в рюкзак. Instant — всё сразу в мёд. Percent — N% сразу в мёд, остальное в рюкзак.")

	local r5 = row()
	button(r5, "ПРИМЕНИТЬ НАСТРОЙКИ МОЛОТА", 250, function()
		call("SetHammer", { Config = {
			Layers = tonumber(layers.Text), Shape = shape.Get(), W = tonumber(w.Text), D = tonumber(d.Text),
			FieldCount = tonumber(fc.Text), PollenMode = pm.Get(), PollenValue = tonumber(pv.Text),
			ConvertMode = cm.Get(), ConvertPct = tonumber(cpct.Text),
		} })
	end, Color3.fromRGB(60, 150, 90))
end

tabs["Токены"] = function()
	label("Спавн токенов на поле (каждый токен — на отдельном цветке)")
	local fields = {}
	local counts = {}
	for _, f in ipairs(state.Fields or {}) do table.insert(fields, f.Name) counts[f.Name] = f.Flowers end
	if #fields == 0 then fields = { "(нет полей)" } end
	local r0 = row()
	local target = targetField(r0)
	local fieldSel = cycle(r0, "Поле", fields, fields[1], 260)
	local r1 = row()
	local kind = cycle(r1, "Тип", { "Ability", "Item" }, "Ability", 150)
	local abil, items = state.Abilities or {}, state.Items or {}
	local nameBox = field(r1, "Токен", abil[1] or "BlueBoost", 260)
	local r2 = row()
	local countBox = field(r2, "Кол-во (0 = все цветки)", "0", 260)
	local info = hint("")
	local function updInfo()
		info.Text = "Выбрано поле: " .. tostring(fieldSel.Get()) .. " — цветков: " .. tostring(counts[fieldSel.Get()] or "?") .. ". Способности исчезают через 20 с, предметы через 45 с."
	end
	updInfo()
	local r3 = row()
	button(r3, "Следующее поле", 130, function() fieldSel.Set(fields[(table.find(fields, fieldSel.Get()) or 0) % #fields + 1]) updInfo() end)
	button(r3, "Спавн!", 100, function()
		call("SpawnTokens", { Target = target.Text, Field = fieldSel.Get(), Kind = kind.Get(), Name = nameBox.Text, Count = tonumber(countBox.Text) or 0 })
	end, Color3.fromRGB(60, 150, 90))
	button(r3, "Убрать все токены", 150, function() call("ClearTokens", {}) end, Color3.fromRGB(170, 70, 70))
	local r4 = row()
	button(r4, "След. способность", 150, function()
		kind.Set("Ability")
		local i = table.find(abil, nameBox.Text) or 0
		nameBox.Text = abil[i % math.max(#abil, 1) + 1] or nameBox.Text
	end)
	button(r4, "След. предмет", 130, function()
		kind.Set("Item")
		local i = table.find(items, nameBox.Text) or 0
		nameBox.Text = items[i % math.max(#items, 1) + 1] or nameBox.Text
	end)
	hint("Имена токенов — как в папках Tokens/Abilities и Tokens/Collectables (например BuzzBomb, RedBoost, Honey, Strawberry).")
end

tabs["Выдача"] = function()
	label("Выдать предмет в инвентарь (серверный, сохраняется)")
	local r0 = row()
	local target = targetField(r0)
	local item = field(r0, "Предмет", (state.Items or {})[1] or "Honey", 240)
	local r1 = row()
	local cnt = field(r1, "Количество (можно -)", "1", 240)
	local r2 = row()
	button(r2, "Выдать", 100, function() call("GiveCollectable", { Target = target.Text, Name = item.Text, Count = tonumber(cnt.Text) or 1 }) end, Color3.fromRGB(60, 150, 90))
	local names = {}
	for _, p in ipairs(state.Players or {}) do table.insert(names, p) end
	hint("Игроки на сервере: " .. table.concat(names, ", "))
end

local tabOrder = { "Полёт", "Множители", "Баффы", "Молот", "Токены", "Выдача" }
local tabButtons = {}

local function openTab(name)
	activeTab = name
	setFlyLabel = nil
	clear()
	tabs[name]()
	for n, b in pairs(tabButtons) do
		b.BackgroundColor3 = (n == name) and C_ACC or C_BTN
		b.TextColor3 = (n == name) and Color3.fromRGB(20, 20, 24) or Color3.new(1, 1, 1)
	end
end

for _, n in ipairs(tabOrder) do
	local b = Instance.new("TextButton")
	b.Size = UDim2.fromOffset(84, 28)
	b.BackgroundColor3 = C_BTN
	b.Font = Enum.Font.GothamMedium
	b.TextSize = 13
	b.TextColor3 = Color3.new(1, 1, 1)
	b.Text = n
	b.Parent = tabsBar
	corner(b, 6)
	b.MouseButton1Click:Connect(function() openTab(n) end)
	tabButtons[n] = b
end

local function toggle()
	main.Visible = not main.Visible
	if main.Visible then
		refreshState()
		openTab(activeTab or "Полёт")
	end
end

openBtn.MouseButton1Click:Connect(toggle)
closeBtn.MouseButton1Click:Connect(function() main.Visible = false end)

UserInputService.InputBegan:Connect(function(input, processed)
	if input.KeyCode == Enum.KeyCode.F2 then
		toggle()
	elseif input.KeyCode == Enum.KeyCode.F and not processed and not UserInputService:GetFocusedTextBox() then
		toggleFly()
	end
end)
