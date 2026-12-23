-- ServerScriptService/BSSCore (ModuleScript)
-- Новый серверный слой поверх BootstrapServer:
--   * сохранение прогресса игроков (DataStore) + автосохранение + сохранение при выходе
--   * система занятия улья (ClaimHiveCircle) - один улей на игрока, чужой улей занять нельзя
--   * использование предметов из инвентаря (баффы по данным Bee Swarm Simulator Wiki)
--   * размер персонажа x1.5, анимационные сигналы копания
--   * API для админ-панели (BSSAdmin)

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")
local DataStoreService = game:GetService("DataStoreService")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local Core = {}
local ctx, Bridge
local Ext = nil

Core.CHARACTER_SCALE = 1.5
Core.BASE_WALKSPEED = 25

-- ======================================================================
-- Утилиты
-- ======================================================================
local function deepcopy(v)
	if type(v) ~= "table" then return v end
	local out = {}
	for k, x in pairs(v) do out[k] = deepcopy(x) end
	return out
end
Core.deepcopy = deepcopy

local function notify(player, text, color)
	if ctx and ctx.notifyPlayer then
		ctx.notifyPlayer(player, text, color or Color3.fromRGB(255, 220, 120))
	end
end

local function norm(s)
	return string.lower((tostring(s):gsub("[^%w]", "")))
end

-- ======================================================================
-- DataStore
-- ======================================================================
local profileStore, indexStore
pcall(function()
	profileStore = DataStoreService:GetDataStore("BSSFixProfiles_v1")
	indexStore = DataStoreService:GetOrderedDataStore("BSSFixIndex_v1")
end)
local memStore = {}

local FIELDS = {
	"EquippedBackpack", "EquippedCollector", "EquippedMask", "EquippedBoots",
	"EquippedLeftGuard", "EquippedRightGuard", "EquippedBelt", "EquippedParachute",
	"OwnedBackpacks", "OwnedCollectors", "OwnedMasks", "OwnedBoots",
	"OwnedLeftGuards", "OwnedRightGuards", "OwnedBelts", "OwnedParachutes",
	"Inventory", "HiveCells", "BasicEggsBought", "Hammer", "Collectables",
}
Core.FIELDS = FIELDS

function Core.defaultData()
	return {
		EquippedBackpack = "Pouch",
		EquippedCollector = "Scooper",
		OwnedBackpacks = { Pouch = true },
		OwnedCollectors = { Scooper = true },
		OwnedMasks = {}, OwnedBoots = {}, OwnedLeftGuards = {}, OwnedRightGuards = {},
		OwnedBelts = {}, OwnedParachutes = {},
		Inventory = { BasicEgg = 1, RoyalJelly = 2, Treat = 10 },
		HiveCells = {},
		BasicEggsBought = 0,
		Collectables = {},
		Honey = 0,
	}
end

function Core.snapshot(player, prof)
	local data = {}
	for _, f in ipairs(FIELDS) do
		if prof[f] ~= nil then data[f] = deepcopy(prof[f]) end
	end
	local okH, honey = pcall(ctx.getCoreStat, player, "Honey")
	data.Honey = okH and tonumber(honey) or 0
	return data
end

function Core.loadRecord(userId)
	if not profileStore then return memStore[userId], true end
	for _ = 1, 3 do
		local ok, res = pcall(function() return profileStore:GetAsync("P" .. userId) end)
		if ok then return res, true end
		task.wait(1)
	end
	return nil, false
end

function Core.writeRecord(userId, name, data)
	local record = { v = 1, Name = name, Saved = os.time(), Data = data }
	if not profileStore then
		memStore[userId] = record
		return true
	end
	for _ = 1, 3 do
		local ok, err = pcall(function() profileStore:SetAsync("P" .. userId, record) end)
		if ok then
			pcall(function() indexStore:SetAsync(tostring(userId), os.time()) end)
			return true
		end
		warn("[BSSCore] save error:", err)
		task.wait(1.5)
	end
	return false
end

function Core.listKnownUsers(limit)
	local out = {}
	if not indexStore then
		for uid, rec in pairs(memStore) do table.insert(out, { UserId = uid, Name = rec.Name or tostring(uid), Saved = rec.Saved or 0 }) end
		return out
	end
	local ok, pages = pcall(function() return indexStore:GetSortedAsync(false, limit or 50) end)
	if not ok then return out end
	local okp, page = pcall(function() return pages:GetCurrentPage() end)
	if not okp then return out end
	for _, e in ipairs(page) do
		local uid = tonumber(e.key)
		local nm = tostring(uid)
		pcall(function() nm = Players:GetNameFromUserIdAsync(uid) end)
		table.insert(out, { UserId = uid, Name = nm, Saved = e.value })
	end
	return out
