-- ServerScriptService/BeeSwormExt (ModuleScript)
-- Расширение серверной логики BeeSworm:
--   * подгонка пользовательских предметов (…1 / …TEST1) под экипировку игрока
--   * замена моделей обычных пчёл на модели из BeesFull/Normal (одарённые – отложены)
--   * токены (способности + подбираемые предметы): модели, подбор, исчезновение, анимация
--   * сохранение подобранных предметов (DataStore) + папка player.Collectables
--   * баффы (естественные + отладочные), множители админа, отправка клиенту
--   * параметры параплана/парашюта
-- Подключается из BootstrapServer через Hooks (см. tools/patch_rbxlx.py)

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local DataStoreService = game:GetService("DataStoreService")
local ServerScriptService = game:GetService("ServerScriptService")

local Ext = {}
local ctx, Hooks

-- ID администраторов (помимо владельца места и Studio)
local ADMIN_IDS = { [456002458] = true }

local ITEM_TOKEN_LIFETIME = 45 -- секунд (предметы)
local ABILITY_TOKEN_LIFETIME = 20 -- секунд (способности)
local TOKEN_SIZE = 3.4 -- итоговый размер токена (студы)

-- ======================================================================
-- Утилиты
-- ======================================================================
function Ext.isAdmin(player)
	return RunService:IsStudio() or (game.CreatorType == Enum.CreatorType.User and player.UserId == game.CreatorId) or ADMIN_IDS[player.UserId] == true
end

local function warnf(...)
	warn("[BeeSwormExt]", ...)
end

local function round2(n)
	return math.floor(n * 100 + 0.5) / 100
end

local function getAssets()
	return ReplicatedStorage:FindFirstChild("Assets")
end

-- ======================================================================
-- 1. Подгонка пользовательской экипировки
-- ======================================================================
local GEAR_MAP = {
	{ Src = "StarterBackpack1", Cat = "Backpack", Target = "Pouch" },
	{ Src = "CoconutBag1", Cat = "Backpack", Target = "Coconut Canister" },
	{ Src = "Porcelain Port-O-Hive1", Cat = "Backpack", Target = "Porcelain Port-O-Hive" },
	{ Src = "DemonMask1", Cat = "Mask", Target = "Demon Mask" },
	{ Src = "FireMask1", Cat = "Mask", Target = "Fire Mask" },
	{ Src = "BubbleMask1", Cat = "Mask", Target = "Bubble Mask" },
	{ Src = "Diamond Mask1", Cat = "Mask", Target = "Diamond Mask" },
	{ Src = "Gummy Mask1", Cat = "Mask", Target = "Gummy Mask" },
	{ Src = "Honey Mask1", Cat = "Mask", Target = "Honey Mask" },
	{ Src = "Coconut Belt1", Cat = "Belt", Target = "Coconut Belt" },
	{ Src = "Gummy Boots LR TEST1", Cat = "Boots", Target = "Gummy Boots" },
	{ Src = "Honey HammerTEST1", Cat = "Collector", Target = "Honey Hammer" },
	{ Src = "Porcelain Dipper TEST1", Cat = "Collector", Target = "Porcelain Dipper" },
	{ Src = "Bubble Wand TEST1", Cat = "Collector", Target = "Bubble Wand" },
}

local RIG_ATTACHMENTS = {
	RightGripAttachment = true, BodyBackAttachment = true, HairAttachment = true, HatAttachment = true,
	FaceFrontAttachment = true, WaistCenterAttachment = true, WaistRigAttachment = true,
	LeftShoulderAttachment = true, RightShoulderAttachment = true,
	LeftAnkleRigAttachment = true, RightAnkleRigAttachment = true,
}

local function stripJunk(inst)
	for _, d in ipairs(inst:GetDescendants()) do
		if d:IsA("Script") or d:IsA("LocalScript") or d:IsA("Humanoid") then
			if not (d:IsA("Script") and d.Name == "UpdateMeter") then
				d:Destroy()
			end
		end
	end
end

local function partsOf(inst)
	local list = {}
	if inst:IsA("BasePart") then
		table.insert(list, inst)
	end
	for _, d in ipairs(inst:GetDescendants()) do
		if d:IsA("BasePart") then
			table.insert(list, d)
		end
	end
	return list
end

