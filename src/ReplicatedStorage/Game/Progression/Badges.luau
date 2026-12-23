--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Game.Progression.Badges
-- Decompile time: 7.29 ms

local Quests = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Progression")):WaitForChild("Quests"))
require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Progression")):WaitForChild("StatModifiers"))

local TaskTypes = Quests:GetTaskTypes()
local u60 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("NumberCommas"))
local EconomyNumber = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Utils")):WaitForChild("Utils").EconomyNumber)
local u81 = {NumTiers = 4, MaxNumTiers = 5}
local u84 = {"Junior", "Cadet", "Hotshot", "Ace", "Master", "Grandmaster"}
u81.TierTickets = {5, 10, 15, 25, 40}
local u97 = {1, 10, 100, 1000, 20000}
local u103 = {}
local u104 = {}
local v1 = {
    Count = 5,
    Task = {Type = "Make Honey", Amount = 1000000},
    Bonus = {Type = "BaseProductionRate", Value = {1.3, 1.6, 1.9, 2.2, 2.5}, Op = "Mul"},
    BonusName = "Convert Rate",
    BonusLabels = {"x1.3", "x1.6", "x1.9", "x2.2", "x2.5"},
    BadgeIDs = {1749468648, 1749519033, 1749523673, 1749534539, 2124426329},
    Name = "Honey",
}
u103.Honey = v1

if not v1.Count then
    v1.Count = 4
end

table.insert(u104, v1)

v1 = {
    Count = 5,
    Task = {Type = "Complete Quests", Amounts = {10, 50, 250, 1000, 5000}},
    Bonus = {Type = "ContainerSpaceMultiplier", Value = {1.25, 1.5, 1.75, 2, 2.25}, Op = "Mul"},
    BonusName = "Capacity",
    BonusLabels = {"x1.25", "x1.5", "x1.75", "x2.0", "x2.25"},
    BadgeIDs = {1873772794, 1873774367, 1873775257, 1873779975, 2124464509},
    Name = "Quest",
}
u103.Quest = v1

if not v1.Count then
    v1.Count = 4
end

table.insert(u104, v1)

v1 = {
    Count = 5,
    Task = {Type = "Earn Battle Points", Amount = 100, Amounts = {100, 1000, 10000, 50000, 500000}},
    Bonus = {Type = "CriticalPower", Value = {0.1, 0.2, 0.4, 0.7, 1}, Op = "Add"},
    BonusName = "Critical Power",
    BonusLabels = {"+10%", "+20%", "+40%", "+70%", "+100%"},
    BadgeIDs = {1749564142, 1749566481, 1749568562, 1749570424, 2124426330},
    Name = "Battle",
}
u103.Battle = v1

if not v1.Count then
    v1.Count = 4
end

table.insert(u104, v1)

v1 = {
    Count = 5,
    Task = {Type = "Collect Tokens", Tag = "Ability", Amounts = {2500, 25000, 100000, 1000000, 5000000}},
    Bonus = {Type = "ContainerSpace", Value = {25000, 50000, 100000, 150000, 250000}, Op = "Add"},
    BonusName = "Capacity",
    BonusLabels = {"+25k", "+50k", "+100k", "+150k", "+250k"},
    BadgeIDs = {1874442964, 1874445609, 1874446720, 1874447816, 2124426331},
    Name = "Ability",
}
u103.Ability = v1

if not v1.Count then
    v1.Count = 4
end

table.insert(u104, v1)

v1 = {
    Count = 5,
    Task = {Type = "Collect Goo", Amount = 500000},
    Bonus = {Type = "PollenValue", Value = {0.02, 0.04, 0.06, 0.08, 0.1}, Op = "Add"},
    BonusName = "Honey Per Pollen",
    BonusLabels = {"+2%", "+4%", "+6%", "+8%", "+10%"},
    BadgeIDs = {1874484250, 1874485358, 1874486035, 1874487127, 2124426332},
    Name = "Goo",
}
u103.Goo = v1

if not v1.Count then
    v1.Count = 4
end

table.insert(u104, v1)