end

-- ======================================================================
-- Collectables (папка player.Collectables, которую показывает инвентарь)
-- ======================================================================
local function rebuildCollectableValues(player, prof)
	local f = player:FindFirstChild("Collectables")
	if not f then
		f = Instance.new("Folder")
		f.Name = "Collectables"
		f.Parent = player
	end
	f:ClearAllChildren()
	for name, cnt in pairs(prof.Collectables or {}) do
		if type(name) == "string" and type(cnt) == "number" and cnt > 0 then
			local v = Instance.new("IntValue")
			v.Name = name
			v.Value = math.floor(cnt)
			v.Parent = f
		end
	end
end

-- ======================================================================
-- Применение данных к живому профилю
-- ======================================================================
local function hivesFolder() return Workspace:FindFirstChild("Honeycombs") end

local function reapplyHive(player, prof)
	if not prof.HiveName then return end
	local hive = hivesFolder() and hivesFolder():FindFirstChild(prof.HiveName)
	local cells = hive and hive:FindFirstChild("Cells")
	if not cells then return end
	pcall(ctx.destroyPlayerBees, player)
	for _, cell in ipairs(cells:GetChildren()) do
		if cell:IsA("Model") then
			pcall(ctx.styleHiveCellVisual, cell, prof.HiveCells[cell.Name])
		end
	end
	for key, bee in pairs(prof.HiveCells) do
		if cells:FindFirstChild(key) then
			pcall(ctx.spawnSingleBee, player, key, bee)
		end
	end
end

function Core.applyData(player, prof, data)
	local def = Core.defaultData()
	for _, f in ipairs(FIELDS) do
		if data[f] ~= nil then
			prof[f] = deepcopy(data[f])
		elseif f:sub(1, 8) == "Equipped" then
			prof[f] = nil
		elseif def[f] ~= nil then
			prof[f] = deepcopy(def[f])
		end
	end
	prof.OwnedBackpacks = prof.OwnedBackpacks or {}
	prof.OwnedCollectors = prof.OwnedCollectors or {}
	prof.Inventory = prof.Inventory or {}
	prof.HiveCells = prof.HiveCells or {}
	prof.Collectables = prof.Collectables or {}
	pcall(ctx.setCoreStat, player, "Honey", tonumber(data.Honey) or 0)
	rebuildCollectableValues(player, prof)
	reapplyHive(player, prof)
	pcall(ctx.setCoreStat, player, "BeeCount", ctx.countBees(prof))
	if player.Character then
		task.spawn(ctx.equipGearOnCharacter, player, player.Character, false)
	end
	pcall(ctx.refreshPlayerMovementAndStats, player)
	pcall(ctx.syncPlayerState, player)
end

-- ======================================================================
-- Жизненный цикл профиля
-- ======================================================================
function Core.onProfile(player, prof)
	prof.BSSReady = false
	prof.BSSCanSave = false
	task.spawn(function()
		local rec, ok = Core.loadRecord(player.UserId)
		if not player.Parent then return end
		if ok then
			prof.BSSCanSave = true
			if rec and type(rec.Data) == "table" then
				Core.applyData(player, prof, rec.Data)
			else
				rebuildCollectableValues(player, prof)
			end
		else
			notify(player, "Не удалось загрузить сохранение. Прогресс этой сессии НЕ будет сохранён.", Color3.fromRGB(255, 110, 100))
		end
		prof.BSSReady = true
		player:SetAttribute("BSSReady", true)
	end)
end

local function saveProfile(player, prof)
	if not (prof and prof.BSSCanSave) then return end
	local data
	if prof.BSSReal then
		data = prof.BSSReal -- админ примеряет чужой прогресс: сохраняем СВОЙ настоящий
	else
		data = Core.snapshot(player, prof)
	end
	Core.writeRecord(player.UserId, player.Name, data)
end
Core.saveProfile = saveProfile

function Core.onLeave(player, prof)
	saveProfile(player, prof)
end

-- ======================================================================
-- Улей: занять через ClaimHiveCircle
-- ======================================================================
local function circleOf(hive)
	local plat = hive:FindFirstChild("Platform")
	return plat and (plat:FindFirstChild("ClaimHiveCircle") or plat:FindFirstChild("Circle"))
end

