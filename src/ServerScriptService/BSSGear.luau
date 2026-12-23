-- ServerScriptService/BSSGear (ModuleScript)
-- Подгонка новых предметов (Workspace.DebugTEST1: модели "...1" / "...TEST1") под игрока, руку и витрины магазинов.
--   * определяет «перед» предмета по геометрии (Face/Dome у масок, Display у рюкзаков, носок ботинка, голова инструмента)
--   * масштабирует под размер слота и размер персонажа (x1.5)
--   * собирает чистый Accessory: невидимый Handle + риг-аттачмент нужного слота
--   * заменяет шаблоны в Assets / Equipment.Accessories (то, что надевает BootstrapServer)
--   * заменяет витринные модели в магазинах (крупнее, ровно, лицом к игроку)
-- Все числа ниже — в «студах для персонажа масштаба 1», умножаются на CHARACTER_SCALE.

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")


local Gear = {}
local ctx, Core

local SLOT = {
	Backpack = { Att = "BodyBackAttachment", Dim = "Y", Size = 2.3, ShopMin = 3.6 },
	Mask = { Att = "FaceCenterAttachment", Dim = "X", Size = 2.45, ShopMin = 3.2 },
	Belt = { Att = "WaistCenterAttachment", Dim = "X", Size = 2.5, ShopMin = 3.6 },
	LeftGuard = { Att = "LeftShoulderAttachment", Dim = "Max", Size = 1.9, ShopMin = 3.0 },
	RightGuard = { Att = "RightShoulderAttachment", Dim = "Max", Size = 1.9, ShopMin = 3.0 },
	Boots = { Att = "LeftFootAttachment", Dim = "Z", Size = 1.5, ShopMin = 2.4 },
	Collector = { Att = "RightGripAttachment", Dim = "Max", Size = 4.2, ShopMin = 6.5 },
}

-- Src = имя в DebugTEST1, Target = имя шаблона, который ищет BootstrapServer
local SPECS = {
	{ Src = "StarterBackpack1", Target = "Pouch", Cat = "Backpack", Size = 1.9 },
	{ Src = "Porcelain Port-O-Hive1", Target = "Porcelain Port-O-Hive", Cat = "Backpack", Size = 2.9 },
	{ Src = "CoconutBag1", Target = "Coconut Canister", Cat = "Backpack", Size = 2.6 },
	{ Src = "Compressor", Target = "Compressor", Cat = "Backpack", Size = 2.6 },
	{ Src = "FireMask1", Target = "Fire Mask", Cat = "Mask" },
	{ Src = "DemonMask1", Target = "Demon Mask", Cat = "Mask" },
	{ Src = "BubbleMask1", Target = "Bubble Mask", Cat = "Mask" },
	{ Src = "Diamond Mask1", Target = "Diamond Mask", Cat = "Mask" },
	{ Src = "Gummy Mask1", Target = "Gummy Mask", Cat = "Mask" },
	{ Src = "Honey Mask1", Target = "Honey Mask", Cat = "Mask" },
	{ Src = "Honey HammerTEST1", Target = "Honey Hammer", Cat = "Collector", Size = 5.0 },
	{ Src = "Porcelain Dipper TEST1", Target = "Porcelain Dipper", Cat = "Collector", Size = 4.4 },
	{ Src = "Bubble Wand TEST1", Target = "Bubble Wand", Cat = "Collector", Size = 4.2 },
	{ Src = "Coconut Belt1", Target = "Coconut Belt", Cat = "Belt" },
	{ Src = "HoneyBelt1", Target = "Honeycomb Belt", Cat = "Belt" },
	{ Src = "Gummy Boots LR TEST1", Target = "Gummy Boots", Cat = "Boots" },
	{ Src = "Crimson Guard1", Target = "Crimson Guard", Cat = "LeftGuard" },
	{ Src = "Cobalt Guard1", Target = "Cobalt Guard", Cat = "RightGuard" },
}
Gear.SPECS = SPECS

