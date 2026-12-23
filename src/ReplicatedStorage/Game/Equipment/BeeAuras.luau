--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Game.Equipment.BeeAuras
-- Decompile time: 7.19 ms

local BalanceState, Icon, TierBias
local u583 = {
    VERSION = 4,
    DEFAULT_SLOTS = 5,
    MAX_SLOTS = 10,
    MAX_TIER = 5,
    START_STORAGE_SLOTS = 10,
    MAX_STORAGE_SLOTS = 100,
    STORAGE_SLOT_UPGRADE_INTERVAL = 5,
    INBOX_CAPACITY = 25,
    INBOX_MAX_DUR = 172800,
}
local u587 = {}
local v1 = {
    Id = "PollenHalo",
    DisplayName = "Pollen Halo",
    Rarity = "Common",
    Description = "A soft ring that helps the whole hive gather.",
    BonusText = "+3% Pollen",
    Color = Color3.fromRGB(255, 219, 92),
    Modifiers = {{Type = "PollenBonus", Op = "Mul", Value = 1.03}},
    BeeModifiers = {{Stat = "GatherMul", Value = 1.02}},
    Effect = {Style = "Halo", Rate = 0, PerformanceClass = "Low"},
}
local v2 = {
    Id = "BlueHalo",
    DisplayName = "Blue Halo",
    Rarity = "Rare",
    Description = "A cool glow attuned to blue flowers.",
    BonusText = "+4% Blue Pollen",
    Color = Color3.fromRGB(74, 164, 255),
    Modifiers = {{Type = "PollenBonus", Op = "Mul", Value = 1.04, Params = {Color = "Blue"}}},
    BeeModifiers = {{Stat = "GatherBlueMul", Value = 1.03}},
    Effect = {Style = "Halo", Rate = 0, PerformanceClass = "Low"},
}
local v3 = {
    Id = "RedHalo",
    DisplayName = "Red Halo",
    Rarity = "Rare",
    Description = "A warm glow attuned to red flowers.",
    BonusText = "+4% Red Pollen",
    Color = Color3.fromRGB(255, 91, 86),
    Modifiers = {{Type = "PollenBonus", Op = "Mul", Value = 1.04, Params = {Color = "Red"}}},
    BeeModifiers = {{Stat = "GatherRedMul", Value = 1.03}},
    Effect = {Style = "Halo", Rate = 0, PerformanceClass = "Low"},
}
local v4 = {
    Id = "WhiteHalo",
    DisplayName = "White Halo",
    Rarity = "Rare",
    Description = "A clean glow attuned to white flowers.",
    BonusText = "+4% White Pollen",
    Color = Color3.fromRGB(239, 239, 225),
    Modifiers = {{Type = "PollenBonus", Op = "Mul", Value = 1.04, Params = {Color = "White"}}},
    BeeModifiers = {{Stat = "GatherWhiteMul", Value = 1.03}},
    Effect = {Style = "Halo", Rate = 0, PerformanceClass = "Low"},
}
local v5 = {
    Id = "GatheringGleam",
    DisplayName = "Gathering Gleam",
    Rarity = "Epic",
    Description = "A quiet shimmer that sharpens every bee's gathering.",
    BonusText = "+3% Pollen From Bees",
    Color = Color3.fromRGB(148, 231, 116),
    Modifiers = {{Type = "BeePollenBonus", Op = "Mul", Value = 1.03}},
    BeeModifiers = {{Stat = "GatherMul", Value = 1.04}},
    Effect = {Style = "Spark", Rate = 1, PerformanceClass = "Low"},
}
local v6 = {
    Id = "BraveSpark",
    DisplayName = "Brave Spark",
    Rarity = "Epic",
    Description = "A steady spark that emboldens the hive.",
    BonusText = "+3% Bee Attack",
    Color = Color3.fromRGB(255, 139, 61),
    Modifiers = {{Type = "BeeAttackMultiplier", Op = "Mul", Value = 1.03}},
    BeeModifiers = {{Stat = "AttackMul", Value = 1.04}},
    Effect = {Style = "Spark", Rate = 1, PerformanceClass = "Low"},
}
local v7 = {
    Id = "FocusLens",
    DisplayName = "Focus Lens",
    Rarity = "Epic",
    Description = "A small violet lens that makes openings easier to spot.",
    BonusText = "+1% Critical Chance",
    Color = Color3.fromRGB(255, 89, 157),
    Modifiers = {{Type = "CriticalChance", Op = "Add", Value = 0.01}},
    BeeModifiers = {{Stat = "CriticalChance", Value = 0.01}},
    Effect = {Style = "Orbit", Rate = 0, PerformanceClass = "Low"},
}
local v8 = {
    Id = "SharpStar",
    DisplayName = "Sharp Star",
    Rarity = "Legendary",
    Description = "A pointed glint that makes critical hits sting.",
    BonusText = "+5% Critical Power",
    Color = Color3.fromRGB(255, 236, 128),
    Modifiers = {{Type = "CriticalPower", Op = "Add", Value = 0.05}},
    BeeModifiers = {{Stat = "CriticalPower", Value = 0.05}},
    Effect = {Style = "Star", Rate = 1, PerformanceClass = "Low"},
}
local v9 = {
    Id = "HiveGlow",
    DisplayName = "Hive Glow",
    Rarity = "Rare",
    Description = "A familiar light that helps bees settle in at the hive.",
    BonusText = "+4% Convert Rate At Hive",
    Color = Color3.fromRGB(255, 188, 67),
    Modifiers = {{Type = "ConversionAtHive", Op = "Mul", Value = 1.04}},
    BeeModifiers = {{Stat = "ConvertAtHiveMul", Value = 1.05}},
    Effect = {Style = "Glow", Rate = 0, PerformanceClass = "Low"},
}
local v10 = {
    Id = "HoneyOrbit",
    DisplayName = "Honey Orbit",
    Rarity = "Rare",
    Description = "Tiny honey motes circle the equipped bee.",
    BonusText = "+4% Honey From Tokens",
    Color = Color3.fromRGB(255, 194, 48),
    Modifiers = {{Type = "HoneyFromTokens", Op = "Mul", Value = 1.04}},
    BeeModifiers = {{Stat = "ConvertMul", Value = 1.03}},
    Effect = {Style = "Orbit", Rate = 0, PerformanceClass = "Low"},
}
local v11 = {
    Id = "PocketCloud",
    DisplayName = "Pocket Cloud",
    Rarity = "Epic",
    Description = "A little cloud that gives your container room to breathe.",
    BonusText = "+2.5% Capacity",
    Color = Color3.fromRGB(194, 230, 255),
    Modifiers = {{Type = "ContainerSpaceMultiplier", Op = "Mul", Value = 1.025}},
    BeeModifiers = {{Stat = "EnergyMul", Value = 1.05}},
    Effect = {Style = "Cloud", Rate = 1, PerformanceClass = "Low"},
}
local v12 = {
    Id = "PatientPulse",
    DisplayName = "Patient Pulse",
    Rarity = "Rare",
    Description = "A slow pulse that lets ability tokens linger.",
    BonusText = "+5% Ability Token Lifespan",
    Color = Color3.fromRGB(130, 255, 215),
    Modifiers = {{Type = "AbilityTokenLifespan", Op = "Mul", Value = 1.05}},
    BeeModifiers = {{Stat = "AbilityRate", Value = 1.03}},
    Effect = {Style = "Pulse", Rate = 0, PerformanceClass = "Low"},
}
local v13 = {
    Id = "BombBloom",
    DisplayName = "Bomb Bloom",
    Rarity = "Epic",
    Description = "A compact bloom that strengthens bomb pollen.",
    BonusText = "+4% Bomb Pollen",
    Color = Color3.fromRGB(183, 116, 255),
    Modifiers = {{Type = "BombPollen", Op = "Mul", Value = 1.04}},
    BeeModifiers = {{Stat = "BombPollen", Value = 1.05}},
    Effect = {Style = "Petals", Rate = 1, PerformanceClass = "Low"},
}
local v14 = {
    Id = "GooeyOrbit",
    DisplayName = "Gooey Orbit",
    Rarity = "Epic",
    Description = "A gummy bead that circles without dripping.",
    BonusText = "+4% Goo",
    Color = Color3.fromRGB(102, 255, 112),
    Modifiers = {{Type = "GooAmount", Op = "Mul", Value = 1.04}},
    BeeModifiers = {{Stat = "AbilityPollen", Value = 1.04}},
    Effect = {Style = "Orbit", Rate = 0, PerformanceClass = "Low"},
}
local v15 = {
    Id = "BubbleVeil",
    DisplayName = "Bubble Veil",
    Rarity = "Epic",
    Description = "A thin blue veil that empowers bubbles.",
    BonusText = "+5% Pollen From Bubbles",
    Color = Color3.fromRGB(93, 211, 255),
    Modifiers = {{Type = "PollenFromBubbles", Op = "Mul", Value = 1.05}},
    BeeModifiers = {{Stat = "BubblePollen", Value = 1.06}},
    Effect = {Style = "Bubbles", Rate = 1, PerformanceClass = "Low"},
}
local v16 = {
    Id = "EmberCrown",
    DisplayName = "Ember Crown",
    Rarity = "Epic",
    Description = "Three tame embers hover above the bee.",
    BonusText = "+5% Pollen From Flames",
    Color = Color3.fromRGB(255, 105, 45),
    Modifiers = {{Type = "PollenFromFlames", Op = "Mul", Value = 1.05}},
    BeeModifiers = {{Stat = "GatherRedMul", Value = 1.04}},
    Effect = {Style = "Crown", Rate = 1, PerformanceClass = "Low"},
}
u587[1] = v1
u587[2] = v2
u587[3] = v3
u587[4] = v4
u587[5] = v5
u587[6] = v6
u587[7] = v7
u587[8] = v8
u587[9] = v9
u587[10] = v10
u587[11] = v11
u587[12] = v12
u587[13] = v13
u587[14] = v14
u587[15] = v15
u587[16] = v16
v1 = {
    Id = "NectarWisp",
    DisplayName = "Nectar Wisp",
    Rarity = "Legendary",
    Description = "A gentle wisp that keeps nectar effects humming.",
    BonusText = "+2% Nectar",
    Color = Color3.fromRGB(237, 154, 255),
    Modifiers = {{Type = "NectarMultiplier", Op = "Mul", Value = 1.02}},
    BeeModifiers = {{Stat = "MovespeedMul", Value = 1.04}},
    Effect = {Style = "Wisp", Rate = 1, PerformanceClass = "Low"},
}
v2 = {
    Id = "BondRibbon",
    DisplayName = "Bond Ribbon",
    Rarity = "Rare",
    Description = "A ribbon-like trail that makes treats more meaningful.",
    BonusText = "+5% Bond From Treats",
    Color = Color3.fromRGB(255, 145, 184),
    Modifiers = {{Type = "TreatBondMultiplier", Op = "Mul", Value = 1.05}},
    BeeModifiers = {{Stat = "EnergyMul", Value = 1.05}},
    Effect = {Style = "Ribbon", Rate = 0, PerformanceClass = "Low"},
}
v3 = {
    Id = "LuckyFirefly",
    DisplayName = "Lucky Firefly",
    Rarity = "Legendary",
    Description = "A lucky light that stays close to its bee.",
    BonusText = "+2% Loot Luck",
    Color = Color3.fromRGB(215, 255, 94),
    Modifiers = {{Type = "Luck", Op = "Mul", Value = 1.02}},
    BeeModifiers = {{Stat = "CriticalChance", Value = 0.01}},
    Effect = {Style = "Orbit", Rate = 1, PerformanceClass = "Low"},
}
v4 = {
    Id = "GuardingMoon",
    DisplayName = "Guarding Moon",
    Rarity = "Legendary",
    Description = "A calm crescent that shields its beekeeper.",
    BonusText = "+2% Defense",
    Color = Color3.fromRGB(145, 160, 255),
    Modifiers = {{Type = "DamageReduction", Op = "Add", Value = 0.02}},
    BeeModifiers = {{Stat = "EnergyMul", Value = 1.08}},
    Effect = {Style = "Crescent", Rate = 0, PerformanceClass = "Low"},
}
u587[17] = v1
u587[18] = v2
u587[19] = v3
u587[20] = v4
v1 = {
    PollenHalo = {
        BonusText = "+10% Pollen",
        BeeModifiers = {
            {Stat = "GatherMul", Value = 1.1},
            {Stat = "AbilityPollen", Value = 1.06},
            {Stat = "EnergyMul", Value = 1.08},
        },
        Modifiers = {
            {Type = "PollenBonus", Op = "Mul", Value = 1.1},
            {Type = "ContainerSpaceMultiplier", Op = "Mul", Value = 1.06},
            {Type = "BeeAbilityRate", Op = "Add", Value = 0.04},
        },
    },
    BlueHalo = {
        BonusText = "+15% Blue Pollen",
        BeeModifiers = {
            {Stat = "GatherBlueMul", Value = 1.15},
            {Stat = "BlueBombPollen", Value = 1.1},
            {Stat = "ConvertMul", Value = 1.08},
            {Stat = "EnergyMul", Value = 1.08},
        },
        Modifiers = {
            {Type = "PollenBonus", Op = "Mul", Value = 1.15, Params = {Color = "Blue"}},
            {Type = "PollenCapacity", Op = "Mul", Value = 1.1, Params = {Color = "Blue"}},
            {Type = "PollenConversion", Op = "Add", Value = 0.04, Params = {Color = "Blue"}},
            {Type = "PollenFromBubbles", Op = "Mul", Value = 1.08},
        },
    },
    RedHalo = {
        BonusText = "+15% Red Pollen",
        BeeModifiers = {
            {Stat = "GatherRedMul", Value = 1.15},
            {Stat = "RedBombPollen", Value = 1.1},
            {Stat = "AttackMul", Value = 1.08},
            {Stat = "EnergyMul", Value = 1.08},
        },
        Modifiers = {
            {Type = "PollenBonus", Op = "Mul", Value = 1.15, Params = {Color = "Red"}},
            {Type = "PollenCapacity", Op = "Mul", Value = 1.1, Params = {Color = "Red"}},
            {Type = "PollenConversion", Op = "Add", Value = 0.04, Params = {Color = "Red"}},
            {Type = "PollenFromFlames", Op = "Mul", Value = 1.08},
        },
    },
    WhiteHalo = {
        BonusText = "+15% White Pollen",
        BeeModifiers = {
            {Stat = "GatherWhiteMul", Value = 1.15},
            {Stat = "ConvertMul", Value = 1.1},
            {Stat = "AbilityPollen", Value = 1.08},
            {Stat = "EnergyMul", Value = 1.08},
        },
        Modifiers = {
            {Type = "PollenBonus", Op = "Mul", Value = 1.15, Params = {Color = "White"}},
            {Type = "PollenCapacity", Op = "Mul", Value = 1.1, Params = {Color = "White"}},
            {Type = "PollenConversion", Op = "Add", Value = 0.04, Params = {Color = "White"}},
            {Type = "PollenBonus", Op = "Mul", Value = 1.06, Params = {Tag = "Bee Gather"}},
        },
    },
    GatheringGleam = {
        BonusText = "+15% Bee Gather Pollen",
        BeeModifiers = {
            {Stat = "GatherMul", Value = 1.18},
            {Stat = "AbilityPollen", Value = 1.12},
            {Stat = "AbilityRate", Value = 1.1},
            {Stat = "GatherPollinationChance", Value = 0.05},
        },
        Modifiers = {
            {Type = "PollenBonus", Op = "Mul", Value = 1.15, Params = {Tag = "Bee Gather"}},
            {Type = "PollenBonus", Op = "Mul", Value = 1.12, Params = {Tag = "Bee Ability"}},
            {Type = "PollenBonus", Op = "Mul", Value = 1.1},
            {Type = "BeeAbilityRate", Op = "Add", Value = 0.08},
        },
    },
    BraveSpark = {
        BonusText = "+15% Bee Attack",
        BeeModifiers = {
            {Stat = "AttackMul", Value = 1.2},
            {Stat = "CriticalChance", Value = 0.04},
            {Stat = "CriticalPower", Value = 0.15},
            {Stat = "MovespeedMul", Value = 1.1},
        },
        Modifiers = {
            {Type = "BeeAttackMultiplier", Op = "Mul", Value = 1.15},
            {Type = "CriticalChance", Op = "Add", Value = 0.03},
            {Type = "CriticalPower", Op = "Add", Value = 0.12},
            {Type = "BeeMovespeedMultiplier", Op = "Mul", Value = 1.08},
        },
    },
    FocusLens = {
        BonusText = "+5% Critical Chance",
        BeeModifiers = {
            {Stat = "CriticalChance", Value = 0.06},
            {Stat = "CriticalPower", Value = 0.18},
            {Stat = "AbilityRate", Value = 1.12},
            {Stat = "SuperCritChance", Value = 0.02},
        },
        Modifiers = {
            {Type = "CriticalChance", Op = "Add", Value = 0.05},
            {Type = "CriticalPower", Op = "Add", Value = 0.18},
            {Type = "BeeAbilityRate", Op = "Add", Value = 0.1},
            {Type = "AbilityDupeChance", Op = "Add", Value = 0.03},
        },
    },
    SharpStar = {
        BonusText = "+25% Critical Power",
        BeeModifiers = {
            {Stat = "AttackMul", Value = 1.18},
            {Stat = "CriticalChance", Value = 0.08},
            {Stat = "CriticalPower", Value = 0.3},
            {Stat = "SuperCritChance", Value = 0.04},
            {Stat = "SuperCritPower", Value = 0.25},
        },
        Modifiers = {
            {Type = "BeeAttackMultiplier", Op = "Mul", Value = 1.15},
            {Type = "CriticalChance", Op = "Add", Value = 0.06},
            {Type = "CriticalPower", Op = "Add", Value = 0.25},
            {Type = "SuperCritChance", Op = "Add", Value = 0.03},
            {Type = "SuperCritPower", Op = "Add", Value = 0.2},
        },
    },
    HiveGlow = {
        BonusText = "+18% Convert Rate At Hive",
        BeeModifiers = {
            {Stat = "ConvertAtHiveMul", Value = 1.2},
            {Stat = "ConvertMul", Value = 1.12},
            {Stat = "EnergyMul", Value = 1.12},
            {Stat = "AbilityRate", Value = 1.06},
        },
        Modifiers = {
            {Type = "ConversionAtHive", Op = "Mul", Value = 1.18},
            {Type = "HoneyAtHive", Op = "Add", Value = 0.12},
            {Type = "ContainerSpaceMultiplier", Op = "Mul", Value = 1.08},
            {Type = "PollenBonus", Op = "Mul", Value = 1.06},
        },
    },
    HoneyOrbit = {
        BonusText = "+18% Honey From Tokens",
        BeeModifiers = {
            {Stat = "ConvertMul", Value = 1.15},
            {Stat = "ConvertAtHiveMul", Value = 1.12},
            {Stat = "AbilityRate", Value = 1.08},
            {Stat = "GatherMul", Value = 1.06},
        },
        Modifiers = {
            {Type = "HoneyFromTokens", Op = "Mul", Value = 1.18},
            {Type = "HoneyAtHive", Op = "Add", Value = 0.1},
            {Type = "ConversionAtHive", Op = "Mul", Value = 1.1},
            {Type = "Luck", Op = "Add", Value = 0.02},
        },
    },
    PocketCloud = {
        BonusText = "+20% Capacity",
        BeeModifiers = {
            {Stat = "EnergyMul", Value = 1.25},
            {Stat = "MovespeedMul", Value = 1.12},
            {Stat = "GatherBlueMul", Value = 1.1},
            {Stat = "BubbleChance", Value = 0.04},
        },
        Modifiers = {
            {Type = "ContainerSpaceMultiplier", Op = "Mul", Value = 1.2},
            {Type = "PollenCapacity", Op = "Mul", Value = 1.12, Params = {Color = "Blue"}},
            {Type = "MovementCollection", Op = "Mul", Value = 1.1},
            {Type = "PollenConversion", Op = "Add", Value = 0.03},
        },
    },
    PatientPulse = {
        BonusText = "+20% Ability Token Lifespan",
        BeeModifiers = {
            {Stat = "AbilityRate", Value = 1.15},
            {Stat = "EnergyMul", Value = 1.15},
            {Stat = "MarkDur", Value = 1.12},
            {Stat = "MovespeedMul", Value = 1.08},
        },
        Modifiers = {
            {Type = "AbilityTokenLifespan", Op = "Mul", Value = 1.2},
            {Type = "BeeAbilityRate", Op = "Add", Value = 0.1},
            {Type = "AbilityDupeChance", Op = "Add", Value = 0.03},
            {Type = "ContainerSpaceMultiplier", Op = "Mul", Value = 1.08},
        },
    },
    BombBloom = {
        BonusText = "+20% Bomb Pollen",
        BeeModifiers = {
            {Stat = "BombPollen", Value = 1.25},
            {Stat = "RedBombPollen", Value = 1.15},
            {Stat = "BlueBombPollen", Value = 1.15},
            {Stat = "BuzzBombPollen", Value = 1.15},
            {Stat = "AbilityRate", Value = 1.1},
        },
        Modifiers = {
            {Type = "BombPollen", Op = "Mul", Value = 1.2},
            {Type = "PollenConversion", Op = "Add", Value = 0.06, Params = {Tag = "Bomb"}},
            {Type = "PollenBonus", Op = "Mul", Value = 1.12, Params = {Tag = "Bee Ability"}},
            {Type = "BeeAbilityRate", Op = "Add", Value = 0.08},
        },
    },
    GooeyOrbit = {
        BonusText = "+20% Goo",
        BeeModifiers = {
            {Stat = "AbilityPollen", Value = 1.2},
            {Stat = "GatherMul", Value = 1.12},
            {Stat = "ConvertMul", Value = 1.12},
            {Stat = "MovespeedMul", Value = 1.1},
        },
        Modifiers = {
            {Type = "GooAmount", Op = "Mul", Value = 1.2},
            {Type = "GooConversion", Op = "Mul", Value = 1.15},
            {Type = "PollenBonus", Op = "Mul", Value = 1.1},
            {Type = "PollenConversion", Op = "Add", Value = 0.04},
        },
    },
    BubbleVeil = {
        BonusText = "+22% Pollen From Bubbles",
        BeeModifiers = {
            {Stat = "BubblePollen", Value = 1.25},
            {Stat = "BubbleChance", Value = 0.06},
            {Stat = "GatherBlueMul", Value = 1.15},
            {Stat = "AbilityRate", Value = 1.12},
        },
        Modifiers = {
            {Type = "PollenFromBubbles", Op = "Mul", Value = 1.22},
            {Type = "PollenConversion", Op = "Add", Value = 0.07, Params = {Tag = "Bubble"}},
            {Type = "PollenBonus", Op = "Mul", Value = 1.12, Params = {Color = "Blue"}},
            {Type = "ContainerSpaceMultiplier", Op = "Mul", Value = 1.1},
        },
    },
    EmberCrown = {
        BonusText = "+22% Pollen From Flames",
        BeeModifiers = {
            {Stat = "FlamePollen", Value = 1.25},
            {Stat = "FlameChance", Value = 0.06},
            {Stat = "GatherRedMul", Value = 1.15},
            {Stat = "AttackMul", Value = 1.12},
        },
        Modifiers = {
            {Type = "PollenFromFlames", Op = "Mul", Value = 1.22},
            {Type = "PollenConversion", Op = "Add", Value = 0.07, Params = {Tag = "Flame"}},
            {Type = "PollenBonus", Op = "Mul", Value = 1.12, Params = {Color = "Red"}},
            {Type = "BeeAttackMultiplier", Op = "Mul", Value = 1.08},
        },
    },
    NectarWisp = {
        BonusText = "+12% Nectar",
        BeeModifiers = {
            {Stat = "Nectar", Value = 1.25},
            {Stat = "AbilityRate", Value = 1.18},
            {Stat = "MovespeedMul", Value = 1.18},
            {Stat = "EnergyMul", Value = 1.2},
            {Stat = "GatherMul", Value = 1.12},
        },
        Modifiers = {
            {Type = "NectarMultiplier", Op = "Mul", Value = 1.12},
            {Type = "BeeAbilityRate", Op = "Add", Value = 0.12},
            {Type = "AbilityTokenLifespan", Op = "Mul", Value = 1.18},
            {Type = "BeeMovespeedMultiplier", Op = "Mul", Value = 1.12},
            {Type = "PollenBonus", Op = "Mul", Value = 1.1},
        },
    },
    BondRibbon = {
        BonusText = "+25% Bond From Treats",
        BeeModifiers = {
            {Stat = "EnergyMul", Value = 1.18},
            {Stat = "MovespeedMul", Value = 1.12},
            {Stat = "GatherMul", Value = 1.1},
            {Stat = "AbilityRate", Value = 1.08},
        },
        Modifiers = {
            {Type = "TreatBondMultiplier", Op = "Mul", Value = 1.25},
            {Type = "BattleBondMultiplier", Op = "Mul", Value = 1.2},
            {Type = "BeeMovespeedMultiplier", Op = "Mul", Value = 1.08},
            {Type = "AbilityTokenLifespan", Op = "Mul", Value = 1.1},
        },
    },
    LuckyFirefly = {
        BonusText = "+10% Loot Luck",
        BeeModifiers = {
            {Stat = "CriticalChance", Value = 0.07},
            {Stat = "SuperCritChance", Value = 0.03},
            {Stat = "MovespeedMul", Value = 1.18},
            {Stat = "AbilityRate", Value = 1.15},
            {Stat = "GatherPollinationChance", Value = 0.05},
        },
        Modifiers = {
            {Type = "Luck", Op = "Add", Value = 0.1},
            {Type = "MobLootMultiplier", Op = "Mul", Value = 1.2},
            {Type = "TicketChance", Op = "Add", Value = 0.05},
            {Type = "CriticalChance", Op = "Add", Value = 0.04},
            {Type = "BeeMovespeedMultiplier", Op = "Mul", Value = 1.1},
        },
    },
    GuardingMoon = {
        BonusText = "+10% Defense",
        BeeModifiers = {
            {Stat = "EnergyMul", Value = 1.25},
            {Stat = "AttackMul", Value = 1.18},
            {Stat = "CriticalPower", Value = 0.2},
            {Stat = "MovespeedMul", Value = 1.1},
            {Stat = "ConvertMul", Value = 1.08},
        },
        Modifiers = {
            {Type = "DamageReduction", Op = "Add", Value = 0.1},
            {Type = "DodgeChance", Op = "Add", Value = 0.05},
            {Type = "BeeAttackMultiplier", Op = "Mul", Value = 1.12},
            {Type = "ContainerSpaceMultiplier", Op = "Mul", Value = 1.12},
            {Type = "BeeMovespeedMultiplier", Op = "Mul", Value = 1.08},
        },
    },
}
v2 = {
    Common = {3.5, 1},
    Rare = {3, 1},
    Epic = {2.5, 1},
    Legendary = {2, 1},
    Mythic = {1.75, 1},
}
local u579 = {}