local function setSign(hive, text)
	local circle = circleOf(hive)
	if not circle then return end
	local old = circle:FindFirstChild("BSSOwnerSign")
	if old then old:Destroy() end
	if not text then return end
	local bb = Instance.new("BillboardGui")
	bb.Name = "BSSOwnerSign"
	bb.Adornee = circle
	bb.Size = UDim2.fromOffset(220, 40)
	local top, sum, count = -math.huge, Vector3.zero, 0
	for _, slot in ipairs(hive.Cells:GetChildren()) do
		local rim = slot:FindFirstChild("Cell")
		if rim and rim:IsA("BasePart") then
			top = math.max(top, rim.Position.Y + rim.Size.Y / 2)
			sum += rim.Position
			count += 1
		end
	end
	if count > 0 then
		local center = sum / count
		bb.StudsOffsetWorldSpace = Vector3.new(center.X, top + 2, center.Z) - circle.Position
	end
	bb.AlwaysOnTop = false
	bb.MaxDistance = 120
	local l = Instance.new("TextLabel")
	l.Size = UDim2.fromScale(1, 1)
	l.BackgroundTransparency = 1
	l.Font = Enum.Font.FredokaOne
	l.TextScaled = true
	l.TextColor3 = Color3.new(1, 1, 1)
	l.TextStrokeTransparency = 0.2
	l.Text = text
	l.Parent = bb
	bb.Parent = circle
end

function Core.claimHive(player, hiveName, trusted)
	local prof = ctx.profiles[player]
	if not prof then return end
	local t0 = os.clock()
	while not prof.BSSReady and os.clock() - t0 < 10 and player.Parent do task.wait(0.1) end
	if prof.HiveName then
		notify(player, "У тебя уже есть улей!", Color3.fromRGB(255, 165, 80))
		return
	end
	if type(hiveName) ~= "string" then return end
	local hive = hivesFolder() and hivesFolder():FindFirstChild(hiveName)
	if not hive then return end
	if ctx.hiveOwners[hiveName] ~= nil then
		notify(player, "Этот улей уже занят!", Color3.fromRGB(255, 100, 90))
		return
	end
	local circle = circleOf(hive)
	local hrp = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
	if not (circle and hrp) then return end
	local skipCheck = trusted == true and Ext ~= nil and Ext.isAdmin(player)
	local d = hrp.Position - circle.Position
	local radius = math.max(circle.Size.X, circle.Size.Y, circle.Size.Z) / 2 + 4
	if not skipCheck and (Vector3.new(d.X, 0, d.Z).Magnitude > radius or math.abs(d.Y) > 18) then
		return
	end

	ctx.hiveOwners[hiveName] = player
	prof.HiveName = hiveName
	local ov = hive:FindFirstChild("Owner")
	if ov and ov:IsA("ObjectValue") then ov.Value = player end
	hive:SetAttribute("OwnerUserId", player.UserId)
	player:SetAttribute("HiveName", hiveName)
	setSign(hive, player.DisplayName)

	local cells = hive:FindFirstChild("Cells")
	if cells then
		for key, bee in pairs(prof.HiveCells) do
			local cell = cells:FindFirstChild(key)
			if cell then
				pcall(ctx.styleHiveCellVisual, cell, bee)
				pcall(ctx.spawnSingleBee, player, key, bee)
			end
		end
	end
	pcall(ctx.setCoreStat, player, "BeeCount", ctx.countBees(prof))
	notify(player, "Ты занял улей! Перетащи яйцо из инвентаря на соту.", Color3.fromRGB(100, 245, 130))
	pcall(ctx.syncPlayerState, player)
end

function Core.resetHive(hiveName)
	local hive = hivesFolder() and hivesFolder():FindFirstChild(hiveName)
	local owner = ctx.hiveOwners[hiveName]
	if owner and owner.Parent then owner:SetAttribute("HiveName", nil) end
	ctx.hiveOwners[hiveName] = nil
	if not hive then return end
	local ov = hive:FindFirstChild("Owner")
	if ov and ov:IsA("ObjectValue") then ov.Value = nil end
	hive:SetAttribute("OwnerUserId", nil)
	setSign(hive, nil)
	local cells = hive:FindFirstChild("Cells")
	if cells then
		for _, cell in ipairs(cells:GetChildren()) do
			if cell:IsA("Model") then pcall(ctx.styleHiveCellVisual, cell, nil) end
		end
	end
end

