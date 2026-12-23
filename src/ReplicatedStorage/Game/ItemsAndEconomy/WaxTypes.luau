--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Game.ItemsAndEconomy.WaxTypes
-- Decompile time: 0.41 ms

local EggTypes, v1
local v2 = {}
local u1 = {}
v2.Types = u1
local u2 = {}
v2.TypeByID = u2
u1.Soft = {ID = 1, Upgrades = 1, SuccessRate = 1}
u1.Hard = {ID = 2, Upgrades = 2, SuccessRate = 0.6}
u1.Caustic = {ID = 3, Upgrades = 4, SuccessRate = 0.25, DestroyOnFail = true}
u1.Swirled = {ID = 4, Upgrade = 0, SuccessRate = 1, RerollStats = true}
u1.Debug = {ID = 5, Upgrades = 4, SuccessRate = 1}

for k, v in pairs(u1) do
    v.Name = k
    u2[v.ID] = v
    EggTypes = (((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("ItemsAndEconomy")):WaitForChild("EggTypes")
    v1 = k .. "WaxIcon"
    v.Icon = EggTypes:FindFirstChild(v1).Texture
end

function v2.Get(a1) -- Line: 38; upvalues: u1 (val)
    return u1[a1]
end

function v2.GetType(a1) -- Line: 42; upvalues: u1 (val)
    return u1[a1]
end

function v2.ByID(a1) -- Line: 46; upvalues: u2 (val)
    return u2[a1]
end

return v2