for i, v in ipairs(u587) do
    v9 = v1[v.Id]

    if v9 then
        v.BonusText = v9.BonusText
        v.BeeModifiers = v9.BeeModifiers
        v.Modifiers = v9.Modifiers
    end

    v.Order = i
    TierBias = v.TierBias or v2[v.Rarity] or {3, 1}
    v.TierBias = TierBias
    Icon = v.Icon or ""
    v.Icon = Icon
    BalanceState = v.BalanceState or "Draft"
    v.BalanceState = BalanceState
    u579[v.Id] = v
end

function u583.Get(a1) -- Line: 578; upvalues: u579 (val)
    return u579[a1]
end

function u583.GetAll() -- Line: 582; upvalues: u587 (val)
    return u587
end

function u583.IsKnown(a1) -- Line: 586; upvalues: u579 (val)
    return u579[a1] ~= nil
end

function u583.GetDefaultData() -- Line: 590; upvalues: u583 (val)
    return {
        Version = u583.VERSION,
        Slots = u583.DEFAULT_SLOTS,
        Owned = {},
        Storage = {},
        StorageCapacity = u583.START_STORAGE_SLOTS,
        Inbox = {},
        Equipped = {},
        Tiers = {},
    }
end

function u583.GetOwnedCount(a1, a2) -- Line: 603
    local BeeAuras = a1 and a1.BeeAuras
    local Owned = BeeAuras and BeeAuras.Owned

    return (math.max(0, (math.floor((tonumber(Owned and Owned[a2])) or 0))))