-- Хук стиля сот: на пустой соте возвращаем ИСХОДНЫЙ вид модели (а не перекрашиваем)
function Core.styleHook(cellModel, beeData)
	local rim = cellModel:FindFirstChild("Cell")
	if rim and rim:IsA("BasePart") then rim.Transparency = beeData and 0 or 1 end
	if not cellModel:GetAttribute("BSSOrig") then
		for _, ch in ipairs(cellModel:GetChildren()) do
			if ch:IsA("BasePart") and string.sub(ch.Name, 1, 3) ~= "Bee" then
				ch:SetAttribute("OrigColor", ch.Color)
				ch:SetAttribute("OrigMat", ch.Material.Name)
			end
		end
		cellModel:SetAttribute("BSSOrig", true)
	end
	if beeData == nil then
		for _, n in ipairs({ "BeeFaceOverlay", "BeeLevelOverlay" }) do
			local o = cellModel:FindFirstChild(n)
			if o then o:Destroy() end
		end
		for _, ch in ipairs(cellModel:GetChildren()) do
			if ch:IsA("BasePart") then
				local c = ch:GetAttribute("OrigColor")
				if c then ch.Color = c end
				local m = ch:GetAttribute("OrigMat")
				if m then pcall(function() ch.Material = Enum.Material[m] end) end
			end
		end
		local ct = cellModel:FindFirstChild("CellType")
		if ct and ct:IsA("StringValue") then ct.Value = "Empty" end
		return true
	end
	return false
end

-- ======================================================================
-- Использование предметов (по Bee Swarm Simulator Wiki)
-- ======================================================================
local USE = {
	redextract = { Name = "Red Extract", Dur = 600, Fx = { { Stat = "RedPollen", Mode = "mult", Value = 1.25 } } },
	blueextract = { Name = "Blue Extract", Dur = 600, Fx = { { Stat = "BluePollen", Mode = "mult", Value = 1.25 } } },
	glue = { Name = "Glue", Dur = 600, Fx = { { Stat = "Pollen", Mode = "mult", Value = 1.25 } } },
	enzymes = { Name = "Enzymes", Dur = 600, Fx = { { Stat = "ConvertRate", Mode = "mult", Value = 1.25 }, { Stat = "InstantConvert", Mode = "add", Value = 10 } } },
	tropicaldrink = { Name = "Tropical Drink", Dur = 600, Fx = { { Stat = "WhitePollen", Mode = "mult", Value = 1.25 }, { Stat = "InstantConvert", Mode = "add", Value = 10 } } },
	purplepotion = { Name = "Purple Potion", Dur = 900, Replaces = { "Red Extract", "Blue Extract", "Glue" }, Fx = {
		{ Stat = "Capacity", Mode = "mult", Value = 1.25 }, { Stat = "ConvertRate", Mode = "mult", Value = 1.25 },
		{ Stat = "RedPollen", Mode = "mult", Value = 1.5 }, { Stat = "BluePollen", Mode = "mult", Value = 1.5 },
		{ Stat = "Pollen", Mode = "mult", Value = 1.3 } } },
	supersmoothie = { Name = "Super Smoothie", Dur = 1200, Replaces = { "Red Extract", "Blue Extract", "Glue", "Enzymes", "Tropical Drink", "Purple Potion" }, Fx = {
		{ Stat = "Capacity", Mode = "mult", Value = 1.5 }, { Stat = "RedPollen", Mode = "mult", Value = 1.6 },
		{ Stat = "BluePollen", Mode = "mult", Value = 1.6 }, { Stat = "WhitePollen", Mode = "mult", Value = 1.6 },
		{ Stat = "Pollen", Mode = "mult", Value = 1.4 }, { Stat = "ConvertRate", Mode = "mult", Value = 1.5 },
		{ Stat = "InstantConvert", Mode = "add", Value = 10 } } },
	-- Полевые бусты в этой сборке применяются ко всей пыльце (приближение)
	glitter = { Name = "Glitter", Dur = 900, Fx = { { Stat = "Pollen", Mode = "mult", Value = 2 } } },
	fielddice = { Name = "Field Dice", Dur = 900, Replaces = { "Smooth Dice", "Loaded Dice" }, Fx = { { Stat = "Pollen", Mode = "mult", Value = 2 } } },
	smoothdice = { Name = "Smooth Dice", Dur = 900, Replaces = { "Field Dice", "Loaded Dice" }, Fx = { { Stat = "Pollen", Mode = "mult", Value = 3 } } },
	loadeddice = { Name = "Loaded Dice", Dur = 900, Replaces = { "Field Dice", "Smooth Dice" }, Fx = { { Stat = "Pollen", Mode = "mult", Value = 4 } } },
	oil = { Name = "Oil", Dur = 600, Speed = 1.2 },
}
Core.USABLE = USE

local function findCollectableKey(prof, wanted)
	local n = norm(wanted)
	for key, cnt in pairs(prof.Collectables or {}) do
		if norm(key) == n and cnt > 0 then return key end
	end
	return nil
end

