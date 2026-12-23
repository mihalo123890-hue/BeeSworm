--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Shared.Core.RQValue
-- Decompile time: 4.29 ms

local eggData, partData
local u0 = {}
local RandomBias = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("RandomBias"))

function u0.Test() -- Line: 3; upvalues: u0 (val)
    local _print, v1, v2, v3
    local random = math.random
    local v4 = {
        Stat = "AbilityPollen",
        Value = {1.01, 1.05},
        Bias = {5, 1},
        Resolution = 0.01,
        Chance = 1,
    }
    local v5 = 0
    local v6 = {}

    for i = 1, 1000000 do
        v3 = u0.Resolve(v4, 1, random) or 0
        v5 = v5 + v3
        v6[v3] = (v6[v3] or 0) + 1
    end

    local v7 = v5 / 1000000
    v5 = 0

    for k, v in pairs(v6) do
        v5 = v5 + v
    end

    local DecimalShorten = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Utils")):WaitForChild("Utils").DecimalShorten)

    for k2, j in pairs(v6) do
        v1 = j / v5
        _print = print
        v2 = DecimalShorten(v1) * 100

        _print(k2 .. ": " .. j .. " (" .. v2 .. "%)")
    end

    local v8 = if v4.Bias then v4.Bias[1] else 1
    print("quality: " .. 1 .. " biasLow " .. v8 .. " avg value: " .. v7)
end

function eggData(a1, a2, a3, a4) -- Line: 33; upvalues: u0 (val), eggData (val), RandomBias (val)
    local v1

    if a4 then
        return u0.OldResolve(a1, a2, a3)
    end

    local random = a3 or math.random

    if type(a1) == "number" then
        return a1
    end

    local Chance = a1.Chance

    if Chance then
        v1 = eggData(Chance, a2, random)

        if not v1 or v1 <= random() then
            return nil
        end
    end

    local v2 = a1.Value or a1

    if type(v2) == "number" then
        return v2
    end

    if not v2.Value then
        local v3
        local v4 = v2[1]
        local v5 = v2[2]

        if not v4 or not v5 then
            warn("invalid value params")
            print(a1)
        end

        local v6 = math.clamp(a2, 0, 1)

        if a1.ScalingPower then
            v6 = math.pow(v6, a1.ScalingPower)
        end

        if a1.Linear then
            v3 = if not a1.Linear then
                1
            else
                if type(a1.Linear) ~= "boolean" then a1.Linear else 1
            v1 = v4 + (v5 - v4) * math.min(1, v6 / v3)
        elseif not a1.ScalingPower or a1.Bias then
            if not (v6 > 1) then
                local Bias = a1.Bias

                if not Bias then
                    v3 = v4 + (v5 - v4) * v6
                else
                    local v7 = Bias[2]
                    local v8 = Bias[1]

                    if v7 ~= 1 then
                        v8 = v8 / v7
                    end

                    v8 = math.pow(v6, 1 + (v8 - 1) * 0.5)
                    v3 = v4 * (1 - v8) + v5 * v8
                end
            else
                v3 = v5
            end

            v1 = RandomBias(v4, v5, v3, 1, random)
        else
            v3 = if not a1.Linear then
                1
            else
                if type(a1.Linear) ~= "boolean" then a1.Linear else 1
            v1 = v4 + (v5 - v4) * math.min(1, v6 / v3)
        end
    else
        v1 = eggData(v2, a2, random, a4)
    end

    local Resolution = a1.Resolution

    if Resolution then
        v1 = math.floor(v1 / Resolution + 0.5) * Resolution
    end

    return v1
end

function partData(a1, a2, a3) -- Line: 111; upvalues: partData (val), RandomBias (val)
    local v1, v2
    local random = a3 or math.random

    if type(a1) == "number" then
        return a1
    end

    local Chance = a1.Chance

    if Chance then
        v1 = partData(Chance, a2, random)

        if not v1 or v1 <= random() then
            return nil
        end
    end

    local v3 = a1.Value or a1

    if type(v3) == "number" then
        return v3
    end

    v1 = v3[1]
    local v4 = v3[2]

    if not a1.Linear then
        local Bias = a1.Bias or {1, 1}
        local v5 = Bias[2] * a2 / math.max(1, Bias[1] * (1 - a2))
        v2 = RandomBias(v1, v4, v1 + (v4 - v1) * v5, 1, random)
    else
        local Linear_2 = if type(a1.Linear) ~= "boolean" then a1.Linear else 1
        v2 = v1 + (v4 - v1) * math.min(1, a2 / Linear_2)
    end

    local Resolution = a1.Resolution

    if Resolution then
        v2 = math.floor(v2 / Resolution + 0.5) * Resolution
    end

    return v2
end

u0.Resolve = eggData
u0.OldResolve = partData

function u0.AltResolve(a1, a2, a3) -- Line: 156; upvalues: u0 (val), eggData (val), RandomBias (val)
    local v1, v2, v3
    local random = a3 or math.random

    if type(a1) == "number" then
        return a1
    end

    if a1.OldResolve then
        return u0.OldResolve(a1, a2, random)
    end

    local Chance = a1.Chance

    if Chance then
        v1 = eggData(Chance, a2, random)

        if not v1 or v1 <= random() then
            return nil
        end
    end

    local v4 = a1.Value or a1

    if type(v4) == "number" then
        return v4
    end

    v1 = v4[1]
    local v5 = v4[2]
    v4 = math.clamp(a2, 0, 1)

    if a1.ScalingPower then
        v4 = math.pow(v4, a1.ScalingPower)
    end

    if a1.Linear then
        v3 = if not a1.Linear then
            1
        else
            if type(a1.Linear) ~= "boolean" then a1.Linear else 1
        v2 = v1 + (v5 - v1) * math.min(1, v4 / v3)
    elseif not a1.ScalingPower or a1.Bias then
        if not (v4 >= 1) then
            local Bias = a1.Bias

            if not Bias then
                v3 = 1 - v4
            else
                local v6 = Bias[2]
                local v7 = Bias[1]

                if v6 ~= 1 then
                    v7 = v7 / v6
                end

                v3 = v7 * (1 - v4)
            end
        else
            v3 = 0
        end

        v2 = RandomBias(v1, v5, v1, v3, random)
    else
        v3 = if not a1.Linear then
            1
        else
            if type(a1.Linear) ~= "boolean" then a1.Linear else 1
        v2 = v1 + (v5 - v1) * math.min(1, v4 / v3)
    end

    local Resolution = a1.Resolution

    if Resolution then
        v2 = math.floor(v2 / Resolution + 0.5) * Resolution
    end

    return v2
end

return u0