end

function u583.GetStoredCount(a1, a2) -- Line: 609
    local BeeAuras = a1 and a1.BeeAuras
    local Storage = BeeAuras and BeeAuras.Storage

    return (math.max(0, (math.floor((tonumber(Storage and Storage[a2])) or 0))))
end

function u583.GetStorageUsed(a1) -- Line: 615
    local BeeAuras = a1 and a1.BeeAuras
    local v1 = 0
    local _pairs = pairs

    for k, v in _pairs(
        not (type(BeeAuras and BeeAuras.Storage) ~= "table") and BeeAuras.Storage or {}
    ) do
        v1 = v1 + math.max(0, (math.floor((tonumber(v)) or 0)))
    end

    return v1
end

function u583.GetInboxCount(a1, a2) -- Line: 624
    local BeeAuras = a1 and a1.BeeAuras
    local v1 = 0
    local _ipairs = ipairs
    local Inbox_2 = not (type(BeeAuras and BeeAuras.Inbox) ~= "table") and BeeAuras.Inbox
        or {}
    local v2 = a2

    for i, v in _ipairs(Inbox_2) do
        if type(v) == "table" then
            if v2 == nil or v.Type == v2 then
                v1 = v1 + math.max(0, (math.floor((tonumber(v.Amount)) or 0)))
            end
        end
    end

    return v1
