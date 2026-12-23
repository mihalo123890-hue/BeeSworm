--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Game.BeesAndHive.BeeStats
-- Decompile time: 10.45 ms

local u0 = {}
local BeeMutations = require(script.BeeMutations)
local u5 = {
    0,
    10,
    50,
    250,
    1000,
    5000,
    20000,
    80000,
    350000,
    800000,
    2000000,
    4000000,
    8000000,
    15000000,
    30000000,
    150000000,
    600000000,
    2500000000,
    10000000000,
    25000000000,
    500000000000,
    5000000000000,
    100000000000000,
    1e+15,
    1e+16,
}
local u31 = #u5

function u0.LvlToTotalBond(a1) -- Line: 32; upvalues: u31 (val), u5 (val)
    local v1 = math.floor((tonumber(a1)) or 1)

    if v1 <= u31 then
        return u5[v1]
    end

    return u5[u31] * 10 ^ (v1 - u31)
end

function u0.GetNextLevelBondReq(a1) -- Line: 41; upvalues: u0 (val)
    return u0.LvlToTotalBond((tonumber(a1) or 1) + 1)
end

u0.AuthoredMaxLevel = u31
u0.MaxLevel = u31
u0.LevelBondReqs = u5

function u0.New(a1) -- Line: 48
    local BeeTypes = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("BeesAndHive")):WaitForChild("BeeTypes"))
    return {
        Type = a1,
        Birth = os.time(),
        Lvl = 1,
        Mood = 0.5,
        Bond = 0,
        Energy = BeeTypes:GetStat(a1, "MaxEnergy"),
        Traits = {},
        Equips = nil,
    }
end

function u0.HasTrait(a1, a2) -- Line: 61
    if a1 == nil then
        return false
    end

    if a2 == "Gifted" and a1.Gifted == true then
        return true
    end

    if type(a1.Traits) ~= "table" then
        return false
    end

    for i, v in ipairs(a1.Traits) do
        if v == a2 then
            return true
        end
    end

    return false
end

function u0.GiveTrait(a1, a2) -- Line: 78
    table.insert(a1.Traits, a2)
end

u0.BonusesPerLevel = {Gather = 0.1, Conversion = 0.1, Energy = 0.05, Movespeed = 0.03}
u0.GiftedBonuses = {Gather = 0.5, Conversion = 0.5, Attack = 0.5}
local BeeStatMods = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("BeesAndHive")):WaitForChild("BeeStats").BeeStatMods)

function u0._ApplyBeequipMul(a1, a2, a3) -- Line: 94; upvalues: BeeStatMods (val)
    if not BeeStatMods.TagToName(a3) then
        error("Invalid BeeStatMod tag " .. tostring(a3))
    end

    local BeequipMods = a1.BeequipMods
    local AuraMods = a1.AuraMods
    local v1 = BeequipMods and BeequipMods[a3] or 1
    local v2 = AuraMods and AuraMods[a3] or 1

    return a2 * v1 * v2
end

function u0._ApplyBeequipAdd(a1, a2, a3) -- Line: 105; upvalues: BeeStatMods (val)
    if not BeeStatMods.TagToName(a3) then
        error("Invalid BeeStatMod tag " .. tostring(a3))
    end

    local BeequipMods = a1.BeequipMods
    local AuraMods = a1.AuraMods
    local v1 = BeequipMods and BeequipMods[a3] or 0
    local v2 = AuraMods and AuraMods[a3] or 0

    return a2 + v1 + v2
end

function u0._GetStatModFetcher() -- Line: 116
end

