--[decompiled]
-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.AlertBoxes
-- Decompile time: 0.16 ms

local AlertBoxes = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("AlertBoxes"))
AlertBoxes:Init()
print("[Server Version: 1.3]")

task.defer(function() -- Line: 7; upvalues: AlertBoxes (val)
    AlertBoxes:Push("[Server Version: 1.3]", nil, "Blue", true, true)
end)