-- AABB набора частей в системе координат `frame` (CFrame) -> центр (Vector3), размер (Vector3)
local function aabbIn(parts, frame)
	local inv = frame:Inverse()
	local mn = Vector3.new(math.huge, math.huge, math.huge)
	local mx = Vector3.new(-math.huge, -math.huge, -math.huge)
	for _, p in ipairs(parts) do
		local cf = inv * p.CFrame
		local h = p.Size * 0.5
		for sx = -1, 1, 2 do
			for sy = -1, 1, 2 do
				for sz = -1, 1, 2 do
					local v = cf:PointToWorldSpace(Vector3.new(h.X * sx, h.Y * sy, h.Z * sz))
					mn = Vector3.new(math.min(mn.X, v.X), math.min(mn.Y, v.Y), math.min(mn.Z, v.Z))
					mx = Vector3.new(math.max(mx.X, v.X), math.max(mx.Y, v.Y), math.max(mx.Z, v.Z))
				end
			end
		end
	end
	return (mn + mx) * 0.5, (mx - mn)
end

local function findRigHandle(acc)
	local h = acc:FindFirstChild("Handle", true)
	if h and h:IsA("BasePart") then
		for _, a in ipairs(h:GetChildren()) do
			if a:IsA("Attachment") and RIG_ATTACHMENTS[a.Name] then
				return h
			end
		end
	end
	return nil
end

-- Строит Accessory, в котором Handle стоит так же относительно геометрии, как у старого шаблона.
local function buildAccessoryFrom(userItem, oldTemplate)
	local clone = userItem:Clone()
	clone.Parent = nil
	stripJunk(clone)

	-- Уже корректный Accessory (Handle + риг-аттачмент) – оставляем как есть
	if clone:IsA("Accessory") and findRigHandle(clone) then
		return clone
	end
	if not oldTemplate then
		return nil
	end

	local oldHandle = oldTemplate:FindFirstChild("Handle", true)
	if not (oldHandle and oldHandle:IsA("BasePart")) then
		return nil
	end

	-- Обёртка-модель для масштабирования
	local wrap = Instance.new("Model")
	for _, ch in ipairs(clone:GetChildren()) do
		ch.Parent = wrap
	end
	for _, d in ipairs(wrap:GetDescendants()) do
		if d:IsA("BasePart") and d.Name == "Handle" then
			d.Name = "OrigHandle"
		end
	end
	local userParts = partsOf(wrap)
	if #userParts == 0 then
		return nil
	end

	-- Геометрия старого шаблона в системе Handle
	local oldParts = {}
	for _, p in ipairs(partsOf(oldTemplate)) do
		table.insert(oldParts, p)
	end
	local oC, oS = aabbIn(oldParts, oldHandle.CFrame)

	local uC, uS = aabbIn(userParts, CFrame.new())
	local ratio = math.max(uS.X, uS.Y, uS.Z) / math.max(oS.X, oS.Y, oS.Z, 0.01)
	if ratio > 2.2 or ratio < 0.45 then
		pcall(function()
			wrap.PrimaryPart = userParts[1]
			wrap:ScaleTo(1 / ratio)
		end)
		userParts = partsOf(wrap)
		uC, uS = aabbIn(userParts, CFrame.new())
	end

	local handle = Instance.new("Part")
	handle.Name = "Handle"
	handle.Size = Vector3.new(1, 1, 1)
	handle.Transparency = 1
	handle.CanCollide = false
	handle.Massless = true
	handle.CFrame = CFrame.new(uC - oC)
	for _, a in ipairs(oldHandle:GetChildren()) do
		if a:IsA("Attachment") then
			a:Clone().Parent = handle
		end
	end

	local acc = Instance.new("Accessory")
	acc.Name = userItem.Name
	handle.Parent = acc
	for _, ch in ipairs(wrap:GetChildren()) do
		ch.Parent = acc
	end
	acc.AttachmentPoint = oldTemplate:IsA("Accessory") and oldTemplate.AttachmentPoint or CFrame.new()
	return acc
end

local function replaceTemplate(parent, target, newInst, keepMeter)
	local old = parent:FindFirstChild(target)
	if old then
		if keepMeter and not newInst:FindFirstChild("UpdateMeter", true) then
			local meter = old:FindFirstChild("UpdateMeter", true)
			if meter and newInst:FindFirstChild("Display", true) then
				meter:Clone().Parent = newInst
			end
		end
		old:Destroy()
	end
	newInst.Name = target
	newInst.Parent = parent
end

