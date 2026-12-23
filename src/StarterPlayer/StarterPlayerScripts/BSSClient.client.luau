-- StarterPlayer/StarterPlayerScripts/BSSClient (LocalScript)
-- 1) Кнопка «E | Claim Hive» при стойке на ClaimHiveCircle (как в Bee Swarm Simulator)
-- 2) Предмет в руке: рука прямая и держит инструмент, при ходьбе не машет; анимация копания
--    (замах вперёд-вверх, удар вниз в сторону цветов, наклон корпуса, искры пыльцы)

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")
local Debris = game:GetService("Debris")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

-- Локальное событие замаха (его вызывает исправленный playArmSwing в BeeSwormClient)
local localSwing = ReplicatedStorage:FindFirstChild("BSSLocalSwing")
if not localSwing then
	localSwing = Instance.new("BindableEvent")
	localSwing.Name = "BSSLocalSwing"
	localSwing.Parent = ReplicatedStorage
end

-- ======================================================================
-- 1. Claim Hive
-- ======================================================================
local remotes = ReplicatedStorage:WaitForChild("BSSRemotes", 60)
local claimRemote = remotes and remotes:WaitForChild("ClaimHive", 30)

local gui = Instance.new("ScreenGui")
gui.Name = "BSSClaimGui"
gui.ResetOnSpawn = false
gui.DisplayOrder = 30
gui.Parent = PlayerGui

local prompt = Instance.new("TextButton")
prompt.Name = "ClaimPrompt"
prompt.AutoButtonColor = false
prompt.Text = ""
prompt.BackgroundTransparency = 1
prompt.AnchorPoint = Vector2.new(0.5, 0)
prompt.Position = UDim2.new(0.5, 0, 0, 70)
prompt.Size = UDim2.fromOffset(250, 48)
prompt.Visible = false
prompt.Parent = gui

local bar = Instance.new("Frame")
bar.Name = "Bar"
bar.Position = UDim2.fromOffset(36, 6)
bar.Size = UDim2.fromOffset(214, 36)
bar.BackgroundColor3 = Color3.fromRGB(45, 120, 245)
bar.BackgroundTransparency = 0.35
bar.BorderSizePixel = 0
bar.ZIndex = 1
bar.Parent = prompt
local barCorner = Instance.new("UICorner")
barCorner.CornerRadius = UDim.new(0, 7)
barCorner.Parent = bar

local barText = Instance.new("TextLabel")
barText.BackgroundTransparency = 1
barText.Position = UDim2.fromOffset(18, 0)
barText.Size = UDim2.new(1, -18, 1, 0)
barText.Font = Enum.Font.FredokaOne
barText.Text = "Claim Hive"
barText.TextSize = 22
barText.TextColor3 = Color3.new(1, 1, 1)
barText.ZIndex = 2
barText.Parent = bar

local keySq = Instance.new("Frame")
keySq.Name = "Key"
keySq.Size = UDim2.fromOffset(48, 48)
keySq.BackgroundColor3 = Color3.fromRGB(150, 150, 150)
keySq.BorderSizePixel = 0
keySq.ZIndex = 3
keySq.Parent = prompt
local keyCorner = Instance.new("UICorner")
keyCorner.CornerRadius = UDim.new(0, 8)
keyCorner.Parent = keySq
local keyStroke = Instance.new("UIStroke")
keyStroke.Thickness = 4
keyStroke.Color = Color3.fromRGB(55, 55, 58)
keyStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
keyStroke.Parent = keySq
local keyText = Instance.new("TextLabel")
keyText.BackgroundTransparency = 1
keyText.Size = UDim2.fromScale(1, 1)
keyText.Font = Enum.Font.GothamBlack
keyText.Text = "E"
keyText.TextSize = 30
keyText.TextColor3 = Color3.fromRGB(48, 48, 52)
keyText.ZIndex = 4
keyText.Parent = keySq

local currentHive = nil

local function circleOf(hive)
	local plat = hive:FindFirstChild("Platform")
	return plat and (plat:FindFirstChild("ClaimHiveCircle") or plat:FindFirstChild("Circle"))
end

local function findClaimable()
	if LocalPlayer:GetAttribute("HiveName") then return nil end
	local char = LocalPlayer.Character
	local hrp = char and char:FindFirstChild("HumanoidRootPart")
	local folder = Workspace:FindFirstChild("Honeycombs")
	if not (hrp and folder) then return nil end
	for _, hive in ipairs(folder:GetChildren()) do
		if hive:IsA("Model") and hive:GetAttribute("OwnerUserId") == nil then
			local circle = circleOf(hive)
			if circle then
				local d = hrp.Position - circle.Position
				local radius = math.max(circle.Size.X, circle.Size.Y, circle.Size.Z) / 2
				if Vector3.new(d.X, 0, d.Z).Magnitude <= radius and math.abs(d.Y) < 14 then
					return hive.Name
				end
			end
		end
	end
	return nil
end

local function doClaim()
	if currentHive and claimRemote then
		claimRemote:FireServer(currentHive)
	end
end

prompt.MouseButton1Click:Connect(doClaim)
UserInputService.InputBegan:Connect(function(input, processed)
	if processed then return end
	if input.KeyCode == Enum.KeyCode.E and currentHive then doClaim() end
end)

local acc = 0
RunService.Heartbeat:Connect(function(dt)
	acc = acc + dt
	if acc < 0.1 then return end
	acc = 0
	currentHive = findClaimable()
	prompt.Visible = currentHive ~= nil
end)

-- ======================================================================
-- 2. Предмет в руке + анимация копания
-- ======================================================================
local HOLD = math.rad(90)
local RAISE = math.rad(105)
local STRIKE = math.rad(48)
local SWING_TIME = 0.40

