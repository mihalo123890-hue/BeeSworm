-- ServerScriptService/BeeSwormAdminServer (ModuleScript)
-- Сервер админ-панели: множители, баффы, Honey Hammer, спавн токенов, выдача предметов.
-- Все действия проверяются через Ext.isAdmin.

local Players = game:GetService("Players")

local Admin = {}

-- Поля из Bee Swarm Simulator Wiki (существуют как FlowerZones в карте)
local BSS_FIELDS = {
	"Sunflower Field", "Dandelion Field", "Mushroom Field", "Blue Flower Field", "Clover Field",
	"Spider Field", "Bamboo Field", "Strawberry Field", "Pineapple Patch", "Stump Field",
	"Cactus Field", "Pumpkin Patch", "Pine Tree Forest", "Rose Field", "Mountain Top Field",
	"Pepper Patch", "Coconut Field",
}

function Admin.init(ctx, Ext, Combat)
	local RF = Instance.new("RemoteFunction")
	RF.Name = "BeeSwormAdmin"
	RF.Parent = ctx.RemotesFolder

	local function findTarget(player, name)
		if not name or name == "" or name == "me" then return player end
		local lname = tostring(name):lower()
		for _, p in ipairs(Players:GetPlayers()) do
			if p.Name:lower() == lname or p.DisplayName:lower() == lname then return p end
		end
		for _, p in ipairs(Players:GetPlayers()) do
			if p.Name:lower():sub(1, #lname) == lname then return p end
		end
		return nil
	end

	local function fieldList()
		local out = {}
		for _, fname in ipairs(BSS_FIELDS) do
			local zone = Ext.findZone(fname)
			if zone then
				table.insert(out, { Name = fname, Flowers = #Ext.fieldRecords(zone) })
			end
		end
		return out
	end

	local function playerNames()
		local out = {}
		for _, p in ipairs(Players:GetPlayers()) do table.insert(out, p.Name) end
		return out
	end

	local function myState(player)
		local prof = ctx.profiles[player]
		if not prof then return {} end
		return {
			Admin = prof.Admin or { Pollen = 1, Convert = 1, Capacity = 1 },
			Hammer = prof.Hammer or Combat.defaultHammer(),
			HasHammer = prof.OwnedCollectors and prof.OwnedCollectors["Honey Hammer"] == true,
			WalkSpeed = prof.AdminSpeedOverride,
		}
	end

	RF.OnServerInvoke = function(player, action, data)
		if not Ext.isAdmin(player) then
			return false, "Нет доступа"
		end
		data = type(data) == "table" and data or {}
		local prof = ctx.profiles[player]
		if not prof then return false, "Профиль не загружен" end

		if action == "Gear" then
			local catalog = {}
			for category, meta in pairs(ctx.GearCategories) do
				local names = {}
				for name in pairs(meta.Table) do table.insert(names, name) end
				table.sort(names, function(a, b) return meta.Table[a].Order < meta.Table[b].Order end)
				catalog[category] = names
			end
			return true, catalog
		elseif action == "GiveGear" then
			local target = findTarget(player, data.Target)
			local tp = target and ctx.profiles[target]
			if not tp or not tp.BSSReady then return false, "Игрок не найден или ещё загружается" end
			local meta = ctx.GearCategories[data.Category]
			local name = data.Name
			if not meta or type(name) ~= "string" or not meta.Table[name] then return false, "Неизвестный предмет" end
			tp[meta.OwnedKey][name] = true
			if name == "Honey Hammer" and not tp.Hammer then
				tp.Hammer = Combat.defaultHammer()
				tp.Hammer.Layers, tp.Hammer.W, tp.Hammer.D = 1, 5, 5
			end
			if data.Equip == true then
				tp[meta.EquippedKey] = name
				if target.Character then ctx.equipGearOnCharacter(target, target.Character, false) end
			end
			Ext.refresh(target)
			return true, target.Name .. " получил " .. name
		elseif action == "State" then
			return true, {
				Fields = fieldList(),
				Abilities = Ext.listTokenNames("Ability"),
				Items = Ext.listTokenNames("Item"),
				Players = playerNames(),
				Stats = Ext.STAT_LIST,
				Me = myState(player),
			}

		elseif action == "SetMults" then
			local function clampMult(v, cur)
				v = tonumber(v)
				if not v or v ~= v then return cur end
				return math.clamp(v, 0, 1e12)
			end
			prof.Admin = prof.Admin or { Pollen = 1, Convert = 1, Capacity = 1 }
			prof.Admin.Pollen = clampMult(data.Pollen, prof.Admin.Pollen)
			prof.Admin.Convert = clampMult(data.Convert, prof.Admin.Convert)
			prof.Admin.Capacity = clampMult(data.Capacity, prof.Admin.Capacity)
			Ext.refresh(player)
			return true, string.format("Множители: пыльца x%s, конвертация x%s, вместимость x%s", prof.Admin.Pollen, prof.Admin.Convert, prof.Admin.Capacity)

		elseif action == "SetWalkSpeed" then
			local target = findTarget(player, data.Target)
			local tp = target and ctx.profiles[target]
			if not tp then return false, "Игрок не найден" end
			local v = tonumber(data.Speed)
			if data.Speed == "" then
				tp.AdminSpeedOverride = nil
			elseif v and v > 0 and v <= 1000 then
				tp.AdminSpeedOverride = math.max(0.01, math.round(v * 100) / 100)
			else
				return false, "Скорость от 0.01 до 1000, пустое поле для сброса"
			end
			Ext.refresh(target)
			return true, target.Name .. " • скорость " .. tostring(tp.AdminSpeedOverride or "по умолчанию")

		elseif action == "AddBuff" then
			local target = findTarget(player, data.Target)
			if not target then return false, "Игрок не найден" end
			local ok = Ext.addDebugBuff(target, data.Name, data.Duration, data.Effects or {}, nil)
			return ok, ok and ("Бафф выдан: " .. target.Name) or "Некорректные параметры баффа"

		elseif action == "ClearBuffs" then
			local target = findTarget(player, data.Target)
			if not target then return false, "Игрок не найден" end
			Ext.clearDebugBuffs(target)
			local tp = ctx.profiles[target]
			if tp then tp.Buffs = {} tp.Gummyball = nil end
			Ext.refresh(target)
			return true, "Баффы очищены у " .. target.Name

		elseif action == "SetHammer" then
			prof.Hammer = Combat.sanitizeHammer(type(data.Config) == "table" and data.Config or {}, prof.Hammer)
			local h = prof.Hammer
			return true, string.format("Молот: слои %d, форма %s %dx%d, пыльца %s=%s, конвертация %s", h.Layers, h.Shape, h.W, h.D, h.PollenMode, tostring(h.PollenValue), h.ConvertMode)

		elseif action == "GiveHammer" or action == "RemoveHammer" then
			local target = findTarget(player, data.Target)
			local tp = target and ctx.profiles[target]
			if not tp then return false, "Игрок не найден" end
			if action == "GiveHammer" then
				tp.OwnedCollectors["Honey Hammer"] = true
				tp.EquippedCollector = "Honey Hammer"
				tp.Hammer = tp.Hammer or Combat.defaultHammer()
			else
				tp.OwnedCollectors["Honey Hammer"] = nil
				if tp.EquippedCollector == "Honey Hammer" then tp.EquippedCollector = "Scooper" end
			end
			if target.Character then ctx.equipGearOnCharacter(target, target.Character, false) end
			ctx.syncPlayerState(target)
			return true, (action == "GiveHammer" and "Honey Hammer выдан: " or "Honey Hammer забран у: ") .. target.Name

		elseif action == "SpawnTokens" then
			local target = findTarget(player, data.Target)
			if not target then return false, "Игрок не найден" end
			local kind = data.Kind == "Item" and "Item" or "Ability"
			local name = tostring(data.Name or "")
			local list = Ext.listTokenNames(kind)
			local found = false
			for _, n in ipairs(list) do if n == name then found = true end end
			if not found then return false, "Токен не найден: " .. name end
			local made, msg = Ext.spawnTokensOnField(target, tostring(data.Field or ""), kind, name, tonumber(data.Count) or 0)
			return made > 0, msg

		elseif action == "ClearTokens" then
			local n = 0
			for part in pairs(ctx.activeTokens) do
				if part.Parent then part:Destroy() end
				ctx.activeTokens[part] = nil
				n += 1
			end
			return true, "Удалено токенов: " .. n

		elseif action == "GiveCollectable" then
			local target = findTarget(player, data.Target)
			if not target then return false, "Игрок не найден" end
			local name = tostring(data.Name or "")
			local count = math.floor(tonumber(data.Count) or 1)
			if not table.find(Ext.listTokenNames("Item"), name) then return false, "Неизвестный предмет" end
			if not ctx.profiles[target] or not ctx.profiles[target].BSSReady then return false, "Профиль ещё загружается" end
			Ext.collectItem(target, name, count)
			return true, string.format("%s: %+d × %s", target.Name, count, name)
		end
		return false, "Неизвестное действие: " .. tostring(action)
	end
end

return Admin