-- Names deliberately match the reference rigs in Workspace.
local DUMMIES = {
	Pouch = "StarterBackPack", ["Coconut Canister"] = "CoconutBag",
	["Porcelain Port-O-Hive"] = "Porcelain Port-O-Hive",
	["Demon Mask"] = "DemonMask", ["Fire Mask"] = "FireMask", ["Bubble Mask"] = "LeftBubbleMask",
	["Honey Mask"] = "HoneyMask", ["Gummy Mask"] = "GummyMask", ["Diamond Mask"] = "DiamondMask",
	["Coconut Belt"] = "CoconutBelt", ["Honeycomb Belt"] = "HoneyCombBelt",
	["Gummy Boots"] = "GummyRandLBoots", ["Honey Hammer"] = "HonneyHammer",
	["Crimson Guard"] = "CobaltLandCrimsonRGuards", ["Cobalt Guard"] = "CobaltLandCrimsonRGuards",
}

local function referenceFrame(spec, side)
	local suffix = DUMMIES[spec.Target]
	local rig = suffix and Workspace:FindFirstChild("TestDummy" .. suffix)
	if not rig then return end
	if spec.Cat == "Collector" then
		return rig["Right Arm"].CFrame * CFrame.new(0, -1, 0) * CFrame.Angles(-math.pi/2, 0, 0), "Grip"
	elseif spec.Cat == "Boots" then
		return rig[side .. " Leg"].CFrame * CFrame.new(0, -1, 0), side .. "Foot"
	elseif spec.Cat == "Mask" then
		return rig.Head.CFrame, "Head"
	elseif spec.Cat == "Belt" then
		return rig.Torso.CFrame * CFrame.new(0, -1, 0), "Waist"
	end
	-- Guards stay on the shoulders even when the right arm swings.
	return rig.Torso.CFrame, "Torso"
end

-- ======================================================================
-- Геометрия
-- ======================================================================
local function lowerName(i) return string.lower(i.Name) end

local function collectParts(root)
	local list = {}
	if root:IsA("BasePart") then table.insert(list, root) end
	for _, d in ipairs(root:GetDescendants()) do
		if d:IsA("BasePart") then table.insert(list, d) end
	end
	return list
end

local function volume(p) return math.max(p.Size.X * p.Size.Y * p.Size.Z, 0.0001) end

local function centroid(parts, skip)
	local sum, w = Vector3.zero, 0
	for _, p in ipairs(parts) do
		if p ~= skip then
			local v = volume(p)
			sum = sum + p.Position * v
			w = w + v
		end
	end
	if w == 0 then return nil end
	return sum / w
end

local function bboxWorld(parts)
	local mn = Vector3.new(math.huge, math.huge, math.huge)
	local mx = Vector3.new(-math.huge, -math.huge, -math.huge)
	for _, p in ipairs(parts) do
		local h = p.Size * 0.5
		for sx = -1, 1, 2 do
			for sy = -1, 1, 2 do
				for sz = -1, 1, 2 do
					local v = p.CFrame:PointToWorldSpace(Vector3.new(h.X * sx, h.Y * sy, h.Z * sz))
					mn = Vector3.new(math.min(mn.X, v.X), math.min(mn.Y, v.Y), math.min(mn.Z, v.Z))
					mx = Vector3.new(math.max(mx.X, v.X), math.max(mx.Y, v.Y), math.max(mx.Z, v.Z))
				end
			end
		end
	end
	return mn, mx
end

local function rotFromTo(a, b)
	a, b = a.Unit, b.Unit
	local d = a:Dot(b)
	if d > 0.99999 then return CFrame.new() end
	if d < -0.99999 then
		local axis = a:Cross(Vector3.new(1, 0, 0))
		if axis.Magnitude < 0.01 then axis = a:Cross(Vector3.new(0, 0, 1)) end
		return CFrame.fromAxisAngle(axis.Unit, math.pi)
	end
	return CFrame.fromAxisAngle(a:Cross(b).Unit, math.acos(math.clamp(d, -1, 1)))
