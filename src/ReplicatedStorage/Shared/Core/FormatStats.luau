--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Shared.Core.FormatStats
-- Decompile time: 6.20 ms

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local StatModifiers = require(((ReplicatedStorage:WaitForChild("Game")):WaitForChild("Progression")):WaitForChild("StatModifiers"))
local MoneyLib = require((((ReplicatedStorage:WaitForChild("Shared")):WaitForChild("Utils")):WaitForChild("Utils")):WaitForChild("MoneyLib"))
local u37 = {}
local u38 = {
    ["Convert Rate"] = true,
    ["Convert Rate At Hive"] = true,
    ["Loot Luck"] = true,
    ["Critical Chance"] = true,
    ["Critical Power"] = true,
    ["Super-Crit Chance"] = true,
    ["Super-Crit Power"] = true,
    ["Bee Ability Rate"] = true,
    ["Dupe Chance"] = true,
    ["Instant Conversion"] = true,
    ["Instant White Conv"] = true,
    ["Instant Red Conv"] = true,
    ["Instant Blue Conv"] = true,
    ["Instant Bomb Conv"] = true,
    ["Instant Flame Conv"] = true,
    ["Instant Bubble Conv"] = true,
    ["Honey Per Pollen"] = true,
    ["Honey At Hive"] = true,
    Defense = true,
    ["Bond From Treats"] = true,
    ["Bond From Battle"] = true,
    ["Honey From Tokens"] = true,
    Goo = true,
    ["Goo Conversion"] = true,
}
local u63 = {
    Pollen = true,
    ["White Pollen"] = true,
    ["Red Pollen"] = true,
    ["Blue Pollen"] = true,
    ["Bomb Pollen"] = true,
    ["Buzz Bomb Pollen"] = true,
    ["Red Bomb Pollen"] = true,
    ["Blue Bomb Pollen"] = true,
    ["Bubble Pollen"] = true,
    ["Flame Pollen"] = true,
    ["Bee Gather Pollen"] = true,
    ["Bee Ability Pollen"] = true,
    ["Tool Pollen"] = true,
}
local u77 = {
    ["Convert Rate"] = true,
    ["Convert Rate At Hive"] = true,
    ["Loot Luck"] = true,
    ["Critical Power"] = true,
    ["Super-Crit Power"] = true,
    ["Bee Ability Rate"] = true,
    Pollen = true,
    ["White Pollen"] = true,
    ["Red Pollen"] = true,
    ["Blue Pollen"] = true,
    ["Bomb Pollen"] = true,
    ["Buzz Bomb Pollen"] = true,
    ["Red Bomb Pollen"] = true,
    ["Blue Bomb Pollen"] = true,
    ["Bubble Pollen"] = true,
    ["Flame Pollen"] = true,
    ["Tool Pollen"] = true,
    ["Collector Radius"] = true,
    ["Bee Gather Pollen"] = true,
    ["Bee Ability Pollen"] = true,
    ["Honey Per Pollen"] = true,
    ["Honey At Hive"] = true,
    ["Bond From Treats"] = true,
    ["Bond From Battle"] = true,
    ["Honey From Tokens"] = true,
    ["Attack Multiplier"] = true,
    Goo = true,
    ["Capacity Multiplier"] = true,
    ["White Field Capacity"] = true,
    ["Red Field Capacity"] = true,
    ["Blue Field Capacity"] = true,
    ["Ticket Chance"] = true,
    ["Mob Respawn Time"] = true,
}

function u37.FormatNumber(a1, a2) -- Line: 88; upvalues: MoneyLib (val)
    local v1, v2

    if a2 then
        return MoneyLib.NumToString(a1)
    end

    local v3 = tostring((math.floor(a1 + 0.5)))

    repeat
        v1, v2 = string.gsub(v3, "^(-?%d+)(%d%d%d)", "%1,%2")
        v3 = v1
    until v2 == 0

    return v3
end

