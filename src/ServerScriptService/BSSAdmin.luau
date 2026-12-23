-- ServerScriptService/BSSAdmin (ModuleScript)
-- Серверная часть единой админ-панели (F2): просмотр и правка прогресса любых игроков (в т.ч. оффлайн),
-- полное стирание прогресса читера, «примерка» чужого прогресса на себе.
-- Остальные функции старых панелей (множители, баффы, молот, токены, предметы, команды) клиент вызывает
-- через существующие RemoteFunction BeeSwormAdmin и ActionRemote:RunCommand.

local Players = game:GetService("Players")
local ServerScriptService = game:GetService("ServerScriptService")

local Admin = {}
local ctx, Core, Ext

local CATS = {
	Backpacks = "EquippedBackpack", Collectors = "EquippedCollector", Masks = "EquippedMask",
	Boots = "EquippedBoots", LeftGuards = "EquippedLeftGuard", RightGuards = "EquippedRightGuard",
	Belts = "EquippedBelt", Parachutes = "EquippedParachute",
}

local function isAdmin(player)
	if Ext and Ext.isAdmin then return Ext.isAdmin(player) end
	return game.CreatorType == Enum.CreatorType.User and player.UserId == game.CreatorId
end

local function getLive(userId)
	local p = Players:GetPlayerByUserId(userId)
	local prof = p and ctx.profiles[p]
	if p and prof and prof.BSSReady then return p, prof end
	return nil, nil
end

local function getData(userId)
	local p, prof = getLive(userId)
	if p then
		if prof.BSSReal then return Core.deepcopy(prof.BSSReal), p.Name, true, p, prof end
		return Core.snapshot(p, prof), p.Name, true, p, prof
	end
	local rec, ok = Core.loadRecord(userId)
	if not ok then return nil, nil, false end
	local name = rec and rec.Name
	if not name then
		pcall(function() name = Players:GetNameFromUserIdAsync(userId) end)
	end
	local data = rec and rec.Data or Core.defaultData()
	return data, name or tostring(userId), false
end

local function commit(userId, name, data)
	local p, prof = getLive(userId)
	if p then
		if prof.BSSReal then
			prof.BSSReal = data -- игрок сейчас «примеряет» чужой прогресс: правим его настоящий
		else
			Core.applyData(p, prof, data)
		end
		Core.saveProfile(p, prof)
		return true
	end
	return Core.writeRecord(userId, name, data)
end

local function summary(userId)
	local data, name, online = getData(userId)
	if not data then return nil end
	local bees, nbees = {}, 0
	for slot, b in pairs(data.HiveCells or {}) do
		nbees = nbees + 1
		table.insert(bees, { Slot = slot, BeeType = b.BeeType, Rarity = b.Rarity, Level = b.Level, Bond = b.Bond, Gifted = b.Gifted })
	end
	table.sort(bees, function(a, b) return a.Slot < b.Slot end)
	return {
		UserId = userId, Name = name, Online = online, Honey = data.Honey or 0,
		BeeCount = nbees, Bees = bees, Inventory = data.Inventory or {}, Collectables = data.Collectables or {},
		Owned = {
			Backpacks = data.OwnedBackpacks, Collectors = data.OwnedCollectors, Masks = data.OwnedMasks,
			Boots = data.OwnedBoots, LeftGuards = data.OwnedLeftGuards, RightGuards = data.OwnedRightGuards,
			Belts = data.OwnedBelts, Parachutes = data.OwnedParachutes,
		},
		Equipped = {
			Backpacks = data.EquippedBackpack, Collectors = data.EquippedCollector, Masks = data.EquippedMask,
			Boots = data.EquippedBoots, LeftGuards = data.EquippedLeftGuard, RightGuards = data.EquippedRightGuard,
			Belts = data.EquippedBelt, Parachutes = data.EquippedParachute,
		},
		BasicEggsBought = data.BasicEggsBought or 0,
	}
end

