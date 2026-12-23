--[decompiled]
-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.SystemListenerInit
-- Decompile time: 0.28 ms

script:SetAttribute("Started", true)

local success, err = pcall(function() -- Line: 3
    require((((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("ClientScripts")):WaitForChild("Listeners")):WaitForChild("SystemListener"))
end)
script:SetAttribute("Loaded", success)

if not success then
    warn("[SystemListenerInit] Failed to load:", err)
end