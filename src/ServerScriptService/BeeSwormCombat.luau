-- ServerScriptService/BeeSwormCombat (ModuleScript)
-- Копание инструментами по данным Bee Swarm Simulator Wiki, админский Honey Hammer,
-- сбор пыльцы при ходьбе (Movement Collection) и Goo-след Gummy Boots.

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local Combat = {}
local ctx, Ext, Hooks

-- ======================================================================
-- Данные инструментов (Wiki): Cd – откат (с), Power – пыльца с цветка,
-- Shape – форма, N – число цветков, W/D – ширина/глубина прямоугольника.
-- ======================================================================
local TOOL_STATS = {
	["Scooper"]          = { Cd = 0.8,  Power = 2,  Shape = "Line",   N = 2 },
	["Rake"]             = { Cd = 0.7,  Power = 2,  Shape = "Line",   N = 3 },
	["Clippers"]         = { Cd = 0.6,  Power = 9,  Shape = "Dot",    N = 1 },
	["Magnet"]           = { Cd = 0.8,  Power = 2,  Shape = "Square", N = 3 },   -- 3x3 = 9
	["Vacuum"]           = { Cd = 0.8,  Power = 2,  Shape = "Circle", N = 13 },
	["Super-Scooper"]    = { Cd = 0.5,  Power = 4,  Shape = "Line",   N = 5 },
	["Pulsar"]           = { Cd = 1.0,  Power = 2,  Shape = "Circle", N = 29 },
	["Electro-Magnet"]   = { Cd = 0.5,  Power = 4,  Shape = "Square", N = 3 },
	["Scissors"]         = { Cd = 0.5,  Power = 10, Shape = "Rect",   W = 3, D = 2 }, -- 6 цв., 120/с
	["Honey Dipper"]     = { Cd = 0.9,  Power = 2,  Shape = "Circle", N = 49 },
	["Bubble Wand"]      = { Cd = 0.8,  Power = 16, Shape = "Arc",    N = 6,  BlueMult = 2 },
	["Scythe"]           = { Cd = 0.47, Power = 8,  Shape = "Arc",    N = 7,  RedMult = 2 },
	["Golden Rake"]      = { Cd = 0.75, Power = 7,  Shape = "Rect",   W = 4, D = 4, Every = 5, SuperShape = "Rect", SuperW = 6, SuperD = 6, SuperMult = 1.6 },
	["Spark Staff"]      = { Cd = 0.5,  Power = 36, Shape = "Fullest", N = 3 },
	["Porcelain Dipper"] = { Cd = 0.7,  Power = 3,  Shape = "Circle", N = 49, WhiteMult = 1.5, Every = 10, SuperShape = "Square", SuperN = 5, SuperMult = 3 },
	["Dark Scythe"]      = { Cd = 0.5,  Power = 13, Shape = "Arc",    N = 33, RedMult = 1 },
	["Tide Popper"]      = { Cd = 1.0,  Power = 5,  Shape = "Spike",  N = 22, BlueMult = 2.5, Every = 3, SuperShape = "Rect", SuperW = 3, SuperD = 8, SuperMult = 1 },
	["Gummyballer"]      = { Cd = 1.0,  Power = 9,  Shape = "Circle", N = 29, PollenMult = 2.5, WhiteMult = 1, Goo = true },
	-- не из вики – оставляем прежние значения, но задаём форму
	["Petal Wand"]       = { Shape = "Circle", N = 34 },
	["Sticker-Seeker"]   = { Shape = "Circle", N = 16 },
	["Bow Rake"]         = { Shape = "Arc",    N = 15 },
}
Combat.TOOL_STATS = TOOL_STATS

local SHAPE_LABEL = { Line = "линия", Dot = "точка", Square = "квадрат", Rect = "прямоугольник", Circle = "круг", Arc = "полумесяц", Spike = "шип", Fullest = "самые полные" }

-- Ботинки (Wiki): Movement Collection и число цветков под ногами
local BOOT_STATS = {
	["Basic Boots"]       = { MC = 2,  Flowers = 1 },
	["Hiking Boots"]      = { MC = 6,  Flowers = 1 },
	["Beekeeper's Boots"] = { MC = 10, Flowers = 2 },
	["Coconut Clogs"]     = { MC = 14, Flowers = 3 },
	["Gummy Boots"]       = { MC = 16, Flowers = 4, GooTrail = true },
}