end

local u521 = {0.85, 0.95, 1.05, 1.15, 1.25}
local u527 = {1, 2, 3, 4}
local u532 = nil

local function getTierRecord(a1, a2) -- Line: 639
    local BeeAuras = a1 and a1.BeeAuras and a1.BeeAuras.Tiers
    local v1 = false

    if type(BeeAuras) == "table" then
        v1 = BeeAuras[a2]
    end

    return not (type(v1) ~= "table") and v1 or nil
end

function u583.GetTier(a1, a2) -- Line: 645; upvalues: u583 (val)
    if (u583.GetOwnedCount(a1, a2)) + u583.GetStoredCount(a1, a2)
        + u583.GetInboxCount(a1, a2)
        <= 0 then
        return 0
    end

    local BeeAuras = a1 and a1.BeeAuras and a1.BeeAuras.Tiers
    local v1 = false

    if type(BeeAuras) == "table" then
        v1 = BeeAuras[a2]
    end

    local v2 = not (type(v1) ~= "table") and v1 or nil

    return (math.clamp(math.floor((tonumber(v2 and (v2.Tier or v2.Level))) or 1), 1, u583.MAX_TIER))
end

function u583.GetTierSeed(a1, a2) -- Line: 653
    local BeeAuras = a1 and a1.BeeAuras and a1.BeeAuras.Tiers
    local v1 = false

    if type(BeeAuras) == "table" then
        v1 = BeeAuras[a2]
    end

    local v2 = not (type(v1) ~= "table") and v1 or nil

    return (math.clamp(math.floor((tonumber(v2 and v2.Seed)) or 1), 1, 2147483000))