local states = setmetatable({}, { __mode = "k" })

local function holdingCollector(char)
	for _, ch in ipairs(char:GetChildren()) do
		if ch:GetAttribute("BeeSwormGear") == "Collector" then return true end
	end
	return false
end

local function usingParachute(char)
	for _, ch in ipairs(char:GetChildren()) do
		if ch:GetAttribute("BeeSwormGear") == "Parachute" then return true end
	end
	return false
end

local function getMotors(char)
	
	local la = char:FindFirstChild("RightLowerArm")
	local hand = char:FindFirstChild("RightHand")
	local ut = char:FindFirstChild("UpperTorso")
	return {
		Shoulder = char:FindFirstChild("RightShoulder", true) or char:FindFirstChild("Right Shoulder", true),
		Elbow = la and la:FindFirstChild("RightElbow"),
		Wrist = hand and hand:FindFirstChild("RightWrist"),
		Waist = ut and ut:FindFirstChild("Waist"),
	}
end

local function burst(char)
	local hrp = char:FindFirstChild("HumanoidRootPart")
	if not hrp then return end
	local scale = char:GetScale()
	local front = hrp.Position + hrp.CFrame.LookVector * (4.2 * scale)
	local params = RaycastParams.new()
	params.FilterDescendantsInstances = { char }
	params.FilterType = Enum.RaycastFilterType.Exclude
	local hit = Workspace:Raycast(front + Vector3.new(0, 4, 0), Vector3.new(0, -14, 0), params)
	local pos = hit and hit.Position or (front - Vector3.new(0, 3, 0))
	local p = Instance.new("Part")
	p.Anchored = true
	p.CanCollide = false
	p.CanQuery = false
	p.CanTouch = false
	p.Transparency = 1
	p.Size = Vector3.new(1, 1, 1)
	p.Position = pos + Vector3.new(0, 0.4, 0)
	local e = Instance.new("ParticleEmitter")
	e.Rate = 0
	e.Texture = "rbxasset://textures/particles/sparkles_main.dds"
	e.Lifetime = NumberRange.new(0.45, 0.9)
	e.Speed = NumberRange.new(6, 13)
	e.SpreadAngle = Vector2.new(60, 60)
	e.EmissionDirection = Enum.NormalId.Top
	e.Acceleration = Vector3.new(0, -14, 0)
	e.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.5), NumberSequenceKeypoint.new(1, 0) })
	e.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1) })
	e.Color = ColorSequence.new(Color3.fromRGB(255, 244, 170), Color3.fromRGB(255, 205, 80))
	e.LightEmission = 0.6
	e.Parent = p
	p.Parent = Workspace
	e:Emit(14)
	Debris:AddItem(p, 1.6)
end

local function startSwing(char)
	local st = states[char]
	if not st then st = { Last = char:GetAttribute("BSSSwing") or 0, T0 = -10, Burst = true } states[char] = st end
	st.T0 = os.clock()
	st.Burst = false
end

localSwing.Event:Connect(function()
	local char = LocalPlayer.Character
	if not char then return end
	startSwing(char)
	states[char].LocalAt = os.clock()
end)

local function pose(char, st)
	local m = getMotors(char)
	if not m.Shoulder then return end
	local joint = m.Shoulder
	local basis
	if joint:IsA("Motor6D") then
		basis = joint.C0.Rotation
	elseif joint:IsA("AnimationConstraint") and joint.Attachment0 then
		basis = joint.Attachment0.CFrame.Rotation
	else
		return
	end
	local el = os.clock() - st.T0
	local a = el / SWING_TIME
	local shoulder, lean = HOLD, 0
	if a >= 0.59 and not st.Burst then st.Burst = true burst(char) end
	if a >= 0 and a < 1 then
		if a < 0.3 then
			local x = a / 0.3
			x = 1 - (1 - x) * (1 - x)
			shoulder = HOLD + (RAISE - HOLD) * x
			lean = 0.05 * x
		elseif a < 0.6 then
			local x = (a - 0.3) / 0.3
			x = x * x
			shoulder = RAISE + (STRIKE - RAISE) * x
			lean = 0.05 + (0.22 - 0.05) * x
			
		else
			local x = (a - 0.6) / 0.4
			x = x * x * (3 - 2 * x)
			shoulder = STRIKE + (HOLD - STRIKE) * x
			lean = 0.22 * (1 - x)
		end
	end
	-- Transform is in joint space, R6 and R15 have different shoulder bases.
	m.Shoulder.Transform = basis:Inverse() * CFrame.Angles(shoulder, 0, 0) * basis
	if m.Elbow then m.Elbow.Transform = CFrame.new() end
	if m.Wrist then m.Wrist.Transform = CFrame.new() end
	if m.Waist and lean ~= 0 then
		m.Waist.Transform = m.Waist.Transform * CFrame.Angles(-lean, 0, 0)
	end
end

RunService.PreSimulation:Connect(function()
	for _, plr in ipairs(Players:GetPlayers()) do
		local char = plr.Character
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		if hum and hum.Health > 0 and holdingCollector(char) and not usingParachute(char) then
			local st = states[char]
			if not st then
				st = { Last = char:GetAttribute("BSSSwing") or 0, T0 = -10, Burst = true }
				states[char] = st
			end
			local attr = char:GetAttribute("BSSSwing") or 0
			if attr ~= st.Last then
				st.Last = attr
				local recentLocal = plr == LocalPlayer and st.LocalAt and (os.clock() - st.LocalAt) < 1
				if not recentLocal then
					st.T0 = os.clock()
					st.Burst = false
				end
			end
			pose(char, st)
		end
	end
end)