function u0.RollCrit(a1, a2, a3, a4, a5) -- Line: 117; upvalues: u0 (val)
    local v1, v2

    if not a4 then
        local StatModifiers = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Progression")):WaitForChild("StatModifiers"))

        function a4(a1, a2, a3_2, a4) -- Line: 121; upvalues: StatModifiers (val), a3 (val)
            return StatModifiers.Resolve(a3, nil, a1, if a2 then StatModifiers.ParamsTag(a2) else "_")
        end
    end

    local v3 = u0.GetCriticalChance(a1, a3, a4)

    if not v3 or not (v3 > 0) or not (math.random() < v3) then
        v2 = false
        v1 = a2
    else
        v2 = true
        v1 = a2 * u0.GetCriticalPower(a1, a3, a4)
        local v4 = u0.GetSuperCritChance(a1, a3, a4)

        if v4 and v4 > 0 and math.random() < v4 then
            local v5 = u0.GetSuperCritPower(a1, a3, a4)

            if a5 and v5 > 1 then
                v5 = 1 + (v5 - 1) / 3
            end

            v1 = v1 * v5
        end
    end

    return v1, v2, false
end

function u0.GetAttack(a1, a2, a3, a4, a5) -- Line: 149; upvalues: BeeMutations (val), u0 (val)
    if not a4 then
        local StatModifiers = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Progression")):WaitForChild("StatModifiers"))

        function a4(a1, a2_2, a3, a4) -- Line: 153; upvalues: StatModifiers (val), a2 (val)
            return StatModifiers.Resolve(a2, nil, a1, if a2_2 then StatModifiers.ParamsTag(a2_2) else "_")
        end
    end

    if a1 and a1.Type then
        local v1, v2
        local BeeTypes = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("BeesAndHive")):WaitForChild("BeeTypes"))
        local Stat = BeeTypes:GetStat(a1.Type, "AttackPower")

        if Stat == 0 then
            return 0
        end

        local v3 = BeeMutations.CalculateStat(a1, Stat, "AttackPowerAdd")

        if a1.Type == "Buoyant" then
            local v4 = a4("BalloonBlessing") or 0

            if v4 > 0 then
                v3 = v3 * (1 + 2 * v4)
            end
        elseif a1.Type == "Digital" and a2 then
            local DigitalBeeConstants = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Combat")):WaitForChild("DigitalBeeConstants"))
            v3 = v3
                + DigitalBeeConstants.STAT_BONUS_VALUE_PER_DRIVE.RedDrive
                    * (math.min(DigitalBeeConstants.GetDriveEnhancementCount(a2, "RedDrive"), DigitalBeeConstants.MAX_DRIVE_ENHANCEMENTS))
        end

        local v5 = u0._ApplyBeequipAdd(a1, v3, "AA")
        v3 = a4("BeeAttack")

        if v3 then
            v5 = v5 + v3
        end

        v3 = BeeTypes:GetStat(a1.Type, "ColorTag")
        local v6 = a4(
            "BeeAttack",
            {Color = v3}
        )

        if v6 then
            v5 = v5 + v6
        end

        local Stat_2 = BeeTypes:GetStat(a1.Type, "Rarity")
        local v7 = a4(
            "BeeAttack",
            {Rarity = Stat_2}
        )

        if v7 then
            v5 = v5 + v7
        end

        if a1.Type == "Gummy" then
            local GummyPower = a4("GummyPower")

            if GummyPower ~= nil and GummyPower > 0 then
                v5 = v5 + GummyPower / 2 * 300
            end
        end

        local v8 = u0.HasTrait(a1, "Gifted")

        if v8 then
            v5 = v5 * (1 + u0.GiftedBonuses.Attack)
        end

        v5 = (u0._ApplyBeequipMul(a1, BeeMutations.CalculateStat(a1, v5, "AttackPowerMul"), "AM"))
            * BeeTypes:GetStat(a1.Type, "AttackMultiplier")

        if not a5 then
            local BeeAttackMultiplier = a4("BeeAttackMultiplier")

            if BeeAttackMultiplier then
                v5 = v5 * BeeAttackMultiplier
            end

            local v9 = a4(
                "BeeAttackMultiplier",
                {Color = v3}
            )

            if v9 then
                v5 = v5 * v9
            end

            v9 = a4(
                "BeeAttackMultiplier",
                {Rarity = Stat_2}
            )

            if v9 then
                v5 = v5 * v9
            end

            v5 = v5
                * ((if not v8 then
                    a4(
                        "BeeAttackMultiplier",
                        {Tag = "Ungifted"}
                    )
                else
                    a4(
                        "BeeAttackMultiplier",
                        {Tag = "Gifted"}
                    ))
                    or 1)
        end

        if not a3 then
            v1 = false
            v2 = false
        else
            local v10, v11, v12 = u0.RollCrit(a1, v5, a2, a4, true)
            v5 = v10
            v1 = v11
            v2 = v12
        end

        if game:GetService("RunService"):IsServer() and a2 then
            local success, err = pcall(function() -- Line: 248; upvalues: a2 (val), a1 (val)
                return require(game.ServerStorage.MelittologyService).GetBeeStatMultiplierFromStats(a2, a1, "Attack")
            end)

            if success then
                v5 = v5 * (tonumber(err) or 1)
            end
        end

        return v5, v1, v2
    end

    return 0