function Ext.applyGearOverrides()
	local assets = getAssets()
	local userGear = assets and assets:FindFirstChild("UserGear")
	if not userGear then
		warnf("Assets.UserGear не найден – подгонка предметов пропущена")
		return
	end
	local acc = ReplicatedStorage:FindFirstChild("Game")
		and ReplicatedStorage.Game:FindFirstChild("Equipment")
		and ReplicatedStorage.Game.Equipment:FindFirstChild("Accessories")
	local backpacks = assets:FindFirstChild("BackpackModels")
	local collectors = assets:FindFirstChild("CollectorModels")

	for _, m in ipairs(GEAR_MAP) do
		local ok, err = pcall(function()
			local src = userGear:FindFirstChild(m.Src)
			if not src then return end
			local places = {}
			if m.Cat == "Backpack" then
				if backpacks and backpacks:FindFirstChild(m.Target) then table.insert(places, backpacks) end
				if acc and acc:FindFirstChild(m.Target) then table.insert(places, acc) end
			elseif m.Cat == "Collector" then
				if collectors then table.insert(places, collectors) end
			else
				if acc then table.insert(places, acc) end
			end
			for _, parent in ipairs(places) do
				local old = parent:FindFirstChild(m.Target)
				local built
				if src:IsA("Folder") then
					-- Левый/правый ботинок
					built = Instance.new("Folder")
					for _, side in ipairs(src:GetChildren()) do
						local sideName = string.find(side.Name:lower(), "left") and "left" or "right"
						local oldSide
						if old then
							for _, o in ipairs(old:GetChildren()) do
								if string.find(o.Name:lower(), sideName) then oldSide = o end
							end
						end
						local b = buildAccessoryFrom(side, oldSide)
						if b then b.Parent = built end
					end
					if #built:GetChildren() == 0 then built:Destroy() built = nil end
				else
					built = buildAccessoryFrom(src, old)
				end
				if built then
					replaceTemplate(parent, m.Target, built, m.Cat == "Backpack")
				end
			end
		end)
		if not ok then
			warnf("Не удалось подогнать", m.Src, err)
		end
	end
end

-- ======================================================================
-- 2. Модели обычных пчёл
-- ======================================================================
local BEE_NAME_FIX = { Exausted = "Exhausted", Colbalt = "Cobalt" }

function Ext.applyBeeModels()
	local assets = getAssets()
	local full = assets and assets:FindFirstChild("BeesFull")
	local normal = full and full:FindFirstChild("Normal")
	local beeModels = assets and assets:FindFirstChild("BeeModels")
	if not (normal and beeModels) then
		return
	end
	for _, model in ipairs(normal:GetChildren()) do
		pcall(function()
			local key = model.Name:gsub("%s*Bee$", "")
			key = BEE_NAME_FIX[key] or key
			local body
			for _, ch in ipairs(model:GetChildren()) do
				if ch:IsA("BasePart") then body = ch break end
			end
			if not body then return end
			local clone = body:Clone()
			stripJunk(clone)
			local old = beeModels:FindFirstChild(key)
			if old then old:Destroy() end
			clone.Name = key
			clone.Parent = beeModels
		end)
	end
end

-- ======================================================================
-- 3. Токены (способности и предметы)
-- ======================================================================
local ABILITY_FOLDER_ALIASES = {
	["Bear Morph"] = "BlackBearMorph",
	["Inflate Balloons"] = "InflateBaloons",
	["Honey Gift"] = "Honey",
	["Honey Gift+"] = "Honey",
}

local function tokensFolder(kind)
	local assets = getAssets()
	local root = assets and assets:FindFirstChild("Tokens")
	if not root then return nil end
	return root:FindFirstChild(kind == "Item" and "Collectables" or "Abilities")
end

local function compact(name)
	return (name:gsub("%s+", ""))
end

local function findTokenSource(kind, name)
	local folder = tokensFolder(kind)
	if not folder then return nil end
	local src = folder:FindFirstChild(compact(name)) or folder:FindFirstChild(name)
	if not src and kind == "Item" then
		local extras = folder.Parent:FindFirstChild("Beequips_NOTNOW")
		src = extras and extras:FindFirstChild(name)
	end
	if not src then
		-- «Honey Mark+» без отдельной модели -> берём базовую «HoneyMark»
		local base = compact(name):gsub("%+$", "")
		src = folder:FindFirstChild(base)
	end
	if not src and kind == "Ability" then
		local alias = ABILITY_FOLDER_ALIASES[name]
		if alias then
			src = folder:FindFirstChild(alias)
			if not src then
				local coll = tokensFolder("Item")
				src = coll and coll:FindFirstChild(alias)
			end
		end
	end
	return src
