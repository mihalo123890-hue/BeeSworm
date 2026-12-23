-- LoadingWatchdog: safety net for the loading flow.
-- If the client's initial RetrievePlayerStats call was dropped (no server handler
-- bound at invoke time), ClientStatCache stays nil forever and the loading
-- screen never hides. This script re-requests the stats directly and injects
-- them into the cache, unblocking InitGui.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer

local ok, ClientStatCache = pcall(function()
	return require(ReplicatedStorage:WaitForChild("Client"):WaitForChild("Systems"):WaitForChild("ClientStatCache", 15))
end)

if not ok or type(ClientStatCache) ~= "table" then
	warn("[LoadingWatchdog] Could not load ClientStatCache: " .. tostring(ClientStatCache))
	return
end

-- Wait a bit to give the normal flow a chance.
task.wait(10)

if ClientStatCache.Peek and ClientStatCache.Peek() == nil then
	warn("[LoadingWatchdog] Stats still nil after 10s, re-requesting directly")
	local EventsFolder = ReplicatedStorage:FindFirstChild("Shared")
		and ReplicatedStorage.Shared:FindFirstChild("Network")
		and ReplicatedStorage.Shared.Network:FindFirstChild("Events")
	local remote = EventsFolder and EventsFolder:FindFirstChild("RetrievePlayerStats")
	if remote and remote:IsA("RemoteFunction") then
		local okInvoke, result = pcall(function()
			return remote:InvokeServer()
		end)
		if okInvoke and type(result) == "table" then
			ClientStatCache.FullReset(nil, result)
			print("[LoadingWatchdog] Injected stats into cache, InitGui should continue")
		else
			warn("[LoadingWatchdog] Direct invoke failed: " .. tostring(result))
		end
	else
		warn("[LoadingWatchdog] RetrievePlayerStats remote not found")
	end
end

-- Last resort: if the loading screen is still up after 45s, hide it so the
-- game is at least playable.
task.delay(45, function()
	local pg = LocalPlayer:FindFirstChild("PlayerGui")
	if pg then
		local loading = pg:FindFirstChild("LoadingScreenGui")
		if loading and loading:IsA("ScreenGui") and loading.Enabled then
			warn("[LoadingWatchdog] Loading screen still visible after 45s, force-hiding")
			loading.Enabled = false
		end
	end
end)