v1 = {
    Count = 5,
    Task = {Type = "Playtime", Amounts = {28800, 86400, 604800, 2592000, 8640000}},
    Bonus = {Type = "BeeMovespeedMultiplier", Value = {0.01, 0.02, 0.03, 0.04, 0.05}, Op = "Add"},
    ValueString = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("MinuteString")),
    BonusName = "Bee Movespeed",
    BonusLabels = {"+1%", "+2%", "+3%", "+4%", "+5%"},
    BadgeIDs = {2124443228, 2124443229, 2124443230, 2124443231, 2124443232},
    Name = "Playtime",
}
u103.Playtime = v1

if not v1.Count then
    v1.Count = 4
end

table.insert(u104, v1)

v1 = {
    Count = 5,
    Task = {Type = "Sticker Stack Height", Amounts = {25, 50, 100, 250, 500}},
    Bonus = {
        Type = "PollenBonus",
        Value = {0.05, 0.1, 0.15, 0.2, 0.25},
        Op = "Add",
        Params = {Tag = "Bee Gather"},
    },
    BonusName = "Pollen from Bee Gathering",
    BonusLabels = {"+5%", "+10%", "+15%", "+20%", "+25%"},
    BadgeIDs = {1816438215050824, 3832080365950522, 1043631905764417, 2330873832463422, 4168771208353755},
    Name = "Sticker Stack",
}
u103["Sticker Stack"] = v1

if not v1.Count then
    v1.Count = 4
end

table.insert(u104, v1)

local v2 = {
    Count = 5,
    Task = {Type = "Collect Pollen", Zone = "Sunflower Field", Amount = 250000},
    Bonus = {Type = "ContainerSpaceMultiplier", Value = {0.1, 0.2, 0.3, 0.4, 0.5}, Op = "Add"},
    BonusName = "Capacity",
    BonusLabels = {"+10%", "+20%", "+30%", "+40%", "+50%"},
    BadgeIDs = {1749604083, 1749606287, 1749608577, 1749610498, 2124426333},
    Name = "Sunflower",
}
u103.Sunflower = v2

if not v2.Count then
    v2.Count = 4
end

table.insert(u104, v2)

v2 = {
    Count = 5,
    Task = {Type = "Collect Pollen", Zone = "Dandelion Field", Amount = 250000},
    Bonus = {Type = "HoneyAtHive", Value = {0.03, 0.06, 0.09, 0.12, 0.15}, Op = "Add"},
    BonusName = "Honey At Hive",
    BonusLabels = {"+3%", "+6%", "+9%", "+12%", "+15%"},
    BadgeIDs = {1749628495, 1749630489, 1749631489, 1749632737, 2124426334},
    Name = "Dandelion",
}
u103.Dandelion = v2

if not v2.Count then
    v2.Count = 4
end

table.insert(u104, v2)

v2 = {
    Count = 5,
    Task = {Type = "Collect Pollen", Zone = "Mushroom Field", Amount = 250000},
    Bonus = {
        Type = "PollenConversion",
        Value = {0.03, 0.06, 0.09, 0.12, 0.15},
        Op = "Add",
        Params = {Color = "Red"},
    },
    BonusName = "Instant Red Conversion",
    BonusLabels = {"+3%", "+6%", "+9%", "+12%", "+15%"},
    BadgeIDs = {1749673718, 1749675237, 1749676247, 1749677419, 2124426335},
    Name = "Mushroom",
}
u103.Mushroom = v2

if not v2.Count then
    v2.Count = 4
end

table.insert(u104, v2)

v2 = {
    Count = 5,
    Task = {Type = "Collect Pollen", Zone = "Blue Flower Field", Amount = 250000},
    Bonus = {
        Type = "PollenConversion",
        Value = {0.03, 0.06, 0.09, 0.12, 0.15},
        Op = "Add",
        Params = {Color = "Blue"},
    },
    BonusName = "Instant Blue Conversion",
    BonusLabels = {"+3%", "+6%", "+9%", "+12%", "+15%"},
    BadgeIDs = {1749679114, 1749680097, 1749680902, 1749681692, 2124426336},
    Name = "Blue Flower",
}
u103["Blue Flower"] = v2

if not v2.Count then
    v2.Count = 4
end

table.insert(u104, v2)

