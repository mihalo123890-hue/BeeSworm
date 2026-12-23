--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Client.Animation.Ragdoll
-- Decompile time: 0.31 ms

local v1 = {}
game:GetService("Players")

local RunService = game:GetService("RunService")
game:GetService("CollectionService")
game:GetService("StarterGui")
require(script:WaitForChild("RigTypes"))

if RunService:IsServer() then
    return
end

script:WaitForChild("Event").OnClientEvent:Connect(function(a1, a2, a3) -- Line: 8
    local Head = a1 and a2:FindFirstChild("Head")

    if Head then
        workspace.CurrentCamera.CameraSubject = Head
    end

    a3:ChangeState(Enum.HumanoidStateType.Physics)
end)

function v1.Activate(a1) -- Line: 15
    error("Ragdoll::Activate cannot be used from the client", 2)
end

function v1.SetPlayerDefault(a1) -- Line: 18
    error("Ragdoll::SetPlayerDefault cannot be used from the client", 2)
end

return v1