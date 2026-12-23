--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Game.Progression.Buffs
-- Decompile time: 8.57 ms

local StatModifiers = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Progression")):WaitForChild("StatModifiers"))
local OsTime = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("OsTime"))
local Children = script.Init:GetChildren()
local u138 = {}
local u139 = {}

for i, v in ipairs(Children) do
    for k, i2 in pairs((require(v))) do
        u138[k] = i2
    end
end

local u57 = {}
local u58 = {}

local function getUiBuffModifiers(a1) -- Line: 14
    local Src

    if type(a1) ~= "table" then
        return nil
    end

    for i, v in ipairs(a1) do
        Src = false

        if type(v) == "table" then
            Src = v.Src
        end

        if type(Src) == "string" and string.find(Src, "Amulet", 1, true) then
            return v1
        end
    end

    return nil
end

local function getUiBuffCombo(a1) -- Line: 30; upvalues: u138 (val)
    if a1.Combo ~= nil then
        return a1.Combo
    end

    local v1 = u138[a1.Type]

    if v1 and v1.VisualCombo then
        local _ipairs = ipairs
        local Mods = a1.Mods or {}

        for i, v in _ipairs(Mods) do
            if v.VisualCombo ~= nil then
                return v.VisualCombo
            end
        end

        return nil
    end

    return nil
end

local u62 = false

function u139.ServerInit() -- Line: 46; upvalues: u62 (ref), u57 (val), u58 (val)
    if not u62 then
        u62 = true
        local Events = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Network")):WaitForChild("Events"))

        Events.ServerListen(
            "ClientBuffsInit",
            1,
            function(a1) -- Line: 51; upvalues: u57 (upval), u58 (upval), Events (val)
                u57[a1] = true
                local v1 = u58[a1]

                if v1 then
                    for i, v in ipairs(v1) do
                        Events.ServerCall("ServerBuffEvent", a1, v[1], v[2], v[3], v[4], v[5], v[6])
                    end

                    u58[a1] = nil
                end
            end
        )
    end
end

function u139.ServerInitPlayerBuffer(a1) -- Line: 64; upvalues: u62 (ref), u139 (val), u58 (val)
    if not u62 then
        u139.ServerInit()
    end

    if not u58[a1] then
        u58[a1] = {}
    end
end

function u139.ServerRemovePlayerBuffer(a1) -- Line: 73; upvalues: u57 (val), u58 (val)
    u57[a1] = nil
    u58[a1] = nil
end

function u139.ServerSendBuffsApply(a1, a2)
    -- Line: 78
    -- upvalues: u57 (val), getUiBuffCombo (val), getUiBuffModifiers (val), u139 (val), u58 (val)
    if u57[a1] then
        local Events = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Network")):WaitForChild("Events"))

        for k2, i in pairs(a2) do
            Events.ServerCall("ServerBuffEvent", a1, "Apply", i.Type, i.Start, i.Dur, getUiBuffCombo(i), (getUiBuffModifiers(i.Mods)))
        end

        return
    end

    u139.ServerInitPlayerBuffer(a1)

    local v1 = u58[a1]

    for k, v in pairs(a2) do
        if u139.Get(v.Type) then
            table.insert(
                v1,
                {
                    "Apply",
                    v.Type,
                    v.Start,
                    v.Dur,
                    getUiBuffCombo(v),
                    (getUiBuffModifiers(v.Mods)),
                }
            )
        end
    end
end

local function applyBuffDefaultsToMod(a1, a2) -- Line: 103
    a1.Src = a2.Name

    if not a2.VariableDur then
        a1.Dur = a2.Dur
    end

    a1.Stack = a2.Stack

    if a2.MaxDur then
        a1.MaxDur = a2.MaxDur
    end

    if a2.FillDur then
        a2.InvDurInc = 1 / a2.Dur
        a1.MinDurInc = a2.MinDurInc
        a1.DurInc = a2.Dur
        a1.InvDurInc = 1 / a2.Dur
        a1.Dur = a2.MaxDur
        a1.FillDur = a2.FillDur
    end

    if a2.ScaleModsWithDur then
        a1.ScaleWithDur = true
    end

    a1.Transient = a2.Transient
    a1.FixedDur = a2.FixedDur

    if a1.ValuePerStack and not a1.MinValue then
        a1.MinValue = a1.Value
    end

    if a1.MinValue then
        a1.Value = a1.MinValue
    end

    if a1.MaxValue and a2.MaxCombo and a2.Stack == "Combo" then
        local MinValue = a1.MinValue or a1.Value
        a1.ValuePerStack = (a1.MaxValue - MinValue) / (a2.MaxCombo - 1)
    end

    if a2.OfflineLimit then
        a1.OfflineLimit = a2.OfflineLimit
    end

    a1.LostOnDeath = a2.LostOnDeath
    a1.RBCDisable = a2.RBCDisable

    if a2.Op then
        a1.Op = a2.Op
    end

    if a2.MaxCombo then
        a1.MaxCombo = a2.MaxCombo
    end