local function applyOp(data, a)
	local op = a.Op
	if op == "SetHoney" then
		local v = tonumber(a.Value)
		if not v then return false, "Нужно число" end
		data.Honey = math.max(0, v)
	elseif op == "SetItem" then
		local n = tostring(a.Name or "")
		local v = tonumber(a.Value)
		if n == "" or not v then return false, "Нужны имя и число" end
		data.Inventory = data.Inventory or {}
		data.Inventory[n] = math.max(0, math.floor(v))
		if data.Inventory[n] == 0 then data.Inventory[n] = nil end
	elseif op == "SetCollectable" then
		local n = tostring(a.Name or "")
		local v = tonumber(a.Value)
		if n == "" or not v then return false, "Нужны имя и число" end
		data.Collectables = data.Collectables or {}
		data.Collectables[n] = math.max(0, math.floor(v))
		if data.Collectables[n] == 0 then data.Collectables[n] = nil end
	elseif op == "SetBee" then
		local slot = tostring(a.Slot or "")
		if not string.match(slot, "^C%d+,%d+$") then return false, "Слот вида C1,1" end
		local t = tostring(a.BeeType or "")
		if t == "" then return false, "Укажи тип пчелы" end
		data.HiveCells = data.HiveCells or {}
		data.HiveCells[slot] = {
			BeeType = string.sub(t, 1, 40),
			Rarity = (a.Rarity and a.Rarity ~= "") and tostring(a.Rarity) or nil,
			Level = math.clamp(math.floor(tonumber(a.Level) or 1), 1, 1000),
			Bond = 0,
			Gifted = a.Gifted == true or nil,
		}
	elseif op == "RemoveBee" then
		if data.HiveCells then data.HiveCells[tostring(a.Slot or "")] = nil end
	elseif op == "SetOwned" then
		local f = CATS[a.Cat]
		if not f then return false, "Неверная категория" end
		local key = "Owned" .. tostring(a.Cat)
		data[key] = data[key] or {}
		local n = tostring(a.Name or "")
		if n == "" then return false, "Нужно имя" end
		if a.Value then data[key][n] = true else
			data[key][n] = nil
			if data[f] == n then data[f] = nil end
		end
	elseif op == "SetEquipped" then
		local f = CATS[a.Cat]
		if not f then return false, "Неверная категория" end
		local n = tostring(a.Name or "")
		data[f] = (n ~= "") and n or nil
		if n ~= "" then
			local key = "Owned" .. tostring(a.Cat)
			data[key] = data[key] or {}
			data[key][n] = true
		end
	elseif op == "SetField" then
		if a.Field == "BasicEggsBought" then data.BasicEggsBought = math.max(0, math.floor(tonumber(a.Value) or 0)) else return false, "Неизвестное поле" end
	elseif op == "Wipe" then
		local fresh = Core.defaultData()
		for k in pairs(data) do data[k] = nil end
		for k, v in pairs(fresh) do data[k] = v end
	else
		return false, "Неизвестная операция"
	end
	return true
end

function Admin.init(context, core, remotesFolder)
	ctx, Core = context, core
	pcall(function() Ext = require(ServerScriptService:WaitForChild("BeeSwormExt", 10)) end)

	local rf = Instance.new("RemoteFunction")
	rf.Name = "BSSAdminRF"
	rf.Parent = remotesFolder

	local function handle(player, action, a)
		if not isAdmin(player) then return false, "Нет доступа" end
		a = type(a) == "table" and a or {}
		if action == "Access" then return true end
		if action == "Overview" then
			local online = {}
			for _, p in ipairs(Players:GetPlayers()) do
				local prof = ctx.profiles[p]
				table.insert(online, {
					UserId = p.UserId, Name = p.Name, DisplayName = p.DisplayName,
					Bees = prof and ctx.countBees(prof) or 0,
					Hive = prof and prof.HiveName or nil,
					TryOn = prof and prof.BSSImpersonating and prof.BSSImpersonating.Name or nil,
				})
			end
			local known = Core.listKnownUsers(50)
			local mine = ctx.profiles[player]
			return true, { Online = online, Known = known, Me = { TryOn = mine and mine.BSSImpersonating and mine.BSSImpersonating.Name or nil } }
		elseif action == "ResolveName" then
			local uid
			local nm = tostring(a.Name or "")
			if tonumber(nm) then uid = tonumber(nm) else
				local ok, res = pcall(function() return Players:GetUserIdFromNameAsync(nm) end)
				if ok then uid = res end
			end
			if not uid then return false, "Игрок не найден" end
			return true, uid
		elseif action == "GetProfile" then
			local s = summary(tonumber(a.UserId) or 0)
			if not s then return false, "Не удалось загрузить профиль" end
			return true, s
		elseif action == "Edit" then
			local uid = tonumber(a.UserId)
			if not uid then return false, "Нет UserId" end
			local data, name = getData(uid)
			if not data then return false, "Не удалось загрузить профиль" end
			local ok, msg = applyOp(data, a)
			if not ok then return false, msg end
			if not commit(uid, name, data) then return false, "Не удалось сохранить" end
			return true, "Готово", summary(uid)
		elseif action == "TryOn" then
			local uid = tonumber(a.UserId)
			local prof = ctx.profiles[player]
			if not (uid and prof and prof.BSSReady) then return false, "Профиль админа ещё не загружен" end
			if uid == player.UserId then return false, "Это ваш собственный профиль" end
			local data, name = getData(uid)
			if not data then return false, "Не удалось загрузить профиль" end
			if not prof.BSSReal then prof.BSSReal = Core.snapshot(player, prof) end
			prof.BSSImpersonating = { UserId = uid, Name = name }
			player:SetAttribute("BSSTryOn", name)
			Core.applyData(player, prof, data)
			return true, "Вы примеряете прогресс игрока " .. tostring(name) .. ". Ваш настоящий прогресс не изменяется и не затрётся."
		elseif action == "StopTryOn" then
			local prof = ctx.profiles[player]
			if not (prof and prof.BSSReal) then return false, "Вы ничего не примеряете" end
			local real = prof.BSSReal
			prof.BSSReal = nil
			prof.BSSImpersonating = nil
			player:SetAttribute("BSSTryOn", nil)
			Core.applyData(player, prof, real)
			return true, "Ваш прогресс восстановлен"
		end
		return false, "Неизвестное действие"
	end

	rf.OnServerInvoke = function(player, action, a)
		local ok, r1, r2, r3 = pcall(handle, player, action, a)
		if not ok then
			warn("[BSSAdmin]", r1)
			return false, "Ошибка сервера: " .. tostring(r1)
		end
		return r1, r2, r3
	end
end

return Admin