local u112 = {
    Pollen = {Name = "PollenBonus"},
    ["White Pollen"] = {Name = "PollenBonus", Params = {Color = "White"}},
    ["Red Pollen"] = {Name = "PollenBonus", Params = {Color = "Red"}},
    ["Blue Pollen"] = {Name = "PollenBonus", Params = {Color = "Blue"}},
    ["Instant Conversion"] = {Name = "PollenConversion"},
    ["Instant White Conv"] = {Name = "PollenConversion", Params = {Color = "White"}},
    ["Instant Red Conv"] = {Name = "PollenConversion", Params = {Color = "Red"}},
    ["Instant Blue Conv"] = {Name = "PollenConversion", Params = {Color = "Blue"}},
    ["Instant Bomb Conv"] = {Name = "PollenConversion", Params = {Tag = "Bomb"}},
    ["Instant Flame Conv"] = {Name = "PollenConversion", Params = {Tag = "Flame"}},
    ["Instant Bubble Conv"] = {Name = "PollenConversion", Params = {Tag = "Bubble"}},
    ["Loot Luck"] = {Name = "Luck"},
    ["Honey Per Pollen"] = {Name = "PollenValue"},
    ["Honey At Hive"] = {Name = "HoneyAtHive"},
    ["Convert Rate"] = {Name = "BaseProductionRate"},
    ["Bonus Convert Amount"] = {Name = "BaseConversionRate"},
    ["Convert Rate At Hive"] = {Name = "ConversionAtHive"},
    Movespeed = {Name = "PlayerMovespeed"},
    ["Jump Power"] = {Name = "JumpPower"},
    Defense = {Name = "DamageReduction"},
    ["Defense Piercing"] = {Name = "DefensePiercing"},
    ["Bond From Treats"] = {Name = "TreatBondMultiplier"},
    ["Bond From Battle"] = {Name = "BattleBondMultiplier"},
    ["Honey From Tokens"] = {Name = "HoneyFromTokens"},
    ["Loot Multiplier"] = {Name = "MobLootMultiplier"},
    ["Mob Respawn Time"] = {Name = "MonsterCooldownReduction"},
    ["Bee Attack"] = {Name = "BeeAttack"},
    ["Attack Multiplier"] = {Name = "BeeAttackMultiplier"},
    ["Critical Chance"] = {Name = "CriticalChance"},
    ["Critical Power"] = {Name = "CriticalPower"},
    ["Super-Crit Chance"] = {Name = "SuperCritChance"},
    ["Super-Crit Power"] = {Name = "SuperCritPower"},
    ["Bee Ability Rate"] = {Name = "BeeAbilityRate"},
    ["Dupe Chance"] = {Name = "AbilityDupeChance"},
    ["Tool Pollen"] = {Name = "CollectorPollenMultiplier"},
    ["Bee Gather Pollen"] = {Name = "PollenBonus", Params = {Tag = "Bee Gather"}},
    ["Bee Ability Pollen"] = {Name = "PollenBonus", Params = {Tag = "Bee Ability"}},
    ["Bomb Pollen"] = {Name = "BombPollen"},
    ["Buzz Bomb Pollen"] = {Name = "BombPollen", Params = {Tag = "Buzz Bomb"}},
    ["Red Bomb Pollen"] = {Name = "BombPollen", Params = {Tag = "Red Bomb"}},
    ["Blue Bomb Pollen"] = {Name = "BombPollen", Params = {Tag = "Blue Bomb"}},
    ["Bubble Pollen"] = {Name = "PollenFromBubbles"},
    ["Flame Pollen"] = {Name = "PollenFromFlames"},
    ["Movement Collection"] = {Name = "MovementCollection"},
    ["Capacity Multiplier"] = {Name = "ContainerSpaceMultiplier"},
    ["White Field Capacity"] = {Name = "PollenCapacity", Params = {Color = "White"}},
    ["Red Field Capacity"] = {Name = "PollenCapacity", Params = {Color = "Red"}},
    ["Blue Field Capacity"] = {Name = "PollenCapacity", Params = {Color = "Blue"}},
    ["Red Attack"] = {Name = "BeeAttack", Params = {Color = "Red"}},
    ["Blue Attack"] = {Name = "BeeAttack", Params = {Color = "Blue"}},
    ["Colorless Attack"] = {Name = "BeeAttack", Params = {Color = "Colorless"}},
    Goo = {Name = "GooAmount"},
    ["Goo Conversion"] = {Name = "GooConversion"},
    ["Ticket Chance"] = {Name = "TicketChance"},
}

local function forEachBeeFile(a1, a2) -- Line: 159
    local Honeycomb = a1 and a1.Honeycomb

    if type(Honeycomb) ~= "table" then
        return
    end

    for k, v in pairs(Honeycomb) do
        if type(v) == "table" then
            for k2, i in pairs(v) do
                if type(i) == "table" and i.Type then
                    a2(i)
                end
            end
        end
    end
