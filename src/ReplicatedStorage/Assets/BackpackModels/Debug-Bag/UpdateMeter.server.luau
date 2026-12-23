-- Live 3D Backpack Display updater: binds Display/Gui to the owning player's CoreStats.
local Players = game:GetService("Players")

local accessory = script.Parent
if not accessory then
	return
end

local function formatNumber(n)
	n = math.floor(tonumber(n) or 0)
	local s = tostring(math.abs(n))
	local out = s:reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "")
	return (n < 0 and "-" or "") .. out
end

local function tryBind()
	local character = accessory.Parent
	if not character or not character:IsA("Model") then
		return
	end
	local player = Players:GetPlayerFromCharacter(character)
	if not player then
		return
	end

	local display = accessory:FindFirstChild("Display", true)
	local gui = display and display:FindFirstChild("Gui")
	if not gui then
		return
	end

	local progressLabel = gui:FindFirstChild("ProgressLabel", true)
	local progressBar = gui:FindFirstChild("ProgressBar", true)
	local redBar = gui:FindFirstChild("RedBar", true)

	local coreStats = player:WaitForChild("CoreStats", 15)
	if not coreStats then
		return
	end
	local pollenVal = coreStats:WaitForChild("Pollen", 10)
	local capVal = coreStats:WaitForChild("Capacity", 10)
	if not (pollenVal and capVal) then
		return
	end

	local function refresh()
		local p = math.max(0, math.floor(pollenVal.Value))
		local c = math.max(1, math.floor(capVal.Value))
		local ratio = math.clamp(p / c, 0, 1)
		if progressLabel and progressLabel:IsA("TextLabel") then
			progressLabel.Text = formatNumber(p) .. " / " .. formatNumber(c)
		end
		if progressBar and progressBar:IsA("GuiObject") then
			progressBar.Size = UDim2.new(ratio, 0, progressBar.Size.Y.Scale > 0 and progressBar.Size.Y.Scale or 1, 0)
			if ratio >= 0.99 then
				progressBar.BackgroundColor3 = Color3.fromRGB(245, 55, 55)
			else
				progressBar.BackgroundColor3 = Color3.fromRGB(70, 230, 110):Lerp(Color3.fromRGB(245, 195, 45), ratio)
			end
		end
		if redBar and redBar:IsA("GuiObject") then
			redBar.Visible = (ratio >= 0.99)
		end
	end

	local c1 = pollenVal:GetPropertyChangedSignal("Value"):Connect(refresh)
	local c2 = capVal:GetPropertyChangedSignal("Value"):Connect(refresh)
	accessory.AncestryChanged:Connect(function(_, parent)
		if not parent then
			c1:Disconnect()
			c2:Disconnect()
		end
	end)
	refresh()
end

task.defer(tryBind)
