-- Bulletproof GearAttachmentManager v2:
--   * Captures exact part offsets relative to Handle BEFORE modifying anything
--   * Removes ALL pre-existing Welds, WeldConstraints, AlignPositions, BodyMovers, and broken scripts
--     (fixes invisible collectors, Porcelain Dipper missing parts, and spawn flinging under the map!)
--   * Uses rigid explicit Welds (C0 = offset) built BEFORE parenting to the character
--   * Supports ALL equipment slots (Collectors, Backpacks, Masks, Boots, Guards, Belts, Parachutes)
--     on BOTH R15 and R6 avatars!

local GearAttachmentManager = {}

local R6_FALLBACKS = {
	RightGripAttachment = { Part = "Right Arm", C0 = CFrame.new(0, -1, 0) * CFrame.Angles(-math.pi / 2, 0, 0) },
	BodyBackAttachment = { Part = "Torso", C0 = CFrame.new(0, 0, 0.5) },
	HairAttachment = { Part = "Head", C0 = CFrame.new(0, 0.6, 0) },
	HatAttachment = { Part = "Head", C0 = CFrame.new(0, 0.6, 0) },
	FaceFrontAttachment = { Part = "Head", C0 = CFrame.new(0, 0, -0.6) },
	WaistCenterAttachment = { Part = "Torso", C0 = CFrame.new(0, -0.8, 0) },
	WaistRigAttachment = { Part = "Torso", C0 = CFrame.new(0, -0.8, 0) },
	LeftShoulderAttachment = { Part = "Left Arm", C0 = CFrame.new(0, 0.75, 0) },
	RightShoulderAttachment = { Part = "Right Arm", C0 = CFrame.new(0, 0.75, 0) },
	LeftAnkleRigAttachment = { Part = "Left Leg", C0 = CFrame.new(0, -0.75, 0) },
	RightAnkleRigAttachment = { Part = "Right Leg", C0 = CFrame.new(0, -0.75, 0) },
}

local R15_FALLBACKS = {
	RightGripAttachment = { Part = "RightHand", C0 = CFrame.new(0, -0.1, 0) * CFrame.Angles(-math.pi / 2, 0, 0) },
	BodyBackAttachment = { Part = "UpperTorso", C0 = CFrame.new(0, 0, 0.5) },
	HairAttachment = { Part = "Head", C0 = CFrame.new(0, 0.6, 0) },
	HatAttachment = { Part = "Head", C0 = CFrame.new(0, 0.6, 0) },
	WaistCenterAttachment = { Part = "LowerTorso", C0 = CFrame.new(0, 0, 0) },
	WaistRigAttachment = { Part = "LowerTorso", C0 = CFrame.new(0, 0, 0) },
	LeftShoulderAttachment = { Part = "LeftUpperArm", C0 = CFrame.new(0, 0.45, 0) },
	RightShoulderAttachment = { Part = "RightUpperArm", C0 = CFrame.new(0, 0.45, 0) },
	LeftAnkleRigAttachment = { Part = "LeftFoot", C0 = CFrame.new(0, 0, 0) },
	RightAnkleRigAttachment = { Part = "RightFoot", C0 = CFrame.new(0, 0, 0) },
}

