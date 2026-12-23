--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Game.BeesAndHive.HoneycombFileTools
-- Decompile time: 2.54 ms

local v1
local u0 = {NEIGHBOR_COORDS = {{0, -1}, {-1, 0}, {1, 0}, {1, -1}, {-1, -1}, {0, 1}}}

require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("BeesAndHive")):WaitForChild("HCCellTypes"))

function u0.Count(a1, a2) -- Line: 12
    if not a1 then
        return 0
    end

    local v1 = a2 or {}
    local BeeTypes = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("BeesAndHive")):WaitForChild("BeeTypes"))
    local BeeType = v1.BeeType
    local Color = v1.Color
    local Level = v1.Level
    local Rarity = v1.Rarity
    local u31 = v1.Gifted == true
    local u51 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("BeesAndHive")):WaitForChild("BeeStats"))

    local function player(a1)
        -- Line: 24
        -- upvalues: BeeType (val), Color (val), BeeTypes (val), Level (val), Rarity (val), u31 (val), u51 (val)
        if a1.Type == nil then
            return 0
        end

        if BeeType and a1.Type ~= BeeType then
            return 0
        end

        if Color and (BeeTypes:GetStat(a1.Type, "ColorType")) ~= Color then
            return 0
        end

        if Level then
            local Level_2 = a1.Level or a1.Lvl or 1

            if Level_2 < Level then
                return 0
            end
        end

        if Rarity and (BeeTypes:GetStat(a1.Type, "Rarity")) ~= Rarity then
            return 0
        end

        if u31 and not u51.HasTrait(a1, "Gifted") then
            return 0
        end

        return 1
    end

    local v2 = 0

    for k, v in pairs(a1) do
        for k2, i in pairs(v) do
            v2 = v2 + player(i)
        end
    end

    return v2
end

function u0.CountActiveTypesOfColor(a1, a2, a3) -- Line: 36; upvalues: u0 (val)
    if not a1 then
        return 0
    end

    local BeeTypes = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("BeesAndHive")):WaitForChild("BeeTypes"))
    local u23 = {}
    local u30 = if not a3 then nil else u0.GetGiftedMap(a1)

    local function resultData(a1) -- Line: 49; upvalues: a3 (val), u30 (ref), a2 (val), BeeTypes (val), u23 (val)
        if a1.Type == nil then
            return 0
        end

        if a3 and not u30[a1.Type] then
            return 0
        end

        if a2 then
            if a2 ~= "Colorless" then
                if (BeeTypes:GetStat(a1.Type, "ColorType")) ~= a2 then
                    return 0
                end
            elseif BeeTypes:GetStat(a1.Type, "ColorType") ~= "None" then
                return 0
            end
        end

        local v1 = a1

        if u23[v1.Type] then
            return 0
        end

        u23[v1.Type] = true

        return 1
    end

    local v1 = 0

    for k, v in pairs(a1) do
        for k2, i in pairs(v) do
            v1 = v1 + resultData(i)
        end
    end

    return v1
end

function u0.CountType(a1, a2) -- Line: 80; upvalues: u0 (val)
    return u0.Count(
        a1,
        {BeeType = a2}
    )
end

function u0.GetAverageBeeLevel(a1) -- Line: 86
    local v1 = 0
    local v2 = 0

    for k, v in pairs(a1) do
        for k2, i in pairs(v) do
            v1 = v1 + 1
            v2 = v2 + i.Lvl
        end
    end

    return v2 / v1, v1
end

function u0.GetBeeFile(a1, a2, a3) -- Line: 97
    if a2 and a3 then
        if not a1 then
            return nil
        end

        local v1 = a1["x" .. a2]

        if v1 then
            return v1["y" .. a3]
        end

        return nil
    end

    return nil
end

function u0.GetBeeFileOfType(a1, a2) -- Line: 113
    require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("BeesAndHive")):WaitForChild("BeeStats"))

    local v1 = nil

    for k, v in pairs(a1) do
        for k2, i in pairs(v) do
            if i.Type == v2 then
                v1 = i
                break
            end
        end
    end

    return v1
end

function u0.GetGiftedMap(a1, a2) -- Line: 126
    local v1, v2

    if not a1 then
        return nil
    end

    local BeeStats = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("BeesAndHive")):WaitForChild("BeeStats"))
    local v3 = {}

    for k, v in pairs(a1) do
        for k2, i in pairs(v) do
            if not v3[i.Type] and BeeStats.HasTrait(i, "Gifted") then
                v1 = true

                if a2 then
                    v2 = require(game.ServerStorage.BeeManager):BeeByFile(i)

                    if not v2 or 0 < v2.DisableCounter then
                        v1 = nil
                    end
                end

                v3[i.Type] = v1
            end
        end
    end

    return v3
end

function u0.CountUniqueGifteds(a1) -- Line: 148; upvalues: u0 (val)
    local v1 = u0.GetGiftedMap(a1)

    if not v1 then
        return 0
    end

    local v2 = 0

    for k, v in pairs(v1) do
        v2 = v2 + 1
    end

    return v2
end

function u0.HasGiftedType(a1, a2) -- Line: 160
    if not a1 then
        return false
    end

    local BeeStats = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("BeesAndHive")):WaitForChild("BeeStats"))

    for k, v in pairs(a1) do
        for k2, i in pairs(v) do
            if i.Type == v1 and BeeStats.HasTrait(i, "Gifted") then
                return true
            end
        end
    end

    return false
end

function u0.ForEachBee(a1, a2) -- Line: 174
    if not a1 then
        return false
    end

    require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("BeesAndHive")):WaitForChild("BeeStats"))

    for k, v in pairs(a1) do
        for k2, i in pairs(v) do
            if i then
                v1(i)
            end
        end
    end

    return false
end

return u0