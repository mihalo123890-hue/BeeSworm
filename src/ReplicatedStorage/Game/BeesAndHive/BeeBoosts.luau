--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Game.BeesAndHive.BeeBoosts
-- Decompile time: 1.92 ms

local u0 = {}
require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("BeesAndHive")):WaitForChild("BeeStats"))

local BeeTypes = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("BeesAndHive")):WaitForChild("BeeTypes"))

local function mergeModifier(a1, a2, a3) -- Line: 4
    local v1
    local v2 = nil
    local v3, v4, v5 = a2, a3, a1

    for i, v in ipairs(a1) do
        if v3.Type == v.Type and v3.Op == v.Op then
            if not v3.Params then
                if not v3.Params and not v.Params then
                    v2 = v
                end
            elseif v.Params then
                v1 = true

                for k, i2 in pairs(v3.Params) do
                    if v.Params[k] ~= i2 then
                        v1 = false
                        break
                    end
                end

                if v1 then
                    v2 = v
                end
            elseif not v3.Params and not v.Params then
                v2 = v
            end
        end
    end

    if not v2 then
        local v6 = {Transient = true, Src = v4}

        for k2, j in pairs(v3) do
            v6[k2] = j
        end

        table.insert(v5, v6)

        return
    end

    if v2.Op == "Add" then
        v2.Value = v2.Value + v3.Value
        return
    end

    if v2.Op ~= "Mul" then
        return
    end

    v2.Value = v2.Value + (v3.Value - 1)
end

function u0.GetModifiers(a1, a2) -- Line: 42; upvalues: BeeTypes (val), mergeModifier (val)
    local Stat, v1, v2, v3
    local Honeycomb = a1.Honeycomb

    if not Honeycomb then
        return {}
    end

    local v4 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("BeesAndHive")):WaitForChild("HoneycombFileTools")).GetGiftedMap(Honeycomb, a2)
    local v5 = {}
    local v6 = {}
    local v7, v8 = a1, a2

    for k, v in pairs(Honeycomb) do
        if type(v) == "table" then
            for k2, i in pairs(v) do
                if type(i) == "table" and i.Type and not v6[i.Type] then
                    v1 = true

                    if v8 then
                        v2 = require(game.ServerStorage.BeeManager):BeeByFile(i)

                        if not v2 or 0 < v2.DisableCounter then
                            v1 = false
                        end
                    end

                    if v1 then
                        v6[i.Type] = true
                    end
                end
            end
        end
    end

    for k3 in pairs(v6) do
        v3 = BeeTypes:GetStat(k3, "PassivePerks")

        if v3 then
            for i2, j in ipairs(v3) do
                if j and j.Type then
                    mergeModifier(v5, j, "Bees")
                end
            end
        end
    end

    for k4, k5 in pairs(v4) do
        v6 = BeeTypes:GetStat(k4, "GiftedPerk")

        if not v6 then
            Stat = BeeTypes:GetStat(k4, "GiftedPerks")

            if Stat then
                for i3, n in ipairs(Stat) do
                    if n and n.Type then
                        mergeModifier(v5, n, "Bees")
                    end
                end
            end
        elseif v6.Type then
            mergeModifier(v5, v6, "Bees")
        end
    end

    v4 = game.ServerStorage:FindFirstChild("DigitalBeeUtils")

    if v4 then
        local v9 = require(v4).GetGlitchedDriveEnhancementHiveBonus(v7)

        if v9 then
            mergeModifier(v5, v9, "Bees")
        end
    end

    return v5
end

function u0.Update(a1, a2) -- Line: 109; upvalues: u0 (val)
    local v1 = require(game.ServerStorage.PlayerStatManager).GetStats(a1)

    if v1 then
        local StatModManager = require(game.ServerStorage.StatModManager)
        StatModManager.FlagForRemovalBySource(a1, "Bees")
        StatModManager.UpdatePlayer(a1)

        for i, v in ipairs((u0.GetModifiers(v1, a2))) do
            StatModManager.Apply(a1, v)
        end

        pcall(function() -- Line: 120; upvalues: a1 (val)
            require(game.ServerStorage.PollenTools).GetCapacity(a1)
        end)
    end
end

return u0