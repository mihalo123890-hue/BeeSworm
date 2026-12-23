--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Game.Progression.StatModifiers
-- Decompile time: 16.28 ms

local OsTime = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("OsTime"))
local u19 = {}
local u20 = {}

for i, v in ipairs(script:GetChildren()) do
    u19[v.Name] = (require(v))
end

local function paramsExactlyMatch(a1, a2, a3) -- Line: 7
    if a1 == a2 then
        return true
    end

    if not a3 then
        for k3, j in pairs(a1) do
            if k3 ~= "Start" and a2[k3] ~= j then
                return false
            end
        end

        for k4, k5 in pairs(a2) do
            if k4 ~= "Start" and a1[k4] ~= k5 then
                return false
            end
        end

        return true
    end

    local v1 = a1.Start - a2.Start

    if not (v1 > 0.1) and not (v1 < -0.1) then
        for k, v in pairs(a1) do
            if k ~= "Start" and a2[k] ~= v then
                return false
            end
        end

        for k2, i in pairs(a2) do
            if k2 ~= "Start" and a1[k2] ~= i then
                return false
            end
        end

        return true
    end

    return false
end

local function parseParamsTag(a1) -- Line: 29
    local v1, v2, v3

    if a1 == "_" then
        return nil
    end

    local v4 = {}

    for i, v in ipairs((string.split(a1 .. ","))) do
        v2 = string.split(v, ":")
        v3 = v2[1]
        v1 = v2[2]

        if v3 and v1 then
            v4[v3] = tonumber(v1) or v1
        end
    end

    return v4
end

function u20.ParamsTag(a1) -- Line: 45
    local v1

    if not a1 then
        return "_"
    end

    local v2 = ""
    local v3 = {}

    for k in pairs(a1) do
        table.insert(v3, k)
    end

    table.sort(v3)

    for i, v in ipairs(v3) do
        v1 = tostring(a1[v])
        v2 = v2 .. v .. ":" .. v1 .. ","
    end

    if v2 == "" then
        return "_"
    end

    return v2
end

local function forEachModifier(a1, a2, a3, a4, a5) -- Line: 56
    local Modifiers = a2.Modifiers

    if Modifiers then
        local v1, v2, v3, v4, v5 = a1, a2, a3, a4, a5

        for k, v in pairs(Modifiers) do
            for k2, i in pairs(v) do
                for i2, j in ipairs(i.Mods) do
                    v1(j, v2, v3, v4, k, k2)

                    if v5 and v5.Break then
                        return
                    end
                end
            end
        end
    end
end

function u20.ForEachMod(a1, a2, a3) -- Line: 72; upvalues: forEachModifier (val)
    local v1, v2, v3 = a1()

    if v1 then
        forEachModifier(a2, v1, v2, v3)
    end
end

function u20.CullTransientMods(a1) -- Line: 79; upvalues: u19 (val)
    local v1 = a1()

    if v1 then
        local v2, v3, v4
        local v5 = {}

        for k, v in pairs(v1.Modifiers) do
            if u19[k] ~= nil then
                v4 = {}
                v2 = false

                for k2, i in pairs(v) do
                    v3 = {}

                    for i2, j in ipairs(i.Mods) do
                        if not j.Transient then
                            table.insert(v3, j)
                        end
                    end

                    if #v3 > 0 then
                        i.Mods = v3
                        v4[k2] = i
                        v2 = true
                    end
                end

                if v2 then
                    v5[k] = v4
                end
            end
        end

        v1.Modifiers = v5
    end
end

function u20.CullOfflineLimitMods(a1) -- Line: 111; upvalues: u19 (val)
    local v1 = a1.OfflineTime or 0
    local v2 = if not (v1 < 0) then v1 else 0

    if a1 then
        local v3, v4, v5
        local v6 = {}

        for k, v in pairs(a1.Modifiers) do
            if u19[k] ~= nil then
                v5 = {}
                v3 = false

                for k2, i in pairs(v) do
                    v4 = {}

                    for i2, j in ipairs(i.Mods) do
                        if not j.OfflineLimit or v2 < j.OfflineLimit then
                            table.insert(v4, j)
                        end
                    end

                    if #v4 > 0 then
                        i.Mods = v4
                        v5[k2] = i
                        v3 = true
                    end
                end

                if v3 then
                    v6[k] = v5
                end
            end
        end

        a1.Modifiers = v6
    end
end