end

function u0.GetConversionRate(a1, a2, a3, a4, a5) -- Line: 255; upvalues: BeeMutations (val), u0 (val)
    if not a3 then
        local StatModifiers = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Progression")):WaitForChild("StatModifiers"))

        function a3(a1, a2_2, a3, a4) -- Line: 259; upvalues: StatModifiers (val), a2 (val)
            return StatModifiers.Resolve(a2, nil, a1, if a2_2 then StatModifiers.ParamsTag(a2_2) else "_")
        end
    end

    local BeeTypes = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("BeesAndHive")):WaitForChild("BeeTypes"))
    local Stat = BeeTypes:GetStat(a1.Type, "HoneyProductionAmount")

    if not Stat then
        print("no HoneyProductionAmount for " .. beeStatParamRef1.Type)
    end

    local v1 = BeeMutations.HasMutation(a1)

    if v1 then
        Stat = BeeMutations.CalculateStat(a1, Stat, "BaseConversionRate")
    end

    local v2 = u0._ApplyBeequipAdd(a1, Stat, "CA")

    if a4 then
        v2 = u0._ApplyBeequipAdd(a1, v2, "CAHA")
    end

    if a1.Type == "Tabby" then
        local v3 = a3("TabbyPower")

        if v3 ~= nil then
            v2 = v2 * v3
        end
    elseif a1.Type == "Digital" and a2 then
        local DigitalBeeConstants = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Combat")):WaitForChild("DigitalBeeConstants"))
        v2 = v2
            + DigitalBeeConstants.STAT_BONUS_VALUE_PER_DRIVE.BlueDrive
                * (math.min(DigitalBeeConstants.GetDriveEnhancementCount(a2, "BlueDrive"), DigitalBeeConstants.MAX_DRIVE_ENHANCEMENTS))
    end

    local BaseConversionRate = a3("BaseConversionRate")

    if BaseConversionRate then
        v2 = v2 + BaseConversionRate
    end

    if u0.HasTrait(a1, "Gifted") then
        v2 = v2 * (1 + u0.GiftedBonuses.Conversion)
    end

    local v4 = a3("BaseProductionRate") or 1

    if v4 then
        v2 = v2 * v4
    end

    v4 = u0._ApplyBeequipMul(a1, v2, "CM")

    if a4 then
        v4 = u0._ApplyBeequipMul(a1, v4, "CAHM")
        v2 = a3("ConversionAtHive")

        if v2 then
            v4 = v4 * v2
        end
    end

    if a5 then
        local Stat_2 = BeeTypes:GetStat(a1.Type, "BalloonConvertMul")

        if Stat_2 > 1 then
            v4 = v4 * Stat_2
        end
    end

    if v1 then
        local v5 = a3(
            "BaseProductionRate",
            {Tag = "Mutated Bee"}
        )

        if v5 then
            v4 = v4 * v5
        end

        v4 = BeeMutations.CalculateStat(a1, v4, "ConversionRateMultiplier")
    end

    v1 = BeeTypes:GetStat(a1.Type, "ColorType")
    local v6 = a3(
        "BaseProductionRate",
        {Color = if v1 ~= "None" then v1 else "Colorless"}
    )

    if v6 and v6 > 1 then
        v4 = v4 * v6
    end

    if game:GetService("RunService"):IsServer() and a2 then
        local success, err = pcall(function() -- Line: 332; upvalues: a2 (val), a1 (val)
            return require(game.ServerStorage.MelittologyService).GetBeeStatMultiplierFromStats(a2, a1, "Convert")
        end)

        if success then
            v4 = v4 * (tonumber(err) or 1)
        end
    end

    return (math.floor(v4 + v4 * (((a1.Level or a1.Lvl or 1) - 1) * u0.BonusesPerLevel.Conversion) + 0.5))