end

local iconCache = {}
function Ext.iconFor(kind, name, fallback)
	local k = kind .. ":" .. name
	if iconCache[k] ~= nil then
		return iconCache[k] or fallback
	end
	local src = findTokenSource(kind, name)
	local tex = false
	if src then
		local d = src:FindFirstChildWhichIsA("Decal", true)
		if d and d.Texture ~= "" then tex = d.Texture end
	end
	iconCache[k] = tex
	return tex or fallback
end

function Ext.buildTokenPart(kind, name, def, spawnPos)
	local src = findTokenSource(kind, name)
	if not (src and src:IsA("BasePart")) then
		return nil
	end
	local part = src:Clone()
	for _, d in ipairs(part:GetDescendants()) do
		if d:IsA("Weld") or d:IsA("ManualWeld") or d:IsA("WeldConstraint") or d:IsA("Script") or d:IsA("LocalScript") then
			d:Destroy()
		end
	end
	part.Name = "Token_" .. name
	part.Anchored = true
	part.CanCollide = false
	part.CanTouch = false
	part.CanQuery = false
	part.Massless = true
	local maxDim = math.max(part.Size.X, part.Size.Y, part.Size.Z)
	if maxDim > 0.05 then
		part.Size = part.Size * (TOKEN_SIZE / maxDim)
	end
	part.CFrame = CFrame.new(spawnPos) * part.CFrame.Rotation
	part:SetAttribute("BSToken", true)
	part:SetAttribute("BSBase", spawnPos)
	part:SetAttribute("BSKind", kind)
	part:SetAttribute("BSName", name)
	return part
end

function Ext.popToken(part)
	part:SetAttribute("BSCollected", true) -- клиент резко уводит токен вверх
	task.delay(2.4, function()
		if part.Parent then part:Destroy() end
	end)
end

-- Определение для предмета-токена
local itemDefCache = {}
function Ext.itemDef(name)
	if itemDefCache[name] then return itemDefCache[name] end
	local src = findTokenSource("Item", name)
	local def = {
		Kind = "Item",
		Item = name,
		Color = src and src.Color or Color3.fromRGB(255, 220, 90),
		Icon = Ext.iconFor("Item", name, "rbxassetid://0"),
		Desc = "Предмет: " .. name,
	}
	itemDefCache[name] = def
	return def
end

function Ext.listTokenNames(kind)
	local folder = tokensFolder(kind)
	local out, seen = {}, {}
	local function add(name)
		local key = compact(name)
		if seen[key] then return end
		seen[key] = true
		table.insert(out, name)
	end
	if kind == "Ability" then
		for name in pairs(ctx.ABILITY_DEFS) do add(name) end
	end
	if folder then
		for _, obj in ipairs(folder:GetChildren()) do add(obj.Name) end
		local extras = kind == "Item" and folder.Parent:FindFirstChild("Beequips_NOTNOW")
		if extras then
			for _, obj in ipairs(extras:GetChildren()) do add(obj.Name) end
		end
	end
	table.sort(out)
	return out
end

-- ----------------------------------------------------------------------
-- Собранные предметы: профиль + папка player.Collectables + DataStore
-- ----------------------------------------------------------------------
local store
pcall(function()
	store = DataStoreService:GetDataStore("BeeSworm_Collectables_v1")
end)

local function collectablesFolder(player)
	local f = player:FindFirstChild("Collectables")
	if not f then
		f = Instance.new("Folder")
		f.Name = "Collectables"
		f.Parent = player
	end
	return f
end

local function setCollectableValue(player, name, value)
	local f = collectablesFolder(player)
	local v = f:FindFirstChild(name)
	if not v then
		v = Instance.new("IntValue")
		v.Name = name
		v.Parent = f
	end
	v.Value = value
end

function Ext.addCollectable(player, name, count)
	local prof = ctx.profiles[player]
	if not prof then return 0 end
	prof.Collectables = prof.Collectables or {}
	local n = math.max(0, (prof.Collectables[name] or 0) + (count or 1))
	prof.Collectables[name] = n
	setCollectableValue(player, name, n)
	prof.CollectablesDirty = true
	return n
end

function Ext.collectItem(owner, itemName, count)
	local prof = ctx.profiles[owner]
	if not prof then return end
	count = count or 1
	local n
	if ctx.Items[itemName] then
		n = math.max(0, (prof.Inventory[itemName] or 0) + count)
		prof.Inventory[itemName] = n
		ctx.syncPlayerState(owner)
	else
		n = Ext.addCollectable(owner, itemName, count)
	end
	ctx.notifyPlayer(owner, string.format("🎒 %s %+d (в инвентаре: %d)", itemName, count, n), Color3.fromRGB(255, 235, 140))