local function findHandle(inst)
	-- 1. Direct child named "Handle" that owns an Attachment (handles Super-Scooper's nested Shovel/Handle!)
	for _, ch in ipairs(inst:GetChildren()) do
		if ch.Name == "Handle" and ch:IsA("BasePart") then
			if ch:FindFirstChildWhichIsA("Attachment") then
				return ch
			end
		end
	end
	local direct = inst:FindFirstChild("Handle")
	if direct and direct:IsA("BasePart") then
		return direct
	end
	-- 2. Any descendant BasePart holding a standard Roblox rig Attachment
	for _, d in ipairs(inst:GetDescendants()) do
		if d:IsA("BasePart") then
			for _, att in ipairs(d:GetChildren()) do
				if att:IsA("Attachment") and (R6_FALLBACKS[att.Name] or R15_FALLBACKS[att.Name]) then
					return d
				end
			end
		end
	end
	local deep = inst:FindFirstChild("Handle", true)
	if deep and deep:IsA("BasePart") then
		return deep
	end
	if inst:IsA("Model") and inst.PrimaryPart then
		return inst.PrimaryPart
	end
	return inst:FindFirstChildWhichIsA("BasePart", true)
end

local function findPrimaryAttachment(handle)
	-- Prefer known rig attachment names over cosmetic TrailAttach / OrbAttach
	for _, att in ipairs(handle:GetChildren()) do
		if att:IsA("Attachment") and (R6_FALLBACKS[att.Name] or R15_FALLBACKS[att.Name]) then
			return att
		end
	end
	for _, att in ipairs(handle:GetChildren()) do
		if att:IsA("Attachment") and string.sub(att.Name, -10) == "Attachment" then
			return att
		end
	end
	return nil
end

local function captureOffsets(inst, handle)
	local layout = {}
	local invHandle = handle.CFrame:Inverse()
	for _, d in ipairs(inst:GetDescendants()) do
		if d:IsA("BasePart") and d ~= handle then
			table.insert(layout, {
				Part = d,
				Offset = invHandle * d.CFrame,
			})
		end
	end
	return layout
end

local function stripBrokenConstraintsAndPhysics(inst)
	for _, d in ipairs(inst:GetDescendants()) do
		if d:IsA("Weld")
			or d:IsA("ManualWeld")
			or d:IsA("WeldConstraint")
			or d:IsA("Snap")
			or d:IsA("Glue")
			or d:IsA("Motor")
			or d:IsA("Motor6D")
			or d:IsA("AlignPosition")
			or d:IsA("AlignOrientation")
			or d:IsA("BodyMover")
		then
			d:Destroy()
		elseif d:IsA("Script") and d.Name ~= "UpdateMeter" then
			-- Disable broken dump helper scripts like Tide Popper's OrbNetworkOwner
			d.Disabled = true
		elseif d:IsA("BasePart") then
			d.Anchored = false
			d.CanCollide = false
			d.CanTouch = false
			d.CanQuery = false
			d.Massless = true
		end
	end
end

local function resolveTargetAttach(character, handle, attNameHint, mount)
	if mount then
		local torso = character:FindFirstChild("Torso")
		local scale = character:GetScale()
		if mount == "Grip" then
			local hand = character:FindFirstChild("RightHand") or character:FindFirstChild("Right Arm")
			if not hand then return end
			local grip = hand:FindFirstChild("RightGripAttachment")
			local pos = grip and grip.Position or Vector3.new(0, -hand.Size.Y/2, 0)
			local att = handle:FindFirstChild("RightGripAttachment")
			return hand, CFrame.new(pos) * CFrame.Angles(-math.pi/2, 0, 0), att and att.CFrame or CFrame.identity
		elseif mount == "Head" then
			return character:FindFirstChild("Head"), CFrame.identity, CFrame.identity
		elseif mount == "Torso" then
			local upper = torso or character:FindFirstChild("UpperTorso")
			return upper, CFrame.new(0, upper.Size.Y/2 - scale, 0), CFrame.identity
		end
		local part
		if mount == "Waist" then
			part = torso or character:FindFirstChild("LowerTorso")
		else
			part = character:FindFirstChild(mount) or character:FindFirstChild((mount:gsub("Foot", " Leg")))
		end
		if part then return part, CFrame.new(0, -part.Size.Y/2, 0), CFrame.identity end
	end
	local handleAtt = findPrimaryAttachment(handle)
	local attName = (handleAtt and handleAtt.Name) or attNameHint

	-- 1. Try exact matching Attachment on the character (works on R15 and R6 when present!)
	if attName then
		local charAtt = character:FindFirstChild(attName, true)
		if charAtt and charAtt:IsA("Attachment") and charAtt.Parent and charAtt.Parent:IsA("BasePart") then
			local c1 = handleAtt and handleAtt.CFrame or CFrame.new()
			return charAtt.Parent, charAtt.CFrame, c1
		end
	end

	-- 2. Try R15 / R6 explicit body-part fallbacks
	local fbList = { R15_FALLBACKS[attName], R6_FALLBACKS[attName] }
	for _, fb in ipairs(fbList) do
		if fb then
			local bodyPart = character:FindFirstChild(fb.Part)
			if bodyPart and bodyPart:IsA("BasePart") then
				local c1 = handleAtt and handleAtt.CFrame or CFrame.new()
				return bodyPart, fb.C0, c1
			end
		end
	end

	-- 3. Generic fallback by slot heuristic
	local torso = character:FindFirstChild("UpperTorso") or character:FindFirstChild("Torso")
	if torso and torso:IsA("BasePart") then
		return torso, CFrame.new(0, 0, 0.5), CFrame.new()
	end
	return nil, nil, nil
end

function GearAttachmentManager.Prepare(inst)
	if typeof(inst) ~= "Instance" then
		return inst
	end
	local handle = findHandle(inst)
	if not handle then
		return inst
	end
	local layout = captureOffsets(inst, handle)
	stripBrokenConstraintsAndPhysics(inst)
	for _, entry in ipairs(layout) do
		local p = entry.Part
		if p and p.Parent then
			p.CFrame = handle.CFrame * entry.Offset
			local w = Instance.new("Weld")
			w.Name = "GearRigidWeld"
			w.Part0 = handle
			w.Part1 = p
			w.C0 = entry.Offset
			w.C1 = CFrame.new()
			w.Parent = p
		end
	end
	return inst
end

function GearAttachmentManager.Attach(target, item, attNameHint)
	if typeof(item) ~= "Instance" then
		return false
	end

	local character = nil
	if typeof(target) == "Instance" then
		if target:IsA("Humanoid") then
			character = target.Parent
		elseif target:IsA("Model") then
			character = target
		end
	end
	if not character then
		return false
	end

	-- Support Folders containing multiple Accessories (like Boots: Left Boot + Right Boot!)
	if item:IsA("Folder") then
		local okAny = false
		for _, ch in ipairs(item:GetChildren()) do
			if ch:IsA("Accessory") or ch:IsA("Model") then
				if GearAttachmentManager.Attach(character, ch, attNameHint) then
					okAny = true
				end
			end
		end
		return okAny
	end

	local handle = findHandle(item)
	if not handle then
		return false
	end

	-- Step 1: Snapshot exact relative CFrames BEFORE stripping any old welds/constraints
	local layout = captureOffsets(item, handle)

	-- Step 2: Strip ALL old Welds / WeldConstraints / AlignPositions & set Massless/NoCollide
	stripBrokenConstraintsAndPhysics(item)

	-- Step 3: Resolve target character body part & attachment C0/C1
	local bodyPart, c0, c1 = resolveTargetAttach(character, handle, attNameHint, item:GetAttribute("BSSMount"))
	if not bodyPart then
		return false
	end

	-- Step 4: Position Handle AND all child parts rigidly BEFORE parenting to character
	--         (eliminates 100% of physics flinging / falling under the map!)
	local targetHandleCF = bodyPart.CFrame * c0 * c1:Inverse()
	handle.CFrame = targetHandleCF
	for _, entry in ipairs(layout) do
		local p = entry.Part
		if p and p.Parent then
			p.CFrame = targetHandleCF * entry.Offset
			local w = Instance.new("Weld")
			w.Name = "GearRigidWeld"
			w.Part0 = handle
			w.Part1 = p
			w.C0 = entry.Offset
			w.C1 = CFrame.new()
			w.Parent = p
		end
	end

	-- Step 5: Parent to character and create the single AccessoryWeld to the body part
	local accWeld = Instance.new("Weld")
	accWeld.Name = "AccessoryWeld"
	accWeld.Part0 = bodyPart
	accWeld.Part1 = handle
	accWeld.C0 = c0
	accWeld.C1 = c1
	accWeld.Parent = handle
	item.Parent = character

	return true
end

function GearAttachmentManager.AttachAll(target, obj, attNameHint)
	if typeof(obj) == "table" then
		local allOk = true
		for _, item in ipairs(obj) do
			if not GearAttachmentManager.AttachAll(target, item, attNameHint) then
				allOk = false
			end
		end
		return allOk
	end
	return GearAttachmentManager.Attach(target, obj, attNameHint)
end

return GearAttachmentManager