end

u0.GetConvertAmount = u0.GetConversionRate

function u0.GetConversionSpeed(a1, a2, a3) -- Line: 341
    if not a3 then
        local StatModifiers = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Progression")):WaitForChild("StatModifiers"))

        function a3(a1, a2_2, a3, a4) -- Line: 344; upvalues: StatModifiers (val), a2 (val)
            return StatModifiers.Resolve(a2, nil, a1, if a2_2 then StatModifiers.ParamsTag(a2_2) else "_")
        end
    end

    local Stat = (require(((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("BeesAndHive")):WaitForChild("BeeTypes")))):GetStat(a1.Type, "HoneyProductionTime")
    local HoneymakingSpeed = a3("HoneymakingSpeed")

    if HoneymakingSpeed ~= nil then
        Stat = Stat / HoneymakingSpeed
    end

    return Stat
end

function u0.GetGatherAmounts(a1, a2, a3, a4) -- Line: 357; upvalues: BeeMutations (val), u0 (val)
    local v1, v2, v3

    if not a3 then
        local StatModifiers = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Progression")):WaitForChild("StatModifiers"))

        function a3(a1, a2_2, a3, a4) -- Line: 361; upvalues: StatModifiers (val), a2 (val)
            return StatModifiers.Resolve(a2, nil, a1, if a2_2 then StatModifiers.ParamsTag(a2_2) else "_")
        end
    end

    local BeeTypes = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("BeesAndHive")):WaitForChild("BeeTypes"))
    local Stat = BeeTypes:GetStat(a1.Type, "GatherPowers")
    local Stat_2 = BeeTypes:GetStat(a1.Type, "GatherMultipliers")
    local v4 = {}

    for k, v in pairs(Stat) do
        v4[k] = v
    end

    local v5 = BeeMutations.CalculateStat(a1, 0, "GatherAmountAdd")

    if v5 > 0 then
        for k2, i in pairs(v4) do
            v4[k2] = i + v5
        end
    end

    v5 = u0._ApplyBeequipAdd(a1, 0, "GA")

    for k3, j in pairs(v4) do
        v1 = u0._ApplyBeequipAdd(a1, 0, "G" .. (string.sub(k3, 1, 1)) .. "A")
        v2 = Stat_2 and Stat_2[k3] or 1
        v3 = j + v5 + v1 * v2 + 0.5
        v4[k3] = (math.floor(v3))
    end

    local v6 = BeeMutations.CalculateStat(a1, 1, "GatherAmountMul")
    local Level = a1.Level or a1.Lvl or 1
    local v7 = 1 + (math.max(0, Level - 1)) * u0.BonusesPerLevel.Gather
    v5 = u0._ApplyBeequipMul(a1, v6, "GM") * v7

    if u0.HasTrait(a1, "Gifted") then
        v5 = v5 * (1 + u0.GiftedBonuses.Gather)
    end

    if a1.Type == "Tabby" then
        local TabbyPower = a3("TabbyPower")

        if TabbyPower ~= nil then
            v5 = v5 * TabbyPower
        end
    elseif a1.Type == "Gummy" then
        v6 = a3("GummyPower")

        if v6 ~= nil and v6 > 0 then
            v5 = v5 * v6 * 7.5
        end
    elseif a1.Type == "Digital" and a2 then
        local DigitalBeeConstants = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Combat")):WaitForChild("DigitalBeeConstants"))
        local v8 = DigitalBeeConstants.STAT_BONUS_VALUE_PER_DRIVE.WhiteDrive
            * (math.min(DigitalBeeConstants.GetDriveEnhancementCount(a2, "WhiteDrive"), DigitalBeeConstants.MAX_DRIVE_ENHANCEMENTS))

        for k4, k5 in pairs(v4) do
            v4[k4] = k5 + v8
        end
    end

    if a4 then
        local v9 = a3(
            "PollenBonus",
            {Tag = "Bee Gather"}
        )

        if v9 ~= nil then
            v5 = v5 * v9
        end

        local BeePollenBonus = a3("BeePollenBonus")

        if BeePollenBonus ~= nil then
            v5 = v5 * BeePollenBonus
        end
    end

    if game:GetService("RunService"):IsServer() and a2 then
        local success, err = pcall(function() -- Line: 427; upvalues: a2 (val), a1 (val)
            return require(game.ServerStorage.MelittologyService).GetBeeStatMultiplierFromStats(a2, a1, "Gather")
        end)

        if success then
            v5 = v5 * (tonumber(err) or 1)
        end
    end

    return v4,
        {
            White = u0._ApplyBeequipMul(a1, v5, "GWM"),
            Blue = u0._ApplyBeequipMul(a1, v5, "GBM"),
            Red = u0._ApplyBeequipMul(a1, v5, "GRM"),
        }
