-- StarterPlayerScripts/BeeSwormHudClient (LocalScript)
--   * вертикальное вращение токенов (средняя скорость) + резкий взлёт при подборе
--   * панель баффов слева сверху (иконки слева направо) с вертикальной полупрозрачной подсказкой


local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- ======================================================================
-- Токены
-- ======================================================================
local SPIN_SPEED = 2.2 -- рад/с (≈ 1 оборот за 2.9 с – средняя скорость)
local tokens = {} -- [part] = { Base, Rot, Phase, Collected, T0 }

local function register(part)
	if not part:IsA("BasePart") or tokens[part] then return end
	if not part:GetAttribute("BSToken") then return end
	tokens[part] = {
		Base = part:GetAttribute("BSBase") or part.Position,
		Rot = part.CFrame.Rotation,
		Phase = math.random() * math.pi * 2,
		Collected = false,
		T0 = 0,
	}
	part:GetAttributeChangedSignal("BSCollected"):Connect(function()
		local t = tokens[part]
		if t and part:GetAttribute("BSCollected") and not t.Collected then
			t.Collected = true
			t.T0 = os.clock()
			t.From = part.Position
		end
	end)
	part.Destroying:Connect(function()
		tokens[part] = nil
	end)
end

local function hook(folder)
	for _, c in ipairs(folder:GetChildren()) do register(c) end
	folder.ChildAdded:Connect(function(c)
		task.defer(register, c)
		-- атрибуты могут прийти чуть позже
		task.delay(0.2, register, c)
	end)
end

task.spawn(function()
	local folder = Workspace:WaitForChild("Collectibles", 30)
	if folder then hook(folder) end
end)

RunService.RenderStepped:Connect(function()
	local now = os.clock()
	for part, t in pairs(tokens) do
		if not part.Parent then
			tokens[part] = nil
		elseif t.Collected then
			local k = now - t.T0
			-- резкий рывок вверх за 0.18 с, дальше плавно уплывает и растворяется
			local rise = (k < 0.18) and (k / 0.18) or 1
			rise = 1 - (1 - rise) ^ 3
			local height = 11 * rise + math.max(0, k - 0.18) * 1.2
			local spin = SPIN_SPEED * 3 * k
			part.CFrame = CFrame.new(t.From + Vector3.new(0, height, 0)) * CFrame.Angles(0, spin + t.Phase, 0) * t.Rot
			part.Transparency = math.clamp((k - 0.9) / 1.3, 0, 1)
			for _, d in ipairs(part:GetChildren()) do
				if d:IsA("Decal") then d.Transparency = part.Transparency end
			end
		else
			local bob = math.sin(now * 2.4 + t.Phase) * 0.3
			part.CFrame = CFrame.new(t.Base + Vector3.new(0, bob, 0)) * CFrame.Angles(0, now * SPIN_SPEED + t.Phase, 0) * t.Rot
		end
	end
end)

-- ======================================================================
-- Баффы
-- ======================================================================
local gui = Instance.new("ScreenGui")
gui.Name = "BeeSwormBuffBar"
gui.ResetOnSpawn = false
gui.DisplayOrder = 20
gui.IgnoreGuiInset = false
gui.Parent = playerGui

local bar = Instance.new("Frame")
bar.Name = "Bar"
bar.BackgroundTransparency = 1
bar.Position = UDim2.new(0, 8, 0, 8)
bar.Size = UDim2.new(1, -16, 0, 56)
bar.Parent = gui

local layout = Instance.new("UIListLayout")
layout.FillDirection = Enum.FillDirection.Horizontal
layout.HorizontalAlignment = Enum.HorizontalAlignment.Left
layout.VerticalAlignment = Enum.VerticalAlignment.Top
layout.Padding = UDim.new(0, 6)
layout.SortOrder = Enum.SortOrder.LayoutOrder
layout.Parent = bar

-- Вертикальная полупрозрачная подсказка
local tip = Instance.new("Frame")
tip.Name = "Tooltip"
tip.Visible = false
tip.ZIndex = 50
tip.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
tip.BackgroundTransparency = 0.45
tip.BorderSizePixel = 0
tip.Size = UDim2.fromOffset(120, 150)
tip.Parent = gui
Instance.new("UICorner", tip).CornerRadius = UDim.new(0, 8)
local tipText = Instance.new("TextLabel")
tipText.BackgroundTransparency = 1
tipText.Size = UDim2.new(1, -12, 1, -12)
tipText.Position = UDim2.fromOffset(6, 6)
tipText.TextColor3 = Color3.new(1, 1, 1)
tipText.Font = Enum.Font.GothamMedium
tipText.TextSize = 14
tipText.TextWrapped = true
tipText.TextXAlignment = Enum.TextXAlignment.Left
tipText.TextYAlignment = Enum.TextYAlignment.Top
tipText.ZIndex = 51
tipText.Parent = tip

local cards = {} -- [id] = { Frame, Time, Data, ExpiresAt }