v2 = {
    Count = 5,
    Task = {Type = "Collect Pollen", Zone = "Clover Field", Amount = 250000},
    Bonus = {Type = "Luck", Value = {0.1, 0.2, 0.3, 0.4, 0.5}, Op = "Add"},
    BonusName = "Loot Luck",
    BonusLabels = {"+10%", "+20%", "+30%", "+40%", "+50%"},
    BadgeIDs = {1749684261, 1749685928, 1749686750, 1749688211, 2124426337},
    Name = "Clover",
}
u103.Clover = v2

if not v2.Count then
    v2.Count = 4
end

table.insert(u104, v2)

v2 = {
    Count = 5,
    Task = {Type = "Collect Pollen", Zone = "Spider Field", Amount = 250000},
    Bonus = {Type = "PollenBonus", Value = {0.1, 0.15, 0.2, 0.25, 0.3}, Op = "Add", Params = {Color = "White"}},
    BonusName = "White Pollen",
    BonusLabels = {"+10%", "+15%", "+20%", "+25%", "+30%"},
    BadgeIDs = {1749770193, 1749771674, 1749772538, 1749773617, 2124426338},
    Name = "Spider",
}
u103.Spider = v2

if not v2.Count then
    v2.Count = 4
end

table.insert(u104, v2)

v2 = {
    Count = 5,
    Task = {Type = "Collect Pollen", Zone = "Strawberry Field", Amount = 250000},
    Bonus = {Type = "PollenBonus", Value = {0.05, 0.1, 0.15, 0.2, 0.25}, Op = "Add", Params = {Color = "Red"}},
    BonusName = "Red Pollen",
    BonusLabels = {"+5%", "+10%", "+15%", "+20%", "+25%"},
    BadgeIDs = {1749775523, 1749776451, 1749777194, 1749779193, 2124426339},
    Name = "Strawberry",
}
u103.Strawberry = v2

if not v2.Count then
    v2.Count = 4
end

table.insert(u104, v2)

v2 = {
    Count = 5,
    Task = {Type = "Collect Pollen", Zone = "Bamboo Field", Amount = 250000},
    Bonus = {Type = "PollenBonus", Value = {0.05, 0.1, 0.15, 0.2, 0.25}, Op = "Add", Params = {Color = "Blue"}},
    BonusName = "Blue Pollen",
    BonusLabels = {"+5%", "+10%", "+15%", "+20%", "+25%"},
    BadgeIDs = {1749780645, 1749781861, 1749782542, 1749783500, 2124426340},
    Name = "Bamboo",
}
u103.Bamboo = v2

if not v2.Count then
    v2.Count = 4
end

table.insert(u104, v2)

v2 = {
    Count = 5,
    Task = {Type = "Collect Pollen", Zone = "Pineapple Patch", Amount = 250000},
    Bonus = {
        Type = "PollenConversion",
        Value = {0.03, 0.06, 0.09, 0.12, 0.15},
        Op = "Add",
        Params = {Color = "White"},
    },
    BonusName = "Instant White Conversion",
    BonusLabels = {"+3%", "+6%", "+9%", "+12%", "+15%"},
    BadgeIDs = {1749784769, 1749786138, 1749787209, 1749788323, 2124426341},
    Name = "Pineapple",
}
u103.Pineapple = v2

if not v2.Count then
    v2.Count = 4
end

table.insert(u104, v2)

v2 = {
    Count = 5,
    Task = {Type = "Collect Pollen", Zone = "Pumpkin Patch", Amount = 250000},
    Bonus = {Type = "ConversionAtHive", Value = {1.2, 1.4, 1.6, 1.8, 2}, Op = "Mul"},
    BonusName = "Convert Rate at Hive",
    BonusLabels = {"x1.2", "x1.4", "x1.6", "x1.8", "x2.0"},
    BadgeIDs = {1749833884, 1749835166, 1749835972, 1749836699, 2124426342},
    Name = "Pumpkin",
}
u103.Pumpkin = v2

if not v2.Count then
    v2.Count = 4
end

table.insert(u104, v2)