end

function u0.GetGatherSpeed(a1, a2, a3) -- Line: 438
    if not a3 then
        local StatModifiers = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Progression")):WaitForChild("StatModifiers"))

        function a3(a1, a2_2, a3, a4) -- Line: 441; upvalues: StatModifiers (val), a2 (val)
            return StatModifiers.Resolve(a2, nil, a1, if a2_2 then StatModifiers.ParamsTag(a2_2) else "_")
        end
    end

    local Stat = (require(((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("BeesAndHive")):WaitForChild("BeeTypes")))):GetStat(a1.Type, "GatherTime")

    if a1.Type == "Gummy" then
        local GummyPower = a3("GummyPower")

        if GummyPower ~= nil and GummyPower > 0 then
            return 0
        end

        return Stat
    end

    if a1.Type == "Spicy" then
        local v1 = math.clamp(tonumber((a3("FlameHeat"))) or 0, 0, 1)

        if v1 > 0 then
            Stat = Stat / (1 + v1)
        end
    end

    return Stat
end

function u0.GetMaxEnergy(a1, a2, a3) -- Line: 462; upvalues: u0 (val), BeeMutations (val)
    if not a3 then
        local StatModifiers = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Progression")):WaitForChild("StatModifiers"))

        function a3(a1, a2_2, a3, a4) -- Line: 466; upvalues: StatModifiers (val), a2 (val)
            return StatModifiers.Resolve(a2, nil, a1, if a2_2 then StatModifiers.ParamsTag(a2_2) else "_")
        end
    end

    local v1 = u0._ApplyBeequipMul(a1, u0._ApplyBeequipAdd(a1, (require(((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("BeesAndHive")):WaitForChild("BeeTypes")))):GetStat(a1.Type, "MaxEnergy"), "EA"), "EM")
    local Level = a1.Level or a1.Lvl or 1
    v1 = (BeeMutations.CalculateStat(a1, v1, "MaxEnergy"))
        * (1 + (Level - 1) * u0.BonusesPerLevel.Energy)
    local v2 = a3("MaxBeeEnergy")

    if v2 then
        v1 = v1 * v2
    end

    return (math.floor(v1 + 0.5))
