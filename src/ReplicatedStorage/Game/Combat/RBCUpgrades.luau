--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Game.Combat.RBCUpgrades
-- Decompile time: 6.98 ms

local u0 = {}
local u1 = {"Common", "Rare", "Epic", "Legendary"}

local function getTexture(a1, a2, a3) -- Line: 8
    local v1 = a1:FindFirstChild(a2)

    if v1 and v1:IsA("Decal") then
        return v1.Texture
    end

    return a3 or ""
end

local v1 = #u1
u0.RARITIES = u1
u0.NUM_RARITIES = v1

Color3.fromRGB(255, 96, 64)

u0.RARITY_CHANCES_MIN = {Common = 80, Rare = 30, Epic = 10, Legendary = 1}
u0.RARITY_CHANCES_MAX = {Common = 60, Rare = 50, Epic = 25, Legendary = 10}
u0.RARITY_TO_COST = {Common = {6, 8}, Rare = {9, 11}, Epic = {12, 14}, Legendary = {15, 18}}
u0.MAX_INFLATION = 0.25
local u37 = {}
local u38 = {}
u0.RARITY_NAME_TO_INDEX = u38
local u39 = {}
u37.Iterate = {
    Rarity = "Common",
    PoolOdds = 1,
    Description = "Boosts Pollen by a small amount.",
    Icon = nil,
    MaxStacks = 100,
    BuffMods = {{Type = "PollenBonus", MinValue = 1.05, MaxValue = 6, Op = "Mul"}},
}
u37.Botnet = {
    Rarity = "Common",
    PoolOdds = 1,
    Description = "Boosts Pollen from Bee Gathering.",
    Icon = nil,
    MaxStacks = 1,
    BuffMods = {
        {Type = "PollenBonus", Params = {Tag = "Bee Gather"}, Value = 0.25, Op = "Add"},
        {Type = "CogsPerRound", Value = 1, Op = "Add"},
    },
}
u37["Overfit: White"] = {
    Rarity = "Common",
    PoolOdds = 1,
    Description = "Boosts White pollen by reducing Convert Rate.",
    Icon = nil,
    MaxStacks = 10,
    BuffMods = {
        {
            Type = "PollenBonus",
            MinValue = 1.25,
            MaxValue = 4,
            Op = "Mul",
            Params = {Color = "White"},
        },
        {Type = "BaseProductionRate", MinValue = 0.9, MaxValue = 0.5, Op = "Mul"},
    },
}
u37["Overfit: Red"] = {
    Rarity = "Common",
    PoolOdds = 1,
    CogCost = 5,
    Description = "Boosts Red pollen by reducing Capacity.",
    Icon = nil,
    MaxStacks = 10,
    BuffMods = {
        {
            Type = "PollenBonus",
            MinValue = 1.25,
            MaxValue = 4,
            Op = "Mul",
            Params = {Color = "Red"},
        },
        {Type = "ContainerSpaceMultiplier", MinValue = 0.9, MaxValue = 0.5, Op = "Mul"},
    },
}
u37["Overfit: Blue"] = {
    Rarity = "Common",
    PoolOdds = 1,
    CogCost = 5,
    Description = "Boosts Blue pollen by reducing Player and Bee movespeed.",
    Icon = nil,
    MaxStacks = 10,
    BuffMods = {
        {
            Type = "PollenBonus",
            MinValue = 1.25,
            MaxValue = 4,
            Op = "Mul",
            Params = {Color = "Blue"},
        },
        {Type = "PlayerMovespeed", MinValue = 0.95, MaxValue = 0.75, Op = "Mul"},
        {Type = "BeeMovespeedMultiplier", MinValue = -0.05, MaxValue = -0.15, Op = "Add"},
    },
}
u37.Sharpen = {
    Rarity = "Common",
    PoolOdds = 1,
    CogCost = 5,
    Description = "Boosts Bee Attack by lowering Capacity.",
    Icon = nil,
    MaxStacks = 10,
    BuffMods = {
        {Type = "BeeAttackMultiplier", MinValue = 1.2, MaxValue = 3, Op = "Mul"},
        {Type = "ContainerSpaceMultiplier", MinValue = 0.9, MaxValue = 0.5, Op = "Mul"},
    },
}
u37.Defragment = {
    Rarity = "Common",
    PoolOdds = 1,
    CogCost = 5,
    Description = "Boosts Capacity by lowering Critical Power.",
    Icon = nil,
    MaxStacks = 10,
    BuffMods = {
        {Type = "ContainerSpaceMultiplier", MinValue = 1.5, MaxValue = 6, Op = "Mul"},
        {Type = "CriticalPower", MinValue = 0.9, MaxValue = 0.5, Op = "Mul"},
    },
}
u37.Homepage = {
    Rarity = "Common",
    PoolOdds = 1,
    CogCost = 3,
    Description = "Boosts Pollen in the starting zone fields.",
    Icon = nil,
    MaxStacks = 10,
    BuffMods = {
        {
            Type = "PollenBonus",
            MinValue = 1.25,
            MaxValue = 3.5,
            Op = "Mul",
            Params = {Zone = "Sunflower Field"},
        },
        {
            Type = "PollenBonus",
            MinValue = 1.25,
            MaxValue = 3.5,
            Op = "Mul",
            Params = {Zone = "Dandelion Field"},
        },
        {
            Type = "PollenBonus",
            MinValue = 1.25,
            MaxValue = 3.5,
            Op = "Mul",
            Params = {Zone = "Mushroom Field"},
        },
        {
            Type = "PollenBonus",
            MinValue = 1.25,
            MaxValue = 3.5,
            Op = "Mul",
            Params = {Zone = "Blue Flower Field"},
        },
    },
}
u37.Credit = {
    Rarity = "Common",
    PoolOdds = 1,
    Description = "Grants additional Cogs at the end of each round.",
    Icon = nil,
    MaxStacks = 3,
    BuffMods = {{Type = "CogsPerRound", MinValue = 2, MaxValue = 6, Op = "Add"}},
}
u37.Expansion = {
    Rarity = "Rare",
    PoolOdds = 1,
    Description = "Boost Capacity.",
    Icon = nil,
    MaxStacks = 100,
    BuffMods = {{Type = "ContainerSpaceMultiplier", MinValue = 1.25, MaxValue = 26, Op = "Mul"}},
}
u37.RAM = {
    Rarity = "Rare",
    PoolOdds = 1,
    Description = "Boost Capacity and Cogs Per Round.",
    Icon = nil,
    MaxStacks = 10,
    BuffMods = {
        {Type = "ContainerSpace", MinValue = 75000, MaxValue = 750000, Op = "Add"},
        {Type = "CogsPerRound", MinValue = 1, MaxValue = 10, Op = "Add"},
    },
}
u37.GPU = {
    Rarity = "Rare",
    PoolOdds = 1,
    Description = "Boosts Pollen by reducing Cogs Per Round.",
    Icon = nil,
    MaxStacks = 3,
    BuffMods = {
        {Type = "PollenBonus", MinValue = 1.25, MaxValue = 1.75, Op = "Mul"},
        {Type = "CogsPerRound", MinValue = -4, MaxValue = -12, Op = "Add"},
    },
}
u37.Router = {
    Rarity = "Rare",
    PoolOdds = 1,
    Description = "Boosts Pollen in the 10-Bee Zone fields.",
    Icon = nil,
    MaxStacks = 10,
    BuffMods = {
        {
            Type = "PollenBonus",
            MinValue = 1.3,
            MaxValue = 4,
            Op = "Mul",
            Params = {Zone = "Strawberry Field"},
        },
        {
            Type = "PollenBonus",
            MinValue = 1.3,
            MaxValue = 4,
            Op = "Mul",
            Params = {Zone = "Spider Field"},
        },
        {
            Type = "PollenBonus",
            MinValue = 1.3,
            MaxValue = 4,
            Op = "Mul",
            Params = {Zone = "Bamboo Field"},
        },
        {
            Type = "PollenBonus",
            MinValue = 1.3,
            MaxValue = 4,
            Op = "Mul",
            Params = {Zone = "Pineapple Patch"},
        },
    },
}
u37.Dynamo = {
    Rarity = "Rare",
    PoolOdds = 1,
    Description = "Boosts Pollen from Bombs by lowering Pollen from Bees.",
    Icon = nil,
    MaxStacks = 10,
    BuffMods = {
        {
            Type = "PollenBonus",
            MinValue = 1.25,
            MaxValue = 3.5,
            Op = "Mul",
            Params = {Tag = "Bomb"},
        },
        {
            Type = "PollenBonus",
            MinValue = 0.9,
            MaxValue = 0.4,
            Op = "Mul",
            Params = {Tag = "Bee Gather"},
        },
    },
}
u37.Virus = {
    Rarity = "Rare",
    PoolOdds = 1,
    Description = "Boosts Bee Attack and Critical Chance by lowering Pollen.",
    Icon = nil,
    MaxStacks = 3,
    BuffMods = {
        {Type = "BeeAttack", MinValue = 1, MaxValue = 3, Op = "Add"},
        {Type = "CriticalChance", MinValue = 0.01, MaxValue = 0.03, Op = "Add"},
        {Type = "PollenBonus", MinValue = 0.9, MaxValue = 0.7, Op = "Mul"},
    },
}
u37["Blue Screen"] = {
    Rarity = "Rare",
    Description = "Blue Boost tokens grant x1.05 Attack. Stacks up to 10 times.",
    Icon = nil,
    ForcedDesc = "Blue Boost tokens grant x1.03 Attack and x1.03 Blue Bee Attack for 15s. Stacks up to 10 times.",
    MaxStacks = 1,
    BuffMods = {{Type = "PlayerAbility", Value = 1, Op = "Add", Params = {Ability = "Blue Screen"}}},
}
u37.APM = {
    Rarity = "Rare",
    Description = "Focus tokens grant x1.03 Tool Pollen and Collector Tool Speed for 20s. Stacks up to 10 times.",
    Icon = nil,
    ForcedDesc = "Focus tokens grant x1.03 Tool Pollen and Collector Tool Speed for 20s. Stacks up to 10 times.",
    MaxStacks = 1,
    BuffMods = {{Type = "PlayerAbility", Value = 1, Op = "Add", Params = {Ability = "APM"}}},
}
u37.Outsource = {
    Rarity = "Rare",
    PoolOdds = 1,
    Description = "Boosts Pollen from Bees by reducing Tool Pollen.",
    Icon = nil,
    MaxStacks = 3,
    BuffMods = {
        {
            Type = "PollenBonus",
            Params = {Tag = "Bee Gather"},
            MinValue = 1.5,
            MaxValue = 2.5,
            Op = "Mul",
        },
        {
            Type = "PollenBonus",
            Params = {Tag = "Tool"},
            MinValue = 0.85,
            MaxValue = 0.55,
            Op = "Mul",
        },
    },
}
u37.Commit = {
    Rarity = "Rare",
    PoolOdds = 1,
    Description = "Grants Critical Chance by lowering Instant Conversion.",
    Icon = nil,
    MaxStacks = 2,
    BuffMods = {
        {Type = "CriticalChance", MinValue = 0.05, MaxValue = 0.1, Op = "Add"},
        {Type = "PollenConversion", MinValue = -0.1, MaxValue = -0.2, Op = "Add"},
        {
            Type = "PollenConversion",
            MinValue = -0.1,
            MaxValue = -0.2,
            Op = "Add",
            Params = {Color = "Red"},
        },
        {
            Type = "PollenConversion",
            MinValue = -0.1,
            MaxValue = -0.2,
            Op = "Add",
            Params = {Color = "White"},
        },
    },
}
u37["SSD: Red"] = {
    Rarity = "Rare",
    PoolOdds = 1,
    Description = "Boosts Red Field Capacity and Red Bee Convert Rate by lowering Pollen from Bombs.",
    Icon = nil,
    MaxStacks = 3,
    BuffMods = {
        {
            Type = "ContainerSpaceMultiplier",
            MinValue = 2,
            MaxValue = 4,
            Op = "Mul",
            Params = {Color = "Red"},
        },
        {
            Type = "BaseProductionRate",
            MinValue = 1.5,
            MaxValue = 2.5,
            Op = "Mul",
            Params = {Color = "Red"},
        },
        {
            Type = "PollenBonus",
            MinValue = 0.75,
            MaxValue = 0.5,
            Op = "Mul",
            Params = {Tag = "Bomb"},
        },
    },
}
u37["SSD: Blue"] = {
    Rarity = "Rare",
    PoolOdds = 1,
    CogCost = 3,
    Description = "Boosts Blue Field Capacity and Blue Bee Convert Rate by lowering Critical Chance.",
    Icon = nil,
    MaxStacks = 3,
    BuffMods = {
        {
            Type = "ContainerSpaceMultiplier",
            MinValue = 2,
            MaxValue = 4,
            Op = "Mul",
            Params = {Color = "Blue"},
        },
        {
            Type = "BaseProductionRate",
            MinValue = 1.5,
            MaxValue = 2.5,
            Op = "Mul",
            Params = {Color = "Blue"},
        },
        {Type = "CriticalChance", MinValue = -0.03, MaxValue = -0.06, Op = "Add"},
    },
}
u37["SSD: White"] = {
    Rarity = "Rare",
    PoolOdds = 1,
    Description = "Boosts White Field Capacity and Colorless Bee Convert Rate by lowering Bee Attack.",
    Icon = nil,
    MaxStacks = 3,
    BuffMods = {
        {
            Type = "ContainerSpaceMultiplier",
            MinValue = 2,
            MaxValue = 4,
            Op = "Mul",
            Params = {Color = "White"},
        },
        {
            Type = "BaseProductionRate",
            MinValue = 1.5,
            MaxValue = 2.5,
            Op = "Mul",
            Params = {Color = "Colorless"},
        },
        {Type = "BeeAttackMultiplier", MinValue = 0.8, MaxValue = 0.6, Op = "Mul"},
    },
}
u37.Nullify = {
    Rarity = "Rare",
    PoolOdds = 1,
    Description = "Increases Critical Power by lowering Pollen.",
    Icon = nil,
    MaxStacks = 2,
    BuffMods = {
        {Type = "CriticalPower", MinValue = 1.5, MaxValue = 2, Op = "Mul"},
        {Type = "PollenBonus", MinValue = 0.8, MaxValue = 0.6, Op = "Mul"},
    },
}
u37.VPN = {
    Rarity = "Rare",
    PoolOdds = 1,
    Description = "Increases player dodge chance.",
    Icon = nil,
    MaxStacks = 3,
    BuffMods = {{Type = "DodgeChance", Value = 0.1, Op = "Add"}},
}
u37.Crypto = {
    Rarity = "Rare",
    PoolOdds = 1,
    Description = "Grants additional Cogs at the end of each round by reducing Pollen and Capacity.",
    Icon = nil,
    MaxStacks = 3,
    BuffMods = {
        {Type = "CogsPerRound", MinValue = 3, MaxValue = 9, Op = "Add"},
        {Type = "PollenBonus", MinValue = 0.8, MaxValue = 0.5, Op = "Mul"},
        {Type = "ContainerSpaceMultiplier", MinValue = 0.8, MaxValue = 0.5, Op = "Mul"},
    },
}
u37.Subscribe = {
    Rarity = "Rare",
    PoolOdds = 1,
    Description = "Increases Cogs per Round and Event Bee Ability pollen.",
    Icon = nil,
    MaxStacks = 1,
    BuffMods = {
        {Type = "CogsPerRound", Value = 1, Op = "Add"},
        {Type = "PollenBonus", Value = 1.1, Op = "Mul", Params = {Tag = "Event Bee"}},
    },
}
u37.Saturate = {
    Rarity = "Rare",
    PoolOdds = 1,
    Description = "Enhances Blue and Colorless Bee Attack by reducing Red Bee Attack.",
    Icon = nil,
    MaxStacks = 3,
    BuffMods = {
        {
            Type = "BeeAttackMultiplier",
            MinValue = 1.25,
            MaxValue = 1.75,
            Op = "Mul",
            Params = {Color = "Blue"},
        },
        {
            Type = "BeeAttackMultiplier",
            MinValue = 1.25,
            MaxValue = 1.75,
            Op = "Mul",
            Params = {Color = "Colorless"},
        },
        {
            Type = "BeeAttackMultiplier",
            MinValue = 0.8,
            MaxValue = 0.4,
            Op = "Mul",
            Params = {Color = "Red"},
        },
    },
}
u37.Equalize = {
    Rarity = "Rare",
    PoolOdds = 1,
    Description = "Boosts Bee Attack and Ungifted Bee Attack and Cogs Per Round.",
    Icon = nil,
    MaxStacks = 1,
    BuffMods = {
        {Type = "BeeAttack", Value = 1, Op = "Add"},
        {Type = "BeeAttackMultiplier", Value = 1.25, Op = "Mul", Params = {Tag = "Ungifted"}},
    },
}
u37.Multithread = {
    Rarity = "Rare",
    PoolOdds = 1,
    Description = "Allows all Bee Ability Tokens to be created during Battle by reducing Cogs Per Round.",
    Icon = nil,
    MaxStacks = 1,
    BuffMods = {
        {Type = "AbilitiesDuringBattle", Value = 1, Op = "Set"},
        {Type = "CogsPerRound", Value = -1, Op = "Add"},
    },
}
u37.Inject = {
    Rarity = "Epic",
    PoolOdds = 1,
    Description = "Improves Blue Bee Attack and Colorless Bee Attack and damage from Impale.",
    Icon = nil,
    MaxStacks = 1,
    BuffMods = {
        {Type = "BeeAttack", Value = 2, Op = "Add", Params = {Color = "Blue"}},
        {Type = "BeeAttack", Value = 1, Op = "Add", Params = {Color = "Colorless"}},
        {Type = "ImpaleDamageMultiplier", Value = 1.25, Op = "Mul"},
    },
}
u37.beeBay = {
    Rarity = "Epic",
    PoolOdds = 1,
    Description = "Increases the number of Bee options offered per round.",
    Icon = nil,
    MaxStacks = 1,
    BuffMods = {{Type = "RBCBeeOptions", Value = 1, Op = "Add"}, {Type = "CogsPerRound", Value = 1, Op = "Add"}},
}
u37.Synchronize = {
    Rarity = "Epic",
    PoolOdds = 1,
    Description = "Increase Bomb power and grants permanent Bomb Sync if Crimson and Cobalt bee are active.",
    Icon = nil,
    MaxStacks = 1,
    BuffMods = {{Type = "BombPower", Value = 1.2, Op = "Mul"}, {Type = "RBCSyncronize", Value = 1, Op = "Add"}},
}
u37.FOV = {
    Rarity = "Epic",
    PoolOdds = 1,
    Description = "Increases the number of Upgrade options offered per round by lowering Critical Chance.",
    Icon = nil,
    MaxStacks = 1,
    BuffMods = {
        {Type = "RBCUpgradeOptions", Value = 1, Op = "Add"},
        {Type = "CriticalChance", Value = -0.02, Op = "Add"},
    },
}
u37.Trojan = {
    Rarity = "Epic",
    Description = "Boosts Bee Attack by lowering Bee Movespeed.",
    Icon = nil,
    MaxStacks = 10,
    BuffMods = {
        {Type = "BeeAttackMultiplier", MinValue = 1.25, MaxValue = 3.5, Op = "Mul"},
        {Type = "BeeMovespeedMultiplier", MinValue = -0.1, MaxValue = -0.5, Op = "Add"},
    },
}
u37.Malware = {
    Rarity = "Epic",
    Description = "Boosts Bee Attack by lowering Capacity and Convert Rate at Hive.",
    Icon = nil,
    MaxStacks = 3,
    BuffMods = {
        {Type = "BeeAttack", MinValue = 3, MaxValue = 9, Op = "Add"},
        {Type = "ContainerSpaceMultiplier", MinValue = 0.75, MaxValue = 0.25, Op = "Mul"},
        {Type = "BaseProductionRate", MinValue = 0.75, MaxValue = 0.25, Op = "Mul"},
    },
}
u37.Proxy = {
    Rarity = "Epic",
    Description = "Haste tokens grant +2% Dodge Chance for 20s. Stacks up to 10 times.",
    Icon = nil,
    ForcedDesc = "Haste tokens grant +2% Dodge Chance for 20s. Stacks up to 10 times.",
    MaxStacks = 1,
    BuffMods = {{Type = "PlayerAbility", Value = 1, Op = "Add", Params = {Ability = "Proxy"}}},
}
u37.Demarcate = {
    Rarity = "Epic",
    Description = "Mark tokens grant x1.03 Critical Power for 15s. Stacks up to 10 times.",
    Icon = nil,
    ForcedDesc = "Mark tokens grant x1.03 Critical Power for 15s. Stacks up to 10 times.",
    MaxStacks = 1,
    BuffMods = {{Type = "PlayerAbility", Value = 1, Op = "Add", Params = {Ability = "Demarcate"}}},
}
u37.Invert = {
    Rarity = "Epic",
    Description = "Bubbles collect x4 from Red Flowers. Flames collect x4 from Blue Flowers.",
    Icon = nil,
    ForcedDesc = "Bubbles collect x4 from Red Flowers.\nFlames collect x4 from Blue Flowers.",
    MaxStacks = 1,
    BuffMods = {{Type = "RBCInvert", Value = 3, Op = "Add"}},
}
u37["Base-15"] = {
    Rarity = "Epic",
    Description = "Boosts Pollen in the 15 Bee Zone.",
    Icon = nil,
    MaxStacks = 10,
    BuffMods = {
        {
            Type = "PollenBonus",
            MinValue = 1.25,
            MaxValue = 3.5,
            Op = "Mul",
            Params = {Zone = "Cactus Field"},
        },
        {
            Type = "PollenBonus",
            MinValue = 1.25,
            MaxValue = 3.5,
            Op = "Mul",
            Params = {Zone = "Pumpkin Patch"},
        },
        {
            Type = "PollenBonus",
            MinValue = 1.25,
            MaxValue = 3.5,
            Op = "Mul",
            Params = {Zone = "Pine Tree Forest"},
        },
        {
            Type = "PollenBonus",
            MinValue = 1.25,
            MaxValue = 3.5,
            Op = "Mul",
            Params = {Zone = "Rose Field"},
        },
    },
}
u37["Respec: White"] = {
    Rarity = "Epic",
    PoolOdds = 1,
    Description = "Sharply lowers White pollen to boost the other colors.",
    Icon = nil,
    MaxStacks = 2,
    BuffMods = {
        {
            Type = "PollenBonus",
            MinValue = 0.6,
            MaxValue = 0.4,
            Op = "Mul",
            Params = {Color = "White"},
        },
        {
            Type = "PollenBonus",
            MinValue = 1.25,
            Value = 1.5,
            Op = "Mul",
            Params = {Color = "Blue"},
        },
        {
            Type = "PollenBonus",
            MinValue = 1.25,
            Value = 1.5,
            Op = "Mul",
            Params = {Color = "Red"},
        },
    },
}
u37["Respec: Red"] = {
    Rarity = "Epic",
    PoolOdds = 1,
    Description = "Sharply lowers Red pollen to boost the other colors.",
    Icon = nil,
    MaxStacks = 2,
    BuffMods = {
        {
            Type = "PollenBonus",
            MinValue = 0.6,
            MaxValue = 0.4,
            Op = "Mul",
            Params = {Color = "Red"},
        },
        {
            Type = "PollenBonus",
            MinValue = 1.25,
            Value = 1.5,
            Op = "Mul",
            Params = {Color = "White"},
        },
        {
            Type = "PollenBonus",
            MinValue = 1.25,
            Value = 1.5,
            Op = "Mul",
            Params = {Color = "Blue"},
        },
    },
}
u37["Respec: Blue"] = {
    Rarity = "Epic",
    PoolOdds = 1,
    Description = "Sharply lowers Blue pollen to boost the other colors.",
    Icon = nil,
    MaxStacks = 2,
    BuffMods = {
        {
            Type = "PollenBonus",
            MinValue = 0.6,
            MaxValue = 0.4,
            Op = "Mul",
            Params = {Color = "Blue"},
        },
        {
            Type = "PollenBonus",
            MinValue = 1.25,
            Value = 1.5,
            Op = "Mul",
            Params = {Color = "White"},
        },
        {
            Type = "PollenBonus",
            MinValue = 1.25,
            Value = 1.5,
            Op = "Mul",
            Params = {Color = "Red"},
        },
    },
}
u37.Refactor = {
    Rarity = "Epic",
    PoolOdds = 1,
    Description = "Boosts Pollen from Bee Abilities by lowering Convert Rate.",
    Icon = nil,
    MaxStacks = 10,
    BuffMods = {
        {
            Type = "PollenBonus",
            MinValue = 1.1,
            MaxValue = 2,
            Op = "Mul",
            Params = {Tag = "Bee Ability"},
        },
        {Type = "BaseProductionRate", MinValue = 0.9, MaxValue = 0.2, Op = "Mul"},
    },
}
u37.HDD = {
    Rarity = "Epic",
    PoolOdds = 1,
    Description = "Reduces Instant Conversion to greatly increase Capacity and Convert Rate at Hive.",
    Icon = nil,
    MaxStacks = 1,
    BuffMods = {
        {Type = "ContainerSpaceMultiplier", Value = 3, Op = "Mul"},
        {Type = "ConversionAtHive", Value = 4, Op = "Mul"},
        {Type = "BaseProductionRate", Value = 0.5, Op = "Mul"},
        {Type = "PollenConversion", Value = 0, Op = "Mul"},
        {Type = "GooConversion", Value = 0, Op = "Mul"},
    },
}
u37["Client-Side"] = {
    Rarity = "Epic",
    PoolOdds = 1,
    Description = "Boosts Player Movespeed and Tool Pollen by lowering Convert Rate.",
    Icon = nil,
    MaxStacks = 1,
    BuffMods = {
        {Type = "PlayerMovespeed", Value = 1.25, Op = "Mul"},
        {Type = "PollenBonus", Params = {Tag = "Tool"}, Value = 1.25, Op = "Mul"},
        {Type = "BaseProductionRate", Value = 0.75, Op = "Mul"},
    },
}
u37.Network = {
    Rarity = "Epic",
    PoolOdds = 1,
    Description = "Boosts Mark Duration and Convert Rate by lowering Bee Attack.",
    Icon = nil,
    MaxStacks = 1,
    BuffMods = {
        {Type = "MarkDurationMultiplier", Value = 1.25, Op = "Mul"},
        {Type = "BaseProductionRate", Value = 1.5, Op = "Mul"},
        {Type = "BeeAttackMultiplier", Value = 0.75, Op = "Mul"},
    },
}
u37.RGB = {
    Rarity = "Epic",
    PoolOdds = 1,
    Description = "Boosts Critical Chance and Pollen from Flames and Bubbles by lowering Pollen from Bees.",
    Icon = nil,
    MaxStacks = 1,
    BuffMods = {
        {Type = "CriticalChance", Value = 0.01, Op = "Add"},
        {Type = "PollenBonus", Value = 1.25, Op = "Mul", Params = {Tag = "Flame"}},
        {Type = "PollenBonus", Value = 1.25, Op = "Mul", Params = {Tag = "Bubble"}},
        {Type = "PollenBonus", Params = {Tag = "Bee Gather"}, Value = 0.8, Op = "Mul"},
    },
}
u37["Virtual Pet"] = {
    Rarity = "Epic",
    PoolOdds = 1,
    Description = "Boosts Bee Movespeed and Pollen from Tabby's Scratch and Puppy's Ball.",
    Icon = nil,
    MaxStacks = 1,
    BuffMods = {
        {Type = "BeeMovespeedMultiplier", Value = 0.1, Op = "Add"},
        {Type = "PollenBonus", Value = 1.5, Op = "Mul", Params = {Tag = "Scratch"}},
        {Type = "PollenBonus", Value = 3, Op = "Mul", Params = {Tag = "Fetch"}},
    },
}
u37.Torrent = {
    Rarity = "Epic",
    PoolOdds = 1,
    Description = "Boosts Instant Conversion and Pollen from Tornados and Beamstorm.",
    Icon = nil,
    MaxStacks = 1,
    BuffMods = {
        {Type = "PollenConversion", Value = 0.1, Op = "Add"},
        {Type = "PollenBonus", Value = 1.5, Op = "Mul", Params = {Tag = "Tornado"}},
        {Type = "PollenBonus", Value = 1.5, Op = "Mul", Params = {Tag = "Beamstorm"}},
    },
}
u37.Bandwidth = {
    Rarity = "Epic",
    PoolOdds = 1,
    Description = "Boosts Conversion At Hive and pollen from Mark and Pulse abilities.",
    Icon = nil,
    MaxStacks = 1,
    BuffMods = {
        {Type = "ConversionAtHive", Value = 1.25, Op = "Mul"},
        {Type = "PollenBonus", Value = 1.1, Op = "Mul", Params = {Tag = "Mark Ability"}},
        {Type = "PollenBonus", Value = 3, Op = "Mul", Params = {Tag = "Crimson and Cobalt Ability"}},
    },
}
u37.NFT = {
    Rarity = "Epic",
    PoolOdds = 1,
    Description = "Grants additional Cogs at the end of each round by reducing Attack.",
    Icon = nil,
    MaxStacks = 1,
    BuffMods = {{Type = "CogsPerRound", Value = 4, Op = "Add"}, {Type = "BeeAttack", Value = -3, Op = "Add"}},
}
u37.Normalize = {
    Rarity = "Epic",
    PoolOdds = 1,
    Description = "Increases Pollen and Bee Attack by negating Critical Chance.",
    Icon = nil,
    MaxStacks = 1,
    BuffMods = {
        {Type = "PollenBonus", Value = 2, Op = "Mul"},
        {Type = "BeeAttackMultiplier", Value = 2, Op = "Mul"},
        {Type = "CriticalChance", Value = 0, Op = "Mul"},
    },
}
u37.Fission = {
    Rarity = "Epic",
    PoolOdds = 1,
    Description = "Boosts Pollen from Bombs, Cogs per Round, and Bee Attack by reducing Pollen.",
    Icon = nil,
    MaxStacks = 1,
    BuffMods = {
        {Type = "PollenBonus", Value = 4, Op = "Mul", Params = {Tag = "Bomb"}},
        {Type = "CogsPerRound", Value = 1, Op = "Add"},
        {Type = "BeeAttack", Value = 1, Op = "Add"},
        {Type = "PollenBonus", Value = 0.75, Op = "Mul"},
    },
}
u37["White Noise"] = {
    Rarity = "Epic",
    PoolOdds = 1,
    Description = "Boosts White pollen and Buzz Bomb pollen by reducing Cogs per round",
    Icon = nil,
    MaxStacks = 1,
    BuffMods = {
        {Type = "PollenBonus", Value = 1.5, Op = "Mul", Params = {Tag = "Buzz Bomb"}},
        {Type = "PollenBonus", Value = 1.1, Op = "Mul", Params = {Tag = "White"}},
        {Type = "CogsPerRound", Value = -1, Op = "Add"},
    },
}
u37.Furnace = {
    Rarity = "Epic",
    PoolOdds = 1,
    Description = "Enhances Flames by reducing Cogs per Round.",
    Icon = nil,
    MaxStacks = 1,
    BuffMods = {
        {Type = "PollenBonus", Value = 1.5, Op = "Mul", Params = {Tag = "Flame"}},
        {Type = "FlameDurationMultiplier", Value = 1.5, Op = "Mul"},
        {Type = "FlameDamageMultiplier", Value = 1.5, Op = "Mul"},
        {Type = "CogsPerRound", Value = -4, Op = "Add"},
    },
}
u37["Pop-Up"] = {
    Rarity = "Epic",
    PoolOdds = 1,
    Description = "Enhances Bubbles and Blue Bee Attack by reducing Cogs per Round.",
    Icon = nil,
    MaxStacks = 1,
    BuffMods = {
        {Type = "PollenBonus", Value = 2, Op = "Mul", Params = {Tag = "Bubble"}},
        {Type = "BubbleDurationMultiplier", Value = 1.5, Op = "Mul"},
        {Type = "BeeAttack", Value = 3, Op = "Add", Params = {Color = "Blue"}},
        {Type = "CogsPerRound", Value = -4, Op = "Add"},
    },
}
u37.F5 = {
    Rarity = "Epic",
    PoolOdds = 1,
    Description = "Grants 1 additional quest reroll this challenge by lowering Cogs per Round.",
    Icon = nil,
    KeepBetweenRounds = true,
    MaxStacks = 1,
    BuffMods = {{Type = "RBCQuestRerolls", Value = 1, Op = "Add"}, {Type = "CogsPerRound", Value = -3, Op = "Add"}},
}
u37.Optimize = {
    Rarity = "Legendary",
    PoolOdds = 1,
    Description = "Boosts Pollen, Capacity, and Convert Rate.",
    Icon = nil,
    MaxStacks = 25,
    BuffMods = {
        {Type = "PollenBonus", MinValue = 1.1, MaxValue = 3.5, Op = "Mul"},
        {Type = "BaseProductionRate", Value = 1.1, MaxValue = 3.5, Op = "Mul"},
        {Type = "ContainerSpaceMultiplier", Value = 1.1, MaxValue = 3.5, Op = "Mul"},
    },
}
u37.Wifi = {
    Rarity = "Legendary",
    PoolOdds = 1,
    Description = "Boosts Pollen in the late-game fields.",
    Icon = nil,
    MaxStacks = 10,
    BuffMods = {
        {
            Type = "PollenBonus",
            MinValue = 1.5,
            MaxValue = 6,
            Op = "Mul",
            Params = {Zone = "Stump Field"},
        },
        {
            Type = "PollenBonus",
            MinValue = 1.5,
            MaxValue = 6,
            Op = "Mul",
            Params = {Zone = "Mountain Top Field"},
        },
        {
            Type = "PollenBonus",
            MinValue = 1.5,
            MaxValue = 6,
            Op = "Mul",
            Params = {Zone = "Coconut Field"},
        },
        {
            Type = "PollenBonus",
            MinValue = 1.5,
            MaxValue = 6,
            Op = "Mul",
            Params = {Zone = "Pepper Patch"},
        },
    },
}
u37.Overclock = {
    Rarity = "Legendary",
    PoolOdds = 1,
    Description = "Boost Bee Movespeed and Ability Rate by lowering Capacity.",
    Icon = nil,
    MaxStacks = 1,
    BuffMods = {
        {Type = "BeeMovespeedMultiplier", Value = 0.1, Op = "Add"},
        {Type = "BeeAbilityRate", Value = 0.1, Op = "Add"},
        {Type = "ContainerSpaceMultiplier", Value = 0.75, Op = "Mul"},
    },
}
u37["The Cloud"] = {
    Rarity = "Legendary",
    PoolOdds = 1,
    Description = "Greatly boosts Capacity.",
    Icon = nil,
    MaxStacks = 3,
    BuffMods = {{Type = "ContainerSpaceMultiplier", MinValue = 2.5, MaxValue = 5.5, Op = "Mul"}},
}
u37.Corrupt = {
    Rarity = "Legendary",
    PoolOdds = 1,
    Description = "Increases Ability Duplication chance and boosts Duped Ability Pollen.",
    Icon = nil,
    MaxStacks = 1,
    BuffMods = {
        {Type = "AbilityDupeChance", Value = 0.01, Op = "Add"},
        {Type = "PollenBonus", Value = 2, Op = "Mul", Params = {Tag = "Duped Ability"}},
    },
}
u37.Codec = {
    Rarity = "Legendary",
    PoolOdds = 1,
    Description = "Boosts Instant Conversion by lowering Bee Attack.",
    Icon = nil,
    MaxStacks = 1,
    BuffMods = {
        {Type = "PollenConversion", Value = 0.2, Op = "Add"},
        {Type = "BeeAttackMultiplier", Value = 0.8, Op = "Mul"},
    },
}
u37.Bluetooth = {
    Rarity = "Legendary",
    PoolOdds = 1,
    CogCost = 3,
    Description = "Boosts Blue Bee Attack and Blue Pollen.",
    Icon = nil,
    MaxStacks = 1,
    BuffMods = {
        {Type = "BeeAttackMultiplier", Value = 2, Op = "Mul", Params = {Color = "Blue"}},
        {Type = "PollenBonus", Value = 1.25, Op = "Mul", Params = {Tag = "Blue"}},
    },
}
u37["Fluid Simulation"] = {
    Rarity = "Legendary",
    PoolOdds = 1,
    Description = "Boosts Goo and White Pollen.",
    Icon = nil,
    MaxStacks = 1,
    BuffMods = {
        {Type = "GooAmount", Value = 1.25, Op = "Mul"},
        {Type = "PollenBonus", Value = 1.25, Op = "Mul", Params = {Tag = "White"}},
    },
}
u37.Bruteforce = {
    Rarity = "Legendary",
    PoolOdds = 1,
    Description = "Boosts Super-Crit Chance and Red Pollen.",
    Icon = nil,
    MaxStacks = 1,
    BuffMods = {
        {Type = "SuperCritChance", Value = 0.06, Op = "Add"},
        {Type = "PollenBonus", Value = 1.25, Op = "Mul", Params = {Tag = "Red"}},
    },
}
u37["Pseudo-RNG"] = {
    Rarity = "Legendary",
    PoolOdds = 1,
    Description = "Grants an additional Upgrade each roll. Boosts Crit Chance and Clover Field pollen.",
    Icon = nil,
    MaxStacks = 1,
    BuffMods = {
        {Type = "CriticalChance", Value = 0.03, Op = "Add"},
        {Type = "SuperCritPower", Value = 1.25, Op = "Mul"},
        {Type = "PollenBonus", Value = 2, Op = "Mul", Params = {Zone = "Clover Field"}},
    },
}
u37["Stack Overflow"] = {
    Rarity = "Legendary",
    PoolOdds = 1,
    Description = "Grants bonus Cogs per Round.",
    Icon = nil,
    MaxStacks = 1,
    BuffMods = {
        {Type = "CogsPerRound", Value = 10, Op = "Add"},
        {Type = "PlayerMovespeed", Value = 0.75, Op = "Mul"},
        {Type = "BeeMovespeedMultiplier", Value = -0.25, Op = "Add"},
    },
}
u37.Reboot = {
    Rarity = "Legendary",
    PoolOdds = 1,
    Description = "Grants 1 additional quest reroll this challenge.",
    Icon = nil,
    KeepBetweenRounds = true,
    MaxStacks = 1,
    BuffMods = {{Type = "RBCQuestRerolls", Value = 1, Op = "Add"}},
}
local u1447 = nil