end

local function getHiveTotal(a1, a2) -- Line: 176; upvalues: forEachBeeFile (val)
    local success, err = pcall(function() -- Line: 177
        return require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("BeesAndHive")):WaitForChild("BeeStats"))
    end)

    if success and err then
        local u6 = 0
        forEachBeeFile(
            a1,
            function(a1_2) -- Line: 185; upvalues: a2 (val), u6 (ref), err (val), a1 (val)
                if a2 == "Convert Total" then
                    u6 = u6 + (err.GetConversionRate(a1_2, a1) or 0)
                    return
                end

                if a2 == "Attack Total" then
                    u6 = u6 + (err.GetAttack(a1_2, a1) or 0)
                    return
                end

                if a2 == "Gather Total" then
                    local v1, v2 = err.GetGatherAmounts(a1_2, a1, nil, false)

                    if v1 and v2 then
                        local v3 = (v1.White or 0) * (v2.White or 1)
                        local v4 = (v1.Red or 0) * (v2.Red or 1)
                        local v5 = (v1.Blue or 0) * (v2.Blue or 1)
                        u6 = u6 + (v3 + v4 + v5) / 3
                    end
                end
            end
        )

        return u6
    end

    return 0
end

local function getBaseCapacity(a1) -- Line: 203; upvalues: StatModifiers (val)
    local v1 = 200
    local v2 = 0
    local EquippedAccessories = a1.EquippedAccessories and a1.EquippedAccessories.Container

    if EquippedAccessories or not a1.EquippedBackpack then
        if EquippedAccessories then
            v1 = 0
        end
    elseif a1.EquippedBackpack ~= "None" then
        local success, err = pcall(function() -- Line: 209
            return require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Equipment")):WaitForChild("Backpacks"))
        end)

        if success and err then
            local v3 = err.GetStat(a1.EquippedBackpack, "Capacity")

            if v3 then
                v1 = tonumber(v3) or v1
            end
        end
    elseif EquippedAccessories then
        v1 = 0
    end

    if a1.EquippedAccessories then
        local success_2, err_2 = pcall(function() -- Line: 223
            return require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Equipment")):WaitForChild("Accessories"))
        end)
        local Types = success_2 and (err_2.GetTypes and err_2.GetTypes() or err_2.Types)

        if Types then
            local v4

            for k, v in pairs(a1.EquippedAccessories) do
                v4 = Types[v]

                if v4 and type(v4.Buff) == "table" then
                    for i, i2 in ipairs(v4.Buff) do
                        if i2.Type == "ContainerSpace"
                            and i2.Op == "Add"
                            and type(i2.Value) == "number" then
                            v2 = v2 + i2.Value
                        end
                    end
                end
            end
        end
    end

    local success_3, err_3 = pcall(function() -- Line: 241; upvalues: StatModifiers (upval), a1 (val)
        return StatModifiers.Resolve(a1, nil, "ContainerSpace", "_")
    end)

    if success_3 and err_3 and err_3 > 0 then
        v2 = v2 + err_3
    end

    return v1 + v2
end