end

function u0.GetMovespeed(a1, a2, a3) -- Line: 484; upvalues: BeeMutations (val), u0 (val)
    if not a3 then
        local StatModifiers = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Progression")):WaitForChild("StatModifiers"))

        function a3(a1, a2_2, a3, a4) -- Line: 488; upvalues: StatModifiers (val), a2 (val)
            return StatModifiers.Resolve(a2, nil, a1, if a2_2 then StatModifiers.ParamsTag(a2_2) else "_")
        end
    end

    local Stat = (require(((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("BeesAndHive")):WaitForChild("BeeTypes")))):GetStat(a1.Type, "Movespeed")

    if a1.Type == "Digital" then
        local GetDriveEnhancementCount = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Combat")):WaitForChild("DigitalBeeConstants")).GetDriveEnhancementCount

        if 2000
            <= (GetDriveEnhancementCount(a2, "GlitchedDrive")) + GetDriveEnhancementCount(a2, "RedDrive")
                + GetDriveEnhancementCount(a2, "BlueDrive")
                + GetDriveEnhancementCount(a2, "WhiteDrive") then
            Stat = Stat + 10
        end
    end

    local v1 = BeeMutations.CalculateStat(a1, Stat, "Movespeed")
    local Level = a1.Level or a1.Lvl or 1
    local v2 = (u0._ApplyBeequipAdd(a1, v1, "MA"))
        * (1 + (Level - 1) * u0.BonusesPerLevel.Movespeed)
    v1 = a3("BeeMovespeedMultiplier")

    if v1 and a1.Type == "Mortar" and v1 > 1 then
        v1 = 1 + (v1 - 1) * 0.5
    end

    if v1 then
        v2 = v2 * v1
    end

    v1 = u0._ApplyBeequipMul(a1, v2, "MM")

    if a1.Type == "Gummy" then
        local GummyPower = a3("GummyPower")

        if GummyPower ~= nil and GummyPower > 0 then
            v1 = v1 * GummyPower
        end
    elseif a1.Type == "Mortar" then
        local v3 = math.clamp(tonumber((a3("FlameHeat"))) or 0, 0, 1)

        if v3 > 0 then
            v1 = v1 * (1 + 0.5 * v3)
        end
    elseif a1.Type == "Spicy" then
        local v4 = math.clamp(tonumber((a3("FlameHeat"))) or 0, 0, 1)

        if v4 > 0 then
            v1 = v1 * (1 + v4)
        end
    end

    if v1 < 0 then
        return 0
    end

    return v1
end

function u0.GetCriticalChance(a1, a2, a3) -- Line: 532; upvalues: BeeMutations (val), u0 (val)
    local v1, v2

    if not a3 then
        local StatModifiers = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Progression")):WaitForChild("StatModifiers"))

        function a3(a1, a2_2, a3, a4) -- Line: 536; upvalues: StatModifiers (val), a2 (val)
            return StatModifiers.Resolve(a2, nil, a1, if a2_2 then StatModifiers.ParamsTag(a2_2) else "_")
        end
    end

    _, v1, v2 = a3("CriticalChance", nil, true, true)

    return (u0._ApplyBeequipAdd(a1, BeeMutations.CalculateStat(a1, (v1 or 0) + ((require(((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("BeesAndHive")):WaitForChild("BeeTypes")))):GetStat(a1.Type, "CriticalChance") or 0), "CriticalChance"), "CRC"))
        * (v2 or 1)
end