end

local function flat(v)
	return Vector3.new(v.X, 0, v.Z)
end

local function findNamed(parts, needle)
	for _, p in ipairs(parts) do
		if string.find(lowerName(p), needle, 1, true) then return p end
	end
	return nil
end

-- Куда у предмета «перед» (в мировых координатах исходной модели), только для носимых предметов
local function detectFront(cat, parts, bmin, bmax)
	local center = (bmin + bmax) / 2
	local fwd
	if cat == "Mask" then
		local face, dome = findNamed(parts, "face"), findNamed(parts, "dome")
		if face and dome then fwd = flat(face.Position - dome.Position) end
		if (not fwd or fwd.Magnitude < 0.15) and face then fwd = flat(face.Position - center) end
	elseif cat == "Backpack" then
		local disp = findNamed(parts, "display")
		if disp then
			local back = flat(disp.Position - center)
			if back.Magnitude > 0.15 then fwd = -back end
		end
	elseif cat == "Boots" then
		local c = centroid(parts)
		if c then
			local toe = flat(center - c) -- масса у голенища (пятка), носок — с противоположной стороны
			if toe.Magnitude > 0.04 then fwd = toe end
		end
	end
	if not fwd or fwd.Magnitude < 0.05 then return Vector3.new(0, 0, -1) end
	return fwd.Unit
end

-- Направление «головы» инструмента: от рукояти к остальной массе
local function detectHead(parts, handlePart)
	local c = centroid(parts, handlePart)
	local hc = handlePart and handlePart.Position or centroid(parts)
	if c and hc then
		local v = c - hc
		if v.Magnitude > 0.4 then return v.Unit end
	end
	local base = handlePart or parts[1]
	local sz = base.Size
	local axisLocal = Vector3.new(0, 1, 0)
	if sz.X >= sz.Y and sz.X >= sz.Z then axisLocal = Vector3.new(1, 0, 0)
	elseif sz.Z >= sz.Y and sz.Z >= sz.X then axisLocal = Vector3.new(0, 0, 1) end
	local dir = base.CFrame:VectorToWorldSpace(axisLocal)
	if c and (c - base.Position):Dot(dir) < 0 then dir = -dir end
	return dir
end

local function cleanClone(src, keepMeter)
	local clone = src:Clone()
	for _, d in ipairs(clone:GetDescendants()) do
		if d:IsA("LuaSourceContainer") then
			if not (keepMeter and d.Name == "UpdateMeter") then d:Destroy() end
		elseif d:IsA("Humanoid") or d:IsA("Weld") or d:IsA("WeldConstraint") or d:IsA("ManualWeld")
			or d:IsA("Motor6D") or d:IsA("Snap") or d:IsA("Glue") or d:IsA("Motor")
			or d:IsA("AlignPosition") or d:IsA("AlignOrientation") or d:IsA("BodyMover") or d:IsA("Attachment") and false then
			d:Destroy()
		end
	end
	return clone
end

local function scaleInstanceTree(root, k, pivotPos)
	for _, d in ipairs(root:GetDescendants()) do
		if d:IsA("BasePart") then
			local rot = d.CFrame - d.Position
			d.Size = d.Size * k
			d.CFrame = CFrame.new(pivotPos + (d.Position - pivotPos) * k) * rot
		elseif d:IsA("Attachment") then
			d.Position = d.Position * k
		elseif d:IsA("SpecialMesh") then
			d.Scale = d.Scale * k
			d.Offset = d.Offset * k
		end
	end
end