local function fmtTime(s)
	s = math.max(0, math.ceil(s))
	if s >= 3600 then return string.format("%d:%02d:%02d", s // 3600, (s % 3600) // 60, s % 60) end
	return string.format("%d:%02d", s // 60, s % 60)
end

local function tipString(c)
	local d = c.Data
	local lines = { d.Name }
	if (d.Stacks or 1) > 1 then table.insert(lines, "Стаки: x" .. d.Stacks) end
	for _, l in ipairs(d.Lines or {}) do table.insert(lines, l) end
	table.insert(lines, "Осталось: " .. fmtTime(c.ExpiresAt - os.clock()))
	return table.concat(lines, "\n")
end

local hovered
local function makeCard(d)
	local f = Instance.new("Frame")
	f.Name = d.Id
	f.Size = UDim2.fromOffset(48, 48)
	f.BackgroundColor3 = Color3.new(d.Color[1], d.Color[2], d.Color[3])
	f.BackgroundTransparency = 0.35
	f.BorderSizePixel = 0
	Instance.new("UICorner", f).CornerRadius = UDim.new(0, 8)
	local stroke = Instance.new("UIStroke", f)
	stroke.Color = Color3.new(1, 1, 1)
	stroke.Transparency = 0.5
	local img = Instance.new("ImageLabel")
	img.BackgroundTransparency = 1
	img.Size = UDim2.new(1, -8, 1, -8)
	img.Position = UDim2.fromOffset(4, 4)
	img.Image = d.Icon or ""
	img.ScaleType = Enum.ScaleType.Fit
	img.Parent = f
	local stacks = Instance.new("TextLabel")
	stacks.Name = "Stacks"
	stacks.BackgroundTransparency = 1
	stacks.Size = UDim2.fromOffset(20, 14)
	stacks.Position = UDim2.new(1, -22, 1, -16)
	stacks.TextColor3 = Color3.new(1, 1, 1)
	stacks.TextStrokeTransparency = 0.3
	stacks.Font = Enum.Font.GothamBold
	stacks.TextSize = 12
	stacks.TextXAlignment = Enum.TextXAlignment.Right
	stacks.Parent = f
	local timeLbl = Instance.new("TextLabel")
	timeLbl.Name = "Time"
	timeLbl.BackgroundTransparency = 1
	timeLbl.Size = UDim2.new(1, 0, 0, 12)
	timeLbl.Position = UDim2.new(0, 0, 1, 1)
	timeLbl.TextColor3 = Color3.new(1, 1, 1)
	timeLbl.TextStrokeTransparency = 0.4
	timeLbl.Font = Enum.Font.GothamMedium
	timeLbl.TextSize = 11
	timeLbl.Parent = f

	local c = { Frame = f, Stacks = stacks, Time = timeLbl, Data = d, ExpiresAt = os.clock() + d.Remaining }
	f.MouseEnter:Connect(function() hovered = c end)
	f.MouseLeave:Connect(function() if hovered == c then hovered = nil end end)
	f.Parent = bar
	return c
end

local order = 0
local BuffsRemote
task.spawn(function()
	local remotes = ReplicatedStorage:WaitForChild("BeeSwormRemotes", 60)
	BuffsRemote = remotes and remotes:WaitForChild("BuffsRemote", 60)
	if not BuffsRemote then return end
	BuffsRemote.OnClientEvent:Connect(function(list)
		local seen = {}
		for _, d in ipairs(list) do
			seen[d.Id] = true
			local c = cards[d.Id]
			if not c then
				c = makeCard(d)
				order += 1
				c.Frame.LayoutOrder = order
				cards[d.Id] = c
			end
			c.Data = d
			c.ExpiresAt = os.clock() + d.Remaining
			c.Frame.BackgroundColor3 = Color3.new(d.Color[1], d.Color[2], d.Color[3])
			c.Stacks.Text = (d.Stacks or 1) > 1 and ("x" .. d.Stacks) or ""
		end
		for id, c in pairs(cards) do
			if not seen[id] then
				if hovered == c then hovered = nil end
				c.Frame:Destroy()
				cards[id] = nil
			end
		end
	end)
end)

RunService.RenderStepped:Connect(function()
	for _, c in pairs(cards) do
		c.Time.Text = fmtTime(c.ExpiresAt - os.clock())
	end
	if hovered and hovered.Frame.Parent then
		tipText.Text = tipString(hovered)
		local lineCount = select(2, tipText.Text:gsub("\n", "\n")) + 1
		local m = UserInputService:GetMouseLocation()
		local inset = game:GetService("GuiService"):GetGuiInset()
		tip.Size = UDim2.fromOffset(130, math.max(70, 28 + lineCount * 20 + math.floor(#tipText.Text / 18) * 16))
		tip.Position = UDim2.fromOffset(math.min(m.X + 14, workspace.CurrentCamera.ViewportSize.X - 140), m.Y - inset.Y + 18)
		tip.Visible = true
	else
		tip.Visible = false
	end
end)

-- ======================================================================