-- ======================================================================
-- Размер ячейки поля (шаг цветков)
-- ======================================================================
local CELL
local function getCell()
	if CELL then return CELL end
	local sample
	for _, list in pairs(ctx.flowersByField) do
		if #list > 20 then sample = list break end
	end
	if not sample then
		CELL = 4
		return CELL
	end
	local n = math.min(#sample, 120)
	local dists = {}
	for i = 1, n do
		local a = sample[i]
		local best = math.huge
		for j = 1, math.min(#sample, 300) do
			if j ~= i then
				local b = sample[j]
				local d = math.sqrt((a.X - b.X) ^ 2 + (a.Z - b.Z) ^ 2)
				if d > 0.3 and d < best then best = d end
			end
		end
		if best < math.huge then table.insert(dists, best) end
	end
	table.sort(dists)
	CELL = math.clamp(dists[math.floor(#dists / 2) + 1] or 4, 1.5, 8)
	return CELL
end

-- ======================================================================
-- Выбор цветков по форме
-- ======================================================================
local function candidates(center, reach, y)
	local out = {}
	local B = ctx.BUCKET_SIZE
	local r2 = reach * reach
	for bx = math.floor((center.X - reach) / B), math.floor((center.X + reach) / B) do
		local col = ctx.flowerBuckets[bx]
		if col then
			for bz = math.floor((center.Z - reach) / B), math.floor((center.Z + reach) / B) do
				local bucket = col[bz]
				if bucket then
					for _, rec in ipairs(bucket) do
						local dx, dz = rec.X - center.X, rec.Z - center.Z
						if dx * dx + dz * dz <= r2 and rec.CurH > 0.4 and math.abs(rec.BaseY - y) <= 16 then
							table.insert(out, rec)
						end
					end
				end
			end
		end
	end
	return out
end

local function takeBest(list, n)
	table.sort(list, function(a, b) return a.s < b.s end)
	local out = {}
	for i = 1, math.min(n, #list) do out[i] = list[i].rec end
	return out
end

-- shape: Line/Dot/Square/Rect/Circle/Arc/Spike/Fullest
local function selectShape(shape, n, w, d, pos, look)
	local c = getCell()
	local fx, fz = look.X, look.Z
	local rx, rz = -fz, fx
	local reach
	if shape == "Line" then reach = (n + 1.5) * c
	elseif shape == "Dot" then reach = 3 * c
	elseif shape == "Square" then reach = (n + 1) * c
	elseif shape == "Rect" then reach = (math.max(w, d) + 1.5) * c
	elseif shape == "Circle" then reach = (math.sqrt(n / math.pi) * 1.25 + 1.5) * c
	elseif shape == "Arc" then reach = (math.sqrt(n) * 1.2 + 2.2) * c
	elseif shape == "Spike" then reach = 8 * c
	else reach = 4 * c end

	local cand = candidates(pos, reach, pos.Y)
	local list = {}
	for _, rec in ipairs(cand) do
		local dx, dz = rec.X - pos.X, rec.Z - pos.Z
		local f = (dx * fx + dz * fz) / c
		local r = (dx * rx + dz * rz) / c
		local s
		if shape == "Dot" then
			if (f - 1.2) ^ 2 + r ^ 2 <= 6.25 then s = (f - 1.2) ^ 2 + r ^ 2 end
		elseif shape == "Line" then
			if math.abs(r) <= 0.7 and f >= -0.3 and f <= n + 0.6 then s = f end
		elseif shape == "Square" then
			local h = n / 2 + 0.15
			if math.abs(r) <= h and math.abs(f) <= h then s = f * f + r * r end
		elseif shape == "Rect" then
			if math.abs(r) <= w / 2 + 0.15 and f >= -0.2 and f <= d + 0.6 then s = f + math.abs(r) * 0.3 end
		elseif shape == "Circle" then
			s = f * f + r * r
		elseif shape == "Arc" then
			if f >= 0 then s = (f - 1.6) ^ 2 + r ^ 2 end
		elseif shape == "Spike" then
			if f >= 0.3 and math.abs(r) <= 0.35 * f + 0.6 then s = f + math.abs(r) * 0.6 end
		elseif shape == "Fullest" then
			if f * f + r * r <= 12 then s = -(rec.CurH / rec.MaxH) * 100 + (f * f + r * r) * 0.05 end
		end
		if s then table.insert(list, { rec = rec, s = s }) end
	end
	local count = n
	if shape == "Rect" then count = math.floor(w * d + 0.5) end
	if shape == "Dot" then count = 1 end
	if shape == "Square" then count = n * n end
	return takeBest(list, count)
end

-- ======================================================================
-- Добыча
-- ======================================================================
local function colorKey(rec)
	return rec.Color == "Red" and "Red" or (rec.Color == "Blue" and "Blue" or "White")
end

-- Кладёт пыльцу: учитывает мгновенную конвертацию, вместимость. Возвращает добавленное в рюкзак и в мёд.
local function deposit(player, prof, total, ignoreCapacity)
	total = math.max(0, math.floor(total + 0.5))
	if total <= 0 then return 0, 0 end
	local m, a, found = Ext.statMods(prof, "InstantConvert")
	local pct = found and math.clamp((10 + a) * m, 0, 100) or 0
	local toHoney = math.floor(total * pct / 100)
	local toBag = total - toHoney
	local pollen = ctx.getCoreStat(player, "Pollen")
	local cap = ctx.getCoreStat(player, "Capacity")
	local addBag = ignoreCapacity and toBag or math.min(toBag, math.max(0, cap - pollen))
	if addBag > 0 then
		ctx.setCoreStat(player, "Pollen", pollen + addBag)
	end
	if toHoney > 0 then
		ctx.setCoreStat(player, "Honey", ctx.getCoreStat(player, "Honey") + toHoney)
	end
	return addBag, toHoney
end

local function popup(player, pos, text, color)
	ctx.StateRemote:FireClient(player, "Popup", { Pos = pos, Text = text, Color = color })
end

local function dominant(by)
	local d = "White"
	if by.Red >= by.White and by.Red >= by.Blue then d = "Red"
	elseif by.Blue >= by.White and by.Blue >= by.Red then d = "Blue" end
	return d
end

local gooPatches = {} -- [rec] = { Part, Expires }
local gooCount = 0
local gooFolder

local function absorbGoo(prof, recs)
	local n = 0
	for _, rec in ipairs(recs) do
		local g = gooPatches[rec]
		if g then
			if g.Part then g.Part:Destroy() end
			gooPatches[rec] = nil
			gooCount -= 1
			n += 1
		end
	end
	if n > 0 then
		local gb = prof.Gummyball
		local now = os.clock()
		if not gb or gb.ExpiresAt <= now then gb = { Stacks = 0 } prof.Gummyball = gb end
		gb.Stacks = math.min(1000, gb.Stacks + n * 6)
		gb.ExpiresAt = now + 12
	end
	return n
end

local function normalSwing(player, prof, tool, st, def, now)
	local char = player.Character
	local hrp = char and char:FindFirstChild("HumanoidRootPart")
	if not hrp then return true end

	local pollen = ctx.getCoreStat(player, "Pollen")
	local capacity = ctx.getCoreStat(player, "Capacity")
	if pollen >= capacity then
		if now - (prof.LastFullWarn or 0) > 4 then
			prof.LastFullWarn = now
			ctx.notifyPlayer(player, "Рюкзак полон! Вернись к улью и нажми [E], чтобы сделать мёд.", Color3.fromRGB(255, 110, 95))
		end
		return true
	end

	prof.SwingCount = (prof.SwingCount or 0) + 1
	local shape, n, w, d = st.Shape, st.N or 1, st.W or 1, st.D or 1
	local superMult = 1
	if st.Every and prof.SwingCount % st.Every == 0 then
		shape = st.SuperShape or shape
		n = st.SuperN or n
		w = st.SuperW or w
		d = st.SuperD or d
		superMult = st.SuperMult or 1
	end

	local look = hrp.CFrame.LookVector
	look = Vector3.new(look.X, 0, look.Z)
	look = look.Magnitude > 0.01 and look.Unit or Vector3.new(0, 0, -1)
	local feet = hrp.Position
	local flowers = selectShape(shape, n, w, d, feet, look)
	if #flowers == 0 then return true end

	local genM, redM, blueM, whiteM = ctx.computePlayerPollenMults(player, prof, now)
	local _, addFlat = Ext.statMods(prof, "Pollen")
	local by = { White = 0, Red = 0, Blue = 0 }
	local total = 0
	local avg = Vector3.zero
	for _, rec in ipairs(flowers) do
		local cm = genM * (def.PollenMult or 1) * superMult
		local ck = colorKey(rec)
		if ck == "Red" then cm *= redM * (def.RedMult or 1)
		elseif ck == "Blue" then cm *= blueM * (def.BlueMult or 1)
		else cm *= whiteM * (def.WhiteMult or 1) end
		local gained, col = ctx.harvestFlower(rec, math.max(0.1, (def.Power or 1) + addFlat), cm)
		by[col] = (by[col] or 0) + gained
		total += gained
		avg += Vector3.new(rec.X, rec.BaseY + 2.6, rec.Z)
	end
	avg /= #flowers

	if st.Goo then absorbGoo(prof, flowers) end

	local addBag, toHoney = deposit(player, prof, total, false)
	if addBag > 0 then popup(player, avg, "+" .. addBag, dominant(by)) end
	if toHoney > 0 then popup(player, avg + Vector3.new(0, 1.5, 0), "+" .. toHoney, "Honey") end
	return true
end

-- ======================================================================
-- Honey Hammer (админский)
-- ======================================================================
function Combat.defaultHammer()
	return {
		Layers = 0,          -- 0..5 слоёв цветка за один удар
		Shape = "Square",    -- Sphere | Square | Field
		W = 0, D = 0,        -- размеры в цветках (Square: WxD, Sphere: диаметр W)
		FieldCount = 0,      -- для Field: 0 = всё поле, иначе N ближайших цветков
		PollenMode = "Natural", -- Natural | Fixed | Multiply | Divide | Add
		PollenValue = 1,
		ConvertMode = "Normal", -- Normal | Instant | Percent
		ConvertPct = 100,
	}
end

function Combat.sanitizeHammer(cfg, old)
	local h = old or Combat.defaultHammer()
	local function num(v, lo, hi, def)
		v = tonumber(v)
		if not v or v ~= v then return def end
		return math.clamp(v, lo, hi)
	end
	h.Layers = math.floor(num(cfg.Layers, 0, 5, h.Layers) + 0.5)
	local sh = tostring(cfg.Shape or h.Shape)
	h.Shape = (sh == "Sphere" or sh == "Square" or sh == "Field") and sh or h.Shape
	h.W = math.floor(num(cfg.W, 0, 60, h.W) + 0.5)
	h.D = math.floor(num(cfg.D, 0, 60, h.D) + 0.5)
	h.FieldCount = math.floor(num(cfg.FieldCount, 0, 100000, h.FieldCount) + 0.5)
	local pm = tostring(cfg.PollenMode or h.PollenMode)
	local okPm = { Natural = true, Fixed = true, Multiply = true, Divide = true, Add = true }
	h.PollenMode = okPm[pm] and pm or h.PollenMode
	h.PollenValue = num(cfg.PollenValue, -1e15, 1e15, h.PollenValue)
	local cm = tostring(cfg.ConvertMode or h.ConvertMode)
	h.ConvertMode = (cm == "Normal" or cm == "Instant" or cm == "Percent") and cm or h.ConvertMode
	h.ConvertPct = num(cfg.ConvertPct, 0, 100, h.ConvertPct)
	return h
end

local function hammerTargets(h, hrp, look)
	if h.Layers <= 0 then return {} end
	local c = getCell()
	local pos = hrp.Position
	if h.Shape == "Field" then
		local zone = ctx.getFieldAtPosition(pos)
		if not zone then return {} end
		local recs = Ext.fieldRecords(zone)
		if h.FieldCount > 0 and #recs > h.FieldCount then
			table.sort(recs, function(a, b)
				return (a.X - pos.X) ^ 2 + (a.Z - pos.Z) ^ 2 < (b.X - pos.X) ^ 2 + (b.Z - pos.Z) ^ 2
			end)
			local cut = {}
			for i = 1, h.FieldCount do cut[i] = recs[i] end
			recs = cut
		end
		return recs
	end
	if h.W <= 0 then return {} end
	if h.Shape == "Sphere" then
		local radius = h.W / 2 + 0.2
		local list = {}
		for _, rec in ipairs(candidates(pos, (radius + 1) * c, pos.Y)) do
			local dx, dz = (rec.X - pos.X) / c, (rec.Z - pos.Z) / c
			if dx * dx + dz * dz <= radius * radius then table.insert(list, rec) end
		end
		return list
	end
	-- Square: W (поперёк) x D (вперёд, вокруг игрока если D нечётный центр у игрока)
	if h.D <= 0 then return {} end
	local rx, rz = -look.Z, look.X
	local list = {}
	local reach = (math.max(h.W, h.D) + 2) * c
	for _, rec in ipairs(candidates(pos, reach, pos.Y)) do
		local dx, dz = rec.X - pos.X, rec.Z - pos.Z
		local f = (dx * look.X + dz * look.Z) / c
		local r = (dx * rx + dz * rz) / c
		if math.abs(r) <= h.W / 2 + 0.01 and f >= -h.D / 2 + 0.01 - 0.5 and f <= h.D / 2 + 0.5 then
			table.insert(list, rec)
		end
	end
	return list
end

local function hammerSwing(player, prof, def, now)
	local h = prof.Hammer or Combat.defaultHammer()
	prof.Hammer = h
	local char = player.Character
	local hrp = char and char:FindFirstChild("HumanoidRootPart")
	if not hrp then return true end
	local look = hrp.CFrame.LookVector
	look = Vector3.new(look.X, 0, look.Z)
	look = look.Magnitude > 0.01 and look.Unit or Vector3.new(0, 0, -1)

	local targets = hammerTargets(h, hrp, look)
	if #targets == 0 then
		if now - (prof.LastHammerHint or 0) > 6 then
			prof.LastHammerHint = now
			ctx.notifyPlayer(player, "Honey Hammer настроен на 0×0 – ничего не копает. Настрой в админ-панели.", Color3.fromRGB(255, 190, 90))
		end
		return true
	end

	local genM, redM, blueM, whiteM = ctx.computePlayerPollenMults(player, prof, now)
	local _, addFlat = Ext.statMods(prof, "Pollen")
	local power = (def.Power or 24) + addFlat
	local by = { White = 0, Red = 0, Blue = 0 }
	local total = 0
	local avg = Vector3.zero
	local counted = 0
	for _, rec in ipairs(targets) do
		local layerH = rec.MaxH / 5
		local left = math.floor(rec.CurH / rec.MaxH * 5 + 0.001)
		local n = math.min(h.Layers, left)
		if n > 0 then
			local ck = colorKey(rec)
			local cm = genM * (ck == "Red" and redM or (ck == "Blue" and blueM or whiteM))
			local gained = math.max(1, math.floor(power * rec.Tier * cm * n + 0.5))
			rec.CurH = math.max(0.35, rec.CurH - n * layerH)
			local p = rec.Part
			if p and p.Parent then
				p.Size = Vector3.new(p.Size.X, rec.CurH, p.Size.Z)
				p.Position = Vector3.new(rec.X, rec.BaseY + rec.CurH * 0.5, rec.Z)
			end
			ctx.regrowingFlowers[rec] = true
			by[ck] += gained
			total += gained
			counted += 1
			avg += Vector3.new(rec.X, rec.BaseY + 2.6, rec.Z)
		end
	end
	if counted == 0 then return true end
	avg /= counted

	-- Режим выдачи пыльцы
	local v = h.PollenValue
	local result = total
	if h.PollenMode == "Fixed" then result = v
	elseif h.PollenMode == "Multiply" then result = total * v
	elseif h.PollenMode == "Divide" then result = (v ~= 0) and total / v or total
	elseif h.PollenMode == "Add" then result = total + v end
	result = math.max(0, math.floor(result + 0.5))

	-- Режим конвертации
	local addBag, toHoney = 0, 0
	if h.ConvertMode == "Instant" then
		toHoney = result
		ctx.setCoreStat(player, "Honey", ctx.getCoreStat(player, "Honey") + toHoney)
	elseif h.ConvertMode == "Percent" then
		toHoney = math.floor(result * h.ConvertPct / 100)
		ctx.setCoreStat(player, "Honey", ctx.getCoreStat(player, "Honey") + toHoney)
		local rest = result - toHoney
		local pollen = ctx.getCoreStat(player, "Pollen")
		local cap = ctx.getCoreStat(player, "Capacity")
		addBag = math.min(rest, math.max(0, cap - pollen))
		if addBag > 0 then ctx.setCoreStat(player, "Pollen", pollen + addBag) end
	else
		addBag = deposit(player, prof, result, false)
	end
	if addBag > 0 then popup(player, avg, "+" .. addBag, dominant(by)) end
	if toHoney > 0 then popup(player, avg + Vector3.new(0, 1.5, 0), "+" .. toHoney, "Honey") end
	return true
end

-- ======================================================================
-- Точка входа удара
-- ======================================================================
function Combat.swing(player)
	local prof = ctx.profiles[player]
	if not prof then return true end
	local toolName = prof.EquippedCollector or "Scooper"
	local def = ctx.COLLECTORS[toolName] or ctx.COLLECTORS.Scooper
	local now = os.clock()
	if now - (prof.LastSwing or 0) < (def.Cooldown * 0.85) then
		return true
	end
	prof.LastSwing = now

	if toolName == "Honey Hammer" then
		return hammerSwing(player, prof, def, now)
	end
	local st = TOOL_STATS[toolName]
	if not st then
		prof.LastSwing = 0
		return false -- старая логика
	end
	local ok, res = pcall(normalSwing, player, prof, toolName, st, def, now)
	if not ok then
		warn("[BeeSwormCombat] swing error:", res)
		prof.LastSwing = 0
		return false
	end
	return true
end

-- ======================================================================
-- Ходьба: Movement Collection + Goo-след
-- ======================================================================
local function ensureGooFolder()
	if gooFolder and gooFolder.Parent then return gooFolder end
	gooFolder = Workspace:FindFirstChild("Goo")
	if not gooFolder then
		gooFolder = Instance.new("Folder")
		gooFolder.Name = "Goo"
		gooFolder.Parent = Workspace
	end
	return gooFolder
end

local function placeGoo(rec)
	local now = os.clock()
	local g = gooPatches[rec]
	if g and g.Part and g.Part.Parent then
		g.Expires = now + 20
		return
	end
	if gooCount > 700 then return end
	local c = getCell()
	local p = Instance.new("Part")
	p.Name = "GooPatch"
	p.Shape = Enum.PartType.Cylinder
	p.Size = Vector3.new(0.18, c * 0.9, c * 0.9)
	p.Anchored = true
	p.CanCollide = false
	p.CanQuery = false
	p.CanTouch = false
	p.Material = Enum.Material.SmoothPlastic
	p.Color = Color3.fromRGB(255, 105, 200)
	p.Transparency = 0.2
	p.CFrame = CFrame.new(rec.X, rec.BaseY + rec.CurH + 0.1, rec.Z) * CFrame.Angles(0, 0, math.rad(90))
	p.Parent = ensureGooFolder()
	gooPatches[rec] = { Part = p, Expires = now + 20 }
	gooCount += 1
end

local function walkTick(player, prof, now)
	local boots = prof.EquippedBoots and BOOT_STATS[prof.EquippedBoots]
	if not boots then return end
	local char = player.Character
	local hrp = char and char:FindFirstChild("HumanoidRootPart")
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	if not (hrp and hum) then return end
	if hum.FloorMaterial == Enum.Material.Air then return end
	local v = hrp.AssemblyLinearVelocity
	if Vector3.new(v.X, 0, v.Z).Magnitude < 3 or hum.MoveDirection.Magnitude < 0.1 then return end
	if not ctx.getFieldAtPosition(hrp.Position) then return end

	local c = getCell()
	local pos = hrp.Position
	local near = candidates(pos, c * 2.2, pos.Y)
	table.sort(near, function(a, b)
		return (a.X - pos.X) ^ 2 + (a.Z - pos.Z) ^ 2 < (b.X - pos.X) ^ 2 + (b.Z - pos.Z) ^ 2
	end)

	if boots.GooTrail then
		for i = 1, math.min(#near, 9) do
			placeGoo(near[i])
		end
	end

	local pollen = ctx.getCoreStat(player, "Pollen")
	local cap = ctx.getCoreStat(player, "Capacity")
	if pollen >= cap then return end

	local mcMult, mcAdd = Ext.statMods(prof, "MovementCollection")
	local mc = (boots.MC + mcAdd) * mcMult
	local genM, redM, blueM, whiteM = ctx.computePlayerPollenMults(player, prof, now)
	local total = 0
	local by = { White = 0, Red = 0, Blue = 0 }
	local avg = Vector3.zero
	local cnt = 0
	for i = 1, math.min(#near, boots.Flowers) do
		local rec = near[i]
		local ck = colorKey(rec)
		local cm = genM * (ck == "Red" and redM or (ck == "Blue" and blueM or whiteM))
		local gained, col = ctx.harvestFlower(rec, mc * 0.5, cm)
		by[colorKey({ Color = col })] += gained
		total += gained
		avg += Vector3.new(rec.X, rec.BaseY + 2.2, rec.Z)
		cnt += 1
	end
	if cnt > 0 then
		avg /= cnt
		local addBag, toHoney = deposit(player, prof, total, false)
		if addBag > 0 then popup(player, avg, "+" .. addBag, dominant(by)) end
		if toHoney > 0 then popup(player, avg + Vector3.new(0, 1.2, 0), "+" .. toHoney, "Honey") end
	end
end

-- ======================================================================
function Combat.init(context, extModule, hooksTable)
	ctx, Ext, Hooks = context, extModule, hooksTable

	-- Применяем данные Wiki к каталогу (клиент берёт Cooldown из каталога)
	for name, st in pairs(TOOL_STATS) do
		local def = ctx.COLLECTORS[name]
		if def then
			if st.Cd then def.Cooldown = st.Cd end
			if st.Power then def.Power = st.Power end
			if st.RedMult then def.RedMult = (st.RedMult ~= 1) and st.RedMult or nil end
			if st.BlueMult then def.BlueMult = (st.BlueMult ~= 1) and st.BlueMult or nil end
			if st.WhiteMult then def.WhiteMult = (st.WhiteMult ~= 1) and st.WhiteMult or nil end
			if st.PollenMult then def.PollenMult = st.PollenMult end
			local cnt = st.N or ((st.W or 1) * (st.D or 1))
			if st.Shape == "Square" then cnt = (st.N or 1) ^ 2 end
			def.MaxPatches = cnt
			def.Mode = (st.Shape == "Circle" or st.Shape == "Square" or st.Shape == "Fullest") and "Around" or "Front"
			def.Pattern = st.Shape
			if st.Cd and st.Power then
				def.Desc = string.format("%s [Форма: %s, цветков: %d, пыльцы: %s, откат: %.2fс]", def.Desc or name, SHAPE_LABEL[st.Shape] or st.Shape, cnt, tostring(st.Power), st.Cd)
			end
		end
	end
	local hh = ctx.COLLECTORS["Honey Hammer"]
	if hh then
		hh.Cooldown = 0.6
		hh.Power = 24
		hh.MaxPatches = 0
		hh.Pattern = "Admin"
	end
	if ctx.BOOTS then
		for name, b in pairs(BOOT_STATS) do
			local def = ctx.BOOTS[name]
			if def then
				def.Desc = (def.Desc or name) .. string.format(" Сбор при ходьбе: +%d.%s", b.MC, b.GooTrail and " Goo-след 3×3." or "")
			end
		end
	end

	Hooks.swing = Combat.swing

	-- Ходьба + очистка Goo
	task.spawn(function()
		local acc = 0
		while true do
			task.wait(0.3)
			local now = os.clock()
			for player, prof in pairs(ctx.profiles) do
				local ok, err = pcall(walkTick, player, prof, now)
				if not ok then warn("[BeeSwormCombat] walkTick:", err) end
			end
			acc += 0.3
			if acc >= 1.2 then
				acc = 0
				for rec, g in pairs(gooPatches) do
					if now >= g.Expires or not (g.Part and g.Part.Parent) then
						if g.Part then g.Part:Destroy() end
						gooPatches[rec] = nil
						gooCount -= 1
					end
				end
			end
		end
	end)
end

return Combat