v2 = {
    Count = 5,
    Task = {Type = "Collect Pollen", Zone = "Cactus Field", Amount = 250000},
    Bonus = {Type = "PollenConversion", Value = {0.01, 0.02, 0.03, 0.04, 0.05}, Op = "Add"},
    BonusName = "Instant Conversion",
    BonusLabels = {"+1%", "+2%", "+3%", "+4%", "+5%"},
    BadgeIDs = {1749838495, 1749839078, 1749840246, 1749841052, 2124426343},
    Name = "Cactus",
}
u103.Cactus = v2

if not v2.Count then
    v2.Count = 4
end

table.insert(u104, v2)

v2 = {
    Count = 5,
    Task = {Type = "Collect Pollen", Zone = "Rose Field", Amount = 250000},
    Bonus = {
        Type = "ContainerSpaceMultiplier",
        Value = {0.05, 0.1, 0.15, 0.2, 0.25},
        Params = {Color = "Red"},
        Op = "Add",
    },
    BonusName = "Red Field Capacity",
    BonusLabels = {"+5%", "+10%", "+15%", "+20%", "+25%"},
    BadgeIDs = {1749842402, 1749843985, 1749844635, 1749845555, 2124426344},
    Name = "Rose",
}
u103.Rose = v2

if not v2.Count then
    v2.Count = 4
end

table.insert(u104, v2)

v2 = {
    Count = 5,
    Task = {Type = "Collect Pollen", Zone = "Pine Tree Forest", Amount = 250000},
    Bonus = {
        Type = "ContainerSpaceMultiplier",
        Value = {0.05, 0.1, 0.15, 0.2, 0.25},
        Params = {Color = "Blue"},
        Op = "Add",
    },
    BonusName = "Blue Field Capacity",
    BonusLabels = {"+5%", "+10%", "+15%", "+20%", "+25%"},
    BadgeIDs = {1749846876, 1749847825, 1749848603, 1749849756, 2124426345},
    Name = "Pine Tree",
}
u103["Pine Tree"] = v2

if not v2.Count then
    v2.Count = 4
end

table.insert(u104, v2)

v2 = {
    Count = 5,
    Task = {Type = "Collect Pollen", Zone = "Stump Field", Amount = 250000},
    Bonus = {Type = "PollenBonus", Value = {0.05, 0.1, 0.15, 0.2, 0.25}, Params = {Tag = "Tool"}, Op = "Add"},
    BonusName = "Tool Pollen",
    BonusLabels = {"+5%", "+10%", "+15%", "+20%", "+25%"},
    BadgeIDs = {2124442929, 2124442930, 2124442931, 2124442932, 2124442933},
    Name = "Stump",
}
u103.Stump = v2

if not v2.Count then
    v2.Count = 4
end

table.insert(u104, v2)

v2 = {
    Count = 5,
    Task = {
        Type = "Collect Pollen",
        Zone = "Coconut Field",
        Amounts = {50000000, 500000000, 5000000000, 50000000000, 1000000000000},
    },
    Bonus = {
        Type = "PollenBonus",
        Value = {1.04, 1.08, 1.12, 1.16, 1.2},
        Op = "Mul",
        Params = {Color = "White"},
    },
    BonusName = "White Pollen",
    BonusLabels = {"x1.04", "x1.08", "x1.12", "x1.16", "x1.20"},
    BadgeIDs = {2124483313, 2124483314, 2124483315, 2124483316, 2124483317},
    Name = "Coconut",
}
u103.Coconut = v2

if not v2.Count then
    v2.Count = 4
end

table.insert(u104, v2)

v2 = {
    Count = 5,
    Task = {
        Type = "Collect Pollen",
        Zone = "Pepper Patch",
        Amounts = {50000000, 500000000, 5000000000, 50000000000, 1000000000000},
    },
    Bonus = {Type = "PollenBonus", Value = {0.05, 0.1, 0.15, 0.2, 0.25}, Params = {Tag = "Flame"}, Op = "Add"},
    BonusName = "Flame Pollen",
    BonusLabels = {"+5%", "+10%", "+15%", "+20%", "+25%"},
    BadgeIDs = {2124483366, 2124483367, 2124483368, 2124483369, 2124483370},
    Name = "Pepper",
}
u103.Pepper = v2

if not v2.Count then
    v2.Count = 4