function u0.Init() -- Line: 1980; upvalues: u1447 (ref), u39 (ref), u1 (val), u38 (val), u37 (val)
    if not u1447 then
        local Mods, _ipairs, v1, v2
        u39 = {}

        for i, v in ipairs(u1) do
            u38[v] = i
            u39[i] = {}
        end

        u1447 = {}

        for k, i2 in pairs(u37) do
            i2.Name = k
            table.insert(u39[u38[i2.Rarity]], i2)

            if i2.BuffMods then
                v1 = u1447
                v2 = {
                    Stack = "Combo",
                    Color = Color3.fromRGB(116, 211, 82),
                    Transient = true,
                    NoSparkles = true,
                    Hidden = true,
                    MaxCombo = i2.MaxStacks,
                    Mods = i2.BuffMods,
                    ForcedDesc = i2.ForcedDesc,
                }
                v1[k] = v2
            end
        end

        local v3 = u1447
        local v4 = {
            Stack = "Combo",
            Color = Color3.fromRGB(116, 211, 82),
            Transient = true,
            NoSparkles = true,
            MaxCombo = 25,
        }
        local RoboPassIcon = (((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("ItemsAndEconomy")):WaitForChild("EggTypes"):FindFirstChild("RoboPassIcon")
        v4.Icon = if not RoboPassIcon then
            "rbxassetid://1471846464"
        else
            if not RoboPassIcon:IsA("Decal") then "rbxassetid://1471846464" else RoboPassIcon.Texture
        v4.BackgroundTransparency = 1
        v4.Mods = {
            {Type = "ContainerSpaceMultiplier", MinValue = 0.1, MaxValue = 0.5, Op = "Mul"},
            {
                Type = "PollenBonus",
                Params = {Tag = "Tool"},
                MinValue = 0.1,
                MaxValue = 0.5,
                Op = "Mul",
            },
            {
                Type = "PollenBonus",
                MinValue = 0.1,
                MaxValue = 0.5,
                Op = "Mul",
                Params = {Tag = "Movement Collection"},
            },
            {
                Type = "PollenBonus",
                MinValue = 0.2,
                MaxValue = 1,
                Op = "Mul",
                Params = {Tag = "Falling Coconut"},
            },
        }
        v3["Robo Bear Challenge"] = v4
        local v5 = u1447
        local v6 = {
            Stack = "Combo",
            Transient = true,
            NoSparkles = true,
            MaxCombo = 25,
            Color = Color3.fromRGB(98, 98, 98),
        }
        local v7 = (((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("BeesAndHive")):WaitForChild("BeeAbilityDefs"):FindFirstChild("RedBombSyncDecal")
        v6.Icon = if not v7 then
            "rbxassetid://1471846464"
        else
            if not v7:IsA("Decal") then "rbxassetid://1471846464" else v7.Texture
        v6.IconColor = Color3.fromRGB(255, 255, 255)
        v6.Mods = {{Type = "BombColorSync", Params = {Color = "Red"}, Value = 1, Op = "Add"}}
        v5["Syncronize: Crimson"] = v6
        v5 = u1447
        v6 = {
            Stack = "Combo",
            Transient = true,
            NoSparkles = true,
            MaxCombo = 25,
            Color = Color3.fromRGB(98, 98, 98),
        }
        local v8 = (((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("BeesAndHive")):WaitForChild("BeeAbilityDefs"):FindFirstChild("BlueBombSyncDecal")
        v6.Icon = if not v8 then
            "rbxassetid://1471846464"
        else
            if not v8:IsA("Decal") then "rbxassetid://1471846464" else v8.Texture
        v6.IconColor = Color3.fromRGB(255, 255, 255)
        v6.Mods = {{Type = "BombColorSync", Params = {Color = "Blue"}, Value = 1, Op = "Add"}}
        v5["Syncronize: Cobalt"] = v6
        v5 = u1447
        v6 = {
            Stack = "Refresh",
            Color = Color3.fromRGB(116, 211, 82),
            Transient = true,
            NoSparkles = true,
            Hidden = true,
        }
        v4 = (((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("ItemsAndEconomy")):WaitForChild("EggTypes"):FindFirstChild("RoboPassIcon")
        v6.Icon = if not v4 then
            "rbxassetid://1471846464"
        else
            if not v4:IsA("Decal") then "rbxassetid://1471846464" else v4.Texture
        v6.BackgroundTransparency = 1
        v6.Mods = {
            {Type = "PollenBonus", Value = 0, Op = "Mul"},
            {Type = "PlayerMovespeed", Value = 0.3, Op = "Mul"},
            {Type = "JumpPower", Value = 0.4, Op = "Mul"},
            {Type = "BeeMovespeedMultiplier", Value = 0.0001, Op = "Mul"},
        }
        v5["Robo Bear Challenge Loading"] = v6
        u1447["Mechsquito Toxin"] = {
            Stack = "Combo",
            Color = Color3.fromRGB(211, 31, 31),
            Transient = true,
            NoSparkles = true,
            MaxCombo = 10,
            StacksTracked = true,
            Dur = 5,
            Mods = {
                {Type = "PollenBonus", MinValue = 0.9, MaxValue = 0.2, Op = "Mul"},
                {Type = "PlayerMovespeed", MinValue = 0.9, MaxValue = 0.75, Op = "Mul"},
            },
        }
        u1447["Red Drive"] = {
            Stack = "Refresh",
            Dur = 300,
            LostOnDeath = true,
            SoundPlaybackSpeed = 1,
            BackgroundTransparency = 1,
            Transient = true,
            Mods = {
                {Type = "PollenBonus", Value = 1.25, Op = "Mul", Params = {Color = "Red"}},
                {Type = "ContainerSpaceMultiplier", Value = 1.25, Params = {Color = "Red"}, Op = "Mul"},
                {Type = "BeeAttack", Value = 1, Op = "Add", Params = {Color = "Red"}},
            },
        }
        u1447["White Drive"] = {
            Stack = "Refresh",
            Dur = 300,
            LostOnDeath = true,
            SoundPlaybackSpeed = 1,
            BackgroundTransparency = 1,
            Transient = true,
            Mods = {
                {Type = "PollenBonus", Value = 1.25, Op = "Mul", Params = {Color = "White"}},
                {
                    Type = "ContainerSpaceMultiplier",
                    Value = 1.25,
                    Params = {Color = "White"},
                    Op = "Mul",
                },
                {Type = "BeeAttack", Value = 1, Op = "Add", Params = {Color = "Colorless"}},
            },
        }
        u1447["Blue Drive"] = {
            Stack = "Refresh",
            Dur = 300,
            LostOnDeath = true,
            SoundPlaybackSpeed = 1,
            BackgroundTransparency = 1,
            Transient = true,
            Mods = {
                {Type = "PollenBonus", Value = 1.25, Op = "Mul", Params = {Color = "Blue"}},
                {Type = "ContainerSpaceMultiplier", Value = 1.25, Params = {Color = "Blue"}, Op = "Mul"},
                {Type = "BeeAttack", Value = 1, Op = "Add", Params = {Color = "Blue"}},
            },
        }
        u1447["Glitched Drive"] = {
            Stack = "Refresh",
            Dur = 300,
            LostOnDeath = true,
            SoundPlaybackSpeed = 1,
            BackgroundTransparency = 1,
            Transient = true,
            Mods = {
                {Type = "PollenBonus", Value = 1.25, Op = "Mul"},
                {Type = "ContainerSpaceMultiplier", Value = 1.25, Op = "Mul"},
                {Type = "BeeAttack", Value = 1, Op = "Add"},
            },
        }

        for k2, j in pairs(u1447) do
            j.RBCOnly = true
            j.SessionOnly = true
            _ipairs = ipairs
            Mods = j.Mods or {}

            for i3, k3 in _ipairs(Mods) do
                k3.RBCOnly = true
                k3.SessionOnly = true
            end
        end
    end
end

function u0.GetBuffDefs() -- Line: 2310; upvalues: u0 (val), u1447 (ref)
    u0.Init()
    return u1447
end

function u0.GetAbilityDefs() -- Line: 2315; upvalues: u0 (val)
    u0.Init()
    return nil
end

function u0.SelectBuffs() -- Line: 2320
end

function u0.GetUpgrades() -- Line: 2321; upvalues: u37 (val), u39 (ref)
    return u37, u39
end

return u0