-- ======================================================================
-- Построение предмета
-- mode = "worn": возвращает Accessory;  mode = "display": возвращает Model (локальные CFrame относительно якоря)
-- ======================================================================
local function buildFrom(srcRoot, spec, mode, side)
	local slot = SLOT[spec.Cat]
	local reference, mount
	if mode == "worn" then reference, mount = referenceFrame(spec, side) end
	local clone = cleanClone(srcRoot, spec.Cat == "Backpack")
	local meter
	for _, d in ipairs(clone:GetDescendants()) do
		if d:IsA("LuaSourceContainer") and d.Name == "UpdateMeter" then meter = d end
	end
	if meter then meter.Parent = nil end

	-- Вынимаем все BasePart в плоскую модель, сохраняя мировые CFrame
	local parts = collectParts(clone)
	if #parts == 0 then return nil end
	local wrap = Instance.new("Model")
	local keep = {}
	for _, ch in ipairs(clone:GetChildren()) do table.insert(keep, ch) end
	for _, ch in ipairs(keep) do ch.Parent = wrap end
	parts = collectParts(wrap)
	for _, p in ipairs(parts) do
		p.Anchored = false
		p.CanCollide = false
		p.CanTouch = false
		p.CanQuery = false
		p.Massless = true
		if p.Name == "Handle" then p.Name = "OrigHandle" end
	end

	local bmin, bmax = bboxWorld(parts)
	local Rcf, anchorWorld

	if spec.Cat == "Collector" then
		local handlePart = findNamed(parts, "orighandle") or findNamed(parts, "base")
		local head = detectHead(parts, handlePart)
		local target = Vector3.yAxis
		if mode == "worn" and handlePart then
			head = handlePart.CFrame.UpVector
			mount = "Grip"
		end
		Rcf = rotFromTo(head, target)
		anchorWorld = handlePart and handlePart.Position or (bmin + bmax) / 2
	else
		local fwd = detectFront(spec.Cat, parts, bmin, bmax)
		Rcf = CFrame.lookAt(Vector3.zero, fwd):Inverse()
		anchorWorld = (bmin + bmax) / 2
	end

	-- Проход 1: поворот и габариты
	local local0 = {}
	local lmin = Vector3.new(math.huge, math.huge, math.huge)
	local lmax = Vector3.new(-math.huge, -math.huge, -math.huge)
	for _, p in ipairs(parts) do
		local cf = Rcf * p.CFrame
		local0[p] = cf
		local h = p.Size * 0.5
		for sx = -1, 1, 2 do
			for sy = -1, 1, 2 do
				for sz = -1, 1, 2 do
					local v = cf:PointToWorldSpace(Vector3.new(h.X * sx, h.Y * sy, h.Z * sz))
					lmin = Vector3.new(math.min(lmin.X, v.X), math.min(lmin.Y, v.Y), math.min(lmin.Z, v.Z))
					lmax = Vector3.new(math.max(lmax.X, v.X), math.max(lmax.Y, v.Y), math.max(lmax.Z, v.Z))
				end
			end
		end
	end
	local ext = lmax - lmin
	local anchorLocal = Rcf:PointToWorldSpace(anchorWorld)
	local lcenter = (lmin + lmax) / 2
	if mode == "worn" then
		if spec.Cat == "Backpack" then
			anchorLocal = Vector3.new(lcenter.X, lcenter.Y, lmin.Z) -- передняя грань прижата к спине
		elseif spec.Cat == "Boots" then
			anchorLocal = Vector3.new(lcenter.X, lmin.Y + 0.05, lcenter.Z)
		elseif spec.Cat ~= "Collector" then
			anchorLocal = lcenter
		end
	else
		anchorLocal = lcenter
	end

	-- Масштаб
	local refExtent
	if slot.Dim == "X" then refExtent = ext.X
	elseif slot.Dim == "Y" then refExtent = ext.Y
	elseif slot.Dim == "Z" then refExtent = ext.Z
	else refExtent = math.max(ext.X, ext.Y, ext.Z) end
	refExtent = math.max(refExtent, 0.05)
	local k
	local charScale = Core and Core.CHARACTER_SCALE or 1.5
	if mode == "worn" then
		k = ((spec.Size or slot.Size) * charScale) / refExtent
	else
		k = math.max(spec.ShopSize or slot.ShopMin, spec.DisplayTarget or 0) / refExtent
	end
	if reference then k = charScale end
	local finals = {}
	for _, p in ipairs(parts) do
		local rel = reference and reference:ToObjectSpace(p.CFrame) or CFrame.new(-anchorLocal) * local0[p]
		finals[p] = CFrame.new(rel.Position * k) * rel.Rotation
	end
	for _, d in ipairs(wrap:GetDescendants()) do
		if d:IsA("BasePart") then
			d.Size = d.Size * k
		elseif d:IsA("Attachment") then
			d.Position = d.Position * k
		elseif d:IsA("SpecialMesh") then
			d.Scale = d.Scale * k
			d.Offset = d.Offset * k
		end
	end
	for p, cf in pairs(finals) do p.CFrame = cf end

	if mode == "display" then
		wrap.Name = spec.Target
		return wrap, k, ext * k
	end

	-- Носимый Accessory: Handle в нуле, аттачмент слота с единичным CFrame
	local acc = Instance.new("Accessory")
	acc.Name = (side and (spec.Target .. " " .. side)) or spec.Target
	local handle = Instance.new("Part")
	handle.Name = "Handle"
	handle.Size = Vector3.new(0.3, 0.3, 0.3)
	handle.Transparency = 1
	handle.CanCollide = false
	handle.CanTouch = false
	handle.CanQuery = false
	handle.Massless = true
	handle.CFrame = CFrame.new()
	local attName = slot.Att
	if spec.Cat == "Boots" then
		attName = (side == "Left") and "LeftFootAttachment" or "RightFootAttachment"
	end
	local att = Instance.new("Attachment")
	att.Name = attName
	att.CFrame = CFrame.new()
	att.Parent = handle
	handle.Parent = acc
	for _, ch in ipairs(wrap:GetChildren()) do ch.Parent = acc end
	if meter then meter.Parent = acc end
	if mount then acc:SetAttribute("BSSMount", mount) end
	acc:SetAttribute("BSSBaked", true)
	return acc
