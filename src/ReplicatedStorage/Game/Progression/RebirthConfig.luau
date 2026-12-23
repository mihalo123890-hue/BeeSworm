--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Game.Progression.RebirthConfig
-- Decompile time: 9.74 ms

local clone
local u0 = {}

local function exactAmount(a1) -- Line: 3
    local u3 = tostring(a1)
    return function() -- Line: 5; upvalues: u3 (val)
        return u3
    end
end

local u2 = {
    "Sunflower Field",
    "Dandelion Field",
    "Mushroom Field",
    "Blue Flower Field",
    "Clover Field",
    "Spider Field",
    "Bamboo Field",
    "Strawberry Field",
    "Pineapple Patch",
    "Stump Field",
    "Cactus Field",
    "Pumpkin Patch",
    "Pine Tree Forest",
    "Rose Field",
    "Mountain Top Field",
    "Coconut Field",
    "Pepper Patch",
}

local function buildFinalRebirthTasks() -- Line: 30; upvalues: u2 (val)
    local v1, v2
    local v3 = {}

    for i, v in ipairs(u2) do
        v1 = #v3 + 1
        v2 = {Type = "Collect Pollen", Zone = v}
        local u87 = tostring("600000000000000000000000000")

        function v2.Amount() -- Line: 5; upvalues: u87 (val)
            return u87
        end

        v3[v1] = v2
    end

    for i2, i3 in ipairs(u2) do
        v1 = #v3 + 1
        v2 = {Type = "Collect Goo", Zone = i3}
        local u79 = tostring("2500000000000000000000000000")

        function v2.Amount() -- Line: 5; upvalues: u79 (val)
            return u79
        end

        v3[v1] = v2
    end

    for i4, j in ipairs({
        {Type = "Defeat Monsters", MonsterType = "Rhino Beetle", Amount = 250},
        {Type = "Defeat Monsters", MonsterType = "Ladybug", Amount = 250},
        {
            Type = "Have Total",
            Temporary = true,
            Tag = "CoconutComboStacks",
            UnitName = "Coconut Combo Stacks",
            Amount = 676,
            Description = "Collect 676 stacks of Coconut Combo.",
        },
        {
            Type = "Defeat Monsters",
            MonsterType = "Vicious Bee",
            Amount = 25,
            MonsterTypes = {"Vicious Bee", "Gifted Vicious Bee"},
        },
        {Type = "Use Items", Item = "Stinger", Amount = 5000},
        {Type = "Defeat Snowbear", Amount = 30},
        {
            Type = "Have Total",
            Temporary = true,
            UnitName = "Stickers",
            Amount = 12,
            Description = "Find 12 Hidden Stickers on surfaces around the map.",
            Tag = {"Stickers", "HiddenFound", "All"},
        },
        {Type = "Defeat Monsters", MonsterType = "Werewolf", Amount = 10},
        {Type = "Pop Bubbles", Amount = 200000},
        {
            Type = "Have Total",
            Temporary = true,
            UnitName = "Beequips",
            Amount = 10,
            Description = "Destroy 10 Beequips with Caustic Wax.",
            Tag = {"BeequipsDestroyedByWax", "Caustic"},
        },
        {Type = "Use Items", Item = "Turpentine", Amount = 10},
        {Type = "Defeat Monsters", MonsterType = "Stump Snail", Amount = 2},
        {
            Type = "Collect Tokens",
            Tag = "Mythic Meteor",
            Amount = 1000,
            DisplayAsFrom = "Mythic Meteors",
        },
        {
            Type = "Have Total",
            Temporary = true,
            UnitName = "Petals",
            Amount = 50000,
            Description = "Catch 50,000 Bloom Petals of any color.",
            Tag = {"Petals", "Caught", "Any"},
        },
        {Type = "Complete Quests", Pool = "Polar Bear", Amount = 10},
        {Type = "Donate To Wind Shrine", Item = "RoyalJelly", Amount = 1000000000},
        {Type = "Collect Tokens", Tag = "Leaves", Amount = 100, DisplayAsFrom = true},
        {Type = "Collect Tokens", Tag = "Ability", Amount = 200000},
    }) do
        v3[#v3 + 1] = j
    end

    return v3
end

u0.MaxRebirths = 34
local v1 = {
    [0] = {HoneyRequirement = "0", Buffs = {}, Modifiers = {}, ItemRewards = {}},
    {
        HoneyRequirement = "50000",
        Buffs = {"x1.5 Pollen", "x3 Capacity", "x30 Convert Rate"},
        Modifiers = {
            {Type = "PollenBonus", Op = "Mul", Value = 1.5},
            {Type = "ContainerSpaceMultiplier", Op = "Mul", Value = 3},
            {Type = "BaseProductionRate", Op = "Mul", Value = 30},
        },
        ItemRewards = {{Category = "Eggs", Type = "Gold", Amount = 1}},
    },
    {
        HoneyRequirement = "1000000",
        Buffs = {"x2.5 Pollen", "x5 Capacity", "x50 Convert Rate"},
        Modifiers = {
            {Type = "PollenBonus", Op = "Mul", Value = 2.5},
            {Type = "ContainerSpaceMultiplier", Op = "Mul", Value = 5},
            {Type = "BaseProductionRate", Op = "Mul", Value = 50},
        },
        ItemRewards = {{Category = "Eggs", Type = "Diamond", Amount = 1}},
    },
    {
        HoneyRequirement = "50000000",
        Buffs = {"x5 Pollen", "x10 Capacity", "x100 Convert Rate"},
        Modifiers = {
            {Type = "PollenBonus", Op = "Mul", Value = 5},
            {Type = "ContainerSpaceMultiplier", Op = "Mul", Value = 10},
            {Type = "BaseProductionRate", Op = "Mul", Value = 100},
        },
        ItemRewards = {
            {Category = "Eggs", Type = "Diamond", Amount = 2},
            {Category = "Eggs", Type = "Ticket", Amount = 50},
        },
    },
    {
        HoneyRequirement = "300000000",
        Buffs = {"x10 Pollen", "x20 Capacity", "x200 Convert Rate"},
        Modifiers = {
            {Type = "PollenBonus", Op = "Mul", Value = 10},
            {Type = "ContainerSpaceMultiplier", Op = "Mul", Value = 20},
            {Type = "BaseProductionRate", Op = "Mul", Value = 200},
        },
        ItemRewards = {
            {Category = "Eggs", Type = "Mythic", Amount = 1},
            {Category = "Eggs", Type = "PurplePotion", Amount = 3},
            {Category = "Eggs", Type = "Box-O-Frogs", Amount = 1},
        },
    },
    {
        HoneyRequirement = "5000000000",
        Buffs = {"x20 Pollen", "x40 Capacity", "x400 Convert Rate", "x2 Loot Multiplier"},
        Modifiers = {
            {Type = "PollenBonus", Op = "Mul", Value = 20},
            {Type = "ContainerSpaceMultiplier", Op = "Mul", Value = 40},
            {Type = "BaseProductionRate", Op = "Mul", Value = 400},
            {Type = "MobLootMultiplier", Op = "Mul", Value = 2},
        },
        ItemRewards = {
            {Category = "Eggs", Type = "Mythic", Amount = 3},
            {Category = "Eggs", Type = "SuperSmoothie", Amount = 2},
            {Category = "Eggs", Type = "Ticket", Amount = 200},
        },
        Quest = {
            Enabled = true,
            NPC = "Black Bear",
            NPCInit = "BlackBearInit",
            Name = "Royal Rebirth",
            Tasks = {
                {
                    Type = "Get Score",
                    Challenge = "AntChallenge",
                    Amount = 75,
                    Description = "Get a Score of 100 in the Ant Challenge.",
                },
                {Type = "Collect Pollen", Color = "Red", Amount = 500000000},
                {Type = "Collect Pollen", Color = "Blue", Amount = 500000000},
                {Type = "Collect Goo", Amount = 125000000},
                {Type = "Collect Tokens", Tag = "Leaves", Amount = 10, DisplayAsFrom = true},
                {Type = "Defeat Monsters", MonsterType = "Spider", Amount = 1},
                {Type = "Defeat Monsters", MonsterType = "Ladybug", Amount = 5},
            },
            Rewards = {},
            StartDialogue = {
                "You've made it through your first four rebirths!",
                "Before you can reach Rebirth 5, I need to see what you and your bees can really do.",
                "Complete my Royal Rebirth quest, then return to the Rebirth Menu.",
            },
            OngoingDialogue = {
                "Keep working on Royal Rebirth.",
                "Once it's complete, you'll be able to purchase Rebirth 5.",
            },
            FinishDialogue = {
                "Excellent work! You've completed Royal Rebirth.",
                "You may now purchase Rebirth 5 from the Rebirth Menu.",
            },
        },
    },
    {
        HoneyRequirement = "100000000000",
        Buffs = {"x50 Pollen", "x100 Capacity", "x1,000 Convert Rate", "x2 Loot Multiplier"},
        Modifiers = {
            {Type = "PollenBonus", Op = "Mul", Value = 50},
            {Type = "ContainerSpaceMultiplier", Op = "Mul", Value = 100},
            {Type = "BaseProductionRate", Op = "Mul", Value = 1000},
            {Type = "MobLootMultiplier", Op = "Mul", Value = 2},
        },
        ItemRewards = {
            {Category = "Eggs", Type = "BearBee", Amount = 1},
            {Category = "Eggs", Type = "FestiveBean", Amount = 1},
        },
    },
    {
        HoneyRequirement = "2000000000000",
        Buffs = {"x100 Pollen", "x200 Capacity", "x2,000 Convert Rate", "x2 Loot Multiplier"},
        Modifiers = {
            {Type = "PollenBonus", Op = "Mul", Value = 100},
            {Type = "ContainerSpaceMultiplier", Op = "Mul", Value = 200},
            {Type = "BaseProductionRate", Op = "Mul", Value = 2000},
            {Type = "MobLootMultiplier", Op = "Mul", Value = 2},
        },
        ItemRewards = {
            {Category = "Eggs", Type = "ComfortingVial", Amount = 1},
            {Category = "Eggs", Type = "InvigoratingVial", Amount = 1},
            {Category = "Eggs", Type = "MotivatingVial", Amount = 1},
            {Category = "Eggs", Type = "RefreshingVial", Amount = 1},
            {Category = "Eggs", Type = "SatisfyingVial", Amount = 1},
        },
    },
    {
        HoneyRequirement = "50000000000000",
        Buffs = {"x150 Pollen", "x300 Capacity", "x3,000 Convert Rate", "x2 Loot Multiplier"},
        Modifiers = {
            {Type = "PollenBonus", Op = "Mul", Value = 150},
            {Type = "ContainerSpaceMultiplier", Op = "Mul", Value = 300},
            {Type = "BaseProductionRate", Op = "Mul", Value = 3000},
            {Type = "MobLootMultiplier", Op = "Mul", Value = 2},
        },
        ItemRewards = {
            {Category = "Eggs", Type = "SuperSmoothie", Amount = 10},
            {Category = "Eggs", Type = "FestiveBean", Amount = 3},
        },
    },
    {
        HoneyRequirement = "1500000000000000",
        Buffs = {"x250 Pollen", "x500 Capacity", "x5,000 Convert Rate", "x2 Loot Multiplier"},
        Modifiers = {
            {Type = "PollenBonus", Op = "Mul", Value = 250},
            {Type = "ContainerSpaceMultiplier", Op = "Mul", Value = 500},
            {Type = "BaseProductionRate", Op = "Mul", Value = 5000},
            {Type = "MobLootMultiplier", Op = "Mul", Value = 2},
        },
        ItemRewards = {
            {Category = "Eggs", Type = "ComfortingVial", Amount = 3},
            {Category = "Eggs", Type = "InvigoratingVial", Amount = 3},
            {Category = "Eggs", Type = "MotivatingVial", Amount = 3},
            {Category = "Eggs", Type = "RefreshingVial", Amount = 3},
            {Category = "Eggs", Type = "SatisfyingVial", Amount = 3},
            {Category = "Eggs", Type = "Ticket", Amount = 1000},
        },
    },
}
local v2 = {
    HoneyRequirement = "40000000000000000",
    Buffs = {"x500 Pollen", "x1,000 Capacity", "x10,000 Convert Rate", "x3 Loot Multiplier"},
    Modifiers = {
        {Type = "PollenBonus", Op = "Mul", Value = 500},
        {Type = "ContainerSpaceMultiplier", Op = "Mul", Value = 1000},
        {Type = "BaseProductionRate", Op = "Mul", Value = 10000},
        {Type = "MobLootMultiplier", Op = "Mul", Value = 3},
    },
    ItemRewards = {
        {Category = "Eggs", Type = "NightBell", Amount = 5},
        {Category = "Eggs", Type = "DigitalBee", Amount = 1},
        {Category = "Eggs", Type = "NectarTester", Amount = 1},
        {Category = "Eggs", Type = "DebugWax", Amount = 1},
    },
}
local v3 = {Enabled = true, NPC = "Mother Bear", NPCInit = "MotherBearInit", Name = "It's Snack Time!"}
local v4 = {}
local v5 = {Type = "Collect Pollen", Zone = "Sunflower Field"}
local u194 = tostring("15000000000000")

function v5.Amount() -- Line: 5; upvalues: u194 (val)
    return u194
end

local v6 = {Type = "Collect Pollen", Zone = "Dandelion Field"}
local u199 = tostring("15000000000000")

function v6.Amount() -- Line: 5; upvalues: u199 (val)
    return u199
end

local v7 = {Type = "Collect Pollen", Zone = "Mushroom Field"}
local u204 = tostring("15000000000000")

function v7.Amount() -- Line: 5; upvalues: u204 (val)
    return u204
end

local v8 = {Type = "Collect Pollen", Zone = "Blue Flower Field"}
local u209 = tostring("15000000000000")

function v8.Amount() -- Line: 5; upvalues: u209 (val)
    return u209
end

local v9 = {Type = "Collect Pollen", Zone = "Clover Field"}
local u214 = tostring("15000000000000")

function v9.Amount() -- Line: 5; upvalues: u214 (val)
    return u214
end

local v10 = {Type = "Collect Pollen", Zone = "Spider Field"}
local u219 = tostring("15000000000000")

function v10.Amount() -- Line: 5; upvalues: u219 (val)
    return u219
end

local v11 = {Type = "Collect Pollen", Zone = "Bamboo Field"}
local u224 = tostring("15000000000000")

function v11.Amount() -- Line: 5; upvalues: u224 (val)
    return u224
end

local v12 = {Type = "Collect Pollen", Zone = "Strawberry Field"}
local u229 = tostring("15000000000000")

function v12.Amount() -- Line: 5; upvalues: u229 (val)
    return u229
end

local v13 = {Type = "Collect Pollen", Zone = "Pineapple Patch"}
local u234 = tostring("15000000000000")

function v13.Amount() -- Line: 5; upvalues: u234 (val)
    return u234
end

local v14 = {Type = "Collect Pollen", Zone = "Stump Field"}
local u239 = tostring("15000000000000")

function v14.Amount() -- Line: 5; upvalues: u239 (val)
    return u239
end

local v15 = {Type = "Collect Pollen", Zone = "Cactus Field"}
local u244 = tostring("15000000000000")

function v15.Amount() -- Line: 5; upvalues: u244 (val)
    return u244
end

local v16 = {Type = "Collect Pollen", Zone = "Pumpkin Patch"}
local u249 = tostring("15000000000000")

function v16.Amount() -- Line: 5; upvalues: u249 (val)
    return u249
end

local v17 = {Type = "Collect Pollen", Zone = "Pine Tree Forest"}
local u254 = tostring("15000000000000")

function v17.Amount() -- Line: 5; upvalues: u254 (val)
    return u254
end

local v18 = {Type = "Collect Pollen", Zone = "Rose Field"}
local u259 = tostring("15000000000000")

function v18.Amount() -- Line: 5; upvalues: u259 (val)
    return u259
end

local v19 = {Type = "Collect Pollen", Zone = "Mountain Top Field"}
local u264 = tostring("15000000000000")

function v19.Amount() -- Line: 5; upvalues: u264 (val)
    return u264
end

local v20 = {Type = "Collect Pollen", Zone = "Coconut Field"}
local u269 = tostring("15000000000000")

function v20.Amount() -- Line: 5; upvalues: u269 (val)
    return u269
end

v4[1] = v5
v4[2] = v6
v4[3] = v7
v4[4] = v8
v4[5] = v9
v4[6] = v10
v4[7] = v11
v4[8] = v12
v4[9] = v13
v4[10] = v14
v4[11] = v15
v4[12] = v16
v4[13] = v17
v4[14] = v18
v4[15] = v19
v4[16] = v20
v5 = {Type = "Collect Pollen", Zone = "Pepper Patch"}
local u274 = tostring("15000000000000")

function v5.Amount() -- Line: 5; upvalues: u274 (val)
    return u274
end

v6 = {Type = "Collect Goo"}
local u279 = tostring("5000000000000000")

function v6.Amount() -- Line: 5; upvalues: u279 (val)
    return u279
end

v4[17] = v5
v4[18] = v6
v4[19] = {
    Type = "Use Items",
    Item = "Treat",
    Amount = 2000000000000,
    Description = "Feed 2t Treats to your bees.",
}
v4[20] = {
    Type = "Use Items",
    Item = "SunflowerSeed",
    Amount = 1000,
    Description = "Feed 1,000 Sunflower Seeds to your bees.",
}
v4[21] = {
    Type = "Use Items",
    Item = "Strawberry",
    Amount = 1000,
    Description = "Feed 1,000 Strawberries to your bees.",
}
v4[22] = {
    Type = "Use Items",
    Item = "Blueberry",
    Amount = 1000,
    Description = "Feed 1,000 Blueberries to your bees.",
}
v4[23] = {
    Type = "Use Items",
    Item = "Pineapple",
    Amount = 1000,
    Description = "Feed 1,000 Pineapples to your bees.",
}
v4[24] = {Type = "Collect Tokens", Tag = "Sprout", Amount = 2000}
v4[25] = {
    Type = "Collect Tokens",
    Tag = "Leaves In Sunflower Field",
    Amount = 5,
    DisplayAsFrom = "Leaves In the Sunflower Field",
}
v4[26] = {Type = "Have Bees", Level = 22, Amount = 5}
v4[27] = {Type = "Defeat Monsters", MonsterType = "Werewolf", Amount = 2}
v3.Tasks = v4
v3.Rewards = {}
v3.StartDialogue = {
    "You've been working your bees awfully hard through all these rebirths!",
    "Before Rebirth 10, it's snack time.",
    "Feed your bees, strengthen your hive, and complete my special challenge.",
}
v3.OngoingDialogue = {"Your bees still have quite an appetite!", "Finish It's Snack Time!, then return to the Rebirth Menu."}
v3.FinishDialogue = {
    "Wonderful! Your bees are well fed and stronger than ever.",
    "You may now purchase Rebirth 10 from the Rebirth Menu.",
}
v2.Quest = v3
v1[10] = v2
v1[11] = {
    HoneyRequirement = "300000000000000000",
    Buffs = {"x1,000 Pollen", "x2,000 Capacity", "x20,000 Convert Rate", "x3 Loot Multiplier"},
    Modifiers = {
        {Type = "PollenBonus", Op = "Mul", Value = 1000},
        {Type = "ContainerSpaceMultiplier", Op = "Mul", Value = 2000},
        {Type = "BaseProductionRate", Op = "Mul", Value = 20000},
        {Type = "MobLootMultiplier", Op = "Mul", Value = 3},
    },
    ItemRewards = {
        {Category = "Eggs", Type = "BeeMovespeedAtomicTreat", Amount = 5},
        {Category = "Eggs", Type = "NectarTester", Amount = 1},
    },
}
v1[12] = {
    HoneyRequirement = "1500000000000000000",
    Buffs = {"x2,500 Pollen", "x5,000 Capacity", "x50,000 Convert Rate", "x4 Loot Multiplier"},
    Modifiers = {
        {Type = "PollenBonus", Op = "Mul", Value = 2500},
        {Type = "ContainerSpaceMultiplier", Op = "Mul", Value = 5000},
        {Type = "BaseProductionRate", Op = "Mul", Value = 50000},
        {Type = "MobLootMultiplier", Op = "Mul", Value = 4},
    },
    ItemRewards = {
        {Category = "Eggs", Type = "Ticket", Amount = 1000},
        {Category = "Eggs", Type = "FestiveBean", Amount = 6},
        {Category = "Eggs", Type = "Stinger", Amount = 200},
    },
}
v1[13] = {
    HoneyRequirement = "12500000000000000000",
    Buffs = {"x5,000 Pollen", "x10,000 Capacity", "x100,000 Convert Rate", "x5 Loot Multiplier"},
    Modifiers = {
        {Type = "PollenBonus", Op = "Mul", Value = 5000},
        {Type = "ContainerSpaceMultiplier", Op = "Mul", Value = 10000},
        {Type = "BaseProductionRate", Op = "Mul", Value = 100000},
        {Type = "MobLootMultiplier", Op = "Mul", Value = 5},
    },
    ItemRewards = {
        {Category = "Beequip", Type = "Pink Shades", Amount = 1},
        {Category = "Eggs", Type = "DebugWax", Amount = 3},
        {Category = "Sticker", Type = "Basic Black Hive Skin", Amount = 1},
    },
}
v1[14] = {
    HoneyRequirement = "62500000000000000000",
    Buffs = {
        "x10,000 Pollen",
        "x20,000 Capacity",
        "x200,000 Convert Rate",
        "x5 Loot Multiplier",
        "-12% Monster Respawn Time",
    },
    Modifiers = {
        {Type = "PollenBonus", Op = "Mul", Value = 10000},
        {Type = "ContainerSpaceMultiplier", Op = "Mul", Value = 20000},
        {Type = "BaseProductionRate", Op = "Mul", Value = 200000},
        {Type = "MobLootMultiplier", Op = "Mul", Value = 5},
        {Type = "MonsterCooldownReduction", Op = "Add", Value = 0.12},
    },
    ItemRewards = {
        {Category = "Eggs", Type = "Box-O-Frogs", Amount = 25},
        {Category = "Eggs", Type = "BlackBalloon", Amount = 5},
        {Category = "Eggs", Type = "RedBalloon", Amount = 5},
        {Category = "Eggs", Type = "WhiteBalloon", Amount = 5},
        {Category = "Eggs", Type = "PinkBalloon", Amount = 5},
    },
}
v2 = {
    HoneyRequirement = "300000000000000000000",
    Buffs = {
        "x25,000 Pollen",
        "x50,000 Capacity",
        "x500,000 Convert Rate",
        "x10 Loot Multiplier",
        "-15% Monster Respawn Time",
    },
    Modifiers = {
        {Type = "PollenBonus", Op = "Mul", Value = 25000},
        {Type = "ContainerSpaceMultiplier", Op = "Mul", Value = 50000},
        {Type = "BaseProductionRate", Op = "Mul", Value = 500000},
        {Type = "MobLootMultiplier", Op = "Mul", Value = 10},
        {Type = "MonsterCooldownReduction", Op = "Add", Value = 0.15},
    },
    ItemRewards = {
        {Category = "Eggs", Type = "GiftedMythic", Amount = 5},
        {Category = "Eggs", Type = "FestiveBean", Amount = 7},
        {Category = "Eggs", Type = "Turpentine", Amount = 1},
    },
}
v3 = {Enabled = true, NPC = "Science Bear", NPCInit = "ScienceBearInit", Name = "A Nerdy Break"}
v4 = {}
v5 = {Type = "Collect Pollen", Zone = "Coconut Field"}
local u386 = tostring("366666666666666666")

function v5.Amount() -- Line: 5; upvalues: u386 (val)
    return u386
end

v6 = {Type = "Collect Pollen", Zone = "Pine Tree Forest"}
local u391 = tostring("366666666666666666")

function v6.Amount() -- Line: 5; upvalues: u391 (val)
    return u391
end

v7 = {Type = "Collect Pollen", Zone = "Pineapple Patch"}
local u396 = tostring("366666666666666666")

function v7.Amount() -- Line: 5; upvalues: u396 (val)
    return u396
end

v8 = {Type = "Collect Pollen", Zone = "Mountain Top Field"}
local u401 = tostring("1000000000000000000")

function v8.Amount() -- Line: 5; upvalues: u401 (val)
    return u401
end

v4[1] = v5
v4[2] = v6
v4[3] = v7
v4[4] = v8
v4[5] = {Type = "Defeat Monsters", MonsterType = "Spider", Amount = 7}
v4[6] = {Type = "Defeat Monsters", MonsterType = "Werewolf", Amount = 3}
v4[7] = {Type = "Defeat Monsters", MonsterType = "King Beetle", Amount = 1}
v4[8] = {
    Type = "Have Total",
    Temporary = true,
    UnitName = "Stickers",
    Amount = 5,
    Description = "Find 5 Hidden Stickers on surfaces around the map.",
    Tag = {"Stickers", "HiddenFound", "All"},
}
v4[9] = {Type = "Use Sticker Printer", Amount = 5}
v4[10] = {
    Type = "Have Total",
    Temporary = true,
    Tag = "Conversion Links",
    Amount = 500,
    Description = "Complete 500 Honey Conversion Links.",
}
v4[11] = {Type = "Collect Tokens", Tag = "Honey Mark", Amount = 100, DisplayAsFrom = "Honey Marks"}
v4[12] = {Type = "Collect Tokens", Tag = "Mythic Meteor", Amount = 100, DisplayAsFrom = "Mythic Meteors"}
v3.Tasks = v4
v3.Rewards = {}
v3.StartDialogue = {
    "Ah! Just the beekeeper I needed for my latest experiment.",
    "Before you can reach Rebirth 15, your hive must demonstrate truly exceptional output.",
    "Consider this a scientifically necessary break from ordinary rebirthing: A Nerdy Break!",
}
v3.OngoingDialogue = {"The experiment is still in progress.", "Complete A Nerdy Break, then return to the Rebirth Menu."}
v3.FinishDialogue = {
    "Excellent! The results exceed even my most optimistic projections.",
    "You may now purchase Rebirth 15 from the Rebirth Menu.",
}
v2.Quest = v3
v1[15] = v2
v1[16] = {
    HoneyRequirement = "1500000000000000000000",
    Buffs = {
        "x50,000 Pollen",
        "x100,000 Capacity",
        "x1,000,000 Convert Rate",
        "x12 Loot Multiplier",
        "-18% Monster Respawn Time",
    },
    Modifiers = {
        {Type = "PollenBonus", Op = "Mul", Value = 50000},
        {Type = "ContainerSpaceMultiplier", Op = "Mul", Value = 100000},
        {Type = "BaseProductionRate", Op = "Mul", Value = 1000000},
        {Type = "MobLootMultiplier", Op = "Mul", Value = 12},
        {Type = "MonsterCooldownReduction", Op = "Add", Value = 0.18},
    },
    ItemRewards = {
        {Category = "Eggs", Type = "GiftedMythic", Amount = 10},
        {Category = "Eggs", Type = "FestiveBean", Amount = 10},
        {Category = "Eggs", Type = "Turpentine", Amount = 3},
        {Category = "Eggs", Type = "SuperSmoothie", Amount = 25},
    },
}
v1[17] = {
    HoneyRequirement = "7500000000000000000000",
    Buffs = {
        "x100,000 Pollen",
        "x200,000 Capacity",
        "x2,000,000 Convert Rate",
        "x15 Loot Multiplier",
        "-21% Monster Respawn Time",
    },
    Modifiers = {
        {Type = "PollenBonus", Op = "Mul", Value = 100000},
        {Type = "ContainerSpaceMultiplier", Op = "Mul", Value = 200000},
        {Type = "BaseProductionRate", Op = "Mul", Value = 2000000},
        {Type = "MobLootMultiplier", Op = "Mul", Value = 15},
        {Type = "MonsterCooldownReduction", Op = "Add", Value = 0.21},
    },
    ItemRewards = {
        {Category = "Eggs", Type = "GatherAtomicTreat", Amount = 5},
        {Category = "Eggs", Type = "EnergyAtomicTreat", Amount = 5},
        {Category = "Eggs", Type = "CritChanceAtomicTreat", Amount = 5},
        {Category = "Eggs", Type = "ConversionAtomicTreat", Amount = 5},
        {Category = "Eggs", Type = "BeeMovespeedAtomicTreat", Amount = 5},
        {Category = "Eggs", Type = "AttackAtomicTreat", Amount = 5},
        {Category = "Eggs", Type = "AbilityRateAtomicTreat", Amount = 5},
        {Category = "Eggs", Type = "InstantConvAtomicTreat", Amount = 5},
        {Category = "Eggs", Type = "DebugWax", Amount = 10},
        {Category = "Eggs", Type = "NectarTester", Amount = 5},
    },
}
v1[18] = {
    HoneyRequirement = "40000000000000000000000",
    Buffs = {
        "x250,000 Pollen",
        "x500,000 Capacity",
        "x5,000,000 Convert Rate",
        "x20 Loot Multiplier",
        "-24% Monster Respawn Time",
    },
    Modifiers = {
        {Type = "PollenBonus", Op = "Mul", Value = 250000},
        {Type = "ContainerSpaceMultiplier", Op = "Mul", Value = 500000},
        {Type = "BaseProductionRate", Op = "Mul", Value = 5000000},
        {Type = "MobLootMultiplier", Op = "Mul", Value = 20},
        {Type = "MonsterCooldownReduction", Op = "Add", Value = 0.24},
    },
    ItemRewards = {
        {Category = "Eggs", Type = "GiftedMythic", Amount = 25},
        {Category = "Eggs", Type = "FestiveBean", Amount = 15},
        {Category = "Eggs", Type = "Turpentine", Amount = 10},
        {Category = "Eggs", Type = "SuperSmoothie", Amount = 50},
    },
}
v1[19] = {
    HoneyRequirement = "200000000000000000000000",
    Buffs = {
        "x500,000 Pollen",
        "x1,000,000 Capacity",
        "x10,000,000 Convert Rate",
        "x25 Loot Multiplier",
        "-27% Monster Respawn Time",
    },
    Modifiers = {
        {Type = "PollenBonus", Op = "Mul", Value = 500000},
        {Type = "ContainerSpaceMultiplier", Op = "Mul", Value = 1000000},
        {Type = "BaseProductionRate", Op = "Mul", Value = 10000000},
        {Type = "MobLootMultiplier", Op = "Mul", Value = 25},
        {Type = "MonsterCooldownReduction", Op = "Add", Value = 0.27},
    },
    ItemRewards = {
        {Category = "Eggs", Type = "GatherAtomicTreat", Amount = 10},
        {Category = "Eggs", Type = "EnergyAtomicTreat", Amount = 10},
        {Category = "Eggs", Type = "CritChanceAtomicTreat", Amount = 10},
        {Category = "Eggs", Type = "ConversionAtomicTreat", Amount = 10},
        {Category = "Eggs", Type = "BeeMovespeedAtomicTreat", Amount = 10},
        {Category = "Eggs", Type = "AttackAtomicTreat", Amount = 10},
        {Category = "Eggs", Type = "AbilityRateAtomicTreat", Amount = 10},
        {Category = "Eggs", Type = "InstantConvAtomicTreat", Amount = 10},
        {Category = "Eggs", Type = "DebugWax", Amount = 25},
        {Category = "Eggs", Type = "NectarTester", Amount = 10},
        {Category = "Eggs", Type = "Turpentine", Amount = 25},
    },
}
v2 = {
    HoneyRequirement = "1000000000000000000000000",
    Buffs = {
        "x1,000,000 Pollen",
        "x2,000,000 Capacity",
        "x20,000,000 Convert Rate",
        "x50 Loot Multiplier",
        "-30% Monster Respawn Time",
    },
    Modifiers = {
        {Type = "PollenBonus", Op = "Mul", Value = 1000000},
        {Type = "ContainerSpaceMultiplier", Op = "Mul", Value = 2000000},
        {Type = "BaseProductionRate", Op = "Mul", Value = 20000000},
        {Type = "MobLootMultiplier", Op = "Mul", Value = 50},
        {Type = "MonsterCooldownReduction", Op = "Add", Value = 0.3},
    },
    ItemRewards = {
        {Category = "Eggs", Type = "GiftedMythic", Amount = 50},
        {Category = "Eggs", Type = "FestiveBean", Amount = 50},
        {Category = "Eggs", Type = "Turpentine", Amount = 50},
        {Category = "Eggs", Type = "SuperSmoothie", Amount = 100},
        {Category = "Eggs", Type = "GatherAtomicTreat", Amount = 25},
        {Category = "Eggs", Type = "EnergyAtomicTreat", Amount = 25},
        {Category = "Eggs", Type = "CritChanceAtomicTreat", Amount = 25},
        {Category = "Eggs", Type = "ConversionAtomicTreat", Amount = 25},
        {Category = "Eggs", Type = "BeeMovespeedAtomicTreat", Amount = 25},
        {Category = "Eggs", Type = "AttackAtomicTreat", Amount = 25},
        {Category = "Eggs", Type = "AbilityRateAtomicTreat", Amount = 25},
        {Category = "Eggs", Type = "InstantConvAtomicTreat", Amount = 25},
        {Category = "Eggs", Type = "BearBee", Amount = 2},
    },
}
v3 = {Enabled = true, NPC = "Onett", NPCInit = "Onett1Init", Name = "Not a Time-Gate"}
v4 = {}
v5 = {Type = "Collect Goo", Zone = "Sunflower Field"}
local u543 = tostring("5000000000000000000000")

function v5.Amount() -- Line: 5; upvalues: u543 (val)
    return u543
end

v6 = {Type = "Collect Goo", Zone = "Dandelion Field"}
local u548 = tostring("5000000000000000000000")

function v6.Amount() -- Line: 5; upvalues: u548 (val)
    return u548
end

v7 = {Type = "Collect Goo", Zone = "Mushroom Field"}
local u553 = tostring("5000000000000000000000")

function v7.Amount() -- Line: 5; upvalues: u553 (val)
    return u553
end

v8 = {Type = "Collect Goo", Zone = "Blue Flower Field"}
local u558 = tostring("5000000000000000000000")

function v8.Amount() -- Line: 5; upvalues: u558 (val)
    return u558
end

v9 = {Type = "Collect Goo", Zone = "Clover Field"}
local u563 = tostring("5000000000000000000000")

function v9.Amount() -- Line: 5; upvalues: u563 (val)
    return u563
end

v10 = {Type = "Collect Goo", Zone = "Spider Field"}
local u568 = tostring("5000000000000000000000")

function v10.Amount() -- Line: 5; upvalues: u568 (val)
    return u568
end

v11 = {Type = "Collect Goo", Zone = "Bamboo Field"}
local u573 = tostring("5000000000000000000000")

function v11.Amount() -- Line: 5; upvalues: u573 (val)
    return u573
end

v12 = {Type = "Collect Goo", Zone = "Strawberry Field"}
local u578 = tostring("5000000000000000000000")

function v12.Amount() -- Line: 5; upvalues: u578 (val)
    return u578
end

v13 = {Type = "Collect Goo", Zone = "Pineapple Patch"}
local u583 = tostring("5000000000000000000000")

function v13.Amount() -- Line: 5; upvalues: u583 (val)
    return u583
end

v14 = {Type = "Collect Goo", Zone = "Stump Field"}
local u588 = tostring("5000000000000000000000")

function v14.Amount() -- Line: 5; upvalues: u588 (val)
    return u588
end

v15 = {Type = "Collect Goo", Zone = "Cactus Field"}
local u593 = tostring("5000000000000000000000")

function v15.Amount() -- Line: 5; upvalues: u593 (val)
    return u593
end

v16 = {Type = "Collect Goo", Zone = "Pumpkin Patch"}
local u598 = tostring("5000000000000000000000")

function v16.Amount() -- Line: 5; upvalues: u598 (val)
    return u598
end

v17 = {Type = "Collect Goo", Zone = "Pine Tree Forest"}
local u603 = tostring("5000000000000000000000")

function v17.Amount() -- Line: 5; upvalues: u603 (val)
    return u603
end

v18 = {Type = "Collect Goo", Zone = "Rose Field"}
local u608 = tostring("5000000000000000000000")

function v18.Amount() -- Line: 5; upvalues: u608 (val)
    return u608
end

v19 = {Type = "Collect Goo", Zone = "Mountain Top Field"}
local u613 = tostring("5000000000000000000000")

function v19.Amount() -- Line: 5; upvalues: u613 (val)
    return u613
end

v20 = {Type = "Collect Goo", Zone = "Coconut Field"}
local u618 = tostring("5000000000000000000000")

function v20.Amount() -- Line: 5; upvalues: u618 (val)
    return u618
end

v4[1] = v5
v4[2] = v6
v4[3] = v7
v4[4] = v8
v4[5] = v9
v4[6] = v10
v4[7] = v11
v4[8] = v12
v4[9] = v13
v4[10] = v14
v4[11] = v15
v4[12] = v16
v4[13] = v17
v4[14] = v18
v4[15] = v19
v4[16] = v20
v5 = {Type = "Collect Goo", Zone = "Pepper Patch"}
local u623 = tostring("5000000000000000000000")

function v5.Amount() -- Line: 5; upvalues: u623 (val)
    return u623
end

v4[17] = v5
v4[18] = {
    Type = "Defeat Monsters",
    MonsterType = "Mechsquito",
    Challenge = "RoboBear",
    Amount = 250,
    AppendDescription = "in the Robo Bear Challenge",
}
v4[19] = {Type = "Defeat Monsters", MonsterType = "Stump Snail", Amount = 1}
v4[20] = {Type = "Defeat Monsters", MonsterType = "Tunnel Bear", Amount = 2}
v4[21] = {Type = "Defeat Monsters", MonsterType = "King Beetle", Amount = 2}
v4[22] = {Type = "Defeat Monsters", MonsterType = "Ant", Amount = 500}
v4[23] = {Type = "Defeat Monsters", MonsterType = "Giant Ant", Amount = 50}
v4[24] = {Type = "Complete Quests", Pool = "Polar Bear", Amount = 5}
v4[25] = {
    Type = "Have Total",
    Temporary = true,
    UnitName = "Stickers",
    Amount = 4,
    Description = "Find 4 Hidden Stickers on surfaces around the map.",
    Tag = {"Stickers", "HiddenFound", "All"},
}
v4[26] = {Type = "Use Toy", Toy = "Samovar", Amount = 2}
v4[27] = {Type = "Use Toy", Toy = "Honey Wreath", Amount = 5}
v4[28] = {
    Type = "Use Toy",
    Toy = "Beesmas Feast",
    Amount = 5,
    DescriptionOverride = "Use Polar Bear's Feast 5 times.",
}
v4[29] = {Type = "Use Toy", Toy = "Stockings", Amount = 5}
v4[30] = {Type = "Use Toy", Toy = "Honeyday Candles", Amount = 2}
v3.Tasks = v4
v3.Rewards = {}
v3.StartDialogue = {
    "You've reached the point where waiting around shouldn't be the challenge.",
    "Rebirth 20 is about proving mastery across the mountain instead.",
    "Complete my quest: Not a Time-Gate.",
}
v3.OngoingDialogue = {"Keep working on Not a Time-Gate.", "When every objective is complete, Rebirth 20 will be ready."}
v3.FinishDialogue = {
    "You handled every part of the mountain I could throw at you.",
    "You may now purchase Rebirth 20 from the Rebirth Menu.",
}
v2.Quest = v3
v1[20] = v2
v1[21] = {
    HoneyRequirement = "5000000000000000000000000",
    Buffs = {
        "x2,500,000 Pollen",
        "x5,000,000 Capacity",
        "x50,000,000 Convert Rate",
        "x100 Loot Multiplier",
        "-30% Monster Respawn Time",
    },
    Modifiers = {
        {Type = "PollenBonus", Op = "Mul", Value = 2500000},
        {Type = "ContainerSpaceMultiplier", Op = "Mul", Value = 5000000},
        {Type = "BaseProductionRate", Op = "Mul", Value = 50000000},
        {Type = "MobLootMultiplier", Op = "Mul", Value = 100},
        {Type = "MonsterCooldownReduction", Op = "Add", Value = 0.3},
    },
    ItemRewards = {
        {Category = "Eggs", Type = "PurplePotion", Amount = 100},
        {Category = "Eggs", Type = "SwirledWax", Amount = 50},
        {Category = "Eggs", Type = "CausticWax", Amount = 25},
        {Category = "Eggs", Type = "Turpentine", Amount = 10},
    },
}
v1[22] = {
    HoneyRequirement = "25000000000000000000000000",
    Buffs = {
        "x10,000,000 Pollen",
        "x20,000,000 Capacity",
        "x200,000,000 Convert Rate",
        "x200 Loot Multiplier",
        "-30% Monster Respawn Time",
    },
    Modifiers = {
        {Type = "PollenBonus", Op = "Mul", Value = 10000000},
        {Type = "ContainerSpaceMultiplier", Op = "Mul", Value = 20000000},
        {Type = "BaseProductionRate", Op = "Mul", Value = 200000000},
        {Type = "MobLootMultiplier", Op = "Mul", Value = 200},
        {Type = "MonsterCooldownReduction", Op = "Add", Value = 0.3},
    },
    ItemRewards = {
        {Category = "Eggs", Type = "FestivePlanter", Amount = 25},
        {Category = "Eggs", Type = "TicketPlanter", Amount = 25},
        {Category = "Eggs", Type = "StickerPlanter", Amount = 10},
        {Category = "Eggs", Type = "NectarShowerVial", Amount = 10},
        {Category = "Eggs", Type = "LoadedDice", Amount = 25},
    },
}
v1[23] = {
    HoneyRequirement = "125000000000000000000000000",
    Buffs = {
        "x50,000,000 Pollen",
        "x100,000,000 Capacity",
        "x1,000,000,000 Convert Rate",
        "x350 Loot Multiplier",
        "-30% Monster Respawn Time",
    },
    Modifiers = {
        {Type = "PollenBonus", Op = "Mul", Value = 50000000},
        {Type = "ContainerSpaceMultiplier", Op = "Mul", Value = 100000000},
        {Type = "BaseProductionRate", Op = "Mul", Value = 1000000000},
        {Type = "MobLootMultiplier", Op = "Mul", Value = 350},
        {Type = "MonsterCooldownReduction", Op = "Add", Value = 0.3},
    },
    ItemRewards = {
        {Category = "Beequip", Type = "Horn Ornament", Amount = 1},
        {Category = "Beequip", Type = "Reindeer Antlers", Amount = 1},
        {Category = "Beequip", Type = "Festive Wreath", Amount = 1},
        {Category = "Beequip", Type = "Elf Cap", Amount = 1},
        {Category = "Eggs", Type = "HardWax", Amount = 50},
        {Category = "Eggs", Type = "SwirledWax", Amount = 25},
        {Category = "Eggs", Type = "CausticWax", Amount = 10},
    },
}
v1[24] = {
    HoneyRequirement = "625000000000000000000000000",
    Buffs = {
        "x250,000,000 Pollen",
        "x500,000,000 Capacity",
        "x5,000,000,000 Convert Rate",
        "x600 Loot Multiplier",
        "-30% Monster Respawn Time",
    },
    Modifiers = {
        {Type = "PollenBonus", Op = "Mul", Value = 250000000},
        {Type = "ContainerSpaceMultiplier", Op = "Mul", Value = 500000000},
        {Type = "BaseProductionRate", Op = "Mul", Value = 5000000000},
        {Type = "MobLootMultiplier", Op = "Mul", Value = 600},
        {Type = "MonsterCooldownReduction", Op = "Add", Value = 0.3},
    },
    ItemRewards = {
        {Category = "Eggs", Type = "DigitalBee", Amount = 10},
        {Category = "Eggs", Type = "BearBee", Amount = 10},
        {Category = "Eggs", Type = "WindyBee", Amount = 10},
        {Category = "Eggs", Type = "ViciousBee", Amount = 10},
        {Category = "Eggs", Type = "Star", Amount = 25},
        {Category = "Eggs", Type = "StarTreat", Amount = 100},
    },
}
v2 = {
    HoneyRequirement = "3000000000000000000000000000",
    Buffs = {
        "x1,000,000,000 Pollen",
        "x2,000,000,000 Capacity",
        "x20,000,000,000 Convert Rate",
        "x1,000 Loot Multiplier",
        "-30% Monster Respawn Time",
    },
    Modifiers = {
        {Type = "PollenBonus", Op = "Mul", Value = 1000000000},
        {Type = "ContainerSpaceMultiplier", Op = "Mul", Value = 2000000000},
        {Type = "BaseProductionRate", Op = "Mul", Value = 20000000000},
        {Type = "MobLootMultiplier", Op = "Mul", Value = 1000},
        {Type = "MonsterCooldownReduction", Op = "Add", Value = 0.3},
    },
    ItemRewards = {
        {Category = "Eggs", Type = "WindyBee", Amount = 10},
        {Category = "Eggs", Type = "CloudVial", Amount = 100},
        {Category = "Eggs", Type = "NightBell", Amount = 25},
        {Category = "Eggs", Type = "FestiveBean", Amount = 25},
        {Category = "Sticker", Type = "Basic Red Hive Skin", Amount = 1},
        {Category = "Sticker", Type = "Basic Blue Hive Skin", Amount = 1},
        {Category = "Sticker", Type = "Basic Pink Hive Skin", Amount = 1},
        {Category = "Sticker", Type = "Basic Green Hive Skin", Amount = 1},
        {Category = "Sticker", Type = "Basic White Hive Skin", Amount = 1},
        {Category = "Sticker", Type = "Basic Black Hive Skin", Amount = 1},
    },
}
v3 = {Enabled = true, NPC = "Spirit Bear", NPCInit = "SpiritBearInit", Name = "Windy Restart"}
v4 = {}
v8 = {Type = "Collect Pollen", Zone = "Coconut Field"}
local u763 = tostring("1000000000000000000000000")

function v8.Amount() -- Line: 5; upvalues: u763 (val)
    return u763
end

v9 = {Type = "Collect Pollen", Zone = "Pepper Patch"}
local u768 = tostring("1000000000000000000000000")

function v9.Amount() -- Line: 5; upvalues: u768 (val)
    return u768
end

v10 = {Type = "Collect Pollen", Zone = "Stump Field"}
local u773 = tostring("1000000000000000000000000")

function v10.Amount() -- Line: 5; upvalues: u773 (val)
    return u773
end

v11 = {Type = "Collect Goo"}
local u778 = tostring("10000000000000000000000000")

function v11.Amount() -- Line: 5; upvalues: u778 (val)
    return u778
end

v4[1] = {Type = "Defeat Monsters", MonsterType = "Coconut Crab", Amount = 2}
v4[2] = {Type = "Collect Tokens", Tag = "Stick Nymph", Amount = 500, DisplayAsFrom = "Stick Nymphs"}
v4[3] = {
    Type = "Have Total",
    Temporary = true,
    Tag = "WindyBlowHits",
    Amount = 10,
    Description = "Get blown away by Wild Windy Bee 10 times.",
}
v4[4] = v8
v4[5] = v9
v4[6] = v10
v4[7] = v11
v4[8] = {Type = "Complete RBC Round", Round = 20}
v4[9] = {Type = "Match Pairs", Amount = 50}
v4[10] = {Type = "Defeat Monsters", MonsterType = "Aphid", Amount = 3}
v4[11] = {Type = "Collect Tokens", Tag = "Leaves", Amount = 100, DisplayAsFrom = true}
v4[12] = {Type = "Defeat Monsters", MonsterType = "Ladybug", Amount = 30}
v4[13] = {Type = "Defeat Monsters", MonsterType = "Spider", Amount = 10}
v4[14] = {Type = "Defeat Snowbear", Amount = 20}
v4[15] = {Type = "Collect Tokens", Tag = "Windy Bee", Amount = 300, DisplayAsFrom = "Wild Windy Bee"}
v4[16] = {Type = "Collect Tokens", Tag = "Mythic Meteor", Amount = 1000, DisplayAsFrom = "Mythic Meteors"}
v4[17] = {Type = "Collect Tokens", Tag = "Sprout", Amount = 10000, DisplayAsFrom = "Sprouts"}
v3.Tasks = v4
v3.Rewards = {}
v3.StartDialogue = {
    "Ah... another rebirth. Another beginning pretending to be an ending.",
    "Or perhaps it is an ending pretending to be a beginning. The mountain has a sense of humor about these things.",
    "You've gathered, converted, battled, and begun again so many times that even the wind has started to recognize you.",
    "But recognition is not quite approval. The wind can know your name and still send you tumbling through the grass.",
    "For Rebirth 25, I want you to listen to that wind. Not merely hear it, mind you. Listening is a much more troublesome activity.",
    "Face the Coconut Crab twice. Follow Stick Bug's trail. Let Wild Windy Bee throw you about, ten times in fact.",
    "Gather impossible heaps of pollen from Coconut, Pepper, and Stump, then cover a similarly impossible heap in goo.",
    "Reach Round 20 with Robo Bear, test your memory, disturb a few aphids, and search the leaves.",
    "There are ladybugs and spiders to face, a Level 20 Snowbear to overcome, and tokens scattered by wind, meteors, and sprouts.",
    "A long list, yes. Lists are only intimidating until you begin crossing things off them.",
    "Complete my quest, Windy Restart, and the twenty-fifth rebirth will open to you.",
    "Then we will see whether you have restarted... or simply learned how to continue.",
}
v3.OngoingDialogue = {
    "The wind still carries your unfinished list back to me.",
    "I would pretend not to listen, but the wind is terribly persistent, and rather fond of gossip.",
    "Keep working on Windy Restart. Every gust, token, match, and battle has its place.",
    "When the final task is complete, return here. I expect we will both have quite a lot to say.",
}
v3.FinishDialogue = {
    "There you are. A little windblown, perhaps, but still standing.",
    "You faced creatures beneath the earth, above the clouds, inside machines, and in places where flowers ought to be enough trouble on their own.",
    "You followed the wind without asking it to become still. That is rarer than you might think.",
    "Most beekeepers want the mountain to yield to them. You have learned when to push, when to wait, and when to be carried.",
    "Windy Restart is complete, and so is the final condition for your twenty-fifth rebirth.",
    "Go to the Rebirth Menu when you are ready. The honey will vanish, as honey tends to do.",
    "But what you have earned from it will remain.",
    "Off you go now. Beginnings are impatient things, even when Spirit Bear is not.",
}
v2.Quest = v3
v1[25] = v2
v1[26] = {
    HoneyRequirement = "15000000000000000000000000000",
    Buffs = {
        "x5,000,000,000 Pollen",
        "x10,000,000,000 Capacity",
        "x100,000,000,000 Convert Rate",
        "x2,000 Loot Multiplier",
        "-30% Monster Respawn Time",
    },
    Modifiers = {
        {Type = "PollenBonus", Op = "Mul", Value = 5000000000},
        {Type = "ContainerSpaceMultiplier", Op = "Mul", Value = 10000000000},
        {Type = "BaseProductionRate", Op = "Mul", Value = 100000000000},
        {Type = "MobLootMultiplier", Op = "Mul", Value = 2000},
        {Type = "MonsterCooldownReduction", Op = "Add", Value = 0.3},
    },
    ItemRewards = {
        {Category = "Eggs", Type = "Stinger", Amount = 2500},
        {Category = "Eggs", Type = "Box-O-Frogs", Amount = 250},
        {Category = "Eggs", Type = "NightBell", Amount = 100},
        {Category = "Eggs", Type = "AttackAtomicTreat", Amount = 25},
        {Category = "Eggs", Type = "CritChanceAtomicTreat", Amount = 25},
        {Category = "Eggs", Type = "EnergyAtomicTreat", Amount = 25},
        {Category = "Eggs", Type = "FestiveBean", Amount = 25},
    },
}
v1[27] = {
    HoneyRequirement = "75000000000000000000000000000",
    Buffs = {
        "x25,000,000,000 Pollen",
        "x50,000,000,000 Capacity",
        "x500,000,000,000 Convert Rate",
        "x4,000 Loot Multiplier",
        "-30% Monster Respawn Time",
    },
    Modifiers = {
        {Type = "PollenBonus", Op = "Mul", Value = 25000000000},
        {Type = "ContainerSpaceMultiplier", Op = "Mul", Value = 50000000000},
        {Type = "BaseProductionRate", Op = "Mul", Value = 500000000000},
        {Type = "MobLootMultiplier", Op = "Mul", Value = 4000},
        {Type = "MonsterCooldownReduction", Op = "Add", Value = 0.3},
    },
    ItemRewards = {
        {Category = "Eggs", Type = "ComfortingVial", Amount = 100},
        {Category = "Eggs", Type = "InvigoratingVial", Amount = 100},
        {Category = "Eggs", Type = "MotivatingVial", Amount = 100},
        {Category = "Eggs", Type = "RefreshingVial", Amount = 100},
        {Category = "Eggs", Type = "SatisfyingVial", Amount = 100},
        {Category = "Eggs", Type = "LoadedDice", Amount = 100},
        {Category = "Eggs", Type = "NectarShowerVial", Amount = 50},
        {Category = "Eggs", Type = "NectarTester", Amount = 25},
        {Category = "Eggs", Type = "FestivePlanter", Amount = 50},
        {Category = "Eggs", Type = "TicketPlanter", Amount = 50},
        {Category = "Eggs", Type = "StickerPlanter", Amount = 25},
        {Category = "Eggs", Type = "MagicBean", Amount = 100},
    },
}
v1[28] = {
    HoneyRequirement = "375000000000000000000000000000",
    Buffs = {
        "x100,000,000,000 Pollen",
        "x200,000,000,000 Capacity",
        "x2,000,000,000,000 Convert Rate",
        "x8,000 Loot Multiplier",
        "-30% Monster Respawn Time",
    },
    Modifiers = {
        {Type = "PollenBonus", Op = "Mul", Value = 100000000000},
        {Type = "ContainerSpaceMultiplier", Op = "Mul", Value = 200000000000},
        {Type = "BaseProductionRate", Op = "Mul", Value = 2000000000000},
        {Type = "MobLootMultiplier", Op = "Mul", Value = 8000},
        {Type = "MonsterCooldownReduction", Op = "Add", Value = 0.3},
    },
    ItemRewards = {
        {Category = "Beequip", Type = "Horn Ornament", Amount = 1},
        {Category = "Beequip", Type = "Reindeer Antlers", Amount = 1},
        {Category = "Beequip", Type = "Festive Wreath", Amount = 1},
        {Category = "Beequip", Type = "Peppermint Antennas", Amount = 1},
        {Category = "Beequip", Type = "Snow Tiara", Amount = 1},
        {Category = "Beequip", Type = "Icicles", Amount = 1},
        {Category = "Beequip", Type = "Paper Angel", Amount = 1},
        {Category = "Beequip", Type = "Pinecone", Amount = 1},
        {Category = "Eggs", Type = "HardWax", Amount = 250},
        {Category = "Eggs", Type = "SwirledWax", Amount = 100},
        {Category = "Eggs", Type = "CausticWax", Amount = 50},
        {Category = "Eggs", Type = "Turpentine", Amount = 25},
        {Category = "Eggs", Type = "DebugWax", Amount = 50},
    },
}
v1[29] = {
    HoneyRequirement = "2000000000000000000000000000000",
    Buffs = {
        "x500,000,000,000 Pollen",
        "x1,000,000,000,000 Capacity",
        "x10,000,000,000,000 Convert Rate",
        "x15,000 Loot Multiplier",
        "-30% Monster Respawn Time",
    },
    Modifiers = {
        {Type = "PollenBonus", Op = "Mul", Value = 500000000000},
        {Type = "ContainerSpaceMultiplier", Op = "Mul", Value = 1000000000000},
        {Type = "BaseProductionRate", Op = "Mul", Value = 10000000000000},
        {Type = "MobLootMultiplier", Op = "Mul", Value = 15000},
        {Type = "MonsterCooldownReduction", Op = "Add", Value = 0.3},
    },
    ItemRewards = {
        {Category = "Eggs", Type = "DigitalBee", Amount = 25},
        {Category = "Eggs", Type = "BearBee", Amount = 25},
        {Category = "Eggs", Type = "WindyBee", Amount = 25},
        {Category = "Eggs", Type = "ViciousBee", Amount = 25},
        {Category = "Eggs", Type = "GiftedMythic", Amount = 100},
        {Category = "Eggs", Type = "Star", Amount = 100},
        {Category = "Eggs", Type = "StarTreat", Amount = 250},
        {Category = "Eggs", Type = "FestiveBean", Amount = 100},
        {Category = "Sticker", Type = "Wavy Yellow Hive Skin", Amount = 1},
        {Category = "Sticker", Type = "Wavy Cyan Hive Skin", Amount = 1},
        {Category = "Sticker", Type = "Wavy Purple Hive Skin", Amount = 1},
        {Category = "Sticker", Type = "Wavy Festive Hive Skin", Amount = 1},
        {Category = "Sticker", Type = "Wavy Doodle Hive Skin", Amount = 1},
    },
}
v1[30] = {
    HoneyRequirement = "10000000000000000000000000000000",
    Buffs = {
        "x2,500,000,000,000 Pollen",
        "x5,000,000,000,000 Capacity",
        "x50,000,000,000,000 Convert Rate",
        "x30,000 Loot Multiplier",
        "-30% Monster Respawn Time",
        "x2 Bee Attack",
        "x2 Bee Ability Pollen",
    },
    Modifiers = {
        {Type = "PollenBonus", Op = "Mul", Value = 2500000000000},
        {Type = "ContainerSpaceMultiplier", Op = "Mul", Value = 5000000000000},
        {Type = "BaseProductionRate", Op = "Mul", Value = 50000000000000},
        {Type = "MobLootMultiplier", Op = "Mul", Value = 30000},
        {Type = "MonsterCooldownReduction", Op = "Add", Value = 0.3},
        {Type = "BeeAttackMultiplier", Op = "Mul", Value = 2},
        {Type = "PollenBonus", Op = "Mul", Value = 2, Params = {Tag = "Bee Ability"}},
    },
    ItemRewards = {
        {Category = "Eggs", Type = "GatherAtomicTreat", Amount = 100},
        {Category = "Eggs", Type = "EnergyAtomicTreat", Amount = 100},
        {Category = "Eggs", Type = "CritChanceAtomicTreat", Amount = 100},
        {Category = "Eggs", Type = "ConversionAtomicTreat", Amount = 100},
        {Category = "Eggs", Type = "BeeMovespeedAtomicTreat", Amount = 100},
        {Category = "Eggs", Type = "AttackAtomicTreat", Amount = 100},
        {Category = "Eggs", Type = "AbilityRateAtomicTreat", Amount = 100},
        {Category = "Eggs", Type = "InstantConvAtomicTreat", Amount = 100},
        {Category = "Eggs", Type = "Turpentine", Amount = 250},
        {Category = "Eggs", Type = "DebugWax", Amount = 100},
        {Category = "Eggs", Type = "NectarTester", Amount = 100},
        {Category = "Sticker", Type = "Black Cub Skin", Amount = 1},
        {Category = "Sticker", Type = "Brown Cub Skin", Amount = 1},
        {Category = "Sticker", Type = "Robo Cub Skin", Amount = 1},
        {Category = "Sticker", Type = "Stick Cub Skin", Amount = 1},
        {Category = "Sticker", Type = "Star Cub Skin", Amount = 1},
        {Category = "Sticker", Type = "Noob Cub Skin", Amount = 1},
        {Category = "Sticker", Type = "Bee Cub Skin", Amount = 1},
        {Category = "Sticker", Type = "Gingerbread Cub Skin", Amount = 1},
        {Category = "Sticker", Type = "Snow Cub Skin", Amount = 1},
        {Category = "Sticker", Type = "Peppermint Robo Cub Skin", Amount = 1},
        {Category = "Sticker", Type = "Doodle Cub Skin", Amount = 1},
        {Category = "Sticker", Type = "Gloomy Cub Skin", Amount = 1},
        {Category = "Eggs", Type = "Ticket", Amount = 10000},
    },
    Quest = {
        Enabled = true,
        NPC = "Bubble Bee Man",
        NPCInit = "BubbleBeeMan4Init",
        Name = "Rebirth 30: Bubbling Beyond",
        DisplayName = "Bubbling Beyond",
        Tasks = buildFinalRebirthTasks(),
        Rewards = {},
        StartDialogue = {
            "Bub.",
            "Twenty-nine rebirths. You kept coming back every time.",
            "But the thirtieth rebirth doesn't happen just because you can afford it.",
            "It happens when every field knows your name, every monster fears your bees, and every bubble has been popped.",
            "This is the final test. Honey, goo, monsters, combos, waxes, petals, tokens... all of it.",
            "The mountain will ask for more than it has ever asked from you before.",
            "Finish this, and Bubble Bee Man will allow you to go beyond.",
            "Bub bub.",
        },
        OngoingDialogue = {
            "The mountain is still counting.",
            "Every field. Every bubble. Every impossible little number.",
            "Bub.",
        },
        FinishDialogue = {"Bub...", "You actually did all of it.", "The final rebirth is yours. Go beyond."},
    },
}
v1[31] = {
    HoneyRequirement = "1" .. string.rep("0", 35),
    Buffs = {
        "x12,500,000,000,000 Pollen",
        "x25,000,000,000,000 Capacity",
        "x250,000,000,000,000 Convert Rate",
        "x45,000 Loot Multiplier",
        "-30% Monster Respawn Time",
        "x2.5 Bee Attack",
        "x2.5 Bee Ability Pollen",
    },
    Modifiers = {
        {Type = "PollenBonus", Op = "Mul", Value = 12500000000000},
        {Type = "ContainerSpaceMultiplier", Op = "Mul", Value = 25000000000000},
        {Type = "BaseProductionRate", Op = "Mul", Value = 250000000000000},
        {Type = "MobLootMultiplier", Op = "Mul", Value = 45000},
        {Type = "MonsterCooldownReduction", Op = "Add", Value = 0.3},
        {Type = "BeeAttackMultiplier", Op = "Mul", Value = 2.5},
        {Type = "PollenBonus", Op = "Mul", Value = 2.5, Params = {Tag = "Bee Ability"}},
    },
    ItemRewards = {
        {Category = "Eggs", Type = "AtomicTreat", Amount = 150},
        {Category = "Eggs", Type = "Turpentine", Amount = 350},
        {Category = "Eggs", Type = "DebugWax", Amount = 150},
        {Category = "Eggs", Type = "NectarTester", Amount = 150},
        {Category = "Eggs", Type = "StarTreat", Amount = 250},
        {Category = "Eggs", Type = "GiftedMythic", Amount = 25},
        {Category = "Eggs", Type = "FestiveBean", Amount = 100},
        {Category = "Eggs", Type = "BloomShaker", Amount = 25},
        {Category = "Eggs", Type = "Box-O-Frogs", Amount = 10},
    },
}
v1[32] = {
    HoneyRequirement = "5" .. string.rep("0", 38),
    Buffs = {
        "x62,500,000,000,000 Pollen",
        "x125,000,000,000,000 Capacity",
        "x1,250,000,000,000,000 Convert Rate",
        "x50,000 Loot Multiplier",
        "-30% Monster Respawn Time",
        "x3 Bee Attack",
        "x3 Bee Ability Pollen",
    },
    Modifiers = {
        {Type = "PollenBonus", Op = "Mul", Value = 62500000000000},
        {Type = "ContainerSpaceMultiplier", Op = "Mul", Value = 125000000000000},
        {Type = "BaseProductionRate", Op = "Mul", Value = 1.25e+15},
        {Type = "MobLootMultiplier", Op = "Mul", Value = 50000},
        {Type = "MonsterCooldownReduction", Op = "Add", Value = 0.3},
        {Type = "BeeAttackMultiplier", Op = "Mul", Value = 3},
        {Type = "PollenBonus", Op = "Mul", Value = 3, Params = {Tag = "Bee Ability"}},
    },
    ItemRewards = {
        {Category = "Eggs", Type = "EnergyAtomicTreat", Amount = 250},
        {Category = "Eggs", Type = "GatherAtomicTreat", Amount = 250},
        {Category = "Eggs", Type = "Turpentine", Amount = 500},
        {Category = "Eggs", Type = "DebugWax", Amount = 250},
        {Category = "Eggs", Type = "StarTreat", Amount = 500},
        {Category = "Eggs", Type = "GiftedMythic", Amount = 50},
        {Category = "Eggs", Type = "Star", Amount = 50},
        {Category = "Eggs", Type = "FestiveBean", Amount = 150},
        {Category = "Eggs", Type = "BloomShaker", Amount = 40},
        {Category = "Eggs", Type = "Box-O-Frogs", Amount = 15},
    },
}
v1[33] = {
    HoneyRequirement = "1" .. string.rep("0", 43),
    Buffs = {
        "x312,500,000,000,000 Pollen",
        "x625,000,000,000,000 Capacity",
        "x6,250,000,000,000,000 Convert Rate",
        "x50,000 Loot Multiplier",
        "-30% Monster Respawn Time",
        "x4 Bee Attack",
        "x4 Bee Ability Pollen",
    },
    Modifiers = {
        {Type = "PollenBonus", Op = "Mul", Value = 312500000000000},
        {Type = "ContainerSpaceMultiplier", Op = "Mul", Value = 625000000000000},
        {Type = "BaseProductionRate", Op = "Mul", Value = 6.25e+15},
        {Type = "MobLootMultiplier", Op = "Mul", Value = 50000},
        {Type = "MonsterCooldownReduction", Op = "Add", Value = 0.3},
        {Type = "BeeAttackMultiplier", Op = "Mul", Value = 4},
        {Type = "PollenBonus", Op = "Mul", Value = 4, Params = {Tag = "Bee Ability"}},
    },
    ItemRewards = {
        {Category = "Eggs", Type = "AttackAtomicTreat", Amount = 400},
        {Category = "Eggs", Type = "AbilityRateAtomicTreat", Amount = 400},
        {Category = "Eggs", Type = "Turpentine", Amount = 750},
        {Category = "Eggs", Type = "DebugWax", Amount = 400},
        {Category = "Eggs", Type = "StarTreat", Amount = 750},
        {Category = "Eggs", Type = "GiftedMythic", Amount = 100},
        {Category = "Eggs", Type = "Star", Amount = 100},
        {Category = "Eggs", Type = "FestiveBean", Amount = 250},
        {Category = "Eggs", Type = "BloomShaker", Amount = 60},
        {Category = "Eggs", Type = "Box-O-Frogs", Amount = 20},
    },
}
v1[34] = {
    HoneyRequirement = "5" .. string.rep("0", 46),
    Buffs = {
        "x1,562,500,000,000,000 Pollen",
        "x3,125,000,000,000,000 Capacity",
        "x31,250,000,000,000,000 Convert Rate",
        "x50,000 Loot Multiplier",
        "-30% Monster Respawn Time",
        "x5 Bee Attack",
        "x5 Bee Ability Pollen",
    },
    Modifiers = {
        {Type = "PollenBonus", Op = "Mul", Value = 1.5625e+15},
        {Type = "ContainerSpaceMultiplier", Op = "Mul", Value = 3.125e+15},
        {Type = "BaseProductionRate", Op = "Mul", Value = 3.125e+16},
        {Type = "MobLootMultiplier", Op = "Mul", Value = 50000},
        {Type = "MonsterCooldownReduction", Op = "Add", Value = 0.3},
        {Type = "BeeAttackMultiplier", Op = "Mul", Value = 5},
        {Type = "PollenBonus", Op = "Mul", Value = 5, Params = {Tag = "Bee Ability"}},
    },
    ItemRewards = {
        {Category = "Eggs", Type = "CrimboltBee", Amount = 1, IgnoreCap = true},
        {Category = "Eggs", Type = "CritChanceAtomicTreat", Amount = 750},
        {Category = "Eggs", Type = "ConversionAtomicTreat", Amount = 750},
        {Category = "Eggs", Type = "Turpentine", Amount = 1000},
        {Category = "Eggs", Type = "DebugWax", Amount = 750},
        {Category = "Eggs", Type = "StarTreat", Amount = 1000},
        {Category = "Eggs", Type = "GiftedMythic", Amount = 250},
        {Category = "Eggs", Type = "Star", Amount = 250},
        {Category = "Eggs", Type = "FestiveBean", Amount = 500},
        {Category = "Eggs", Type = "BloomShaker", Amount = 100},
        {Category = "Eggs", Type = "Box-O-Frogs", Amount = 25},
    },
}
u0.Levels = v1

local function normalizeCount(a1) -- Line: 1194; upvalues: u0 (val)
    return (math.clamp(math.floor((tonumber(a1)) or 0), 0, u0.MaxRebirths))
end

function clone(a1) -- Line: 1198; upvalues: clone (val)
    local v1

    if type(a1) ~= "table" then
        return a1
    end

    local v2 = {}

    for k, v in pairs(a1) do
        v1 = clone(k)
        v2[v1] = (clone(v))
    end

    return v2
end

function u0.GetCount(a1) -- Line: 1209; upvalues: u0 (val)
    if type(a1) ~= "table" then
        return 0
    end

    return (math.clamp(math.floor((tonumber(a1.Rebirths)) or 0), 0, u0.MaxRebirths))
end

function u0.GetDefinition(a1) -- Line: 1216; upvalues: u0 (val)
    return u0.Levels[math.clamp(math.floor((tonumber(a1)) or 0), 0, u0.MaxRebirths)]
end

function u0.GetDisplayName(a1) -- Line: 1220; upvalues: u0 (val)
    return "Rebirth "
        .. tostring((math.clamp(math.floor((tonumber(a1)) or 0), 0, u0.MaxRebirths)))
end

function u0.GetHoneyRequirement(a1) -- Line: 1224; upvalues: u0 (val)
    local v1 = u0.GetDefinition(a1)
    return v1 and v1.HoneyRequirement or nil
end

function u0.GetBuffs(a1) -- Line: 1229; upvalues: u0 (val)
    local v1 = u0.GetDefinition(a1)
    return v1 and v1.Buffs or {}
end

function u0.GetModifiers(a1) -- Line: 1234; upvalues: u0 (val), clone (val)
    local v1 = u0.GetDefinition(a1)
    return (clone(
        v1 and v1.Modifiers or {}
    ))
end

function u0.GetItemRewards(a1) -- Line: 1239; upvalues: u0 (val), clone (val)
    local v1 = u0.GetDefinition(a1)
    return (clone(
        v1 and v1.ItemRewards or {}
    ))
end

function u0.GetQuest(a1) -- Line: 1244; upvalues: u0 (val)
    local v1 = u0.GetDefinition(a1)
    return v1 and v1.Quest or nil
end

function u0.IsQuestComplete(a1, a2) -- Line: 1249; upvalues: u0 (val)
    local v1 = u0.GetQuest(a2)

    if not v1 then
        return true
    end

    if v1.Enabled
        and type(v1.Name) == "string"
        and v1.Name ~= ""
        and #v1.Tasks ~= 0 then
        local Quests = a1 and a1.Quests and a1.Quests.Completed

        if type(Quests) ~= "table" then
            return false
        end

        if Quests[v1.Name] == true then
            return true
        end

        for i, v in ipairs(Quests) do
            if v == v1.Name then
                return true
            end
        end

        return false
    end

    return false
end

function u0.GetDescription(a1) -- Line: 1273; upvalues: u0 (val)
    local v1 = math.clamp(math.floor((tonumber(a1)) or 0), 0, u0.MaxRebirths)
    local v2 = u0.GetBuffs(v1)
    local v3 = {"Rebirth bonuses:"}

    if #v2 ~= 0 then
        for i, v in ipairs(v2) do
            table.insert(v3, (tostring(v)))
        end
    elseif v1 ~= 0 then
        table.insert(v3, "Bonuses for this rebirth have not been configured yet.")
    else
        table.insert(v3, "No rebirth bonuses unlocked yet.")
    end

    return table.concat(v3, "\n")
end

return u0