end

function u583.GetFusionCost(a1, a2) -- Line: 658; upvalues: u583 (val), u527 (val)
    local v1 = u583.GetTier(a1, a2)

    if not (v1 <= 0) and not (u583.MAX_TIER <= v1) then
        return u527[v1] or 1
    end

    return nil
end

function u583.GetAvailableFusionCopies(a1, a2) -- Line: 666; upvalues: u583 (val)
    return (math.max(0, (u583.GetOwnedCount(a1, a2)) - 1))
end

function u583.CanFuse(a1, a2) -- Line: 670; upvalues: u583 (val)
    local v1 = u583.GetFusionCost(a1, a2)
    local v2 = false

    if v1 ~= nil then
        v2 = v1 <= u583.GetAvailableFusionCopies(a1, a2)
    end

    return v2
end

function u583.GetFusionInfo(a1, a2) -- Line: 675; upvalues: u583 (val)
    local v1 = u583.GetTier(a1, a2)
    local v2 = u583.GetFusionCost(a1, a2)
    local v3 = u583.GetAvailableFusionCopies(a1, a2)
    local v4 = {
        AuraType = a2,
        Tier = v1,
        MaxTier = u583.MAX_TIER,
        Owned = u583.GetOwnedCount(a1, a2),
        Duplicates = v3,
        Cost = v2,
    }
    local v5 = false

    if v2 ~= nil then
        v5 = v2 <= v3
    end

    v4.CanFuse = v5
    v4.Quality = v1 > 0 and u583.GetTierQuality(a1, a2) or 0

    return v4