end

-- ======================================================================
-- Установка шаблонов
-- ======================================================================
local function assets() return ReplicatedStorage:FindFirstChild("Assets") end

local function accessoriesFolder()
	local g = ReplicatedStorage:FindFirstChild("Game")
	local e = g and g:FindFirstChild("Equipment")
	return e and e:FindFirstChild("Accessories")
end

local function templateParents(cat, target)
	local list = {}
	local a = assets()
	if cat == "Collector" then
		local f = a and a:FindFirstChild("CollectorModels")
		if f then table.insert(list, f) end
	elseif cat == "Backpack" then
		local f = a and a:FindFirstChild("BackpackModels")
		if f and f:FindFirstChild(target) then table.insert(list, f) end
		local acc = accessoriesFolder()
		if acc and acc:FindFirstChild(target) then table.insert(list, acc) end
		if #list == 0 and f then table.insert(list, f) end
	else
		local f = accessoriesFolder()
		if f then table.insert(list, f) end
	end
	return list
end

local function sourceFolder()
	local f = Workspace:FindFirstChild("DebugTEST1")
	if f then return f end
	local a = assets()
	return a and a:FindFirstChild("UserGear")
end

local function buildTemplate(spec, src)
	if spec.Cat == "Boots" then
		local folder = Instance.new("Folder")
		local sides = {}
		for _, d in ipairs(src:GetDescendants()) do
			if d:IsA("Accessory") then table.insert(sides, d) end
		end
		if #sides == 0 then sides = src:GetChildren() end
		for _, s in ipairs(sides) do
			local nm = string.lower(s.Name)
			local side = string.find(nm, "left", 1, true) and "Left" or "Right"
			local acc = buildFrom(s, spec, "worn", side)
			if acc then acc.Parent = folder end
		end
		folder:SetAttribute("BSSBaked", true)
		if #folder:GetChildren() == 0 then folder:Destroy() return nil end
		return folder
	end
	return buildFrom(src, spec, "worn")