function u20.CullLostOnDeathMods(a1) -- Line: 144; upvalues: u19 (val), u20 (val)
    local Mods, v1, v2, v3, v4
    local v5, v6, v7, v8, v9 = a1()

    if not v5 then
        return
    end

    local v10 = {Remove = {}, Change = {}}
    local v11 = {}

    for k, v in pairs(v5.Modifiers) do
        if u19[k] ~= nil then
            v1 = {}
            v2 = false

            for k2, i in pairs(v) do
                Mods = i.Mods
                v3 = {}

                for i2, j in ipairs(Mods) do
                    if not j.LostOnDeath then
                        table.insert(v3, j)
                    end
                end

                if not (#v3 > 0) then
                    table.insert(
                        v10.Remove,
                        {k, k2, i.Params}
                    )
                else
                    v2 = true
                    i.Mods = v3
                    v1[k2] = i

                    if #v3 ~= #Mods then
                        table.insert(
                            v10.Change,
                            {k, k2, i.Params}
                        )
                    end
                end
            end

            if v2 then
                v11[k] = v1
            end
        end
    end

    v5.Modifiers = v11

    if v6 == nil then
        return
    end

    for k3, k4 in pairs(v10) do
        for i3, n in ipairs(k4) do
            v11 = u20.Resolve(v5, v6, n[1], n[2], v8, v9)
            v4 = u19[n[1]]

            if v4.Effect ~= nil then
                v4.Effect(k3, n[3], v7, v5, v11)
            end
        end
    end
end

local function cullExpiredModifiers(a1, a2, a3, a4, a5) -- Line: 202; upvalues: u19 (val), OsTime (val), u20 (val)
    local Dur, Mods, v1, v2, v3, v4, v5

    if a1 == nil then
        return
    end

    if a2 and a1.ModifierCaches then
        a4 = a4 or a1.ModifierCaches.Base
        a5 = a5 or a1.ModifierCaches.Multiplier
    end

    local Modifiers = a1.Modifiers
    local v6 = {}
    a1.Modifiers = v6
    local v7 = {Remove = {}, Change = {}}

    for k, v in pairs(Modifiers) do
        if u19[k] ~= nil then
            v1 = {}
            v2 = false

            for k2, i in pairs(v) do
                Mods = i.Mods
                v3 = {}
                v4 = false

                for i2, j in ipairs(Mods) do
                    Dur = j.Dur

                    if not j.Removed then
                        if Dur == nil then
                            table.insert(v3, j)
                        elseif OsTime() - j.Start < Dur then
                            v4 = v4 or j.ScaleWithDur
                            table.insert(v3, j)
                        end
                    end
                end

                if not (#v3 <= 0) then
                    v2 = true
                    i.Mods = v3
                    v1[k2] = i

                    if v4 or #v3 ~= #Mods then
                        table.insert(
                            v7.Change,
                            {k, k2, i.Params}
                        )
                    end
                else
                    table.insert(
                        v7.Remove,
                        {k, k2, i.Params}
                    )
                end
            end

            if v2 then
                v6[k] = v1
            end
        end
    end

    a1.Modifiers = v6

    if a2 == nil then
        return v7
    end

    for k3, k4 in pairs(v7) do
        for i3, n in ipairs(k4) do
            v6 = u20.Resolve(a1, a2, n[1], n[2], a4, a5)
            v5 = u19[n[1]]

            if v5.Effect ~= nil then
                v5.Effect(k3, n[3], a3, a1, v6)
            end
        end
    end

    return v7
end

function u20.ParamsTag(a1) -- Line: 271
    if a1 == nil then
        return "_"
    end

    local v1 = {}

    for k in pairs(a1) do
        table.insert(v1, k)
    end

    table.sort(
        v1,
        function(a1, a2) -- Line: 279
            return (tostring(a1)) < tostring(a2)
        end
    )

    local v2 = ""

    for i, v in ipairs(v1) do
        v2 = v2 .. (tostring(v)) .. ":" .. (tostring(a1[v])) .. ","
    end

    if v2 == "" then
        return "_"
    end

    return v2
end

local function paramsMatch(a1, a2) -- Line: 289
    if a1 == a2 then
        return true
    end

    if type(a1) == "table" and type(a2) == "table" then
        for k, v in pairs(a1) do
            if a2[k] ~= v and (tostring(a2[k])) ~= tostring(v) then
                return false
            end
        end

        for k2, i in pairs(a2) do
            if a1[k2] ~= i and (tostring(a1[k2])) ~= tostring(i) then
                return false
            end
        end

        return true
    end

    return false
end

local function findParamBucket(a1, a2, a3) -- Line: 309; upvalues: parseParamsTag (val), paramsMatch (val)
    if not a1 then
        return nil, a2
    end

    local v1 = a2 or "_"
    local v2 = a1[v1]

    if v2 == nil and v1 ~= "_" then
        local v3 = a3 or parseParamsTag(v1)

        if type(v3) ~= "table" then
            return nil, v1
        end

        local v4 = a1

        for k, v in pairs(a1) do
            if paramsMatch(v and v.Params or parseParamsTag(k), v3) then
                v4[v1] = v

                if k ~= v1 then
                    v4[k] = nil
                end

                return v, v1
            end
        end

        return nil, v1
    end

    return v2, v1
end

function u20.Find(a1, a2, a3) -- Line: 334; upvalues: u20 (val), findParamBucket (val)
    local Type = a1.Type
    local Params = a1.Params
    local v1 = u20.ParamsTag(Params)
    local v2 = a2.Modifiers[Type]

    if v2 == nil then
        return nil
    end

    local v3 = v2[v1]

    if v3 == nil and v1 ~= "_" then
        local v4, v5 = findParamBucket(v2, v1, Params)
        v3 = v4
        v1 = v5
    end

    if v3 == nil then
        return nil
    end

    local Mods = v3.Mods

    if Mods ~= nil and #Mods ~= 0 then
        if a1.Stack == nil then end

        local Op = a1.Op
        local Src = a1.Src
        local BuffID = a1.BuffID
        local Value = a1.Value

        for i, v in ipairs(Mods) do
            if not v.Removed and Src == v.Src then
                if not a3 and BuffID ~= a1.BuffID then
                    continue
                end

                return v, v1
            end
        end

        return nil
    end

    return nil
end

function u20.DeleteByType(a1, a2) -- Line: 370
    if a2.Modifiers[a1] == nil then
        return false
    end

    a2.Modifiers[a1] = nil

    return true
end

function u20.DeleteByTypeAndParams(a1, a2) -- Line: 377; upvalues: u20 (val), findParamBucket (val)
    local v1 = a2.Modifiers[a1.Type]

    if v1 == nil then
        return false
    end

    local Params = a1.Params
    local v2 = u20.ParamsTag(Params)
    local v3 = v1[v2]

    if v3 == nil and v2 ~= "_" then
        local v4, v5 = findParamBucket(v1, v2, Params)
        v3 = v4
        v2 = v5
    end

    if v3 == nil then
        return false
    end

    v1[v2] = nil

    return true
end

function u20.DeleteBySource(a1, a2) -- Line: 394; upvalues: u20 (val), findParamBucket (val)
    local v1
    local Type = a1.Type
    local Params = a1.Params
    local v2 = u20.ParamsTag(Params)
    local v3 = a2.Modifiers[Type]

    if v3 == nil then
        return false
    end

    local v4 = v3[v2]

    if v4 == nil and v2 ~= "_" then
        local v5
        v1, v5 = findParamBucket(v3, v2, Params)
        v4 = v1
    end

    if v4 == nil then
        return false
    end

    local Mods = v4.Mods

    if Mods ~= nil and #Mods ~= 0 then
        if a1.Stack == nil then end

        local Op = a1.Op
        local Src = a1.Src
        local BuffID = a1.BuffID
        local Value = a1.Value
        local v6 = {}
        v1 = false

        for i, v in ipairs(Mods) do
            if Src == v.Src then
                v1 = true
            else
                table.insert(v6, v)
            end
        end

        if #v6 <= 0 then
            v6 = nil
        end

        v4.Mods = v6

        return v1
    end

    return false
end

function u20.AdjustCombo(a1, a2) -- Line: 433
    local v1 = a1.Combo or 1
    a1.Combo = a2

    if a1.Constant then
        return
    end

    if a1.ValuePerStack then
        a1.Value = a1.MinValue + a1.ValuePerStack * (a2 - 1)
        return
    end

    if a1.Op == "Add" then
        a1.Value = a1.Value / v1 * a2
        return
    end

    if a1.Op == "Mul" then
        a1.Value = 1 + a2 * ((a1.Value - 1) / v1)
    end
end

function u20.Apply(a1, a2, a3) -- Line: 447; upvalues: u19 (val), u20 (val), OsTime (val), findParamBucket (val)
    local v1, v2, v3, v4, v5
    local v6 = a3 or 1

    if a1.Removed == true then
        return
    end

    local v7 = u19[a1.Type]

    if v7 == nil then
        return
    end

    local v8, v9, v10, v11, v12 = a2()

    if v8 == nil then
        return
    end

    local Stack = a1.Stack
    local v13 = if Stack ~= nil then Stack else "Parallel"

    if v13 ~= "Parallel" then
        v1, v2 = u20.Find(a1, v8, if v13 == "Refresh" then true else if v13 ~= "Extend" then v13 == "Combo" else true)

        if v1 then
            if (v1.Stack or "Parallel") ~= v13 then
                print("mismatch of modifier stack, mod src " .. tostring(a1.Src))
            elseif not v1.Op or v1.Op == a1.Op then
                local v14 = false

                if v13 == "Refresh" then
                    v1.Start = OsTime()
                    v14 = if a1.Op ~= "Set" then v14 else true
                elseif v13 ~= "Extend" then
                    if v13 == "Combo" then
                        if a1.MaxCombo ~= nil then
                            v1.MaxCombo = a1.MaxCombo
                        end

                        if not v1.FixedDur and v1.Dur then
                            v1.Start = OsTime()
                        end

                        local Combo = v1.Combo
                        local MaxCombo = (if Combo ~= nil then Combo else 1) + v6

                        if v1.MaxCombo and v1.MaxCombo < MaxCombo then
                            MaxCombo = v1.MaxCombo
                        end

                        v1.Combo = MaxCombo

                        if not v1.Constant then
                            if a1.ValuePerStack then
                                v1.Value = a1.Value + a1.ValuePerStack * (MaxCombo - 1)
                            elseif v1.Op == "Add" then
                                v1.Value = MaxCombo * a1.Value
                            elseif v1.Op == "Mul" then
                                v1.Value = 1 + MaxCombo * (a1.Value - 1)
                            end
                        end

                        v14 = true
                    end
                elseif not a1.FillDur then
                    local MaxDur = v1.Dur + a1.Dur * v6

                    if a1.MaxDur and a1.MaxDur <= MaxDur then
                        v4 = MaxDur - a1.MaxDur
                        v1.Start = math.min(OsTime(), v1.Start + v4)
                        MaxDur = a1.MaxDur
                    end

                    v1.Dur = MaxDur
                else
                    v3 = (a1.MinDurInc or 0) + a1.DurInc * v6
                    v1.Start = math.min(OsTime(), v1.Start + v3)
                end

                if v14 then
                    local Type_2 = a1.Type
                    local Params_2 = a1.Params
                    v5 = u20.Resolve(v8, v9, Type_2, v2, v11, v12)

                    if v7.Effect ~= nil then
                        v7.Effect("Apply", Params_2, v10, v8, v5)
                    end
                end
            else
                v1.Op = a1.Op
                v1.Value = a1.Value
                v1.MinValue = a1.MinValue
                v1.MaxValue = a1.MaxValue

                if a1.FillDur then
                    local v15 = (a1.MinDurInc or 0) + a1.DurInc * v6
                    v1.Start = math.min(OsTime(), v1.Start + v15)
                end

                local Type = a1.Type
                local Params = a1.Params
                v4 = u20.Resolve(v8, v9, Type, v2, v11, v12)

                if v7.Effect ~= nil then
                    v7.Effect("Apply", Params, v10, v8, v4)
                end
            end

            return v2, v1
        end
    end

    if not a1.FillDur then
        a1.Start = OsTime()
    else
        v13 = OsTime() - a1.Dur
        v1 = a1.DurInc * 1
        v2 = not (v6 > 1) and a1.MinDurInc or 0
        a1.Start = v13 + v1 + v2
    end

    if not v6 or not (v6 > 1) then
        v1 = nil
    else
        v1 = {}

        for k, v in pairs(a1) do
            v1[k] = v
        end
    end

    local Type_3 = a1.Type
    local Params_3 = a1.Params
    v3 = u20.ParamsTag(Params_3)
    a1.Type = nil
    a1.Params = nil
    local Modifiers = v8.Modifiers

    if v8.Modifiers[Type_3] == nil then
        v8.Modifiers[Type_3] = {}
    end

    v4 = v8.Modifiers[Type_3][v3]

    if v4 == nil and v3 ~= "_" then
        v4 = findParamBucket(v8.Modifiers[Type_3], v3, Params_3)
    end

    if v4 == nil then
        v4 = {Params = Params_3, Mods = {}}
        v8.Modifiers[Type_3][v3] = v4
    end

    table.insert(v4.Mods, a1)

    v5 = u20.Resolve(v8, v9, Type_3, v3, v11, v12)

    if v7.Effect ~= nil then
        v7.Effect("Apply", Params_3, v10, v8, v5)
    end

    a1.Removed = false

    if v6 and v6 > 1 then
        return u20.Apply(v1, a2, v6 - 1)
    end

    return v3, a1
end

function u20.Remove(a1, a2, a3, a4) -- Line: 605; upvalues: u19 (val), paramsExactlyMatch (val), u20 (val)
    if a3.Removed then
        return false
    end

    local v1, v2, v3, v4, v5 = a4()

    if v1 == nil then
        return false
    end

    local v6 = u19[a1]

    if v6 == nil or v1.Modifiers[a1] == nil then
        return false
    end

    local v7 = v1.Modifiers[a1][a2]

    if v7 == nil then
        return false
    end

    local Mods = v7.Mods
    local Stack = a3.Stack
    local v8 = (if Stack ~= nil then Stack else "Parallel") == "Parallel"
    local v9 = {}
    local v10 = false

    for i, v in ipairs(Mods) do
        if not paramsExactlyMatch(a3, v, v8) then
            table.insert(v9, v)
        else
            v10 = true
        end
    end

    if not v10 then
        print("i could not find the mod...")
        return false
    end

    a3.Removed = true

    if not (#v9 > 0) then
        local v11 = v1.Modifiers[a1]
        v11[a2] = nil
    else
        v7.Mods = v9
    end

    v10 = u20.Resolve(v1, v2, a1, a2, v4, v5)

    if v6.Effect ~= nil then
        v6.Effect("Remove", v7.Params, v3, v1, v10)
    end

    return true
end

function u20.ResolveModDurPercentRemaining(a1) -- Line: 653; upvalues: OsTime (val)
    local Dur = a1.Dur

    if not Dur then
        return 1
    end

    local Start = a1.Start

    if not Start then
        return 1
    end

    return (math.clamp(1 - ((OsTime()) - Start) / Dur, 0, 1))
end

function u20.ResolveModMaxValue(a1) -- Line: 666
    return a1.MaxValue or a1.Value
end

function u20.ResolveModValue(a1) -- Line: 669; upvalues: u20 (val)
    if not a1.ScaleWithDur then
        return a1.Value
    end

    local v1 = if not a1.Constant then u20.ResolveModDurPercentRemaining(a1) else 1

    if a1.ScalingPower then
        v1 = math.pow(v1, a1.ScalingPower)
    end

    local v2 = a1.MinValue or 0
    local MaxValue = a1.MaxValue or a1.Value

    return v2 + (MaxValue - v2) * v1
end

local function shouldUseModifier(a1, a2, a3) -- Line: 682
    if a3
        and a2 == "PollenBonus"
        and a3.Src == "Test Realm Megaboost"
        and a1
        and a1.Settings
        and a1.Settings.DisableTestRealmPollenBoost == true then
        return false
    end

    return true
end

function u20.ResolveFromCache(a1, a2, a3) -- Line: 693; upvalues: u20 (val)
    if not a1 then
        return nil
    end

    local ModifierCaches = a1.ModifierCaches

    if not ModifierCaches then
        return u20.Resolve(a1, nil, a2, a3)
    end

    local v1 = ModifierCaches.Value[a2]

    if not v1 then
        return u20.Resolve(a1, nil, a2, a3)
    end

    local v2 = v1[a3]

    if v2 then
        return v2, ModifierCaches.Base[a2][a3], ModifierCaches.Multiplier[a2][a3]
    end

    return u20.Resolve(a1, nil, a2, a3)
end

function u20.Resolve(a1, a2, a3, a4, a5, a6) -- Line: 716; upvalues: u19 (val), findParamBucket (val), u20 (val)
    local Max

    if not a1 then
        return nil
    end

    local v1 = a4 or "_"
    local v2 = u19[a3]

    if not v2 then
        if not a3:match("Multiplier$")
            and not a3:match("Bonus$")
            and not a3:match("Power$")
            and not a3:match("Rate$") then
            return 0
        end

        return 1
    end

    local Value = v2.Base(a1)
    local v3 = 1
    local v4 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("StatTools")).CheckIfRoboBearChallengeRoundIsRunning(a1)

    if not a1.Modifiers then
        return Value
    end

    local v5 = a1.Modifiers[a3]

    if v5 ~= nil then
        local v6 = v5[v1]

        if v6 == nil and v1 ~= "_" then
            v6 = findParamBucket(v5, v1)
        end

        if v6 ~= nil then
            local Mods = v6.Mods

            if Mods == nil then
                Max = Value
            elseif not (#Mods <= 0) then
                local v7 = nil

                for i, v in ipairs(Mods) do
                    if v.Op == "Set"
                        and (if not v then
                            true
                        else
                            if a3 ~= "PollenBonus" then
                                true
                            else
                                if v.Src ~= "Test Realm Megaboost" then
                                    true
                                else
                                    if not a1 then
                                        true
                                    else
                                        if not a1.Settings then
                                            true
                                        else
                                            a1.Settings.DisableTestRealmPollenBoost ~= true) then
                        if not v4 or not v.RBCDisable then
                            if v4 or not v.RBCOnly then
                                if v7 == nil or v7.Start < v.Start then
                                    v7 = v
                                end
                            end
                        end
                    end
                end

                local v8 = false

                if v7 then
                    Value = v7.Value
                    v8 = v7.IgnoreOtherModifiers == true
                end

                if v8 then
                    Max = Value
                else
                    for i2, i3 in ipairs(Mods) do
                        if i3.Op == "Add"
                            and (if not i3 then
                                true
                            else
                                if a3 ~= "PollenBonus" then
                                    true
                                else
                                    if i3.Src ~= "Test Realm Megaboost" then
                                        true
                                    else
                                        if not a1 then
                                            true
                                        else
                                            if not a1.Settings then
                                                true
                                            else
                                                a1.Settings.DisableTestRealmPollenBoost ~= true) then
                            if not v4 or not i3.RBCDisable then
                                if v4 or not i3.RBCOnly then
                                    Value = Value + u20.ResolveModValue(i3)
                                end
                            end
                        end
                    end

                    Max = Value

                    for i4, j in ipairs(Mods) do
                        if j.Op == "Mul"
                            and (if not j then
                                true
                            else
                                if a3 ~= "PollenBonus" then
                                    true
                                else
                                    if j.Src ~= "Test Realm Megaboost" then
                                        true
                                    else
                                        if not a1 then
                                            true
                                        else
                                            if not a1.Settings then
                                                true
                                            else
                                                a1.Settings.DisableTestRealmPollenBoost ~= true) then
                            if not v4 or not j.RBCDisable then
                                if v4 or not j.RBCOnly then
                                    v3 = v3 * u20.ResolveModValue(j)
                                end
                            end
                        end
                    end

                    if v3 ~= 1 then
                        Max = Max * v3
                    end
                end
            else
                Max = Value
            end
        else
            Max = Value
        end
    else
        Max = Value
    end

    if not v2.Max then
        if v2.Min and Max < v2.Min then
            Max = v2.Min
        end
    elseif v2.Max < Max then
        Max = v2.Max
    elseif v2.Min and Max < v2.Min then
        Max = v2.Min
    end

    if a2 and a1.ModifierCaches then
        a5 = a5 or a1.ModifierCaches.Base
        a6 = a6 or a1.ModifierCaches.Multiplier
    end

    if a2 ~= nil then
        if a2[a3] == nil then
            a2[a3] = {}
        end

        a2[a3][v1] = Max
    end

    if a5 ~= nil then
        if a5[a3] == nil then
            a5[a3] = {}
        end

        a5[a3][v1] = Value
    end

    if a6 ~= nil then
        if a6[a3] == nil then
            a6[a3] = {}
        end

        a6[a3][v1] = v3
    end

    return Max, Value, v3
end

function u20.ReapplyEffects(a1) -- Line: 824; upvalues: u19 (val), u20 (val)
    local v1, v2
    local v3, v4, v5, v6, v7 = a1()

    if v3 == nil then
        return nil
    end

    for k, v in pairs(v3.Modifiers) do
        v1 = u19[k]

        for k2, i in pairs(v) do
            v2 = u20.Resolve(v3, v4, k, k2, v6, v7)

            if v1.Effect ~= nil then
                v1.Effect("Continue", i.Params, v5, v3, v2)
            end
        end
    end

    for k3, j in pairs(u19) do
        if j.ForceEffect and not v3.Modifiers[k3] then
            j.Effect(
                "Continue",
                {},
                v5,
                v3,
                j.Base(v3)
            )
        end
    end
end

function u20.Initiate(a1) -- Line: 845; upvalues: cullExpiredModifiers (val), u20 (val)
    local v1 = a1()

    if v1 ~= nil then
        cullExpiredModifiers(v1)
        u20.CullTransientMods(a1)
        u20.ReapplyEffects(a1)
    end
end

function u20.Description(a1, a2, a3) -- Line: 854; upvalues: u19 (val), u20 (val)
    local v1
    local v2 = u19[a1.Type]

    if v2 == nil then
        return "nil"
    end

    local v3 = u20.ResolveModValue(a1, true)
    local v4 = {}

    for k, v in pairs(a1) do
        v4[k] = v
    end

    local v5 = tonumber(a2)

    if v5 and not a1.Constant and type(v3) == "number" then
        v1 = tonumber(a1.ValuePerStack)
        v3 = if not v1 then
            v3 + (if a1.Op ~= "Mul" then v3 else v3 - 1) * (v5 - 1)
        else
            v3 + v1 * (v5 - 1)
    end

    v5 = a3 or 1000

    if type(v3) ~= "number" then
        v1 = nil
    else
        v4.Value = math.floor(v3 * v5 + 0.5) / v5
        v1 = if a1.Op ~= "Add" then v3 < 1 else v3 < 0
    end

    if v2.NegativeIsGood then
        v1 = not v1
    end

    return (v2.Description(v4, v4.Params)), v1
end

function u20.FlagForRemovalBySource(a1, a2, a3) -- Line: 898; upvalues: u20 (val)
    local u3 = false
    local u4 = false
    local u5 = nil
    local u6 = 0

    u20.ForEachMod(
        a1,
        function(a1, a2_2, a3_2, a4, a5, a6)
            -- Line: 904
            -- upvalues: a2 (val), u3 (ref), u6 (ref), a3 (val), u5 (ref), u4 (ref), u20 (upval)
            if a1.Src == a2 and not a1.Removed then
                u3 = true
                u6 = u6 + 1

                if a3 then
                    u5 = a1.Combo

                    if not u5 then
                        u5 = 1
                    end

                    u5 = u5 - a3

                    if not (u5 <= 0) then
                        u20.AdjustCombo(a1, u5)
                        return
                    end

                    a1.Removed = true
                    u4 = true

                    return
                end

                a1.Removed = true
                u4 = true
            end
        end
    )

    return u3, u4, u5
end

function u20.RemoveFromStatsBySource(a1, a2) -- Line: 929; upvalues: forEachModifier (val)
    forEachModifier(
        function(a1, a2_2) -- Line: 931; upvalues: a2 (val)
            if a1.Src == a2 and not a1.Removed then
                a1.Removed = true
            end
        end,
        a1
    )
end

function u20.FlagForRemovalBySources(a1, a2) -- Line: 938; upvalues: u20 (val)
    local u2 = false
    local u3 = {}
    local u4 = 0

    u20.ForEachMod(
        a1,
        function(a1, a2_2, a3, a4, a5, a6) -- Line: 943; upvalues: a2 (val), u2 (ref), u4 (ref), u3 (val)
            if a2[a1.Src] and not a1.Removed then
                u2 = true
                u4 = u4 + 1
                a1.Removed = true
                u3[a1.Src] = a1.Combo or 1
            end
        end
    )

    return u2, u3
end

function u20.GetStacksBySource(a1, a2) -- Line: 954; upvalues: u20 (val)
    local u2 = 0
    local u3 = {Break = false}

    u20.ForEachMod(
        a1,
        function(a1, a2_2) -- Line: 960; upvalues: a2 (val), u2 (ref), u3 (val)
            if a1.Src == a2 and not a1.Removed then
                u2 = a1.Combo

                if not a1.Combo then
                    u2 = 1
                end

                u3.Break = true
            end
        end,
        u3
    )

    return u2
end

function u20.GetModsBySource(a1, a2) -- Line: 972; upvalues: forEachModifier (val), u20 (val)
    local u2 = {}

    if type(a1) == "table" then
        forEachModifier(
            function(a1, a2_2) -- Line: 975; upvalues: a2 (val), u2 (val)
                if a1.Src == a2 and not a1.Removed then
                    table.insert(u2, a1)
                end
            end,
            a1
        )
        return u2
    end

    u20.ForEachMod(
        a1,
        function(a1, a2_2) -- Line: 986; upvalues: a2 (val), u2 (val)
            if a1.Src == a2 and not a1.Removed then
                table.insert(u2, a1)
            end
        end
    )

    return u2
end

function u20.FlagForRemovalByBuffID(a1, a2) -- Line: 996; upvalues: u20 (val)
    local u2 = false
    u20.ForEachMod(
        a1,
        function(a1, a2_2) -- Line: 999; upvalues: a2 (val), u2 (ref)
            if a1.BuffID == a2 and not a1.Removed then
                a1.Removed = true
                u2 = true
            end
        end
    )

    return u2
end

function u20.Update(a1) -- Line: 1008; upvalues: cullExpiredModifiers (val), u20 (val)
    local v1, v2, v3, v4, v5 = a1()

    if v1 ~= nil then
        local v6 = cullExpiredModifiers(v1, v2, v3, v4, v5)

        if v6 then
            if not v6.Remove then
                if v6.Change and #v6.Change > 0 then
                    u20.ReapplyEffects(a1)
                end
            elseif #v6.Remove > 0 or v6.Change and #v6.Change > 0 then
                u20.ReapplyEffects(a1)
            end
        end
    end
end

function u20.GetBuffs(a1, a2) -- Line: 1018; upvalues: u19 (val), OsTime (val), parseParamsTag (val)
    local BuffID, Dur, Start, v1, v2, v3
    local v4 = a2 or a1()
    local v5 = {}
    local v6 = 0

    if not v4 then
        return v5, v6
    end

    local Buffs = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Progression")):WaitForChild("Buffs"))
    local v7 = {}

    for k, v in pairs(v4.Modifiers) do
        if u19[k] then
            for k2, i in pairs(v) do
                for i2, j in ipairs(i.Mods) do
                    BuffID = j.BuffID

                    if BuffID then
                        if not Buffs.Get(j.Src) then
                            print("buff " .. (tostring(j.Src)) .. " was removed from game")

                            j.Removed = true
                        else
                            Buffs.AssertModToBuffType(j, j.Src)

                            v1 = v5[BuffID]

                            if not v1 then
                                Dur = j.Dur

                                if not Dur then
                                    v3 = 0
                                else
                                    Start = j.Start
                                    v3 = (OsTime() - Start) / Dur
                                end

                                v5[BuffID] = {
                                    Type = j.Src,
                                    Start = j.Start,
                                    Progress = v3,
                                    Dur = Dur,
                                    Combo = j.Combo,
                                    Mods = {},
                                }
                                v6 = v6 + 1
                            end

                            if v1 then
                                v2 = {}

                                for k3, k4 in pairs(j) do
                                    v2[k3] = k4
                                end

                                v2.Type = k
                                v3 = v7[k2]

                                if not v3 then
                                    v3 = parseParamsTag(k2)
                                    v7[k2] = v3
                                end

                                v2.Params = v3
                                table.insert(v1.Mods, v2)
                            end
                        end
                    end
                end
            end
        end
    end

    return v5, v6
end

function u20.FixPermStacks(a1, a2) -- Line: 1086; upvalues: u20 (val)
    local v1, v2, v3
    local u2 = {["Tabby Love"] = true, ["Polar Power"] = true}
    local u5 = {}

    u20.ForEachMod(
        a1,
        function(a1, a2) -- Line: 1093; upvalues: u2 (val), u5 (val)
            if a1.Src and u2[a1.Src] then
                local v1 = u5[a1.Src]

                if not v1 then
                    u5[a1.Src] = {}
                end

                local v2 = tostring(a1.BuffID or a1.Type or "Permanent")

                if v1[v2] then
                    return
                end

                v1[v2] = a1.Combo or 1
            end
        end
    )

    for k, v in pairs(u2) do
        u20.FlagForRemovalBySource(a1, k)
    end

    u20.Update(a1)

    local Buffs = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Progression")):WaitForChild("Buffs"))
    local v4 = a1()
    local v5 = a1

    for k2, i in pairs(u5) do
        v3 = 0

        for k3, j in pairs(i) do
            v3 = v3 + j
        end

        v2 = Buffs.Clone(k2)
        v1 = v4.Totals.BuffCount or 0
        v4.Totals.BuffCount = v1 + 1

        for i2, k4 in ipairs(v2.Mods) do
            k4.BuffID = v1
            u20.Apply(k4, v5, v3)
        end
    end

    local u64 = nil
    u20.ForEachMod(
        v5,
        function(a1, a2) -- Line: 1130; upvalues: u64 (ref)
            if not u64 and a1.Src == "Science Enhancement" then
                u64 = a1.Combo
            end
        end
    )

    local v6 = u64 or 0
    local Completed = v4.Quests.Completed or {}
    local _require_2 = require
    local v7 = 0

    for i3, n in ipairs((_require_2((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Progression")):WaitForChild("Quests")):GetAllQuests())) do
        if n.NPC == "Science Bear" and n.Rewards then
            for i4, m in ipairs(n.Rewards) do
                if m.Category == "Buff" and m.Type == "Science Enhancement" then
                    for i5, i52 in ipairs(Completed) do
                        if i52 == n.Name then
                            v7 = v7 + 1
                        end
                    end
                end
            end
        end
    end

    if v6 < v7 then
        local v8 = v7 - v6

        if not v4.Flags then
            v4.Flags = {}
        end

        v4.Flags.FixedScienceStacks = true
        local v9 = Buffs.Clone("Science Enhancement")
        v1 = v4.Totals.BuffCount or 0
        v4.Totals.BuffCount = v1 + 1

        for i6, i62 in ipairs(v9.Mods) do
            i62.BuffID = v1
            u20.Apply(i62, v5, v8)
        end
    end
end

function u20.GetBase(a1) -- Line: 1168; upvalues: u19 (val)
    local v1 = u19[a1]

    if v1 then
        return v1.Base()
    end

    error("no stat named " .. a1)

    return nil
end

function u20.GetStatOld(a1, a2, a3, a4) -- Line: 1177; upvalues: u20 (val)
    if a3 == nil then
        return a2
    end

    if a2 == nil then
        return nil
    end

    if a2[a3] == nil then
        return u20.GetBase(a3)
    end

    local v1 = u20.ParamsTag(a4)
    local v2 = a2[a3][v1]

    return a2[a3][v1]
end

function u20.GetSummary(a1) -- Line: 1192
end

function u20.RemoveUnsourcedMods(a1) -- Line: 1193
    local Modifiers = a1.Modifiers

    if Modifiers then
        local v1, v2, v3
        local v4 = 0
        local v5 = 0
        local v6 = {}

        for k, v in pairs(Modifiers) do
            if v then
                v1 = 0
                v2 = {}

                for k2, i in pairs(v) do
                    if i and i.Mods then
                        v3 = {}

                        for i2, j in ipairs(i.Mods) do
                            if not j.Src then
                                v5 = v5 + 1
                            else
                                v4 = v4 + 1
                                table.insert(v3, j)
                            end
                        end

                        if #v3 > 0 then
                            i.Mods = v3
                            v1 = v1 + 1
                            v2[k2] = i
                        end
                    end
                end

                if v1 > 0 then
                    v6[k] = v2
                end
            end
        end

        a1.Modifiers = v6
    end
end

function u20.Clone(a1) -- Line: 1229
    local v1 = {}

    for k, v in pairs(a1) do
        v1[k] = v
    end

    return v1
end

function u20.CloneArray(a1) -- Line: 1236; upvalues: u20 (val)
    local v1 = {}

    for i, v in ipairs(a1) do
        table.insert(v1, (u20.Clone(v)))
    end

    return v1
end

return u20