function u37.GetSummary(a1, a2, a3, a4)
    -- Line: 251
    -- upvalues: StatModifiers (val), u112 (val), getHiveTotal (val), getBaseCapacity (val), MoneyLib (val), u37 (val)
    -- upvalues: u77 (val), u63 (val), u38 (val)
    local Multipliers, Overrides, WalkSpeed, err, err_2, err_3, err_4, err_5, err_6, err_7, err_8, err_9, success,
        success_2, success_3, success_4, success_5, success_6, success_7, success_8, success_9, v1, v2, v3, v4
    local v5 = {}

    if not a1 then
        return v5
    end

    local function resolve(a1_2, a2) -- Line: 255; upvalues: StatModifiers (upval), a1 (val)
        return StatModifiers.Resolve(a1, nil, a1_2, a2 and StatModifiers.ParamsTag(a2) or "_")
    end

    local function resolveProduct(a1_2) -- Line: 260; upvalues: StatModifiers (upval), a1 (val)
        local Name, Params
        local v1 = 1

        for i, v in ipairs(a1_2) do
            Name = v.Name
            Params = v.Params
            v1 = v1
                * (tonumber((StatModifiers.Resolve(a1, nil, Name, Params and StatModifiers.ParamsTag(Params) or "_")))
                    or 1)
        end

        return v1
    end

    local Settings = a1.Settings
    local v6 = Settings and Settings.AbbreviateAllNumbers == true
    local v7 = nil

    if a3 and a3.Character then
        v7 = a3.Character:FindFirstChildOfClass("Humanoid")
    end

    local v8 = a4

    for i, v in ipairs(a2) do
        local u37_2 = u112[v]

        if v == "Mob Respawn Time" then
            v1 = true
            WalkSpeed = if not Settings or Settings.UseMonsterRespawnMultipliers ~= false then
                math.clamp(1 - ((tonumber((StatModifiers.Resolve(a1, nil, "MonsterCooldownReduction", "_")))) or 0), 0.05, 1)
            else
                1
        elseif v == "Convert Total" or v == "Gather Total" or v == "Attack Total" then
            v1 = true
            WalkSpeed = getHiveTotal(a1, v)
        elseif v == "Base Capacity" then
            v1 = true
            WalkSpeed = getBaseCapacity(a1)
        elseif v == "Bee Gather Pollen" then
            success, err = pcall(function() -- Line: 298; upvalues: resolveProduct (val)
                return (resolveProduct({{Name = "PollenBonus", Params = {Tag = "Bee Gather"}}, {Name = "BeePollenBonus"}}))
            end)
            v1 = success
            WalkSpeed = err
        elseif v == "Tool Pollen" then
            success_2, err_2 = pcall(function() -- Line: 305; upvalues: resolveProduct (val)
                return (resolveProduct({{Name = "PollenBonus", Params = {Tag = "Tool"}}, {Name = "CollectorPollenMultiplier"}}))
            end)
            v1 = success_2
            WalkSpeed = err_2
        elseif v == "Bubble Pollen" then
            success_3, err_3 = pcall(function() -- Line: 312; upvalues: resolveProduct (val)
                return (resolveProduct({{Name = "PollenBonus", Params = {Tag = "Bubble"}}, {Name = "PollenFromBubbles"}}))
            end)
            v1 = success_3
            WalkSpeed = err_3
        elseif v == "Flame Pollen" then
            success_4, err_4 = pcall(function() -- Line: 319; upvalues: resolveProduct (val)
                return (resolveProduct({{Name = "PollenBonus", Params = {Tag = "Flame"}}, {Name = "PollenFromFlames"}}))
            end)
            v1 = success_4
            WalkSpeed = err_4
        elseif v == "Bomb Pollen" then
            success_5, err_5 = pcall(function() -- Line: 326; upvalues: resolveProduct (val)
                return (resolveProduct({{Name = "PollenBonus", Params = {Tag = "Bomb"}}, {Name = "BombPollen"}}))
            end)
            v1 = success_5
            WalkSpeed = err_5
        elseif v == "Buzz Bomb Pollen" or v == "Red Bomb Pollen" or v == "Blue Bomb Pollen" then
            success_9, err_9 = pcall(function() -- Line: 333; upvalues: v (val), resolveProduct (val)
                local v1 = string.gsub(v, " Pollen$", "")
                return (resolveProduct({
                    {Name = "PollenBonus", Params = {Tag = v1}},
                    {Name = "BombPollen"},
                    {Name = "BombPollen", Params = {Tag = v1}},
                }))
            end)
            v1 = success_9
            WalkSpeed = err_9
        elseif v == "White Field Capacity" or v == "Red Field Capacity" or v == "Blue Field Capacity" then
            success_8, err_8 = pcall(function() -- Line: 342; upvalues: v (val), resolveProduct (val)
                local v1 = string.match(v, "^(%w+)")
                return (resolveProduct({
                    {Name = "PollenCapacity", Params = {Color = v1}},
                    {Name = "ContainerSpaceMultiplier", Params = {Color = v1}},
                }))
            end)
            v1 = success_8
            WalkSpeed = err_8
        elseif not u37_2 then
            success_7, err_7 = pcall(function() -- Line: 360; upvalues: StatModifiers (upval), a1 (val), v (val)
                return StatModifiers.Resolve(a1, nil, v, "_")
            end)
            v1 = success_7
            WalkSpeed = err_7
        else
            success_6, err_6 = pcall(function() -- Line: 350; upvalues: u37_2 (val), StatModifiers (upval), a1 (val)
                return StatModifiers.Resolve(a1, nil, u37_2.Name, u37_2.Params and StatModifiers.ParamsTag(u37_2.Params) or "_")
            end)
            v1 = success_6
            WalkSpeed = err_6
        end

        if not v1 or WalkSpeed == nil then
            WalkSpeed = if not a1.Totals then
                if not a1[v] then 0 else a1[v]
            else
                if not a1.Totals[v] then
                    if not a1[v] then 0 else a1[v]
                else
                    a1.Totals[v]
        end

        if v ~= "Movespeed" then
            if v == "Jump Power" and v7 then
                WalkSpeed = v7.JumpPower
            end
        elseif v7 then
            WalkSpeed = v7.WalkSpeed
        elseif v == "Jump Power" and v7 then
            WalkSpeed = v7.JumpPower
        end

        if v == "Bee Ability Rate" then
            WalkSpeed = (WalkSpeed or 0) + 1
        elseif v == "Dupe Chance"
            and a1.RobuxPurchases
            and 0 < (a1.RobuxPurchases["x1.5 Digital Bee Dupe Chance"] or 0) then
            WalkSpeed = 0 < (WalkSpeed or 0) and WalkSpeed * 1.5 or 0.01
        end

        if type(v8) == "table" then
            Overrides = v8.Overrides and v8.Overrides[v]
            Multipliers = v8.Multipliers and v8.Multipliers[v]

            if tonumber(Overrides) then
                WalkSpeed = tonumber(Overrides)
            elseif tonumber(Multipliers) then
                WalkSpeed = (tonumber(WalkSpeed) or 0) * tonumber(Multipliers)
            end
        end

        if v == "Loot Multiplier" then
            v3 = tonumber(WalkSpeed) or 0
            v2 = "x"
                .. (if v6 then
                    MoneyLib.NumToString(v3)
                else
                    if not ((math.abs(v3 - (math.floor(v3 + 0.5)))) < 1e-06) then
                        tostring((math.floor(v3 * 100 + 0.5)) / 100)
                    else
                        u37.FormatNumber(v3, false))
        elseif u77[v] then
            v3 = math.floor(WalkSpeed * 100 + 0.5)
            v4 = u63[v] and u37.FormatNumber(v3, true) or tostring(v3)
            v2 = v4 .. "%"
        else
            v2 = if not u38[v] then
                u37.FormatNumber(WalkSpeed, v6)
            else
                (tostring((math.floor(WalkSpeed * 100 + 0.5)))) .. "%"
        end

        v5[v] = {Desc = v2}
    end

    return v5