end

table.insert(u104, v2)

v2 = {
    Count = 5,
    Task = {
        Type = "Collect Pollen",
        Zone = "Hub Field",
        Amounts = {10000000, 100000000, 1000000000, 10000000000, 100000000000},
    },
    Bonus = {
        Type = "PollenConversion",
        Value = {0.02, 0.04, 0.06, 0.08, 0.1},
        Params = {Tag = "Gifted Bee"},
        Op = "Add",
    },
    BonusName = "Instant Gifted Bee Conversion",
    BonusLabels = {"+2%", "+4%", "+6%", "+8%", "+10%"},
    BadgeIDs = {2277766631578968, 1004859870887507, 1798036582894903, 4306688279772165, 272412157510801},
    Name = "Hive Hub",
}
u103["Hive Hub"] = v2

if not v2.Count then
    v2.Count = 4
end

table.insert(u104, v2)

v2 = {
    Count = 5,
    Task = {
        Type = "Collect Pollen",
        Zone = "Mountain Top Field",
        Amounts = {100000000, 10000000000, 1000000000000, 100000000000000, 1e+15},
    },
    Bonus = {
        Type = "PollenBonus",
        Value = {0.01, 0.02, 0.03, 0.04, 0.05},
        Params = {Tag = "Gifted Bee"},
        Op = "Add",
    },
    BonusName = "Gifted Bee Pollen",
    BonusLabels = {"+1%", "+2%", "+3%", "+4%", "+5%"},
    BadgeIDs = {3881408927508189, 2.34450426975107e+15, 4337039513419056, 740312413856621, 2455366474634025},
    Name = "Mountain Top",
}
u103["Mountain Top"] = v2

if not v2.Count then
    v2.Count = 4
end

table.insert(u104, v2)

local function badgesModule5(a1, a2) -- Line: 1140; upvalues: u103 (val), u97 (val)
    local v1 = u103[a1]

    if not v1 or v1.Count < a2 then
        return nil
    end

    local Task = v1.Task
    v1 = {}

    for k, v in pairs(Task) do
        v1[k] = v
    end

    local v2 = u103[a1]
    v1.Amount = if not v2 then
        nil
    else
        if not v2.Task.Amounts then
            v2.Task.Amount * u97[a2]
        else
            v2.Task.Amounts[a2]

    return v1
end

function u81.GetTask(a1, a2) -- Line: 1168; upvalues: badgesModule5 (val)
    return (badgesModule5(a1, a2))
end

local function badgeData2(a1, a2) -- Line: 1172; upvalues: u103 (val)
    local v1 = u103[a1]

    if not v1 then
        return nil
    end

    local Bonus = v1.Bonus
    v1 = {}

    for k, v in pairs(Bonus) do
        v1[k] = v
    end

    v1.Value = v1.Value[a2]

    return v1
end

function u81.GetTierNames() -- Line: 1186; upvalues: u84 (val)
    return u84
end

function u81.GetName(a1, a2, a3) -- Line: 1190; upvalues: u84 (val)
    local v1 = a1 .. " Badge - " .. u84[a2]

    if a3 then
        return v1
    end

    return v1
end

function u81.CheckIfSetIsReadyToCollect(a1, a2)
    -- Line: 1199
    -- upvalues: u103 (val), badgesModule5 (val), TaskTypes (val), EconomyNumber (val)
    local v1
    local v2 = u103[a1]
    local Badges = a2.Badges

    if not Badges then
        return false
    end

    local v3 = (Badges[a1] or 0) + 1

    if v2.Count < v3 then
        return false
    end

    local Amount = badgesModule5(a1, v3).Amount
    v3 = u103[a1]

    if not v3 then
        v1 = nil
    else
        v2 = TaskTypes[v3.Task.Type]

        if not v2 then
            error("no task named " .. v3.Task.Type)
        end

        v1 = v2.GetStat(v3.Task, a2)
    end

    return 0 <= (EconomyNumber.Compare(v1 or 0, Amount or 0))
end