end

local function installSpec(spec, src)
	local ok, err = pcall(function()
		local built = buildTemplate(spec, src)
		if not built then return end
		for _, parent in ipairs(templateParents(spec.Cat, spec.Target)) do
			local old = parent:FindFirstChild(spec.Target)
			local b = built:Clone()
			-- Рюкзак: сохраняем скрипт-счётчик заполнения из старого шаблона
			if old and spec.Cat == "Backpack" and not b:FindFirstChild("UpdateMeter", true) then
				local m = old:FindFirstChild("UpdateMeter", true)
				if m and b:FindFirstChild("Display", true) then m:Clone().Parent = b end
			end
			if old then old:Destroy() end
			b.Name = spec.Target
			b.Parent = parent
		end
	end)
	if not ok then warn("[BSSGear] install", spec.Target, err) end
end

-- Старые (не заменённые) шаблоны тоже увеличиваем под персонажа x1.5, чтобы всё было пропорционально
local function bakeLegacy()
	local k = Core and Core.CHARACTER_SCALE or 1.5
	local function bake(inst)
		if inst:GetAttribute("BSSBaked") then return end
		inst:SetAttribute("BSSBaked", true)
		if inst:IsA("Folder") then
			for _, ch in ipairs(inst:GetChildren()) do bake(ch) end
			return
		end
		local origin = inst:FindFirstChild("Handle", true)
		local pivot = (origin and origin:IsA("BasePart")) and origin.Position or Vector3.zero
		if inst:IsA("BasePart") then pivot = inst.Position end
		pcall(function()
			if inst:IsA("BasePart") then
				inst.Size = inst.Size * k
			end
			scaleInstanceTree(inst, k, pivot)
		end)
	end
	local a = assets()
	for _, name in ipairs({ "BackpackModels", "CollectorModels", "ParachuteModels" }) do
		local f = a and a:FindFirstChild(name)
		if f then for _, ch in ipairs(f:GetChildren()) do bake(ch) end end
	end
	local acc = accessoriesFolder()
	if acc then for _, ch in ipairs(acc:GetChildren()) do bake(ch) end end
end

-- ======================================================================
-- Витрины в магазинах
-- ======================================================================
local function underHumanoidOrNPC(inst)
	local p = inst.Parent
	while p and p ~= Workspace do
		if p.Name == "NPCs" or p.Name == "DebugTEST1" then return true end
		if p:IsA("Model") and p:FindFirstChildOfClass("Humanoid") then return true end
		p = p.Parent
	end
	return false
end

local function replaceDisplays(src, byTarget)
	local found = {}
	for _, d in ipairs(Workspace:GetDescendants()) do
		if (d:IsA("Accessory") or d:IsA("Tool") or d:IsA("Model")) and d.Parent ~= Workspace then
			local spec = byTarget[d.Name]
			if spec and not underHumanoidOrNPC(d) and not d:GetAttribute("BSSDisplay") then
				table.insert(found, { Inst = d, Spec = spec })
			end
		end
	end
	for _, f in ipairs(found) do
		local d, spec = f.Inst, f.Spec
		pcall(function()
			local srcItem = src:FindFirstChild(spec.Src)
			if not srcItem then return end
			local oldParts = collectParts(d)
			if #oldParts == 0 then return end
			local omin, omax = bboxWorld(oldParts)
			local oldMax = math.max(omax.X - omin.X, omax.Y - omin.Y, omax.Z - omin.Z)
			local center = (omin + omax) / 2
			local handle = d:FindFirstChild("Handle")
			local rot = CFrame.new()
			if handle and handle:IsA("BasePart") then rot = handle.CFrame - handle.Position end
			local dspec = {}
			for k2, v in pairs(spec) do dspec[k2] = v end
			dspec.DisplayTarget = math.min(oldMax, 9)
			local built
			if spec.Cat == "Boots" then
				built = Instance.new("Model")
				built.Name = spec.Target
				local lefts = {}
				for _, s in ipairs(srcItem:GetDescendants()) do
					if s:IsA("Accessory") then table.insert(lefts, s) end
				end
				for _, s in ipairs(lefts) do
					local m = buildFrom(s, dspec, "display")
					if m then
						local isLeft = string.find(string.lower(s.Name), "left", 1, true) ~= nil
						for _, p in ipairs(m:GetDescendants()) do
							if p:IsA("BasePart") then p.CFrame = CFrame.new(isLeft and -1.1 or 1.1, 0, 0) * p.CFrame end
						end
						for _, ch in ipairs(m:GetChildren()) do ch.Parent = built end
					end
				end
			else
				built = buildFrom(srcItem, dspec, "display")
			end
			if not built then return end
			local parent = d.Parent
			local name = d.Name
			d:Destroy()
			for _, p in ipairs(built:GetDescendants()) do
				if p:IsA("BasePart") then
					p.CFrame = CFrame.new(center) * rot * p.CFrame
					p.Anchored = true
					p.CanCollide = false
				end
			end
			built.Name = name
			built:SetAttribute("BSSDisplay", true)
			built.Parent = parent
		end)
	end