end

u37.StatNames = {
    "Convert Rate",
    "Convert Rate At Hive",
    "Bonus Convert Amount",
    "Loot Luck",
    "Loot Multiplier",
    "Mob Respawn Time",
    "Critical Chance",
    "Critical Power",
    "Super-Crit Chance",
    "Super-Crit Power",
    "Bee Ability Rate",
    "Dupe Chance",
    "Pollen",
    "White Pollen",
    "Red Pollen",
    "Blue Pollen",
    "Bomb Pollen",
    "Buzz Bomb Pollen",
    "Red Bomb Pollen",
    "Blue Bomb Pollen",
    "Bubble Pollen",
    "Flame Pollen",
    "Bee Gather Pollen",
    "Bee Ability Pollen",
    "Tool Pollen",
    "Collector Radius",
    "Instant Conversion",
    "Instant White Conv",
    "Instant Red Conv",
    "Instant Blue Conv",
    "Instant Bomb Conv",
    "Instant Flame Conv",
    "Instant Bubble Conv",
    "Honey Per Pollen",
    "Honey At Hive",
    "Movespeed",
    "Movement Collection",
    "Jump Power",
    "Defense",
    "Bond From Treats",
    "Bond From Battle",
    "Honey From Tokens",
    "Bee Attack",
    "Red Attack",
    "Blue Attack",
    "Colorless Attack",
    "Attack Multiplier",
    "Goo",
    "Goo Conversion",
    "Capacity Multiplier",
    "White Field Capacity",
    "Red Field Capacity",
    "Blue Field Capacity",
    "Convert Total",
    "Gather Total",
    "Ticket Chance",
    "Attack Total",
}

return u37