--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Client.Animation.LocalBees
-- Decompile time: 0.35 ms

local v1 = {}
game:GetService("Players")

local PerformanceVisibility = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("PerformanceVisibility"))

function v1.GetHideBeesSetting() -- Line: 5; upvalues: PerformanceVisibility (val)
    return PerformanceVisibility.GetMode("Bees") ~= "ShowAll"
end

function v1.ShouldHideBeeOwner(a1) -- Line: 9; upvalues: PerformanceVisibility (val)
    return PerformanceVisibility.ShouldHide("Bees", a1)
end

function v1.Init() -- Line: 12
end

function v1.HideOtherPlayersBees() -- Line: 15; upvalues: PerformanceVisibility (val)
    PerformanceVisibility.SetMode("Bees", "HideOthers")
end

function v1.RevealOtherPlayersBees() -- Line: 18; upvalues: PerformanceVisibility (val)
    PerformanceVisibility.SetMode("Bees", "ShowAll")
end

return v1