end

local function loadCollectables(player)
	if not store then
		local prof = ctx.profiles[player]
		if prof then prof.CollectablesLoaded = true end
		return
	end
	local ok, data = pcall(function()
		return store:GetAsync("u_" .. player.UserId)
	end)
	local prof = ctx.profiles[player]
	if not prof then return end
	if ok then
		if type(data) == "table" and type(data.Collectables) == "table" then
			for name, cnt in pairs(data.Collectables) do
				if type(name) == "string" and type(cnt) == "number" then
					prof.Collectables[name] = (prof.Collectables[name] or 0) + math.floor(cnt)
					setCollectableValue(player, name, prof.Collectables[name])
				end
			end
		end
		prof.CollectablesLoaded = true
	else
		warnf("Не удалось загрузить предметы игрока", player.Name, data)
	end
end

local function saveCollectables(player, prof)
	if not store or not prof or not prof.CollectablesLoaded then return end
	if not prof.CollectablesDirty then return end
	local payload = { Collectables = prof.Collectables, Saved = os.time() }
	for attempt = 1, 3 do
		local ok, err = pcall(function()
			store:SetAsync("u_" .. player.UserId, payload)
		end)
		if ok then
			prof.CollectablesDirty = false
			return
		end
		warnf("Ошибка сохранения (попытка " .. attempt .. "):", err)
		task.wait(1.5)
	end
end

-- ======================================================================
-- 4. Баффы
-- ======================================================================
local STAT_LABELS = {
	RedPollen = "красной пыльцы", BluePollen = "синей пыльцы", WhitePollen = "белой пыльцы",
	Pollen = "пыльцы", Capacity = "вместимости", ConvertRate = "скорости конвертации",
	InstantConvert = "мгновенной конвертации", BondFromTreats = "связи от лакомств",
	HoneyFromTokens = "мёда от токенов", MovementCollection = "сбора при ходьбе",
}
Ext.STAT_LIST = { "RedPollen", "BluePollen", "WhitePollen", "Pollen", "Capacity", "ConvertRate", "InstantConvert", "BondFromTreats", "HoneyFromTokens", "MovementCollection" }
local DEBUG_ICONS = {
	"rbxassetid://1442859163", "rbxassetid://1442863423", "rbxassetid://3877732821", "rbxassetid://2594635926",
	"rbxassetid://1629649299", "rbxassetid://1472256444", "rbxassetid://2000457501", "rbxassetid://1674271766",
}
local debugBuffCounter = 0

-- возвращает множитель, добавку, найден ли хоть один эффект на этот стат
function Ext.statMods(prof, stat)
	local mult, add, found = 1, 0, false
	if prof.DebugBuffs then
		local now = os.clock()
		for _, b in pairs(prof.DebugBuffs) do
			if b.ExpiresAt > now then
				for _, e in ipairs(b.Effects) do
					if e.Stat == stat then
						found = true
						local v = tonumber(e.Value) or 0
						if e.Mode == "mult" then mult *= v
						elseif e.Mode == "div" then if v ~= 0 then mult /= v end
						elseif e.Mode == "pct" then mult *= (1 + v / 100)
						elseif e.Mode == "add" then add += v end
					end
				end
			end
		end
	end
	return mult, add, found
end

local function effectText(e)
	local label = STAT_LABELS[e.Stat] or e.Stat
	local v = tonumber(e.Value) or 0
	if e.Mode == "mult" then return string.format("x%s %s", tostring(v), label)
	elseif e.Mode == "div" then return string.format("/%s %s", tostring(v), label)
	elseif e.Mode == "pct" then return string.format("%s%s%% %s", v >= 0 and "+" or "", tostring(v), label)
	else return string.format("%s%s %s", v >= 0 and "+" or "", tostring(v), label) end
end