local function badgesModule9(a1, a2)
    -- Line: 1224
    -- upvalues: u103 (val), badgeData2 (val), TaskTypes (val), u84 (val), u60 (val), badgesModule5 (val)
    -- upvalues: EconomyNumber (val)
    local v1, v2, v3, v4

    if not a2 then
        return nil
    end

    local v5 = u103[a1]
    local v6 = {Set = v5, PercentProgress = 0}
    local Badges = a2.Badges

    if not Badges then
        a2.Badges = {}
    end

    local v7 = Badges[a1] or 0

    if not (v7 > 0) then
        v2 = nil
    else
        v6.LastTier = v7
        v2 = badgeData2(a1, v7)
    end

    v6.BonusLast = v2
    v2 = v7 + 1

    if v5.Count < v2 then
        v7 = u103[a1]

        if not v7 then
            v3 = nil
        else
            local v8 = TaskTypes[v7.Task.Type]

            if not v8 then
                error("no task named " .. v7.Task.Type)
            end

            v3 = v8.GetStat(v7.Task, a2)
        end

        v6.CurrentAmount = v3
        v6.TierName = a1 .. " Badge - " .. u84[v2]
        v6.TierDesc = "Complete! (Total: "
            .. (if not v5.ValueString then u60(v3) else v5.ValueString(v3)) .. ")"
        v6.PercentProgress = 1

        return v6
    end

    v6.NextTier = v2
    v6.BonusNext = badgeData2(a1, v2)
    v6.TierName = a1 .. " Badge - " .. u84[v2]
    v3 = badgesModule5(a1, v2)
    local Amount = v3.Amount
    local v9 = u103[a1]

    if not v9 then
        v4 = nil
    else
        v1 = TaskTypes[v9.Task.Type]

        if not v1 then
            error("no task named " .. v9.Task.Type)
        end

        v4 = v1.GetStat(v9.Task, a2)
    end

    v6.Task = v3

    if 0 < (EconomyNumber.Compare(v4 or 0, Amount or 0)) then
        v4 = Amount
    end

    v6.PercentProgress = math.clamp((EconomyNumber.ToNumber(v4 or 0)) / (math.max(1, (EconomyNumber.ToNumber(Amount or 0)))), 0, 1)
    v6.CurrentAmount = v4
    v6.GoalAmount = Amount
    v6.Collectible = EconomyNumber.Compare(v4 or 0, Amount or 0) == 0
    v1 = TaskTypes[v3.Type]
    local v10 = if not v5.ValueString then
        (u60(v4)) .. " / " .. u60(Amount)
    else
        (v5.ValueString(v4)) .. " / " .. v5.ValueString(Amount)
    local v11 = if not v6.Collectible then
        v10 .. " " .. v1.UnitName(v3)
    else
        v10 .. "\nComplete! Press To Collect."
    v6.TierDesc = v11

    return v6
end

function u81.GetSets() -- Line: 1315; upvalues: u103 (val)
    return u103
end

function u81.GetOrderedSets() -- Line: 1319; upvalues: u104 (val)
    return u104
end

function u81.GetSet(a1) -- Line: 1323; upvalues: u103 (val)
    return u103[a1]
end

function u81.GetSetData(a1, a2) -- Line: 1327; upvalues: badgesModule9 (val)
    return (badgesModule9(a1, a2))
end

function u81.Test(a1) -- Line: 1331; upvalues: u103 (val), badgesModule9 (val)
    local v1, v2

    for k, v in pairs(u103) do
        v1 = badgesModule9(k, a1)
        v2 = k .. ": "

        if v1.LastTier then
            v2 = v2 .. " Last Tier: " .. v1.TierName
        end

        if v1.NextTier then
            v2 = v2 .. " Progress: " .. v1.TierDesc
        end

        print(v2)
    end
end

function u81.GetModifiers(a1, a2) -- Line: 1345; upvalues: u103 (val)
    local v1, v2

    if not a1 then
        return
    end

    local Badges = a1.Badges

    if not Badges then
        return {}
    end

    local v3 = {}
    local v4 = a2

    for k, v in pairs(Badges) do
        if not v4 then
            if v > 0 then
                v2 = u103[k]

                if v2 then
                    v1 = {}

                    for k2, i in pairs(v2.Bonus) do
                        v1[k2] = i
                    end

                    v1.Value = v1.Value[v]
                    v1.Transient = true
                    v1.Src = "Badge:" .. k

                    table.insert(v3, v1)
                end
            end
        elseif k == v4 and v > 0 then
            v2 = u103[k]

            if v2 then
                v1 = {}

                for k3, j in pairs(v2.Bonus) do
                    v1[k3] = j
                end

                v1.Value = v1.Value[v]
                v1.Transient = true
                v1.Src = "Badge:" .. k

                table.insert(v3, v1)
            end
        end
    end

    return v3