end

function u139.AssertModToBuffType(a1, a2) -- Line: 147; upvalues: u139 (val), applyBuffDefaultsToMod (val)
    local v1 = u139.Get(a2)

    if v1 then
        applyBuffDefaultsToMod(a1, v1)
    end
end

local function finalizeBuffType(a1, a2) -- Line: 154; upvalues: applyBuffDefaultsToMod (val)
    local Name = a2 or a1.Name

    if not Name then
        error("buff type declaration without a name")
    end

    a1.Name = Name
    a1.Desc = nil

    for i, v in ipairs(a1.Mods) do
        applyBuffDefaultsToMod(v, a1)
    end

    if not a1.Icon then
        local v1 = script:FindFirstChild(Name .. " Icon")

        if v1 then
            a1.Icon = v1.Texture
            a1.Color = v1.Color3

            return
        end

        a1.Icon = "http://www.roblox.com/asset/?id=65867881"
    end
end

local function buildBuffDescription(a1, a2, a3, a4, a5) -- Line: 174; upvalues: u138 (val), StatModifiers (val)
    local v1, v2
    local v3 = u138[a1]
    local Mods = a4 or v3.Mods

    if a5 then
        local v4
        v2 = table.create(#Mods)

        for i2, i3 in ipairs(Mods) do
            v1, v4 = StatModifiers.Description(i3, a2, v3.ModifierDescriptionResolution)

            if v1 and v1 ~= "nil" then
                table.insert(
                    v2,
                    {v1, v4}
                )
            end
        end

        return v2
    end

    v2 = if not a3 then a1 else ""

    if a2 then
        v2 = v2 .. " (x" .. a2 .. ")"
    end

    for i, v in ipairs(Mods) do
        v1 = StatModifiers.Description(v, a2, v3.ModifierDescriptionResolution)

        if v1 and v1 ~= "nil" then
            v2 = v2 .. "\n" .. v1
        end
    end

    return v2
end

for k2, j in pairs(u138) do
    finalizeBuffType(j, k2)
end

function u139.AddType(a1) -- Line: 203; upvalues: u138 (val), finalizeBuffType (val)
    local Name = a1.Name

    if not Name then
        error("cannot add buff type without name")
    end

    if u138[Name] then
        error("a buff type named " .. Name .. " already exists")
    end

    u138[Name] = a1
    finalizeBuffType(a1, Name)
end

function u139.Exists(a1) -- Line: 215; upvalues: u138 (val)
    return u138[a1] ~= nil
end

function u139.Get(a1) -- Line: 219; upvalues: u138 (val)
    return u138[a1]
end

function u139.GetType(a1) -- Line: 223; upvalues: u138 (val)
    return u138[a1]
end

function u139.GetStat(a1, a2) -- Line: 227; upvalues: u139 (val)
    local v1 = u139.Get(a1)

    if v1 == nil then
        return nil
    end

    return v1[a2]
end

function u139.GetMods(a1) -- Line: 236; upvalues: u139 (val)
    local v1
    local v2 = u139.Get(a1)

    if v2 == nil then
        return nil
    end

    local v3 = {}

    for i, v in ipairs(v2.Mods) do
        v1 = {}

        for k, i2 in pairs(v) do
            v1[k] = i2
        end

        v1.Src = v4
        table.insert(v3, v1)
    end

    return v3
end

function u139.GetDesc(a1, a2, a3, a4, a5) -- Line: 253; upvalues: u139 (val), buildBuffDescription (val)
    local v1 = u139.Get(a1)

    if not v1 then
        return nil
    end

    if type(v1.DynamicDescription) == "function" then
        local success, err = pcall(v1.DynamicDescription, a2)

        if success and err then
            local v2 = tostring(err)
            return a5 and {{v2, false}} or v2
        end
    end

    if v1.ForcedDesc then
        return a5 and {{v1.ForcedDesc, false}} or v1.ForcedDesc
    end

    if not a5 then
        if a2 ~= nil and a2 ~= 1 then
            return (buildBuffDescription(a1, if not a2 then a2 else if v1.Stack == "Combo" then a2 else nil, a3, a4, a5))
        end

        if not a3 and not a4 then
            return (buildBuffDescription(a1, a2, a3, a4, a5))
        end
    end

    return (buildBuffDescription(a1, if not a2 then a2 else if v1.Stack == "Combo" then a2 else nil, a3, a4, a5))
end

function u139.GetModDescArray(a1, a2, a3) -- Line: 281; upvalues: u139 (val)
    return u139.GetDesc(a1, a2, nil, a3, true)
end

function u139.Clone(a1) -- Line: 285; upvalues: u139 (val)
    local v1 = u139.Get(a1)

    if v1 == nil then
        return nil
    end

    local v2 = {}

    for k, v in pairs(v1) do
        v2[k] = v
    end

    v2.Mods = u139.GetMods(a1)

    return v2
end

function u139.Description(a1) -- Line: 298; upvalues: u139 (val)
    local v1 = u139.Get(a1)

    if v1 == nil then
        return "nil"
    end

    return v1.Description
end

function u139.ApplyVisuals(a1, a2) -- Line: 303; upvalues: u139 (val)
    local v1 = u139.Get(a1)

    if not v1 or v1.NoSparkles then
        return
    end

    local Character = a2.Character

    if not Character then
        return
    end

    local UpperTorso = Character:FindFirstChild("UpperTorso")
        or Character:FindFirstChild("Torso") or Character:FindFirstChild("HumanoidRootPart")

    if UpperTorso then
        local SparkleColor = v1.SparkleColor or Color3.new(1, 1, 1)
        local BeeSparkles = v1.BeeSparkles
        local ParticleManager = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Effects")):WaitForChild("ParticleManager"))

        ParticleManager.CreateSparkles(UpperTorso, nil, 0.75)
        ParticleManager.CreateSparkles(UpperTorso, SparkleColor, 0.75)

        if BeeSparkles then
            require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Network")):WaitForChild("Events")).ServerCallToAll("BeeBuffSparkles", a2.UserId, SparkleColor, 0.75)
        end
    end
end

function u139.PlayerCanApply(a1, a2) -- Line: 331; upvalues: u139 (val)
    local v1 = u139.Get(a2)

    if not v1 then
        return false, "Buff does not exist"
    end

    if v1.OverriddenBy then
        local StatModManager = require(game.ServerStorage.StatModManager)

        for i, v in ipairs(v1.OverriddenBy) do
            if #StatModManager.GetModsBySource(a1, v) > 0 then
                return false, "Cannot use " .. a2 .. " while " .. v .. " is active"
            end
        end
    end

    if v1.RBCOnly
        and not require(game.ServerStorage.PlayerTools).CheckIfRoboBearChallengeRoundIsRunning(a1) then
        return false, "Can only be used during Robo Bear Challenge"
    end

    return true
end

function u139.Apply(a1, a2, a3, a4)
    -- Line: 352
    -- upvalues: u139 (val), getUiBuffModifiers (val), StatModifiers (val), OsTime (val), u57 (val), u58 (val)
    local v1, v2
    local v3 = a4 or 1
    local u160 = u139.Clone(a1)

    if u160 and a2 then
        pcall(function() -- Line: 357; upvalues: a1 (val), a2 (val), u160 (val)
            local MelittologyService = require(game.ServerStorage.MelittologyService)
            local v1 = nil

            if a1 ~= "Focus" then
                if a1 ~= "Inspire" then
                    if a1 ~= "Red Boost" then
                        if a1 ~= "Blue Boost" then
                            if a1 == "White Boost" and MelittologyService.Owns(a2, "BoostMastery") then
                                v1 = 15
                            end
                        elseif MelittologyService.Owns(a2, "UpgradeBlueBoost")
                            or MelittologyService.Owns(a2, "BoostMastery")
                            or a1 == "White Boost" and MelittologyService.Owns(a2, "BoostMastery") then
                            v1 = 15
                        end
                    elseif MelittologyService.Owns(a2, "UpgradeRedBoost")
                        or MelittologyService.Owns(a2, "BoostMastery") then
                        v1 = 15
                    elseif a1 ~= "Blue Boost" then
                        if a1 == "White Boost" and MelittologyService.Owns(a2, "BoostMastery") then
                            v1 = 15
                        end
                    elseif MelittologyService.Owns(a2, "UpgradeBlueBoost")
                        or MelittologyService.Owns(a2, "BoostMastery")
                        or a1 == "White Boost" and MelittologyService.Owns(a2, "BoostMastery") then
                        v1 = 15
                    end
                elseif MelittologyService.Owns(a2, "InspireMastery") then
                    v1 = 100
                elseif a1 ~= "Red Boost" then
                    if a1 ~= "Blue Boost" then
                        if a1 == "White Boost" and MelittologyService.Owns(a2, "BoostMastery") then
                            v1 = 15
                        end
                    elseif MelittologyService.Owns(a2, "UpgradeBlueBoost")
                        or MelittologyService.Owns(a2, "BoostMastery")
                        or a1 == "White Boost" and MelittologyService.Owns(a2, "BoostMastery") then
                        v1 = 15
                    end
                elseif MelittologyService.Owns(a2, "UpgradeRedBoost")
                    or MelittologyService.Owns(a2, "BoostMastery") then
                    v1 = 15
                elseif a1 ~= "Blue Boost" then
                    if a1 == "White Boost" and MelittologyService.Owns(a2, "BoostMastery") then
                        v1 = 15
                    end
                elseif MelittologyService.Owns(a2, "UpgradeBlueBoost")
                    or MelittologyService.Owns(a2, "BoostMastery")
                    or a1 == "White Boost" and MelittologyService.Owns(a2, "BoostMastery") then
                    v1 = 15
                end
            elseif MelittologyService.Owns(a2, "UpgradeFocus") then
                v1 = 20
            elseif a1 ~= "Inspire" then
                if a1 ~= "Red Boost" then
                    if a1 ~= "Blue Boost" then
                        if a1 == "White Boost" and MelittologyService.Owns(a2, "BoostMastery") then
                            v1 = 15
                        end
                    elseif MelittologyService.Owns(a2, "UpgradeBlueBoost")
                        or MelittologyService.Owns(a2, "BoostMastery")
                        or a1 == "White Boost" and MelittologyService.Owns(a2, "BoostMastery") then
                        v1 = 15
                    end
                elseif MelittologyService.Owns(a2, "UpgradeRedBoost")
                    or MelittologyService.Owns(a2, "BoostMastery") then
                    v1 = 15
                elseif a1 ~= "Blue Boost" then
                    if a1 == "White Boost" and MelittologyService.Owns(a2, "BoostMastery") then
                        v1 = 15
                    end
                elseif MelittologyService.Owns(a2, "UpgradeBlueBoost")
                    or MelittologyService.Owns(a2, "BoostMastery")
                    or a1 == "White Boost" and MelittologyService.Owns(a2, "BoostMastery") then
                    v1 = 15
                end
            elseif MelittologyService.Owns(a2, "InspireMastery") then
                v1 = 100
            elseif a1 ~= "Red Boost" then
                if a1 ~= "Blue Boost" then
                    if a1 == "White Boost" and MelittologyService.Owns(a2, "BoostMastery") then
                        v1 = 15
                    end
                elseif MelittologyService.Owns(a2, "UpgradeBlueBoost")
                    or MelittologyService.Owns(a2, "BoostMastery")
                    or a1 == "White Boost" and MelittologyService.Owns(a2, "BoostMastery") then
                    v1 = 15
                end
            elseif MelittologyService.Owns(a2, "UpgradeRedBoost")
                or MelittologyService.Owns(a2, "BoostMastery") then
                v1 = 15
            elseif a1 ~= "Blue Boost" then
                if a1 == "White Boost" and MelittologyService.Owns(a2, "BoostMastery") then
                    v1 = 15
                end
            elseif MelittologyService.Owns(a2, "UpgradeBlueBoost")
                or MelittologyService.Owns(a2, "BoostMastery")
                or a1 == "White Boost" and MelittologyService.Owns(a2, "BoostMastery") then
                v1 = 15
            end

            if v1 then
                u160.MaxCombo = v1
                local _ipairs = ipairs
                local Mods = u160.Mods or {}

                for i, v in _ipairs(Mods) do
                    v.MaxCombo = v1
                end
            end
        end)
    end

    if not u160 or a2 == nil then
        return nil
    end

    local v4 = require(game.ServerStorage.PlayerDataManager).GetStats(a2)

    if v4 == nil or not u139.PlayerCanApply(a2, a1) then
        return nil
    end

    local v5 = v4.Totals.BuffCount or 0
    v4.Totals.BuffCount = v5 + v3

    if u160.StacksTracked then
        v4 = require(game.ServerStorage.PlayerTools)
        v4.IncrementTotal(a2, a1 .. " BuffStacks", v3, true)

        if a1 == "Puffshroom Blessing" then
            v4.IncrementTotal(a2, "Puff Blessing BuffStacks", v3, true)
        end
    end

    if u160.FieldBoost then
        require(game.ServerStorage.PlayerTools).IncrementTotal(a2, "FieldBoostStacks", v3, true)
    end

    local StatModManager = require(game.ServerStorage.StatModManager)
    local Mods = a3 or u160.Mods
    local v6 = getUiBuffModifiers(Mods) and {}
    local Start = nil
    local Dur = nil
    local VisualCombo = nil

    if v6 then
        for i, v in ipairs(Mods) do
            table.insert(v6, (StatModifiers.Clone(v)))
        end
    end

    for i2, i3 in ipairs(Mods) do
        i3.BuffID = v5
        _, v2 = StatModManager.Apply(a2, i3, v3)

        if not v2 then
            print("m is nil in buff " .. a1)
            print("m is nil for mod " .. i3.Type)
        else
            if v2.Combo then
                VisualCombo = v2.Combo
            end

            if Start == nil then
                Start = v2.Start
                Dur = v2.Dur

                if Dur ~= nil then
                    v1 = (OsTime() - Start) / Dur
                end
            end
        end
    end

    if u160.VisualCombo then
        for i4, j in ipairs(Mods) do
            if j.VisualCombo ~= nil then
                VisualCombo = j.VisualCombo
                break
            end
        end
    end

    u139.ApplyVisuals(a1, a2)

    if u160.Overrides then
        for i5, k in ipairs(u160.Overrides) do
            u139.RemoveByName(k, a2)
        end
    end

    if u57[a2] then
        require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Network")):WaitForChild("Events")).ServerCall("ServerBuffEvent", a2, "Apply", a1, Start, Dur, VisualCombo, v6)
        return v5
    end

    local v7 = u58[a2]

    if not v7 then
        u58[a2] = {}
    end

    table.insert(
        v7,
        {"Apply", a1, Start, Dur, VisualCombo, v6}
    )

    return v5
end

function u139.RemoveByName(a1, a2, a3, a4) -- Line: 473; upvalues: u139 (val), StatModifiers (val)
    if not u139.Get(a1) then
        return false
    end

    if a2 == nil then
        return nil
    end

    local StatModManager = require(game.ServerStorage.StatModManager)
    local v1 = StatModManager.PlayerFetcher(a2)

    if not v1 then
        return false
    end

    local v2, v3, v4 = StatModifiers.FlagForRemovalBySource(v1, a1, a3)

    if not v2 then
        return false
    end

    v2 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Network")):WaitForChild("Events"))

    if not v3 then
        v2.ServerCall("ServerBuffEvent", a2, "ChangeCombo", a1, nil, nil, v4)
    else
        v2.ServerCall("ServerBuffEvent", a2, "Remove", a1)
    end

    if a4 then
        StatModManager.UpdatePlayer(a2)
    end

    return v3
end

function u139.RemoveByNameMap(a1, a2, a3) -- Line: 501; upvalues: StatModifiers (val)
    local v1

    if a1 == nil then
        return nil
    end

    local StatModManager = require(game.ServerStorage.StatModManager)
    local v2 = StatModManager.PlayerFetcher(a1)

    if not v2 then
        return false
    end

    _, v1 = StatModifiers.FlagForRemovalBySources(v2, a2)
    local v3 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Network")):WaitForChild("Events"))

    for k, v in pairs(v1) do
        v3.ServerCall("ServerBuffEvent", a1, "Remove", k)
    end

    if a3 then
        StatModManager.UpdatePlayer(a1)
    end

    return v1
end

function u139.PlayerHas(a1, a2) -- Line: 521; upvalues: StatModifiers (val)
    if a1 == nil then
        return nil
    end

    local v1 = require(game.ServerStorage.StatModManager).PlayerFetcher(a1)

    if not v1 then
        return false
    end

    local v2 = StatModifiers.GetStacksBySource(v1, a2)

    if v2 and v2 > 0 then
        return true, v2
    end

    return false
end

function u139.SyncStats(a1) -- Line: 539
    local Modifiers = a1.Modifiers

    if Modifiers then
        local TabbyPower = Modifiers.TabbyPower
        local _ = TabbyPower and TabbyPower._

        if _ then
            local v1 = _.Mods[1]

            if v1 and v1.MaxCombo ~= 1000 then
                v1.MaxCombo = 1000
            end
        end
    end
end

function u139.PrintFromStats(a1) -- Line: 552; upvalues: StatModifiers (val)
    local v1, v2, v3
    local v4 = StatModifiers.GetBuffs(nil, a1)
    local v5 = (game:GetService("HttpService")):JSONEncode(a1.Modifiers)

    print("json mods: " .. v5)

    v5 = {"Type", "Progress", "Dur", "Combo"}
    local v6 = 0

    for k, v in pairs(v4) do
        v3 = ""

        for i, i2 in ipairs(v5) do
            v1 = v[i2]
            v2 = if v1 ~= nil then v1 else "nil"
            v3 = v3 .. " " .. i2 .. ": " .. v2
        end

        v6 = v6 + 1
        print(v3)
    end

    print("buffs: count: " .. v6)
end

function u139.CountStacks(a1, a2) -- Line: 575; upvalues: StatModifiers (val)
    local u2 = {Break = false}
    local u4 = 0

    StatModifiers.ForEachMod(
        function() -- Line: 592; upvalues: a1 (val)
            return a1, nil, nil
        end,
        function(a1, a2_2) -- Line: 581; upvalues: a2 (val), u4 (ref), u2 (val)
            if a1.Src == a2 then
                u4 = if a1.Combo == nil then 1 else if a1.Combo ~= 0 then a1.Combo else 1
                u2.Break = true
            end
        end,
        u2
    )

    return u4
end

function u139.GetStartTime(a1, a2) -- Line: 598; upvalues: StatModifiers (val)
    local u2 = {Break = false}
    local u4 = 0
    local u5 = nil

    StatModifiers.ForEachMod(
        function() -- Line: 617; upvalues: a1 (val)
            return a1, nil, nil
        end,
        function(a1, a2_2) -- Line: 605; upvalues: a2 (val), u5 (ref), u4 (ref), u2 (val)
            if a1.Src == a2 then
                u5 = a1.Start
                u4 = if a1.Combo == nil then 1 else if a1.Combo ~= 0 then a1.Combo else 1
                u2.Break = true
            end
        end,
        u2
    )

    local v1 = u4

    return u5, v1
end

function u139.SetBuffStartTime(a1, a2, a3, a4) -- Line: 623; upvalues: StatModifiers (val)
    local u4 = false
    StatModifiers.ForEachMod(
        function() -- Line: 633; upvalues: a2 (val)
            return a2, nil, nil
        end,
        function(a1, a2) -- Line: 626; upvalues: a3 (val), u4 (ref), a4 (val)
            if a1.Src == a3 then
                u4 = true
                a1.Start = a4
            end
        end,
        {Break = false}
    )

    if u4 then
        require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Network")):WaitForChild("Events")).ServerCall("ServerBuffEvent", a1, "ChangeStartTime", a3, a4)
    end
end

function u139.GetActiveDuration(a1, a2, a3) -- Line: 643; upvalues: u139 (val), StatModifiers (val)
    local u4 = {Break = false}

    if not u139.Get(a3).FillDur then
        print("trying to get ActiveDuration of now FillDur buff")
        return 0
    end

    local u15 = false
    local u16 = 0

    StatModifiers.ForEachMod(
        function() -- Line: 645; upvalues: a2 (val)
            return a2, nil, nil
        end,
        function(a1, a2) -- Line: 658; upvalues: a3 (val), u16 (ref), u15 (ref), u4 (val)
            if a1.Src == a3 then
                u16 = a1.Dur - (os.time() - a1.Start)
                u15 = true
                u4.Break = true
            end
        end,
        u4
    )

    local v1 = u15

    return u16, v1
end

return u139