function Core.useCollectable(player, name)
	local prof = ctx.profiles[player]
	if not prof or type(name) ~= "string" then return end
	local key = findCollectableKey(prof, name)
	if not key then return end
	local def = USE[norm(key)]
	if not def then
		notify(player, key .. ": этот предмет нельзя использовать вот так.", Color3.fromRGB(255, 190, 110))
		return
	end
	if def.Speed then
		prof.BSSOilUntil = os.clock() + def.Dur
		task.delay(def.Dur + 0.2, function()
			if ctx.profiles[player] then pcall(ctx.refreshPlayerMovementAndStats, player) end
		end)
		pcall(ctx.refreshPlayerMovementAndStats, player)
	else
		if not Ext then return end
		prof.DebugBuffs = prof.DebugBuffs or {}
		local drop = { [def.Name] = true }
		for _, r in ipairs(def.Replaces or {}) do drop[r] = true end
		for id, b in pairs(prof.DebugBuffs) do
			if drop[b.Name] then prof.DebugBuffs[id] = nil end
		end
		if not Ext.addDebugBuff(player, def.Name, def.Dur, def.Fx, nil) then return end
	end
	Ext.addCollectable(player, key, -1)
	notify(player, string.format("Использовано: %s (%d мин)", def.Name, math.floor(def.Dur / 60)), Color3.fromRGB(120, 235, 150))
	pcall(ctx.syncPlayerState, player)
end

function Core.speedMult(player)
	local prof = ctx.profiles[player]
	if prof and prof.BSSOilUntil and os.clock() < prof.BSSOilUntil then return 1.2 end
	return 1
end

-- ======================================================================
-- Персонаж: размер x1.5, сигналы копания
-- ======================================================================
function Core.ensureScaled(character)
	if not character or character:GetAttribute("BSSScaled") then return end
	character:SetAttribute("BSSScaled", true)
	local ok, err = pcall(function() character:ScaleTo(Core.CHARACTER_SCALE) end)
	if not ok then warn("[BSSCore] ScaleTo failed:", err) end
end

function Core.afterEquip(player, character)
	if character then character:SetAttribute("BSSGearVersion", (character:GetAttribute("BSSGearVersion") or 0) + 1) end
end

function Core.onSwing(player)
	local char = player.Character
	if char then char:SetAttribute("BSSSwing", (char:GetAttribute("BSSSwing") or 0) + 1) end
end

-- ======================================================================
-- Инициализация
-- ======================================================================
function Core.init(context, bridge)
	ctx, Bridge = context, bridge
	Core.ctx = ctx
	pcall(function() Ext = require(ServerScriptService:WaitForChild("BeeSwormExt", 10)) end)

	local folder = ReplicatedStorage:FindFirstChild("BSSRemotes")
	if not folder then
		folder = Instance.new("Folder")
		folder.Name = "BSSRemotes"
		folder.Parent = ReplicatedStorage
	end
	local function ensure(class, name)
		local r = folder:FindFirstChild(name)
		if not r then r = Instance.new(class) r.Name = name r.Parent = folder end
		return r
	end
	local claimRemote = ensure("RemoteEvent", "ClaimHive")
	local useRemote = ensure("RemoteEvent", "UseItem")
	claimRemote.OnServerEvent:Connect(function(player, hiveName) Core.claimHive(player, hiveName) end)
	useRemote.OnServerEvent:Connect(function(player, name) Core.useCollectable(player, name) end)

	-- Модуль подгонки предметов и админка
	local okG, errG = pcall(function()
		Core.Gear = require(ServerScriptService:WaitForChild("BSSGear"))
		Core.Gear.init(ctx, Core)
	end)
	if not okG then warn("[BSSCore] BSSGear:", errG) end
	local okA, errA = pcall(function()
		Core.Admin = require(ServerScriptService:WaitForChild("BSSAdmin"))
		Core.Admin.init(ctx, Core, folder)
	end)
	if not okA then warn("[BSSCore] BSSAdmin:", errA) end

	-- Автосохранение
	task.spawn(function()
		while true do
			task.wait(60)
			for player, prof in pairs(ctx.profiles) do
				if prof.BSSReady then task.spawn(saveProfile, player, prof) end
			end
		end
	end)
	game:BindToClose(function()
		local pending = 0
		for player, prof in pairs(ctx.profiles) do
			pending = pending + 1
			task.spawn(function()
				saveProfile(player, prof)
				pending = pending - 1
			end)
		end
		local t0 = os.clock()
		while pending > 0 and os.clock() - t0 < 25 do task.wait(0.2) end
	end)
	print("[BSSCore] ready")
end

return Core