end

function u81.ApplyModifiers() -- Line: 1371
end

function u81.GetID(a1, a2) -- Line: 1372; upvalues: u103 (val)
    local v1 = u103[a1]

    if not v1 then
        return nil
    end

    if v1.BadgeIDs then
        return v1.BadgeIDs[a2]
    end

    return nil
end

function u81.SyncStats(a1, a2) -- Line: 1385
end

function u81.Count(a1, a2, a3) -- Line: 1386
    if not a1.Badges then
        return 0
    end

    local v1 = 0

    if a3 then
        if a1.Badges[a3] then
            v1 = a1.Badges[a3]

            if a2 then
                if a2 <= v1 then
                    return 1
                end

                v1 = 0
            end
        end

        return v1
    end

    if not a2 then
        for k, v in pairs(a1.Badges) do
            v1 = v1 + v
        end

        return v1
    end

    for k2, i in pairs(a1.Badges) do
        if a2 <= i then
            v1 = v1 + 1
        end
    end

    return v1
end

function u81.GetBadgeInfo(a1, a2) -- Line: 1417; upvalues: u103 (val)
    local v1 = u103[a1]

    if not v1 then
        return nil
    end

    local v2 = v1.BadgeIDs[a2]

    if v2 then
        return (game:GetService("BadgeService")):GetBadgeInfoAsync(v2)
    end

    return nil
end

function u81.GetImages(a1, a2) -- Line: 1431
    local v1 = script.RimDecals:FindFirstChild("Decal" .. a2)
    local Texture = if not v1 then nil else v1.Texture
    v1 = script.SubjectDecals:FindFirstChild(a1)

    if v1 then
        return Texture, v1.Texture
    end

    return Texture, nil
end

function u81.ClientCollect(a1) -- Line: 1448
    require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Network")):WaitForChild("Events")).ClientCall("BadgeEvent", "Collect", a1)
end

function u81.StatsHas(a1, a2, a3) -- Line: 1451
    if a1.Badges then
        return a3 <= (a1.Badges[a2] or 0)
    end

    return false
end

function u81.ServerGive(a1, a2) -- Line: 1458; upvalues: u81 (val)
    local v1 = require(game.ServerStorage.PlayerTools).GetStats(a1)
    local v2 = u81.GetSetData(a2, v1)

    if not v2 or not v2.Collectible then
        return
    end

    if not v1.Badges then
        v1.Badges = {}
    end

    local NextTier = v2.NextTier
    v1.Badges[a2] = NextTier
    local v3 = u81.GetID(a2, NextTier)

    if v3 then
        (game:GetService("BadgeService")):AwardBadge(a1.userId, v3)
    end

    local StatModManager = require(game.ServerStorage.StatModManager)
    StatModManager.FlagForRemovalBySource(a1, "Badge:" .. a2)

    for i, v in ipairs((u81.GetModifiers(v1, a2))) do
        StatModManager.Apply(a1, v)
    end

    local PlayerTools = require(game.ServerStorage.PlayerTools)
    PlayerTools.CacheReset(a1)
    PlayerTools.AlertAll("🏅 " .. a1.Name .. " earned the " .. (u81.GetName(a2, NextTier, true) or (tostring(a2)) .. " Badge") .. " 🏅", "Badge")
    require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Network")):WaitForChild("Events")).ServerCall("BadgeEvent", a1, a2, NextTier)
    PlayerTools.UpdateTradeConfig(a1)

    local v4 = {Category = "Eggs", Type = "Ticket", Amount = u81.TierTickets[NextTier], Alert = true}
    require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("ItemsAndEconomy")):WaitForChild("ItemPackages")).Give(v4, v1, a1)
end

return u81