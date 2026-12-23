--[decompiled]
-- Script path: game:GetService("StarterGui").Camera.Controllers.Freeze
-- Decompile time: 0.36 ms

local CameraTools = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("CameraTools"))
local Init = script:WaitForChild("Init")
local Update = script:WaitForChild("Update")

function Init.OnInvoke(a1, a2) -- Line: 4; upvalues: CameraTools (val)
    CameraTools.CameraType = "Custom"
end

function Update.OnInvoke(a1, a2) -- Line: 8
end

function Init.OnInvoke(a1, a2) -- Line: 9
    require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("LocalCameraTools")).DisablePlayerMovement()
end

function script.Close.OnInvoke(a1, a2) -- Line: 12
    require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("LocalCameraTools")).EnablePlayerMovement()
end