end

-- ======================================================================
-- API
-- ======================================================================
-- Shaft directions measured in the original grip frames. Align shafts, not asymmetric blades.
local SHAFT = {
	Scooper = Vector3.new(0,-0.10,-1), ["Golden Rake"] = Vector3.new(0,-0.14,-1),
	["Super-Scooper"] = Vector3.new(0,2.39,-2.10), Vacuum = Vector3.new(0,-3.1,-1.2),
	["Spark Staff"] = -Vector3.zAxis,
	Clippers = Vector3.new(0.1,1,0.14), Scissors = Vector3.new(0.1,1,0.14),
	["Petal Wand"] = Vector3.new(0,6.09,3.37), ["Tide Popper"] = Vector3.new(2.54,7.99,-2.7),
	["Dark Scythe"] = Vector3.new(3.40,3.79,2.93), ["Sticker-Seeker"] = Vector3.new(0.47,3.24,0),
}
local FORWARD = { Scooper = true, ["Super-Scooper"] = true, ["Golden Rake"] = true,
	Vacuum = true, Clippers = true, Scissors = true, ["Spark Staff"] = true }

local function alignTools()
	for _, tool in ipairs(assets().CollectorModels:GetChildren()) do
		if tool:GetAttribute("BSSMount") then continue end
		local handle = tool:FindFirstChild("Handle")
		local grip = handle and handle:FindFirstChild("RightGripAttachment")
		if not grip then continue end
		local dir = FORWARD[tool.Name] and -Vector3.zAxis or Vector3.yAxis
		local align = rotFromTo(SHAFT[tool.Name] or Vector3.yAxis, dir)
		grip.CFrame = grip.CFrame * align:Inverse()
		tool:SetAttribute("BSSMount", "Grip")
	end
end

function Gear.init(context, core)
	ctx, Core = context, core
	local src = sourceFolder()
	-- сначала увеличиваем старые шаблоны (мы потом их заменим новыми там, где есть DebugTEST1)
	pcall(bakeLegacy)
	if not src then
		warn("[BSSGear] Не найдена папка Workspace.DebugTEST1 – новые предметы не установлены")
		return
	end
	local byTarget = {}
	for _, spec in ipairs(SPECS) do
		local s = src:FindFirstChild(spec.Src)
		if s then
			installSpec(spec, s)
			byTarget[spec.Target] = spec
		else
			warn("[BSSGear] нет предмета в DebugTEST1:", spec.Src)
		end
	end
	alignTools()
	task.defer(function()
		local ok, err = pcall(replaceDisplays, src, byTarget)
		if not ok then warn("[BSSGear] displays:", err) end
	end)
end

return Gear
