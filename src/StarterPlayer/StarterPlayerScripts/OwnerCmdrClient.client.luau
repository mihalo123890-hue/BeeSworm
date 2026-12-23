--[decompiled]
-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.OwnerCmdrClient
-- Decompile time: 0.29 ms

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

if Players.LocalPlayer.UserId ~= 456002458 then
    return
end

local CmdrClient = require(ReplicatedStorage:WaitForChild("CmdrClient"))
CmdrClient:SetActivationKeys({Enum.KeyCode.F2})
CmdrClient:SetPlaceName("BSS Owner Console")
CmdrClient:SetActivationUnlocksMouse(true)
CmdrClient:SetEnabled(true)