end

local function statRoll(a1, a2, a3, a4, a5) -- Line: 691; upvalues: u583 (val)
    return (math.pow(Random.new((math.max(1, ((u583.GetTierSeed(a1, a2)) + (if a3 ~= "Hive" then 3571 else 7919) + a4 * 104729) % 2147483000))):NextNumber(), (math.max(0.01, (tonumber(a5 and a5[1])) or 3)) / (math.max(0.01, (tonumber(a5 and a5[2])) or 1))))
end

function u583.GetTierStatFactor(a1, a2, a3, a4, a5) -- Line: 701; upvalues: u583 (val), u521 (val), statRoll (val)
    local v1 = math.max(1, (u583.GetTier(a1, a2)))
    local v2 = u583.Get(a2)
    local Bias = a5 and a5.Bias or v2 and v2.TierBias or {3, 1}

    return u521[v1] + statRoll(a1, a2, a3, a4, Bias) * 0.1
end

function u583.GetTierQuality(a1, a2) -- Line: 710; upvalues: u583 (val), u521 (val)
    math.max(1, (u583.GetTier(a1, a2)))
    return (math.clamp(((u583.GetTierStatFactor(a1, a2, "Bee", 1)) - u521[1]) / (u521[u583.MAX_TIER] + 0.1 - u521[1]), 0, 1))
