--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Game.BeesAndHive.HCCellTypes
-- Decompile time: 1.07 ms

local Rarity, v1, v2
local BeeTypes = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("BeesAndHive")):WaitForChild("BeeTypes"))
local u180 = BeeTypes.GetRarityColors()
local v3 = {Color = Color3.fromRGB(25, 25, 25), Transparency = 0, BeeType = nil}
local u135 = {}
local v4 = {Color = Color3.fromRGB(135, 114, 28), Transparency = 0}
local v5 = #u135 + 1
v4.ID = v5
v4.Name = "Empty"
local u184 = {}
local u187 = {}
local v6 = {}

for k, v in pairs(v3) do
    if not v4[k] then
        v4[k] = v
    end
end

u184.Empty = v4
u135[v5] = v4

for k2, i in pairs((BeeTypes:GetAllTypes())) do
    v4 = k2 .. "Bee"
    Rarity = i.Rarity

    if not i.Hidden then
        if u187[Rarity] == nil then
            u187[Rarity] = {}
        end

        table.insert(u187[Rarity], v4)
    end

    v2 = {Rarity = Rarity, Color = u180[Rarity], BeeType = k2}
    v1 = BeeTypes:Get(k2)

    if not v1 then
        print("there is no btdef for beetype " .. i)
    end

    if v1.Unique then
        v2.Unique = true
    end

    v1 = #u135 + 1
    v2.ID = v1
    v2.Name = v4

    for k3, j in pairs(v3) do
        if not v2[k3] then
            v2[k3] = j
        end
    end

    u184[v4] = v2
    u135[v1] = v2
end

function v6.GetRarityColors() -- Line: 60; upvalues: u180 (val)
    return u180
end

function v6.GetType(a1, a2) -- Line: 64; upvalues: u184 (val)
    return u184[a2]
end

function v6.GetByID(a1, a2) -- Line: 68; upvalues: u135 (val)
    return u135[a2]
end

function v6.NameToID(a1, a2) -- Line: 72; upvalues: u184 (val)
    local v1 = u184[a2]

    if v1 == nil then
        return nil
    end

    return v1.ID
end

function v6.IDToName(a1, a2) -- Line: 81; upvalues: u135 (val)
    local v1 = u135[a2]

    if v1 == nil then
        return nil
    end

    return v1.Name
end

function v6.GetByBeeType(a1, a2) -- Line: 90
    return a2 .. "Bee"
end

function v6.GetColor(a1, a2) -- Line: 93; upvalues: u184 (val)
    return u184[a2].Color
end

function v6.GetBeeType(a1, a2) -- Line: 97; upvalues: u184 (val)
    if not u184[a2] then
        print("NO CELL TYPE: " .. a2)
    end

    return u184[a2].BeeType
end

function v6.GetTransparency(a1, a2) -- Line: 104; upvalues: u184 (val)
    return u184[a2].Transparency
end

function v6.GetRarityPool(a1, a2) -- Line: 108; upvalues: u187 (val)
    local v1 = u187[a2]
    return not (v1 ~= nil) and {} or v1
end

return v6