function u0.GetSuperCritChance(a1, a2, a3) -- Line: 547; upvalues: u0 (val)
    local v1, v2

    if not a3 then
        local StatModifiers = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Progression")):WaitForChild("StatModifiers"))

        function a3(a1, a2_2, a3, a4) -- Line: 551; upvalues: StatModifiers (val), a2 (val)
            return StatModifiers.Resolve(a2, nil, a1, if a2_2 then StatModifiers.ParamsTag(a2_2) else "_")
        end
    end

    _, v1, v2 = a3("SuperCritChance", nil, true, true)

    return (u0._ApplyBeequipAdd(a1, (v1 or 0) + ((require(((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("BeesAndHive")):WaitForChild("BeeTypes")))):GetStat(a1.Type, "SuperCritChance") or 0), "SCC"))
        * (v2 or 1)
end

function u0.GetCriticalPower(a1, a2, a3) -- Line: 561; upvalues: u0 (val)
    local v1, v2

    if not a3 then
        local StatModifiers = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Progression")):WaitForChild("StatModifiers"))

        function a3(a1, a2_2, a3, a4) -- Line: 565; upvalues: StatModifiers (val), a2 (val)
            return StatModifiers.Resolve(a2, nil, a1, if a2_2 then StatModifiers.ParamsTag(a2_2) else "_")
        end
    end

    _, v1, v2 = a3("CriticalPower", nil, true, true)

    return (u0._ApplyBeequipAdd(a1, v1 or 1, "CRP")) * (v2 or 1)
end

function u0.GetSuperCritPower(a1, a2, a3) -- Line: 574; upvalues: u0 (val)
    local v1, v2

    if not a3 then
        local StatModifiers = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Progression")):WaitForChild("StatModifiers"))

        function a3(a1, a2_2, a3, a4) -- Line: 578; upvalues: StatModifiers (val), a2 (val)
            return StatModifiers.Resolve(a2, nil, a1, if a2_2 then StatModifiers.ParamsTag(a2_2) else "_")
        end
    end

    _, v1, v2 = a3("SuperCritPower", nil, true, true)

    return (u0._ApplyBeequipAdd(a1, v1, "SCP")) * (v2 or 1)
end

function u0.GetCooldownReduction(a1, a2, a3) -- Line: 587; upvalues: u0 (val), BeeMutations (val)
    if not a3 then
        local StatModifiers = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Progression")):WaitForChild("StatModifiers"))

        function a3(a1, a2_2, a3, a4) -- Line: 591; upvalues: StatModifiers (val), a2 (val)
            return StatModifiers.Resolve(a2, nil, a1, if a2_2 then StatModifiers.ParamsTag(a2_2) else "_")
        end
    end

    local v1 = 1 + (a3("BeeAbilityRate") or 0)

    if a1.Type == "Digital" and a2 then
        local DigitalBeeConstants = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Combat")):WaitForChild("DigitalBeeConstants"))
        v1 = v1
            + DigitalBeeConstants.STAT_BONUS_VALUE_PER_DRIVE.GlitchedDrive
                * (math.min(DigitalBeeConstants.GetDriveEnhancementCount(a2, "GlitchedDrive"), DigitalBeeConstants.MAX_DRIVE_ENHANCEMENTS))
    end

    return (math.clamp((BeeMutations.CalculateStat(a1, u0._ApplyBeequipMul(a1, v1, "AR"), "AbilityRate")) - 1, 0, 1))
end

function u0.GetGatherBubbleChance(a1, a2, a3) -- Line: 609; upvalues: u0 (val)
    local BeeTypes = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("BeesAndHive")):WaitForChild("BeeTypes"))
    local v1 = u0._ApplyBeequipAdd(a1, BeeTypes:GetStat(a1.Type, "GatherBubbleChance"), "BUC")

    if u0.HasTrait(a1, "Gifted") then
        v1 = v1 + (BeeTypes:GetGiftedStat(a1.Type, "GatherBubbleChance") or 0)
    end

    return v1
end