function Ext.addDebugBuff(player, name, duration, effects, icon)
	local prof = ctx.profiles[player]
	if not prof then return false end
	prof.DebugBuffs = prof.DebugBuffs or {}
	debugBuffCounter += 1
	local clean = {}
	for _, e in ipairs(effects) do
		local stat, mode, value = tostring(e.Stat), tostring(e.Mode), tonumber(e.Value)
		local okStat = false
		for _, s in ipairs(Ext.STAT_LIST) do if s == stat then okStat = true end end
		if okStat and value and (mode == "mult" or mode == "div" or mode == "pct" or mode == "add") then
			table.insert(clean, { Stat = stat, Mode = mode, Value = value })
		end
	end
	if #clean == 0 then return false end
	local id = "dbg" .. debugBuffCounter
	prof.DebugBuffs[id] = {
		Id = id,
		Name = (name and name ~= "") and string.sub(name, 1, 32) or "Debug Buff",
		Icon = icon or DEBUG_ICONS[math.random(1, #DEBUG_ICONS)],
		Effects = clean,
		Duration = math.clamp(tonumber(duration) or 60, 1, 86400),
		ExpiresAt = os.clock() + math.clamp(tonumber(duration) or 60, 1, 86400),
	}
	Ext.refresh(player)
	return true
end

function Ext.clearDebugBuffs(player)
	local prof = ctx.profiles[player]
	if prof then
		prof.DebugBuffs = {}
		Ext.refresh(player)
	end
end

function Ext.refresh(player)
	local prof = ctx.profiles[player]
	if not prof then return end
	ctx.refreshPlayerMovementAndStats(player)
	ctx.syncPlayerState(player)
end

local buffNameByKey, buffDefByKey
local function buildBuffLookup()
	buffNameByKey, buffDefByKey = {}, {}
	for abilityName, def in pairs(ctx.ABILITY_DEFS) do
		if def.Kind == "Buff" and def.Buff and not buffNameByKey[def.Buff] then
			buffNameByKey[def.Buff] = abilityName
			buffDefByKey[def.Buff] = def
		end
	end
end

local function buildBuffList(prof)
	local now = os.clock()
	local list = {}
	if prof.Buffs then
		for key, b in pairs(prof.Buffs) do
			if b.ExpiresAt > now then
				local aName = buffNameByKey[key] or key
				local def = buffDefByKey[key]
				local c = def and def.Color or Color3.new(1, 1, 1)
				table.insert(list, {
					Id = "nat_" .. key,
					Name = aName,
					Icon = Ext.iconFor("Ability", aName, def and def.Icon or ""),
					Stacks = b.Stacks or 1,
					Remaining = math.max(0, b.ExpiresAt - now),
					Duration = def and def.Dur or 20,
					Color = { c.R, c.G, c.B },
					Lines = { def and def.Desc or aName },
				})
			end
		end
	end
	if prof.DebugBuffs then
		for id, b in pairs(prof.DebugBuffs) do
			if b.ExpiresAt > now then
				local lines = {}
				for _, e in ipairs(b.Effects) do table.insert(lines, effectText(e)) end
				table.insert(list, {
					Id = id, Name = b.Name, Icon = b.Icon, Stacks = 1,
					Remaining = math.max(0, b.ExpiresAt - now), Duration = b.Duration,
					Color = { 0.4, 0.8, 1 }, Lines = lines,
				})
			end
		end
	end
	table.sort(list, function(a, b) return a.Id < b.Id end)
	return list
end

-- ======================================================================
-- 5. Хуки для BootstrapServer
-- ======================================================================
local function installHooks()
	Hooks.isAdmin = Ext.isAdmin
	Hooks.buildTokenPart = Ext.buildTokenPart
	Hooks.popToken = Ext.popToken
	Hooks.collectItem = Ext.collectItem

	Hooks.modifyGear = function(prof, r)
		local admin = prof.Admin or {}
		local m, a = Ext.statMods(prof, "Capacity")
		r.Capacity = math.max(1, math.floor((r.Capacity + a) * m * (admin.Capacity or 1)))
	end

	Hooks.modifyMults = function(player, prof, general, red, blue, white, conv)
		local admin = prof.Admin or {}
		local mp = Ext.statMods(prof, "Pollen")
		local mr = Ext.statMods(prof, "RedPollen")
		local mb = Ext.statMods(prof, "BluePollen")
		local mw = Ext.statMods(prof, "WhitePollen")
		local mc = Ext.statMods(prof, "ConvertRate")
		general = general * (admin.Pollen or 1) * mp
		red = red * mr
		blue = blue * mb
		white = white * mw
		if prof.Gummyball and prof.Gummyball.ExpiresAt > os.clock() then
			white = white * (1 + 0.1 * math.min(1000, prof.Gummyball.Stacks) / 1000)
		end
		conv = conv * (admin.Convert or 1) * mc
		return general, red, blue, white, conv
	end

	Hooks.bondMult = function(player)
		local prof = ctx.profiles[player]
		if not prof then return 1 end
		local m, a = Ext.statMods(prof, "BondFromTreats")
		return m
	end

	Hooks.honeyTokenMult = function(player)
		local prof = ctx.profiles[player]
		if not prof then return 1 end
		local m = Ext.statMods(prof, "HoneyFromTokens")
		return m
	end

	Hooks.onProfile = function(player, prof)
		prof.Collectables = {}
		prof.DebugBuffs = {}
		prof.Admin = { Pollen = 1, Convert = 1, Capacity = 1 }
		collectablesFolder(player)
		-- загрузка/сохранение теперь в BSSCore
	end

	Hooks.onLeave = function(player, prof)
		saveCollectables(player, prof)
	end
end

-- ======================================================================
-- 6. Спавн токенов (админ + естественные дропы)
-- ======================================================================
function Ext.fieldRecords(zone)
	local recs = {}
	local B = ctx.BUCKET_SIZE
	local hs = zone.HalfSize
	local c = zone.Pos
	for bx = math.floor((c.X - hs.X) / B), math.floor((c.X + hs.X) / B) do
		local col = ctx.flowerBuckets[bx]
		if col then
			for bz = math.floor((c.Z - hs.Z) / B), math.floor((c.Z + hs.Z) / B) do
				local bucket = col[bz]
				if bucket then
					for _, rec in ipairs(bucket) do
						if math.abs(rec.X - c.X) <= hs.X + 1 and math.abs(rec.Z - c.Z) <= hs.Z + 1 and math.abs(rec.BaseY - c.Y) <= 30 then
							table.insert(recs, rec)
						end
					end
				end
			end
		end
	end
	return recs
end

function Ext.findZone(fieldName)
	for _, z in ipairs(ctx.flowerZonesList) do
		if z.Name == fieldName then return z end
	end
	return nil
end

-- Каждый токен – на отдельном цветке. count <= 0 -> все цветки поля.
function Ext.spawnTokensOnField(owner, fieldName, kind, name, count)
	local zone = Ext.findZone(fieldName)
	if not zone then return 0, "Поле не найдено: " .. tostring(fieldName) end
	local recs = Ext.fieldRecords(zone)
	if #recs == 0 then return 0, "На поле нет цветков" end
	-- перемешиваем
	for i = #recs, 2, -1 do
		local j = math.random(1, i)
		recs[i], recs[j] = recs[j], recs[i]
	end
	local limit = (count and count > 0) and math.min(count, #recs) or #recs
	local made = 0
	for i = 1, limit do
		local rec = recs[i]
		local pos = Vector3.new(rec.X, rec.BaseY + rec.MaxH + 2.6, rec.Z)
		if kind == "Item" then
			ctx.spawnAbilityToken(owner, pos, name, 1, { Kind = "Item", Def = Ext.itemDef(name), ExactPos = pos, Life = ITEM_TOKEN_LIFETIME })
		else
			ctx.spawnAbilityToken(owner, pos, name, 1, { Kind = "Ability", ExactPos = pos, Life = ABILITY_TOKEN_LIFETIME })
		end
		made += 1
		if made % 40 == 0 then task.wait() end
	end
	return made, ("Заспавнено %d из %d цветков поля"):format(made, #recs)
end

local DROP_POOL = { "Blueberry", "Strawberry", "Pineapple", "SunflowerSeed", "Treat", "Enzymes", "Oil" }
local function naturalDrops()
	local nextDrop = {}
	while true do
		task.wait(2)
		local now = os.clock()
		for player, prof in pairs(ctx.profiles) do
			local hrp = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
			if hrp then
				local zone = ctx.getFieldAtPosition(hrp.Position)
				if zone then
					nextDrop[player] = nextDrop[player] or (now + math.random(25, 50))
					if now >= nextDrop[player] then
						nextDrop[player] = now + math.random(30, 60)
						local name = DROP_POOL[math.random(1, #DROP_POOL)]
						if findTokenSource("Item", name) then
							local ang = math.random() * math.pi * 2
							local d = math.random(6, 18)
							local pos = hrp.Position + Vector3.new(math.cos(ang) * d, 0, math.sin(ang) * d)
							ctx.spawnAbilityToken(player, pos, name, 1, { Kind = "Item", Def = Ext.itemDef(name), Life = ITEM_TOKEN_LIFETIME })
						end
					end
				else
					nextDrop[player] = nil
				end
			end
		end
	end
end

-- ======================================================================
-- Инициализация
-- ======================================================================
function Ext.init(context, hooksTable)
	ctx, Hooks = context, hooksTable
	Ext.ctx = ctx

	-- Keep the asset name for the token art and resolve its existing gameplay effect.
	local aliases = {
		InflateBaloons = "Inflate Balloons", SnowglobeShake = "Blue Bomb",
		BeesmasCheer = "Festive Gift", FestiveBlessing = "Inspire",
		FieldCorruption = "Glitch", DidjitalSmile = "Mind Hack",
	}
	local abilities = tokensFolder("Ability")
	if abilities then
		for _, obj in ipairs(abilities:GetChildren()) do
			local key = obj.Name
			local base = key:match("BearMorph$") and "Bear Morph" or aliases[key]
			if not base and key:sub(-1) == "+" then
				for name in pairs(ctx.ABILITY_DEFS) do
					if compact(name) .. "+" == key then base = name break end
				end
			end
			if base and ctx.ABILITY_DEFS[base] then ctx.ABILITY_DEFS[key] = ctx.ABILITY_DEFS[base] end
		end
	end
	pcall(Ext.applyGearOverrides)
	pcall(Ext.applyBeeModels)

	-- Параплан/парашют (куда смотришь – туда летишь; параплан быстрее)
	if ctx.PARACHUTES then
		if ctx.PARACHUTES.Parachute then
			ctx.PARACHUTES.Parachute.GlideSpeed = 38
			ctx.PARACHUTES.Parachute.FallSpeed = 11
		end
		if ctx.PARACHUTES.Glider then
			ctx.PARACHUTES.Glider.GlideSpeed = 68
			ctx.PARACHUTES.Glider.FallSpeed = 6
		end
	end

	-- Honey Hammer – только для админов
	local hh = ctx.COLLECTORS and ctx.COLLECTORS["Honey Hammer"]
	if hh then
		hh.AdminOnly = true
		hh.Shop = "AdminOnly"
		hh.Desc = "Админский молот. Выдаётся только через админ-панель. По умолчанию копает 0x0."
	end

	buildBuffLookup()
	installHooks()

	-- Удаление зависших токенов с несуществующих моделей не нужно: при отсутствии модели используется старый вид

	local BuffsRemote = Instance.new("RemoteEvent")
	BuffsRemote.Name = "BuffsRemote"
	BuffsRemote.Parent = ctx.RemotesFolder

	-- Отправка баффов клиенту
	task.spawn(function()
		local lastSig, lastSend = {}, {}
		while true do
			task.wait(0.25)
			local now = os.clock()
			for player, prof in pairs(ctx.profiles) do
				local changedStats = false
				if prof.DebugBuffs then
					for id, b in pairs(prof.DebugBuffs) do
						if b.ExpiresAt <= now then
							prof.DebugBuffs[id] = nil
							changedStats = true
						end
					end
				end
				if changedStats then
					Ext.refresh(player)
				end
				local list = buildBuffList(prof)
				local parts = {}
				for _, b in ipairs(list) do table.insert(parts, b.Id .. ":" .. b.Stacks) end
				local sig = table.concat(parts, "|")
				if sig ~= lastSig[player] or (now - (lastSend[player] or 0)) > 4 then
					lastSig[player] = sig
					lastSend[player] = now
					BuffsRemote:FireClient(player, list)
				end
			end
		end
	end)

	-- Автосохранение предметов
	task.spawn(function()
		while true do
			task.wait(90)
			for player, prof in pairs(ctx.profiles) do
				task.spawn(saveCollectables, player, prof)
			end
		end
	end)
	game:BindToClose(function()
		if RunService:IsStudio() then return end
		for player, prof in pairs(ctx.profiles) do
			saveCollectables(player, prof)
		end
	end)

	task.spawn(naturalDrops)

	-- Боевая часть и админка
	local okC, Combat = pcall(function()
		return require(ServerScriptService:WaitForChild("BeeSwormCombat", 10))
	end)
	if okC and Combat then
		Combat.init(ctx, Ext, Hooks)
	else
		warnf("BeeSwormCombat не загружен:", Combat)
	end
	local okA, Admin = pcall(function()
		return require(ServerScriptService:WaitForChild("BeeSwormAdminServer", 10))
	end)
	if okA and Admin then
		Admin.init(ctx, Ext, Combat)
	else
		warnf("BeeSwormAdminServer не загружен:", Admin)
	end

	print("[BeeSwormExt] инициализирован")
end

return Ext
