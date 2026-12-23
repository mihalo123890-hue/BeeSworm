-- Fixed MeterHUDInit: syncs Honey & Pollen bars with CoreStats AND computes
-- real live Honey/sec & Pollen/sec (fixes the hardcoded "+100 HPS" / "100 per sec" bug).

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

local function commaFormat(n)
	n = math.floor(tonumber(n) or 0)
	local s = tostring(math.abs(n))
	local formatted = s:reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "")
	return (n < 0 and "-" or "") .. formatted
end

local function shortFormat(n)
	n = math.floor(tonumber(n) or 0)
	local abs = math.abs(n)
	if abs >= 1e9 then
		return string.format("%.1fB", n / 1e9)
	elseif abs >= 1e6 then
		return string.format("%.1fM", n / 1e6)
	elseif abs >= 1e4 then
		return string.format("%.1fK", n / 1e3)
	end
	return commaFormat(n)
end

local playerGui = LocalPlayer:WaitForChild("PlayerGui", 30)
local screenGui = playerGui and playerGui:WaitForChild("ScreenGui", 30)
local MeterHUD = screenGui and screenGui:WaitForChild("MeterHUD", 30)
if not MeterHUD then
	warn("[MeterHUDInit] MeterHUD not found")
	return
end

MeterHUD.Visible = true
MeterHUD.Position = UDim2.new(0.5, 0, 0, 4)

local HoneyMeter = MeterHUD:WaitForChild("HoneyMeter")
local PollenMeter = MeterHUD:WaitForChild("PollenMeter")
local HoneyBar = HoneyMeter:WaitForChild("Bar")
local PollenBar = PollenMeter:WaitForChild("Bar")

local HoneyLabel = HoneyBar:WaitForChild("TextLabel")
local HoneyPerSec = HoneyBar:FindFirstChild("PerSecLabel")
local PollenLabel = PollenBar:WaitForChild("TextLabel")
local PollenPerSec = PollenBar:FindFirstChild("PerSecLabel")
local PollenFill = PollenBar:FindFirstChild("FillBar")

local hTitle = HoneyMeter:FindFirstChild("TitleLabel")
if hTitle then hTitle.Text = "Honey" end
local pTitle = PollenMeter:FindFirstChild("TitleLabel")
if pTitle then pTitle.Text = "Pollen" end

-- Clear hardcoded Studio placeholder text immediately
if HoneyPerSec then
	HoneyPerSec.Text = ""
	HoneyPerSec.Visible = false
end
if PollenPerSec then
	PollenPerSec.Text = ""
	PollenPerSec.Visible = false
end

local CoreStats = LocalPlayer:WaitForChild("CoreStats", 60)
if not CoreStats then
	warn("[MeterHUDInit] CoreStats never appeared")
	return
end
local Honey = CoreStats:WaitForChild("Honey", 30)
local Pollen = CoreStats:WaitForChild("Pollen", 30)
local Capacity = CoreStats:WaitForChild("Capacity", 30)

local COLOR_EMPTY = Color3.fromRGB(65, 255, 134)
local COLOR_FULL = Color3.fromRGB(247, 0, 23)

-- Rolling 3-second gain trackers for real HPS & PPS
local WINDOW = 3.0
local honeySamples = {}
local pollenSamples = {}
local lastHoney = Honey.Value
local lastPollen = Pollen.Value

local function updateHoney()
	local cur = Honey.Value
	local delta = cur - lastHoney
	lastHoney = cur
	if delta > 0 then
		table.insert(honeySamples, { t = os.clock(), v = delta })
	end
	HoneyLabel.Text = commaFormat(cur)
end

local function updatePollen()
	local cur = math.max(0, Pollen.Value)
	local delta = cur - lastPollen
	lastPollen = cur
	if delta > 0 then
		table.insert(pollenSamples, { t = os.clock(), v = delta })
	end
	local cap = math.max(1, Capacity.Value)
	local ratio = math.clamp(cur / cap, 0, 1)
	PollenLabel.Text = commaFormat(cur) .. "/" .. commaFormat(cap)
	if PollenFill then
		PollenFill.Size = UDim2.new(ratio, 0, 1, 0)
		if ratio >= 1 then
			PollenFill.BackgroundColor3 = COLOR_FULL
		else
			PollenFill.BackgroundColor3 = COLOR_EMPTY:Lerp(COLOR_FULL, ratio * ratio * 0.9)
		end
	end
end

local function computeRate(samples, now)
	local sum = 0
	local writeIdx = 1
	for i = 1, #samples do
		local s = samples[i]
		if now - s.t <= WINDOW then
			sum += s.v
			samples[writeIdx] = s
			writeIdx += 1
		end
	end
	for i = writeIdx, #samples do
		samples[i] = nil
	end
	if sum <= 0 then
		return 0
	end
	return math.floor(sum / WINDOW + 0.5)
end

Honey:GetPropertyChangedSignal("Value"):Connect(updateHoney)
Pollen:GetPropertyChangedSignal("Value"):Connect(updatePollen)
Capacity:GetPropertyChangedSignal("Value"):Connect(updatePollen)

updateHoney()
updatePollen()

local accum = 0
RunService.Heartbeat:Connect(function(dt)
	accum += dt
	if accum < 0.25 then
		return
	end
	accum = 0
	local now = os.clock()
	local hps = computeRate(honeySamples, now)
	local pps = computeRate(pollenSamples, now)

	if HoneyPerSec then
		if hps > 0 then
			HoneyPerSec.Text = "(+" .. shortFormat(hps) .. "/s)"
			HoneyPerSec.Visible = true
		else
			HoneyPerSec.Text = ""
			HoneyPerSec.Visible = false
		end
	end
	if PollenPerSec then
		if pps > 0 then
			PollenPerSec.Text = "(+" .. shortFormat(pps) .. "/s)"
			PollenPerSec.Visible = true
		else
			PollenPerSec.Text = ""
			PollenPerSec.Visible = false
		end
	end
end)
