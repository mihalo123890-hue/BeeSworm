--[decompiled]
-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.ActivatablesUpdates
-- Decompile time: 0.20 ms

local Activatables = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("WorldAndToys")):WaitForChild("Activatables"))

while true do
    Activatables.Update()
    wait(0.25)
end