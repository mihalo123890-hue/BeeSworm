--[decompiled]
-- Script path: game:GetService("ReplicatedFirst").PlaceInfo
-- Decompile time: 0.95 ms

local v1 = {}
local TeleportManager = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("TeleportManager"))
local v2 = TeleportManager.GetPlaceType()

if game:GetService("RunService"):IsStudio() then
    if workspace:GetAttribute("RetroChallengeTestMode") == true then
        v2 = "Classic Minigame"
    elseif workspace:GetAttribute("HiveHubTestMode") == true then
        v2 = "Hive Hub"
    end
end

v1.IsMain = v2 == "Main"
v1.IsHiveHub = v2 == "Hive Hub"
v1.IsClassicMinigame = v2 == "Classic Minigame"
v1.PlaceType = v2
game.ReplicatedFirst.PlaceType.Value = v2

local function ensureBoolValue(a1, a2, a3) -- Line: 19
    local v1 = a1:FindFirstChild(a2)

    if not v1 then
        v1 = Instance.new("BoolValue")
        v1.Name = a2
        v1.Parent = a1
    end

    v1.Value = a3

    return v1
end

local _script = script
local IsHiveHub = v1.IsHiveHub
local IsHiveHub_2 = _script:FindFirstChild("IsHiveHub")

if not IsHiveHub_2 then
    IsHiveHub_2 = Instance.new("BoolValue")
    IsHiveHub_2.Name = "IsHiveHub"
    IsHiveHub_2.Parent = _script
end

IsHiveHub_2.Value = IsHiveHub
local _script_2 = script
local IsClassicMinigame = v1.IsClassicMinigame
local IsClassicMinigame_2 = _script_2:FindFirstChild("IsClassicMinigame")

if not IsClassicMinigame_2 then
    IsClassicMinigame_2 = Instance.new("BoolValue")
    IsClassicMinigame_2.Name = "IsClassicMinigame"
    IsClassicMinigame_2.Parent = _script_2
end

IsClassicMinigame_2.Value = IsClassicMinigame
v1.IsReleaseGame = TeleportManager.GetExperienceID() == 601130232
v1.ExperienceID = TeleportManager.GetExperienceID()
v1.ExperienceName = TeleportManager.GetExperienceName()
local v3 = {["Test Group"] = true, Buzz = true, Buzztest2 = true}
v1.IsPrivateTest = v3[v1.ExperienceName] or false
local IsPrivateTest = v1.IsPrivateTest or v1.ExperienceName == "Public Test Realm"
v1.IsTestPlace = IsPrivateTest
local v4 = game:GetService("RunService")
v1.IsStudio = v4:IsStudio()

if not v4:IsClient() then
    v1.IsPublicServer = (if game.PrivateServerId ~= "" then
        if game.PrivateServerOwnerId ~= 0 then "VIPServer" else "ReservedServer"
    else
        "StandardServer")
        == "StandardServer"
    local _script_3 = script
    local IsPublicServer = v1.IsPublicServer
    local IsPublicServer_2 = _script_3:FindFirstChild("IsPublicServer")

    if not IsPublicServer_2 then
        IsPublicServer_2 = Instance.new("BoolValue")
        IsPublicServer_2.Name = "IsPublicServer"
        IsPublicServer_2.Parent = _script_3
    end

    IsPublicServer_2.Value = IsPublicServer
end

return v1