function u0.GetGatherFlameSpireChance(a1, a2, a3) -- Line: 619; upvalues: u0 (val)
    local BeeTypes = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("BeesAndHive")):WaitForChild("BeeTypes"))
    local v1 = u0._ApplyBeequipAdd(a1, BeeTypes:GetStat(a1.Type, "GatherFlameSpireChance") or 0, "FLC")
    local v2 = u0.HasTrait(a1, "Gifted")

    if v2 then
        v1 = v1 + (BeeTypes:GetGiftedStat(a1.Type, "GatherFlameSpireChance") or 0)
    end

    return v1, v2
end

function u0.GetGatherPollinateChance(a1, a2, a3) -- Line: 630; upvalues: u0 (val)
    return u0._ApplyBeequipAdd(a1, (require(((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("BeesAndHive")):WaitForChild("BeeTypes")))):GetStat(a1.Type, "GatherPollinateChance") or 0, "GPC")
end

function u0.GetAbilityPollenMultiplier(a1) -- Line: 635; upvalues: u0 (val)
    return u0._ApplyBeequipMul(a1, 1, "ABP")
end

function u0.GetMarkDurationMultiplier(a1) -- Line: 639; upvalues: u0 (val)
    return u0._ApplyBeequipMul(a1, 1, "MD")
end

function u0.GetPlanterGrowthMultiplier(a1) -- Line: 643
    return (require(((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("BeesAndHive")):WaitForChild("BeeTypes")))):GetStat(a1.Type, "PlanterGrowthMultiplier")
        or 1
end

function u0.GetPlanterNectarMultiplier(a1) -- Line: 646
    return (require(((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("BeesAndHive")):WaitForChild("BeeTypes")))):GetStat(a1.Type, "PlanterNectarMultiplier")
        or 1
end

function u0.GetPlanterVisitMultiplier(a1) -- Line: 649
    return (require(((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("BeesAndHive")):WaitForChild("BeeTypes")))):GetStat(a1.Type, "PlanterVisitMultiplier")
        or 1
end

function u0.GetInstantConversion(a1) -- Line: 652; upvalues: u0 (val), BeeMutations (val)
    local BeeTypes = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("BeesAndHive")):WaitForChild("BeeTypes"))
    local v1 = BeeTypes:GetStat(a1.Type, "InstantConversion") or 0

    if u0.HasTrait(a1, "Gifted") then
        v1 = v1 + (BeeTypes:GetGiftedStat(a1.Type, "InstantConversion") or 0)
    end

    return u0._ApplyBeequipAdd(a1, BeeMutations.CalculateStat(a1, v1, "InstantConversion"), "IC")
end

function u0.GetMutations(a1) -- Line: 662
    return require(script.BeeMutations).GetMutations(a1)
end

function u0.GetTags(a1) -- Line: 665; upvalues: u0 (val)
    local BeeTypes = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("BeesAndHive")):WaitForChild("BeeTypes"))
    local v1 = BeeTypes.GetTags(a1.Type)

    if not u0.HasTrait(a1, "Gifted") then
        table.insert(v1, "Ungifted Bee")
    else
        table.insert(v1, "Gifted Bee")
    end

    if a1.Summon then
        table.insert(v1, "Summoned " .. BeeTypes:Get(a1.Type).Rarity .. " Bee")
    end

    return v1
end

function u0.GetBeequips(a1) -- Line: 680
    return not a1.Equips and {} or a1.Equips
end

function u0.GetBeequip(a1) -- Line: 683
    if not a1.Equips or #a1.Equips <= 0 then
        return nil
    end

    return require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Equipment")):WaitForChild("Beequips").BeequipFile).FromData(a1.Equips[1])
end

function u0.GetTypeDef(a1) -- Line: 694
    if not a1 then
        return nil
    end

    local Type = a1.Type

    return require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("BeesAndHive")):WaitForChild("BeeTypes")):Get(Type)
end

return u0