end

function u583.GetWaxHistory() -- Line: 717
    return {}
end

function u583.GetUpgradePoints() -- Line: 721
    return 0
end

local function scaleModifiers(a1, a2, a3, a4) -- Line: 725; upvalues: u532 (ref), u583 (val)
    local Op, v1, v2, v3, v4, v5, v6
    local v7 = {}
    local _ipairs = ipairs

    for i, v in _ipairs(
        a3 or {}
    ) do
        v3 = {}

        for k, i2 in pairs(v) do
            v3[k] = i2
        end

        Op = v3.Op

        if not Op and v3.Stat then
            v4 = (u532 or require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("BeesAndHive")):WaitForChild("BeeStats").BeeStatMods)).GetTypes()[v3.Stat]
            Op = v4 and v4.Op
        end

        v4 = tonumber(v3.Value) or 0
        v5 = u583.GetTierStatFactor(v1, v2, v6, i, v)

        if Op == "Mul" then
            v3.Value = 1 + (v4 - 1) * v5
            v3.FromTier = v3.Value - v4
        elseif Op == "Add" or Op == nil then
            v3.Value = v4 * v5
            v3.FromTier = v3.Value - v4
        end

        v3.Bias = nil
        table.insert(v7, v3)
    end

    return v7
end

function u583.GetScaledModifiers(a1, a2) -- Line: 753; upvalues: u583 (val), scaleModifiers (val)
    local v1 = u583.Get(a2)

    if not v1 then
        return {}, {}
    end

    return (scaleModifiers(a1, a2, v1.BeeModifiers, "Bee")), (scaleModifiers(a1, a2, v1.Modifiers, "Hive"))
end

function u583.GetEquipped(a1, a2) -- Line: 762
    local BeeAuras = a1 and a1.BeeAuras and a1.BeeAuras.Equipped
    local _ipairs = ipairs

    for i, v in _ipairs(
        not (type(BeeAuras) ~= "table") and BeeAuras or {}
    ) do
        if type(v) == "table" and v.Type == a2 then
            return v, i
        end
    end

    return nil
end

function u583.GetEquippedAtBee(a1, a2, a3) -- Line: 772
    local BeeAuras = a1 and a1.BeeAuras and a1.BeeAuras.Equipped
    local _ipairs = ipairs

    for i, v in _ipairs(
        not (type(BeeAuras) ~= "table") and BeeAuras or {}
    ) do
        if type(v) == "table" and v.X == a2 and v.Y == a3 then
            return v, i
        end
    end

    return nil
end

return u583