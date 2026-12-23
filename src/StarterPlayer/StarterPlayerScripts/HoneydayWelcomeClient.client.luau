--[decompiled]
-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.HoneydayWelcomeClient
-- Decompile time: 0.54 ms

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer
local HoneydayWelcome = ReplicatedStorage:WaitForChild("HoneydayWelcome")

local function getOnett() -- Line: 8
    local NPCs = workspace:FindFirstChild("NPCs")
    return NPCs and NPCs:FindFirstChild("Onett")
end

HoneydayWelcome.OnClientEvent:Connect(function() -- Line: 13; upvalues: LocalPlayer (val)
    task.spawn(function() -- Line: 14; upvalues: LocalPlayer (upval)
        task.wait(1)

        local Camera = LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("Camera")
        local ActiveNPC = (Camera:WaitForChild("Controllers")):WaitForChild("NPC"):WaitForChild("ActiveNPC")
        local v1 = Camera:FindFirstChild("CamState")
        local NPCs = workspace:FindFirstChild("NPCs")
        local v2 = NPCs and NPCs:FindFirstChild("Onett")

        if v2 and not ActiveNPC.Value then
            if v1 then
                v1.Value = "NPC"
            end

            ActiveNPC.Value = v2
        end
    end)
end)