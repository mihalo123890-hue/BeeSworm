--[decompiled]
-- Script path: game:GetService("StarterGui").Camera.Controllers.Default
-- Decompile time: 0.35 ms

local CameraTools = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("CameraTools"))
local Init = script:WaitForChild("Init")
local Update = script:WaitForChild("Update")

function Init.OnInvoke(a1, a2) -- Line: 4; upvalues: CameraTools (val)
    CameraTools.CameraType = "Custom"
end

function Update.OnInvoke(a1, a2) -- Line: 8
    if not a1.Character then
        if script.Parent.Shop.ActiveShop.Value ~= nil then
            return "Shop"
        end

        return
    end

    local Humanoid = a1.Character:FindFirstChild("Humanoid")

    if Humanoid == nil then
        return
    end

    a2.CameraSubject = Humanoid
end