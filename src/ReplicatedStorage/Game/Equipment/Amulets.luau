--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Game.Equipment.Amulets
-- Decompile time: 22.54 ms

local u5174 = {}
local u5175 = {}

local function v1(a1, a2, a3) -- Line: 5
    for i, v in ipairs(a3) do
        a1[a2 + i - 1] = v
    end
end

local StatModifiers = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Progression")):WaitForChild("StatModifiers"))
local u22 = {}
configData = {Type = "PollenBonus", Value = {0.15, 0.5}, Op = "Add", Params = {Color = "White"}}
entryData = {Type = "PollenBonus", Value = {0.15, 0.5}, Op = "Add", Params = {Color = "Red"}}
stateData = {Type = "PollenBonus", Value = {0.15, 0.5}, Op = "Add", Params = {Color = "Blue"}}
sourceData = {Type = "PollenBonus", Value = {0.15, 0.5}, Op = "Add", Params = {Tag = "Bee Gather"}}

for i, v in ipairs({
    {Type = "BaseProductionRate", Value = {1.05, 1.15}, Op = "Mul"},
    {Type = "PollenBonus", Value = {0.05, 0.15}, Op = "Add"},
    configData,
    entryData,
    stateData,
    {Type = "BeeAbilityRate", Value = {0.01, 0.05}, Op = "Add"},
    {Type = "CriticalChance", Value = {0.01, 0.05}, Op = "Add"},
    sourceData,
    {Type = "PollenConversion", Value = {0.03, 0.1}, Op = "Add"},
}) do
    u22[1 + i - 1] = v
end

local v2 = {}
playerStats = {Type = "PlayerAbility", Value = {1}, Op = "Add", Params = {Ability = "Guiding Star"}}
stats = {Type = "PlayerAbility", Value = {1}, Op = "Add", Params = {Ability = "Pop Star"}}
itemData = {Type = "PlayerAbility", Value = {1}, Op = "Add", Params = {Ability = "Star Shower"}}
fieldData = {Type = "PlayerAbility", Value = {1}, Op = "Add", Params = {Ability = "Gummy Star"}}
badgeData = {Type = "PlayerAbility", Value = {1}, Op = "Add", Params = {Ability = "Scorching Star"}}
amuletData = {Type = "PlayerAbility", Value = {1}, Op = "Add", Params = {Ability = "Star Saw"}}

for i2, i3 in ipairs({playerStats, stats, itemData, fieldData, badgeData, amuletData}) do
    v2[1 + i2 - 1] = i3
end

eggData = {}
upgradeData = {Type = "PlayerAbility", Value = {1}, Op = "Add", Params = {Ability = "Guiding Star"}}
leaderboardData = {Type = "PlayerAbility", Value = {1}, Op = "Add", Params = {Ability = "Star Shower"}}
local v3 = eggData

for i4, j in ipairs({upgradeData, leaderboardData}) do
    v3[1 + i4 - 1] = j
end

memoryMatchData = {}
accessoryData = {Type = "PollenBonus", Value = {0.15, 0.7}, Op = "Add", Params = {Color = "White"}}
planterData = {Type = "PollenBonus", Value = {0.15, 0.7}, Op = "Add", Params = {Color = "Red"}}
profileData = {Type = "PollenBonus", Value = {0.15, 0.7}, Op = "Add", Params = {Color = "Blue"}}
displayText = {Type = "PollenBonus", Value = {0.15, 0.7}, Op = "Add", Params = {Tag = "Bee Gather"}}
v3 = memoryMatchData

for i5, k in ipairs({
    {Type = "BaseProductionRate", Value = {1.05, 1.25}, Op = "Mul"},
    {Type = "PollenBonus", Value = {0.05, 0.2}, Op = "Add"},
    accessoryData,
    planterData,
    profileData,
    {Type = "BeeAbilityRate", Value = {0.01, 0.07}, Op = "Add"},
    {Type = "CriticalChance", Value = {0.01, 0.07}, Op = "Add"},
    displayText,
    {Type = "PollenConversion", Value = {0.03, 0.12}, Op = "Add"},
}) do
    v3[1 + i5 - 1] = k
end

function v3() -- Line: 187; upvalues: u22 (val)
    local v1
    local v2 = {}

    for i, v in ipairs(u22) do
        v1 = {}

        for k, i2 in pairs(v) do
            v1[k] = i2
        end

        table.insert(v2, v1)
    end

    return v2
end

keyName = {
    Group = "Star",
    Model = "Bronze Star",
    Mods = {{Type = "ContainerSpaceMultiplier", Value = {1.25}, Op = "Mul"}, {Select = 2, Pool = v3()}},
}
u5175["Bronze Star Amulet"] = keyName
lookupTable = {
    Group = "Star",
    Model = "Silver Star",
    Mods = {{Type = "ContainerSpaceMultiplier", Value = {1.5}, Op = "Mul"}, {Select = 3, Pool = v3()}},
}
u5175["Silver Star Amulet"] = lookupTable
cacheEntry = {
    Group = "Star",
    Model = "Gold Star",
    Mods = {{Type = "ContainerSpaceMultiplier", Value = {1.75}, Op = "Mul"}, {Select = 4, Pool = v3()}},
}
u5175["Gold Star Amulet"] = cacheEntry
resultData = {
    Group = "Star",
    Model = "Diamond Star",
    Mods = {
        {Type = "ContainerSpaceMultiplier", Value = {2}, Op = "Mul"},
        {Select = 5, Pool = v3()},
        {Chance = 0.01, Select = 1, Pool = eggData},
    },
}
u5175["Diamond Star Amulet"] = resultData
local v4 = {Group = "Star", Model = "Supreme Star"}
local v5 = {}
local v6 = {Type = "ContainerSpaceMultiplier", Value = {2.5}, Op = "Mul"}
local v7 = {Select = 5, Pool = memoryMatchData}
local v8 = {
    Select = function(a1, a2) -- Line: 282
        local Transient = a1.Transient
        local v1 = Transient and tonumber(Transient.GenerateSupremePassiveCount)

        if v1 then
            return (math.clamp(math.floor(v1), 1, 3))
        end

        if Transient and Transient.GenerateSupremeDualPassive then
            return 2
        end

        if math.random() < 0.02 then
            return 2
        end

        return 1
    end,
}
local v9 = {}

for i6, n in ipairs(v2) do
    v3 = {}

    for k2, m in pairs(n) do
        v3[k2] = m
    end

    table.insert(v9, v3)
end

v8.Pool = v9
v5[1] = v6
v5[2] = v7
v5[3] = v8
v4.Mods = v5
connection = v4
u5175["Supreme Star Amulet"] = connection
position = {Group = "King Beetle", Model = "King Beetle"}
cframeValue = {}
moduleData2 = {Select = 1}
configData2 = {}
entryData2 = {
    Type = "BeeAttack",
    Params = {Color = "Red"},
    Value = {0, 1},
    Op = "Add",
    Bias = {1.5, 1},
    Resolution = 1,
}
stateData2 = {
    Type = "BeeAttack",
    Params = {Color = "Blue"},
    Value = {0, 1},
    Op = "Add",
    Bias = {1.5, 1},
    Resolution = 1,
}
v4 = configData2

for i7, i52 in ipairs({
    entryData2,
    stateData2,
    {
        Type = "BeeAttack",
        Value = {0, 1},
        Op = "Add",
        Bias = {3, 1},
        Resolution = 1,
    },
}) do
    v4[1 + i7 - 1] = i52
end

moduleData2.Pool = configData2
sourceData2 = {Select = 2}
targetData2 = {}
playerStats2 = {Type = "PollenBonus", Value = {0.2, 1}, Op = "Add", Params = {Zone = "Mushroom Field"}}
amuletStats2 = {Type = "PollenBonus", Value = {0.2, 1}, Op = "Add", Params = {Zone = "Blue Flower Field"}}
itemData2 = {Type = "PollenBonus", Value = {0.2, 1}, Op = "Add", Params = {Zone = "Clover Field"}}
fieldData2 = {Type = "PollenBonus", Value = {0.2, 1}, Op = "Add", Params = {Zone = "Strawberry Field"}}
badgeData2 = {Type = "PollenBonus", Value = {0.2, 1}, Op = "Add", Params = {Zone = "Bamboo Field"}}
v4 = targetData2

for i8, i62 in ipairs({playerStats2, amuletStats2, itemData2, fieldData2, badgeData2}) do
    v4[1 + i8 - 1] = i62
end

sourceData2.Pool = targetData2
v4 = cframeValue

for i9, i72 in ipairs({{Type = "BaseProductionRate", Value = {0.25, 1}, Op = "Add"}, moduleData2, sourceData2}) do
    v4[1 + i9 - 1] = i72
end

position.Mods = cframeValue
u5175["King Beetle Amulet"] = position
amuletData2 = {Group = "Moon", Model = "Moon"}
eggData2 = {}
upgradeData2 = {Select = 1}
leaderboardData2 = {}
memoryMatchData2 = {Type = "PollenBonus", Value = {0.2, 0.5}, Op = "Add", Params = {Color = "White"}}
v4 = leaderboardData2

for i10, i82 in ipairs({{Type = "TreatBondMultiplier", Value = {0.03, 0.1}, Op = "Add", Bias = {5, 1}}, memoryMatchData2}) do
    v4[1 + i10 - 1] = i82
end

upgradeData2.Pool = leaderboardData2
accessoryData2 = {Select = 1}
planterData2 = {}
profileData2 = {
    Type = "PollenBonus",
    Params = {Tag = "Tool"},
    Value = {0.1, 0.2},
    Op = "Add",
    Bias = {10, 1},
}
displayText2 = {
    Type = "PollenBonus",
    Value = {0.1, 0.25},
    Op = "Add",
    Params = {Tag = "Bee Gather"},
    Bias = {10, 1},
}
descriptionText2 = {Type = "PollenBonus", Value = {0.5, 1.5}, Op = "Add", Params = {Zone = "Pineapple Patch"}}
v4 = planterData2

for i11, i92 in ipairs({
    {Type = "PollenBonus", Value = {0.01, 0.05}, Op = "Add", Bias = {10, 1}},
    {Type = "PollenValue", Value = {0.02, 0.08}, Op = "Add", Bias = {10, 1}},
    {Type = "PollenConversion", Value = {0.01, 0.05}, Op = "Add", Bias = {10000, 1}},
    {Type = "BattleBondMultiplier", Value = {0.05, 0.12}, Op = "Add", Bias = {5, 1}},
    profileData2,
    displayText2,
    descriptionText2,
}) do
    v4[1 + i11 - 1] = i92
end

accessoryData2.Pool = planterData2
v4 = eggData2

for i12, i102 in ipairs({
    {
        Type = "ContainerSpace",
        Value = {25000, 250000},
        Op = "Add",
        LinearWithQuality = 0.24874999999999997,
        Resolution = 25000,
    },
    {
        Type = "TicketChance",
        Value = {0.01, 0.05},
        Op = "Add",
        Chance = 0.01,
        Bias = {20, 1},
    },
    {
        Type = "MovementCollection",
        Value = {1, 3},
        Op = "Add",
        Chance = 0.02,
        Bias = {20, 1},
        Resolution = 1,
    },
    upgradeData2,
    accessoryData2,
}) do
    v4[1 + i12 - 1] = i102
end

amuletData2.Mods = eggData2
u5175["Moon Amulet"] = amuletData2
formattedText2 = {
    Group = "Moon",
    Model = "Moon",
    Mods = {{Type = "PollenBonus", Value = {0.01, 0.05}, Op = "Add", Bias = {20, 1}}},
}
u5175["Moon Test Amulet"] = formattedText2
amount2 = {Group = "Ant", Model = "Bronze Ant"}
amuletAmount2 = {}
indexValue2 = {Select = 2}
keyName2 = {}
lookupTable2 = {Type = "PollenBonus", Value = {0.01, 0.05}, Op = "Add", Params = {Color = "White"}}
cacheEntry2 = {Type = "PollenBonus", Value = {0.01, 0.05}, Op = "Add", Params = {Color = "Red"}}
resultData2 = {Type = "PollenBonus", Value = {0.01, 0.05}, Op = "Add", Params = {Color = "Blue"}}
v4 = keyName2

for i13, i112 in ipairs({lookupTable2, cacheEntry2, resultData2}) do
    v4[1 + i13 - 1] = i112
end

indexValue2.Pool = keyName2
v4 = amuletAmount2

for i14, i122 in ipairs({{Type = "BaseProductionRate", Value = {0.15, 0.35}, Op = "Add"}, indexValue2}) do
    v4[1 + i14 - 1] = i122
end

amount2.Mods = amuletAmount2
u5175["Bronze Ant Amulet"] = amount2
connection2 = {Group = "Ant", Model = "Silver Ant"}
callback2 = {}
serviceRef2 = {
    Select = 1,
    Pool = {
        {Type = "PlayerMovespeed", Value = {1}, Op = "Add", Resolution = 1},
        {Type = "CriticalChance", Value = {0.01}, Op = "Add"},
        {Type = "CriticalPower", Value = {0.05, 0.1}, Op = "Add", Bias = {3, 1}},
    },
}
partData2 = {Select = 2}
modelData2 = {}
position2 = {Type = "PollenBonus", Value = {0.05, 0.1}, Op = "Add", Params = {Color = "White"}}
cframeValue2 = {Type = "PollenBonus", Value = {0.05, 0.1}, Op = "Add", Params = {Color = "Red"}}
moduleData3 = {Type = "PollenBonus", Value = {0.05, 0.1}, Op = "Add", Params = {Color = "Blue"}}
v4 = modelData2

for i15, i132 in ipairs({position2, cframeValue2, moduleData3}) do
    v4[1 + i15 - 1] = i132
end

partData2.Pool = modelData2
v4 = callback2

for i16, i142 in ipairs({{Type = "BaseProductionRate", Value = {0.4, 0.6}, Op = "Add"}, serviceRef2, partData2}) do
    v4[1 + i16 - 1] = i142
end

connection2.Mods = callback2
u5175["Silver Ant Amulet"] = connection2
configData3 = {Group = "Ant", Model = "Gold Ant"}
entryData3 = {}
stateData3 = {
    Select = 1,
    Pool = {
        {Type = "PlayerMovespeed", Value = {1, 2}, Op = "Add", Resolution = 1},
        {Type = "CriticalChance", Value = {0.01, 0.02}, Op = "Add", Bias = {3, 1}},
        {Type = "CriticalPower", Value = {0.1, 0.25}, Op = "Add", Bias = {3, 1}},
    },
}
sourceData3 = {Select = 2}
targetData3 = {}
playerStats3 = {Type = "PollenBonus", Value = {0.1, 0.15}, Op = "Add", Params = {Color = "White"}}
amuletStats3 = {Type = "PollenBonus", Value = {0.1, 0.15}, Op = "Add", Params = {Color = "Red"}}
itemData3 = {Type = "PollenBonus", Value = {0.1, 0.15}, Op = "Add", Params = {Color = "Blue"}}
v4 = targetData3

for i17, i152 in ipairs({playerStats3, amuletStats3, itemData3}) do
    v4[1 + i17 - 1] = i152
end

sourceData3.Pool = targetData3
v4 = entryData3

for i18, i162 in ipairs({
    {Type = "BaseProductionRate", Value = {0.6, 0.8}, Op = "Add"},
    {
        Type = "BeeAttack",
        Value = {0, 1},
        Op = "Add",
        Resolution = 1,
        Bias = {20, 1},
        Chance = 0.05,
    },
    stateData3,
    sourceData3,
}) do
    v4[1 + i18 - 1] = i162
end

configData3.Mods = entryData3
u5175["Gold Ant Amulet"] = configData3
fieldData3 = {Group = "Ant", Model = "Diamond Ant"}
badgeData3 = {}
amuletData3 = {
    Select = 2,
    Pool = {
        {Type = "PlayerMovespeed", Value = {2}, Op = "Add", Resolution = 1},
        {Type = "CriticalChance", Value = {0.01, 0.02}, Op = "Add", Bias = {3, 1}},
        {Type = "CriticalPower", Value = {0.25, 0.4}, Op = "Add", Bias = {3, 1}},
    },
}
eggData3 = {Select = 2}
upgradeData3 = {}
leaderboardData3 = {Type = "PollenBonus", Value = {0.15, 0.2}, Op = "Add", Params = {Color = "White"}}
memoryMatchData3 = {Type = "PollenBonus", Value = {0.15, 0.2}, Op = "Add", Params = {Color = "Red"}}
accessoryData3 = {Type = "PollenBonus", Value = {0.15, 0.2}, Op = "Add", Params = {Color = "Blue"}}
v4 = upgradeData3

for i19, i172 in ipairs({leaderboardData3, memoryMatchData3, accessoryData3}) do
    v4[1 + i19 - 1] = i172
end

eggData3.Pool = upgradeData3
v4 = badgeData3

for i20, i182 in ipairs({{Type = "BaseProductionRate", Value = {0.8, 0.9}, Op = "Add"}, amuletData3, eggData3}) do
    v4[1 + i20 - 1] = i182
end

fieldData3.Mods = badgeData3
u5175["Diamond Ant Amulet"] = fieldData3
planterData3 = {Group = "Ant", Model = "Supreme Ant"}
profileData3 = {}
displayText3 = {
    Select = 3,
    Pool = {
        {
            Type = "PlayerMovespeed",
            Value = {2, 3},
            Op = "Add",
            Resolution = 1,
            Bias = {20, 1},
        },
        {Type = "CriticalChance", Value = {0.02, 0.03}, Op = "Add", Bias = {10, 1}},
        {Type = "CriticalPower", Value = {0.35, 0.5}, Op = "Add", Bias = {3, 1}},
        {
            Type = "BeeAttack",
            Value = {1},
            Op = "Add",
            Resolution = 1,
            Bias = {20, 1},
        },
        {Type = "PollenBonus", Value = {0.01, 0.05}, Op = "Add", Bias = {10, 1}},
    },
}
descriptionText3 = {Select = 2}
formattedText3 = {}
amount3 = {Type = "PollenBonus", Value = {0.2, 0.3}, Op = "Add", Params = {Color = "White"}}
amuletAmount3 = {Type = "PollenBonus", Value = {0.2, 0.3}, Op = "Add", Params = {Color = "Red"}}
indexValue3 = {Type = "PollenBonus", Value = {0.2, 0.3}, Op = "Add", Params = {Color = "Blue"}}
v4 = formattedText3

for i21, i192 in ipairs({amount3, amuletAmount3, indexValue3}) do
    v4[1 + i21 - 1] = i192
end

descriptionText3.Pool = formattedText3
v4 = profileData3

for i22, i202 in ipairs({{Type = "BaseProductionRate", Value = {0.9, 1.1}, Op = "Add"}, displayText3, descriptionText3}) do
    v4[1 + i22 - 1] = i202
end

planterData3.Mods = profileData3
u5175["Supreme Ant Amulet"] = planterData3
keyName3 = {Group = "Shell", Model = "Bronze Shell"}
lookupTable3 = {}
cacheEntry3 = {Select = 1}
resultData3 = {}
connection3 = {Type = "PollenBonus", Params = {Tag = "Tool"}, Value = {0.01, 0.03}, Op = "Add"}
callback3 = {Type = "PollenBonus", Value = {0.08, 0.14}, Op = "Add", Params = {Color = "White"}}
v4 = resultData3

for i23, i212 in ipairs({
    {Type = "HoneyFromTokens", Value = {0.1, 0.15}, Op = "Add"},
    {Type = "BattleBondMultiplier", Value = {0.01, 0.05}, Op = "Add"},
    {Type = "BaseConversionRate", Value = {2, 6}, Op = "Add", Resolution = 1},
    {Type = "DamageReduction", Value = {0.02, 0.03}, Op = "Add"},
    connection3,
    {Type = "PollenBonus", Value = {0.01, 0.01}, Op = "Add"},
    callback3,
    {Type = "GooConversion", Value = {0.02, 0.03}, Op = "Add"},
}) do
    v4[1 + i23 - 1] = i212
end

cacheEntry3.Pool = resultData3
serviceRef3 = {Type = "PollenBonus", Value = {0.1, 0.25}, Op = "Add", Params = {Zone = "Stump Field"}}
partData3 = {Select = 1}
modelData3 = {}
position3 = {Type = "PollenBonus", Value = {0.05, 0.1}, Op = "Add", Params = {Zone = "Cactus Field"}}
cframeValue3 = {Type = "PollenBonus", Value = {0.05, 0.1}, Op = "Add", Params = {Zone = "Pineapple Patch"}}
moduleData4 = {Type = "PollenBonus", Value = {0.05, 0.1}, Op = "Add", Params = {Zone = "Pumpkin Patch"}}
configData4 = {Type = "PollenBonus", Value = {0.05, 0.1}, Op = "Add", Params = {Zone = "Dandelion Field"}}
entryData4 = {Type = "PollenBonus", Value = {0.05, 0.1}, Op = "Add", Params = {Zone = "Clover Field"}}
stateData4 = {Type = "PollenBonus", Value = {0.05, 0.1}, Op = "Add", Params = {Zone = "Spider Field"}}
sourceData4 = {Type = "PollenBonus", Value = {0.05, 0.1}, Op = "Add", Params = {Zone = "Sunflower Field"}}
v4 = modelData3

for i24, i222 in ipairs({position3, cframeValue3, moduleData4, configData4, entryData4, stateData4, sourceData4}) do
    v4[1 + i24 - 1] = i222
end

partData3.Pool = modelData3
v4 = lookupTable3

for i25, i232 in ipairs({{Type = "GooAmount", Value = {0.01, 0.02}, Op = "Add"}, cacheEntry3, serviceRef3, partData3}) do
    v4[1 + i25 - 1] = i232
end

keyName3.Mods = lookupTable3
u5175["Bronze Shell Amulet"] = keyName3
targetData4 = {Group = "Shell", Model = "Silver Shell"}
playerStats4 = {}
amuletStats4 = {Select = 2}
itemData4 = {}
fieldData4 = {Type = "PollenBonus", Params = {Tag = "Tool"}, Value = {0.03, 0.06}, Op = "Add"}
badgeData4 = {Type = "PollenBonus", Value = {0.15, 0.2}, Op = "Add", Params = {Color = "White"}}
v4 = itemData4

for i26, i242 in ipairs({
    {Type = "HoneyFromTokens", Value = {0.15, 0.25}, Op = "Add"},
    {Type = "BattleBondMultiplier", Value = {0.03, 0.08}, Op = "Add"},
    {Type = "BaseConversionRate", Value = {6, 10}, Op = "Add", Resolution = 1},
    {Type = "DamageReduction", Value = {0.03, 0.04}, Op = "Add"},
    fieldData4,
    {Type = "PollenBonus", Value = {0.01, 0.02}, Op = "Add"},
    badgeData4,
    {Type = "GooConversion", Value = {0.03, 0.04}, Op = "Add"},
}) do
    v4[1 + i26 - 1] = i242
end

amuletStats4.Pool = itemData4
amuletData4 = {Type = "PollenBonus", Value = {0.26, 0.35}, Op = "Add", Params = {Zone = "Stump Field"}}
eggData4 = {Select = 1}
upgradeData4 = {}
leaderboardData4 = {Type = "PollenBonus", Value = {0.08, 0.15}, Op = "Add", Params = {Zone = "Cactus Field"}}
memoryMatchData4 = {Type = "PollenBonus", Value = {0.08, 0.15}, Op = "Add", Params = {Zone = "Pineapple Patch"}}
accessoryData4 = {Type = "PollenBonus", Value = {0.08, 0.15}, Op = "Add", Params = {Zone = "Pumpkin Patch"}}
planterData4 = {Type = "PollenBonus", Value = {0.08, 0.15}, Op = "Add", Params = {Zone = "Dandelion Field"}}
profileData4 = {Type = "PollenBonus", Value = {0.08, 0.15}, Op = "Add", Params = {Zone = "Clover Field"}}
displayText4 = {Type = "PollenBonus", Value = {0.08, 0.15}, Op = "Add", Params = {Zone = "Spider Field"}}
descriptionText4 = {Type = "PollenBonus", Value = {0.08, 0.15}, Op = "Add", Params = {Zone = "Sunflower Field"}}
v4 = upgradeData4

for i27, i252 in ipairs({
    leaderboardData4,
    memoryMatchData4,
    accessoryData4,
    planterData4,
    profileData4,
    displayText4,
    descriptionText4,
}) do
    v4[1 + i27 - 1] = i252
end

eggData4.Pool = upgradeData4
v4 = playerStats4

for i28, i262 in ipairs({{Type = "GooAmount", Value = {0.02, 0.04}, Op = "Add"}, amuletStats4, amuletData4, eggData4}) do
    v4[1 + i28 - 1] = i262
end

targetData4.Mods = playerStats4
u5175["Silver Shell Amulet"] = targetData4
formattedText4 = {Group = "Shell", Model = "Gold Shell"}
amount4 = {}
amuletAmount4 = {Select = 2}
indexValue4 = {}
keyName4 = {Type = "PollenBonus", Params = {Tag = "Tool"}, Value = {0.06, 0.1}, Op = "Add"}
lookupTable4 = {Type = "PollenBonus", Value = {0.21, 0.25}, Op = "Add", Params = {Color = "White"}}
v4 = indexValue4

for i29, i272 in ipairs({
    {Type = "HoneyFromTokens", Value = {0.25, 0.35}, Op = "Add"},
    {Type = "BattleBondMultiplier", Value = {0.08, 0.12}, Op = "Add"},
    {Type = "BaseConversionRate", Value = {12, 15}, Op = "Add", Resolution = 1},
    {Type = "DamageReduction", Value = {0.04, 0.05}, Op = "Add"},
    keyName4,
    {Type = "PollenBonus", Value = {0.02, 0.03}, Op = "Add"},
    lookupTable4,
    {Type = "GooConversion", Value = {0.04, 0.06}, Op = "Add"},
}) do
    v4[1 + i29 - 1] = i272
end

amuletAmount4.Pool = indexValue4
cacheEntry4 = {Type = "PollenBonus", Value = {0.36, 0.45}, Op = "Add", Params = {Zone = "Stump Field"}}
resultData4 = {Select = 2}
connection4 = {}
callback4 = {Type = "PollenBonus", Value = {0.15, 0.2}, Op = "Add", Params = {Zone = "Cactus Field"}}
serviceRef4 = {Type = "PollenBonus", Value = {0.15, 0.2}, Op = "Add", Params = {Zone = "Pineapple Patch"}}
partData4 = {Type = "PollenBonus", Value = {0.15, 0.2}, Op = "Add", Params = {Zone = "Pumpkin Patch"}}
modelData4 = {Type = "PollenBonus", Value = {0.15, 0.2}, Op = "Add", Params = {Zone = "Dandelion Field"}}
position4 = {Type = "PollenBonus", Value = {0.15, 0.2}, Op = "Add", Params = {Zone = "Clover Field"}}
cframeValue4 = {Type = "PollenBonus", Value = {0.15, 0.2}, Op = "Add", Params = {Zone = "Spider Field"}}
moduleData5 = {Type = "PollenBonus", Value = {0.15, 0.2}, Op = "Add", Params = {Zone = "Sunflower Field"}}
v4 = connection4

for i30, i282 in ipairs({callback4, serviceRef4, partData4, modelData4, position4, cframeValue4, moduleData5}) do
    v4[1 + i30 - 1] = i282
end

resultData4.Pool = connection4
v4 = amount4

for i31, i292 in ipairs({{Type = "GooAmount", Value = {0.05, 0.08}, Op = "Add"}, amuletAmount4, cacheEntry4, resultData4}) do
    v4[1 + i31 - 1] = i292
end

formattedText4.Mods = amount4
u5175["Gold Shell Amulet"] = formattedText4
configData5 = {Group = "Shell", Model = "Diamond Shell"}
entryData5 = {}
stateData5 = {Select = 2}
sourceData5 = {}
targetData5 = {Type = "PollenBonus", Params = {Tag = "Tool"}, Value = {0.1, 0.15}, Op = "Add"}
playerStats5 = {Type = "PollenBonus", Value = {0.26, 0.3}, Op = "Add", Params = {Color = "White"}}
v4 = sourceData5

for i32, i302 in ipairs({
    {Type = "HoneyFromTokens", Value = {0.35, 0.4}, Op = "Add"},
    {Type = "BattleBondMultiplier", Value = {0.12, 0.15}, Op = "Add"},
    {Type = "BaseConversionRate", Value = {15, 20}, Op = "Add", Resolution = 1},
    {Type = "DamageReduction", Value = {0.05, 0.05}, Op = "Add"},
    targetData5,
    {Type = "PollenBonus", Value = {0.03, 0.04}, Op = "Add"},
    playerStats5,
    {Type = "GooConversion", Value = {0.06, 0.08}, Op = "Add"},
}) do
    v4[1 + i32 - 1] = i302
end

stateData5.Pool = sourceData5
amuletStats5 = {
    Type = "PollenBonus",
    Value = {0.46, 0.55},
    Bias = {5, 1},
    Op = "Add",
    Params = {Zone = "Stump Field"},
}
itemData5 = {Select = 2}
fieldData5 = {}
badgeData5 = {Type = "PollenBonus", Value = {0.2, 0.25}, Op = "Add", Params = {Zone = "Cactus Field"}}
amuletData5 = {Type = "PollenBonus", Value = {0.2, 0.25}, Op = "Add", Params = {Zone = "Pineapple Patch"}}
eggData5 = {Type = "PollenBonus", Value = {0.2, 0.25}, Op = "Add", Params = {Zone = "Pumpkin Patch"}}
upgradeData5 = {Type = "PollenBonus", Value = {0.2, 0.25}, Op = "Add", Params = {Zone = "Dandelion Field"}}
leaderboardData5 = {Type = "PollenBonus", Value = {0.2, 0.25}, Op = "Add", Params = {Zone = "Clover Field"}}
memoryMatchData5 = {Type = "PollenBonus", Value = {0.2, 0.25}, Op = "Add", Params = {Zone = "Spider Field"}}
accessoryData5 = {Type = "PollenBonus", Value = {0.2, 0.25}, Op = "Add", Params = {Zone = "Sunflower Field"}}
v4 = fieldData5

for i33, i312 in ipairs({
    badgeData5,
    amuletData5,
    eggData5,
    upgradeData5,
    leaderboardData5,
    memoryMatchData5,
    accessoryData5,
}) do
    v4[1 + i33 - 1] = i312
end

itemData5.Pool = fieldData5
v4 = entryData5

for i34, i322 in ipairs({{Type = "GooAmount", Value = {0.08, 0.1}, Op = "Add"}, stateData5, amuletStats5, itemData5}) do
    v4[1 + i34 - 1] = i322
end

configData5.Mods = entryData5
u5175["Diamond Shell Amulet"] = configData5
planterData5 = {Group = "Shell", Model = "Supreme Shell"}
profileData5 = {}
displayText5 = {Select = 2}
descriptionText5 = {}
formattedText5 = {Type = "PollenBonus", Params = {Tag = "Tool"}, Value = {0.16, 0.2}, Op = "Add"}
amount5 = {Type = "PollenBonus", Value = {0.32, 0.4}, Op = "Add", Params = {Color = "White"}}
v4 = descriptionText5

for i35, i332 in ipairs({
    {Type = "HoneyFromTokens", Value = {0.41, 0.5}, Op = "Add"},
    {Type = "BattleBondMultiplier", Value = {0.16, 0.2}, Op = "Add"},
    {Type = "BaseConversionRate", Value = {21, 25}, Op = "Add", Resolution = 1},
    {Type = "DamageReduction", Value = {0.05, 0.05}, Op = "Add"},
    formattedText5,
    {Type = "PollenBonus", Value = {0.04, 0.05}, Op = "Add"},
    amount5,
    {Type = "GooConversion", Value = {0.08, 0.1}, Op = "Add"},
}) do
    v4[1 + i35 - 1] = i332
end

displayText5.Pool = descriptionText5
amuletAmount5 = {
    Type = "PollenBonus",
    Value = {0.56, 0.65},
    Bias = {5, 1},
    Op = "Add",
    Params = {Zone = "Stump Field"},
}
indexValue5 = {Select = 3}
keyName5 = {}
lookupTable5 = {Type = "PollenBonus", Value = {0.26, 0.3}, Op = "Add", Params = {Zone = "Cactus Field"}}
cacheEntry5 = {Type = "PollenBonus", Value = {0.26, 0.3}, Op = "Add", Params = {Zone = "Pineapple Patch"}}
resultData5 = {Type = "PollenBonus", Value = {0.26, 0.3}, Op = "Add", Params = {Zone = "Pumpkin Patch"}}
connection5 = {Type = "PollenBonus", Value = {0.26, 0.3}, Op = "Add", Params = {Zone = "Dandelion Field"}}
callback5 = {Type = "PollenBonus", Value = {0.26, 0.3}, Op = "Add", Params = {Zone = "Clover Field"}}
serviceRef5 = {Type = "PollenBonus", Value = {0.26, 0.3}, Op = "Add", Params = {Zone = "Spider Field"}}
partData5 = {Type = "PollenBonus", Value = {0.26, 0.3}, Op = "Add", Params = {Zone = "Sunflower Field"}}
v4 = keyName5

for i36, i342 in ipairs({lookupTable5, cacheEntry5, resultData5, connection5, callback5, serviceRef5, partData5}) do
    v4[1 + i36 - 1] = i342
end

indexValue5.Pool = keyName5
v4 = profileData5

for i37, i352 in ipairs({{Type = "GooAmount", Value = {0.11, 0.15}, Op = "Add"}, displayText5, amuletAmount5, indexValue5}) do
    v4[1 + i37 - 1] = i352
end

planterData5.Mods = profileData5
u5175["Supreme Shell Amulet"] = planterData5
modelData5 = {Group = "Stick Bug", Model = "Bronze Stick Bug"}
position5 = {}
cframeValue5 = {
    Type = "PollenBonus",
    Params = {Tag = "Tool"},
    Value = {0.01, 0.04},
    Op = "Add",
    Chance = 0.01,
}
moduleData6 = {Select = 1}
configData6 = {}
entryData6 = {
    Type = "BeeAttack",
    Value = {1, 1},
    Resolution = 1,
    Op = "Add",
    Params = {Color = "Red"},
    Chance = 0.02,
}
stateData6 = {
    Type = "BeeAttack",
    Value = {1, 1},
    Resolution = 1,
    Op = "Add",
    Params = {Color = "Blue"},
    Chance = 0.02,
}
v4 = configData6

for i38, i362 in ipairs({entryData6, stateData6}) do
    v4[1 + i38 - 1] = i362
end

moduleData6.Pool = configData6
sourceData6 = {Select = 1}
targetData6 = {}
playerStats6 = {Type = "PollenBonus", Value = {0.1, 0.15}, Op = "Add", Params = {Color = "White"}}
amuletStats6 = {Type = "PollenBonus", Value = {0.1, 0.15}, Op = "Add", Params = {Color = "Red"}}
itemData6 = {Type = "PollenBonus", Value = {0.1, 0.15}, Op = "Add", Params = {Color = "Blue"}}
v4 = targetData6

for i39, i372 in ipairs({playerStats6, amuletStats6, itemData6, {Type = "PollenBonus", Value = {0.01, 0.03}, Op = "Add"}}) do
    v4[1 + i39 - 1] = i372
end

sourceData6.Pool = targetData6
fieldData6 = {Select = 1}
badgeData6 = {}
amuletData6 = {Type = "PollenBonus", Params = {Tag = "Blue Bomb"}, Value = {0.1, 0.15}, Op = "Add"}
eggData6 = {Type = "PollenBonus", Params = {Tag = "Red Bomb"}, Value = {0.1, 0.15}, Op = "Add"}
upgradeData6 = {Type = "PollenBonus", Params = {Tag = "Buzz Bomb"}, Value = {0.1, 0.15}, Op = "Add"}
leaderboardData6 = {Type = "PollenBonus", Params = {Tag = "Bomb"}, Value = {0.05, 0.08}, Op = "Add"}
v4 = badgeData6

for i40, i382 in ipairs({
    {Type = "HoneyFromTokens", Value = {0.2, 0.4}, Op = "Add"},
    {Type = "BeeAttackMultiplier", Value = {0.03, 0.05}, Op = "Add"},
    amuletData6,
    eggData6,
    upgradeData6,
    leaderboardData6,
}) do
    v4[1 + i40 - 1] = i382
end

fieldData6.Pool = badgeData6
v4 = position5

for i41, i392 in ipairs({
    {Type = "ContainerSpace", Value = {25000, 100000}, Op = "Add", Resolution = 25000},
    {Type = "BaseProductionRate", Value = {1.05, 1.1}, Op = "Mul"},
    cframeValue5,
    moduleData6,
    sourceData6,
    fieldData6,
}) do
    v4[1 + i41 - 1] = i392
end

modelData5.Mods = position5
u5175["Bronze Stick Bug Amulet"] = modelData5
memoryMatchData6 = {Group = "Stick Bug", Model = "Silver Stick Bug"}
accessoryData6 = {}
planterData6 = {
    Type = "PollenBonus",
    Params = {Tag = "Tool"},
    Value = {0.05, 0.1},
    Op = "Add",
    Chance = 0.01,
}
profileData6 = {
    Select = 1,
    Pool = {
        {
            Type = "MonsterCooldownReduction",
            Value = {0.01, 0.03},
            Op = "Add",
            Chance = 0.3333333333333333,
        },
        {Type = "BattleBondMultiplier", Value = {0.02, 0.03}, Op = "Add", Chance = 0.3333333333333333},
    },
}
displayText6 = {Select = 1}
descriptionText6 = {}
formattedText6 = {
    Type = "BeeAttack",
    Value = {1, 1},
    Resolution = 1,
    Op = "Add",
    Params = {Color = "Red"},
    Chance = 0.1,
}
amount6 = {
    Type = "BeeAttack",
    Value = {1, 1},
    Resolution = 1,
    Op = "Add",
    Params = {Color = "Blue"},
    Chance = 0.1,
}
v4 = descriptionText6

for i42, i402 in ipairs({formattedText6, amount6}) do
    v4[1 + i42 - 1] = i402
end

displayText6.Pool = descriptionText6
amuletAmount6 = {Select = 1}
indexValue6 = {}
keyName6 = {Type = "PollenBonus", Value = {0.15, 0.2}, Op = "Add", Params = {Color = "White"}}
lookupTable6 = {Type = "PollenBonus", Value = {0.15, 0.2}, Op = "Add", Params = {Color = "Red"}}
cacheEntry6 = {Type = "PollenBonus", Value = {0.15, 0.2}, Op = "Add", Params = {Color = "Blue"}}
v4 = indexValue6

for i43, i412 in ipairs({keyName6, lookupTable6, cacheEntry6, {Type = "PollenBonus", Value = {0.03, 0.05}, Op = "Add"}}) do
    v4[1 + i43 - 1] = i412
end

amuletAmount6.Pool = indexValue6
resultData6 = {Select = 1}
connection6 = {}
callback6 = {Type = "PollenBonus", Params = {Tag = "Blue Bomb"}, Value = {0.15, 0.2}, Op = "Add"}
serviceRef6 = {Type = "PollenBonus", Params = {Tag = "Red Bomb"}, Value = {0.15, 0.2}, Op = "Add"}
partData6 = {Type = "PollenBonus", Params = {Tag = "Buzz Bomb"}, Value = {0.15, 0.2}, Op = "Add"}
modelData6 = {Type = "PollenBonus", Params = {Tag = "Bomb"}, Value = {0.08, 0.12}, Op = "Add"}
v4 = connection6

for i44, i422 in ipairs({
    {Type = "HoneyFromTokens", Value = {0.41, 0.6}, Op = "Add"},
    {Type = "BeeAttackMultiplier", Value = {0.05, 0.07}, Op = "Add"},
    callback6,
    serviceRef6,
    partData6,
    modelData6,
}) do
    v4[1 + i44 - 1] = i422
end

resultData6.Pool = connection6
v4 = accessoryData6

for i45, i432 in ipairs({
    {Type = "ContainerSpace", Value = {100000, 150000}, Op = "Add", Resolution = 25000},
    {Type = "BaseProductionRate", Value = {1.1, 1.15}, Op = "Mul"},
    planterData6,
    profileData6,
    displayText6,
    amuletAmount6,
    resultData6,
}) do
    v4[1 + i45 - 1] = i432
end

memoryMatchData6.Mods = accessoryData6
u5175["Silver Stick Bug Amulet"] = memoryMatchData6
position6 = {Group = "Stick Bug", Model = "Gold Stick Bug"}
cframeValue6 = {}
moduleData7 = {
    Type = "PollenBonus",
    Params = {Tag = "Tool"},
    Value = {0.1, 0.15},
    Op = "Add",
    Chance = 0.01,
}
configData7 = {
    Select = 1,
    Pool = {
        {Type = "MonsterCooldownReduction", Value = {0.03, 0.04}, Op = "Add"},
        {Type = "BattleBondMultiplier", Value = {0.04, 0.06}, Op = "Add"},
        {Type = "BeeAttack", Value = {1, 1}, Op = "Add", Chance = 0.25},
    },
}
entryData7 = {Select = 1}
stateData7 = {}
sourceData7 = {
    Type = "BeeAttack",
    Value = {1, 1},
    Resolution = 1,
    Op = "Add",
    Params = {Color = "Red"},
    Chance = 0.3333333333333333,
}
targetData7 = {
    Type = "BeeAttack",
    Value = {1, 1},
    Resolution = 1,
    Op = "Add",
    Params = {Color = "Blue"},
    Chance = 0.3333333333333333,
}
playerStats7 = {
    Type = "BeeAttack",
    Value = {1, 2},
    Resolution = 1,
    Op = "Add",
    Params = {Color = "Red"},
    Chance = 0.1,
}
amuletStats7 = {
    Type = "BeeAttack",
    Value = {1, 2},
    Resolution = 1,
    Op = "Add",
    Params = {Color = "Blue"},
    Chance = 0.1,
}
v4 = stateData7

for i46, i442 in ipairs({sourceData7, targetData7, playerStats7, amuletStats7}) do
    v4[1 + i46 - 1] = i442
end

entryData7.Pool = stateData7
itemData7 = {Select = 1}
fieldData7 = {}
badgeData7 = {Type = "PollenBonus", Value = {0.2, 0.25}, Op = "Add", Params = {Color = "White"}}
amuletData7 = {Type = "PollenBonus", Value = {0.2, 0.25}, Op = "Add", Params = {Color = "Red"}}
eggData7 = {Type = "PollenBonus", Value = {0.2, 0.25}, Op = "Add", Params = {Color = "Blue"}}
v4 = fieldData7

for i47, i452 in ipairs({badgeData7, amuletData7, eggData7, {Type = "PollenBonus", Value = {0.05, 0.08}, Op = "Add"}}) do
    v4[1 + i47 - 1] = i452
end

itemData7.Pool = fieldData7
upgradeData7 = {Select = 1}
leaderboardData7 = {}
memoryMatchData7 = {Type = "PollenBonus", Params = {Tag = "Blue Bomb"}, Value = {0.2, 0.25}, Op = "Add"}
accessoryData7 = {Type = "PollenBonus", Params = {Tag = "Red Bomb"}, Value = {0.2, 0.25}, Op = "Add"}
planterData7 = {Type = "PollenBonus", Params = {Tag = "Buzz Bomb"}, Value = {0.2, 0.25}, Op = "Add"}
profileData7 = {Type = "PollenBonus", Params = {Tag = "Bomb"}, Value = {0.12, 0.15}, Op = "Add"}
v4 = leaderboardData7

for i48, i462 in ipairs({
    {Type = "HoneyFromTokens", Value = {0.61, 0.8}, Op = "Add"},
    {Type = "BeeAttackMultiplier", Value = {0.07, 0.09}, Op = "Add"},
    memoryMatchData7,
    accessoryData7,
    planterData7,
    profileData7,
}) do
    v4[1 + i48 - 1] = i462
end

upgradeData7.Pool = leaderboardData7
v4 = cframeValue6

for i49, i472 in ipairs({
    {Type = "ContainerSpace", Value = {150000, 200000}, Op = "Add", Resolution = 25000},
    {Type = "BaseProductionRate", Value = {1.15, 1.2}, Op = "Mul"},
    moduleData7,
    configData7,
    entryData7,
    itemData7,
    upgradeData7,
}) do
    v4[1 + i49 - 1] = i472
end

position6.Mods = cframeValue6
u5175["Gold Stick Bug Amulet"] = position6
displayText7 = {Group = "Stick Bug", Model = "Diamond Stick Bug"}
descriptionText7 = {}
formattedText7 = {
    Type = "PollenBonus",
    Params = {Tag = "Tool"},
    Value = {0.15, 0.2},
    Op = "Add",
    Chance = 0.01,
}
amount7 = {
    Select = 1,
    Pool = {
        {Type = "MonsterCooldownReduction", Value = {0.05, 0.1}, Bias = {5, 1}, Op = "Add"},
        {Type = "BattleBondMultiplier", Value = {0.08, 0.15}, Op = "Add"},
        {Type = "BeeAttack", Value = {1, 1}, Op = "Add"},
    },
}
amuletAmount7 = {Select = 1}
indexValue7 = {}
keyName7 = {
    Type = "BeeAttack",
    Value = {1, 1},
    Resolution = 1,
    Op = "Add",
    Params = {Color = "Red"},
    Chance = 1,
}
lookupTable7 = {
    Type = "BeeAttack",
    Value = {1, 1},
    Resolution = 1,
    Op = "Add",
    Params = {Color = "Blue"},
    Chance = 1,
}
cacheEntry7 = {
    Type = "BeeAttack",
    Value = {2, 2},
    Resolution = 1,
    Op = "Add",
    Params = {Color = "Red"},
    Chance = 1,
}
resultData7 = {
    Type = "BeeAttack",
    Value = {2, 2},
    Resolution = 1,
    Op = "Add",
    Params = {Color = "Blue"},
    Chance = 1,
}
v4 = indexValue7

for i50, i482 in ipairs({keyName7, lookupTable7, cacheEntry7, resultData7}) do
    v4[1 + i50 - 1] = i482
end

amuletAmount7.Pool = indexValue7
connection7 = {Select = 1}
callback7 = {}
serviceRef7 = {Type = "PollenBonus", Value = {0.25, 0.3}, Op = "Add", Params = {Color = "White"}}
partData7 = {Type = "PollenBonus", Value = {0.25, 0.3}, Op = "Add", Params = {Color = "Red"}}
modelData7 = {Type = "PollenBonus", Value = {0.25, 0.3}, Op = "Add", Params = {Color = "Blue"}}
v4 = callback7

for i51, i492 in ipairs({serviceRef7, partData7, modelData7, {Type = "PollenBonus", Value = {0.08, 0.1}, Op = "Add"}}) do
    v4[1 + i51 - 1] = i492
end

connection7.Pool = callback7
position7 = {Select = 1}
cframeValue7 = {}
moduleData8 = {Type = "PollenBonus", Params = {Tag = "Blue Bomb"}, Value = {0.25, 0.3}, Op = "Add"}
configData8 = {Type = "PollenBonus", Params = {Tag = "Red Bomb"}, Value = {0.25, 0.3}, Op = "Add"}
entryData8 = {Type = "PollenBonus", Params = {Tag = "Buzz Bomb"}, Value = {0.25, 0.3}, Op = "Add"}
stateData8 = {Type = "PollenBonus", Params = {Tag = "Bomb"}, Value = {0.15, 0.15}, Op = "Add"}
v4 = cframeValue7

for i53, i502 in ipairs({
    {Type = "HoneyFromTokens", Value = {0.81, 1}, Op = "Add"},
    {Type = "BeeAttackMultiplier", Value = {0.09, 0.1}, Op = "Add"},
    moduleData8,
    configData8,
    entryData8,
    stateData8,
}) do
    v4[1 + i53 - 1] = i502
end

position7.Pool = cframeValue7
v4 = descriptionText7

for i54, i512 in ipairs({
    {
        Type = "ContainerSpace",
        Value = {200000, 300000},
        Bias = {3, 1},
        Op = "Add",
        Resolution = 25000,
    },
    {Type = "BaseProductionRate", Value = {1.2, 1.25}, Op = "Mul"},
    formattedText7,
    amount7,
    amuletAmount7,
    connection7,
    position7,
}) do
    v4[1 + i54 - 1] = i512
end

displayText7.Mods = descriptionText7
u5175["Diamond Stick Bug Amulet"] = displayText7
u5175["Supreme Stick Bug Amulet"] = {
    Group = "Stick Bug",
    Model = "Supreme Stick Bug",
    Mods = {
        {
            Type = "ContainerSpace",
            Value = {500000, 750000},
            Bias = {3, 1},
            Op = "Add",
            Resolution = 25000,
        },
        {Type = "BaseProductionRate", Value = {1.35, 1.5}, Op = "Mul"},
        {Type = "PollenBonus", Params = {Tag = "Tool"}, Value = {0.3, 0.4}, Op = "Add"},
        {
            Select = 1,
            Pool = {
                {Type = "MonsterCooldownReduction", Value = {0.15, 0.2}, Bias = {5, 1}, Op = "Add"},
                {Type = "BattleBondMultiplier", Value = {0.25, 0.4}, Op = "Add"},
                {Type = "BeeAttack", Value = {2, 3}, Resolution = 1, Op = "Add"},
            },
        },
        {
            Select = 1,
            Pool = {
                {
                    Type = "BeeAttack",
                    Value = {3, 4},
                    Resolution = 1,
                    Op = "Add",
                    Params = {Color = "Red"},
                },
                {
                    Type = "BeeAttack",
                    Value = {3, 4},
                    Resolution = 1,
                    Op = "Add",
                    Params = {Color = "Blue"},
                },
            },
        },
        {
            Select = 1,
            Pool = {
                {Type = "PollenBonus", Params = {Color = "White"}, Value = {0.45, 0.6}, Op = "Add"},
                {Type = "PollenBonus", Params = {Color = "Red"}, Value = {0.45, 0.6}, Op = "Add"},
                {Type = "PollenBonus", Params = {Color = "Blue"}, Value = {0.45, 0.6}, Op = "Add"},
                {Type = "PollenBonus", Value = {0.18, 0.25}, Op = "Add"},
            },
        },
        {
            Select = 2,
            Pool = {
                {Type = "HoneyFromTokens", Value = {1.5, 2}, Op = "Add"},
                {Type = "BeeAttackMultiplier", Value = {0.18, 0.25}, Op = "Add"},
                {Type = "PollenBonus", Params = {Tag = "Blue Bomb"}, Value = {0.45, 0.6}, Op = "Add"},
                {Type = "PollenBonus", Params = {Tag = "Red Bomb"}, Value = {0.45, 0.6}, Op = "Add"},
                {Type = "PollenBonus", Params = {Tag = "Buzz Bomb"}, Value = {0.45, 0.6}, Op = "Add"},
                {Type = "PollenBonus", Params = {Tag = "Bomb"}, Value = {0.3, 0.4}, Op = "Add"},
            },
        },
    },
}
sourceData8 = {Group = "Cog", Model = "Bronze Cog"}
targetData8 = {}
playerStats8 = {Select = 1, Pool = {{Type = "BeeAttackMultiplier", Value = {0.03, 0.06}, Op = "Add", Bias = {3, 1}}}}
amuletStats8 = {Select = 1}
itemData8 = {}
fieldData8 = {Type = "PollenBonus", Value = {0.05, 0.1}, Op = "Add", Params = {Color = "White"}}
badgeData8 = {Type = "PollenBonus", Value = {0.05, 0.1}, Op = "Add", Params = {Color = "Red"}}
amuletData8 = {Type = "PollenBonus", Value = {0.05, 0.1}, Op = "Add", Params = {Color = "Blue"}}
v4 = itemData8

for i55, i522 in ipairs({fieldData8, badgeData8, amuletData8}) do
    v4[1 + i55 - 1] = i522
end

amuletStats8.Pool = itemData8
eggData8 = {Select = 1}
upgradeData8 = {}
leaderboardData8 = {Type = "PollenBonus", Value = {0.04, 0.08}, Op = "Add", Params = {Tag = "Bubble"}}
memoryMatchData8 = {Type = "PollenBonus", Value = {0.04, 0.08}, Op = "Add", Params = {Tag = "Flame"}}
accessoryData8 = {Type = "PollenBonus", Value = {0.04, 0.08}, Op = "Add", Params = {Tag = "Bee Gather"}}
planterData8 = {Type = "PollenBonus", Value = {0.03, 0.05}, Op = "Add", Params = {Tag = "Event Bee"}}
v4 = upgradeData8

for i56, i532 in ipairs({leaderboardData8, memoryMatchData8, accessoryData8, planterData8}) do
    v4[1 + i56 - 1] = i532
end

eggData8.Pool = upgradeData8
profileData8 = {Select = 1}
displayText8 = {}
descriptionText8 = {Type = "PollenConversion", Value = {0.01, 0.02}, Op = "Add", Params = {Color = "White"}}
formattedText8 = {Type = "PollenConversion", Value = {0.01, 0.02}, Op = "Add", Params = {Color = "Red"}}
amount8 = {Type = "PollenConversion", Value = {0.01, 0.02}, Op = "Add", Params = {Color = "Blue"}}
v4 = displayText8

for i57, i542 in ipairs({descriptionText8, formattedText8, amount8}) do
    v4[1 + i57 - 1] = i542
end

profileData8.Pool = displayText8
v4 = targetData8

for i58, i552 in ipairs({
    {Type = "ContainerSpace", Value = {22500, 27500}, Op = "Add", Resolution = 500},
    playerStats8,
    amuletStats8,
    eggData8,
    profileData8,
}) do
    v4[1 + i58 - 1] = i552
end

sourceData8.Mods = targetData8
u5175["Bronze Cog Amulet"] = sourceData8
amuletAmount8 = {Group = "Cog", Model = "Silver Cog"}
indexValue8 = {}
keyName8 = {Select = 1, Pool = {{Type = "BeeAttackMultiplier", Value = {0.05, 0.08}, Op = "Add", Bias = {3, 1}}}}
lookupTable8 = {Select = 1}
cacheEntry8 = {}
resultData8 = {Type = "PollenBonus", Value = {0.1, 0.15}, Op = "Add", Params = {Color = "White"}}
connection8 = {Type = "PollenBonus", Value = {0.1, 0.15}, Op = "Add", Params = {Color = "Red"}}
callback8 = {Type = "PollenBonus", Value = {0.1, 0.15}, Op = "Add", Params = {Color = "Blue"}}
v4 = cacheEntry8

for i59, i562 in ipairs({resultData8, connection8, callback8, {Type = "PollenBonus", Value = {0.01, 0.02}, Op = "Add"}}) do
    v4[1 + i59 - 1] = i562
end

lookupTable8.Pool = cacheEntry8
serviceRef8 = {Select = 1}
partData8 = {}
modelData8 = {Type = "PollenBonus", Value = {0.1, 0.15}, Op = "Add", Params = {Tag = "Bubble"}}
position8 = {Type = "PollenBonus", Value = {0.1, 0.15}, Op = "Add", Params = {Tag = "Flame"}}
cframeValue8 = {Type = "PollenBonus", Value = {0.1, 0.15}, Op = "Add", Params = {Tag = "Bee Gather"}}
moduleData9 = {Type = "PollenBonus", Value = {0.06, 0.1}, Op = "Add", Params = {Tag = "Event Bee"}}
v4 = partData8

for i60, i572 in ipairs({modelData8, position8, cframeValue8, moduleData9}) do
    v4[1 + i60 - 1] = i572
end

serviceRef8.Pool = partData8
configData9 = {Select = 1}
entryData9 = {}
stateData9 = {Type = "PollenConversion", Value = {0.02, 0.03}, Op = "Add", Params = {Color = "White"}}
sourceData9 = {Type = "PollenConversion", Value = {0.02, 0.03}, Op = "Add", Params = {Color = "Red"}}
targetData9 = {Type = "PollenConversion", Value = {0.02, 0.03}, Op = "Add", Params = {Color = "Blue"}}
v4 = entryData9

for i61, i582 in ipairs({stateData9, sourceData9, targetData9}) do
    v4[1 + i61 - 1] = i582
end

configData9.Pool = entryData9
v4 = indexValue8

for i63, i592 in ipairs({
    {Type = "ContainerSpace", Value = {45000, 55000}, Op = "Add", Resolution = 500},
    keyName8,
    lookupTable8,
    serviceRef8,
    configData9,
}) do
    v4[1 + i63 - 1] = i592
end

amuletAmount8.Mods = indexValue8
u5175["Silver Cog Amulet"] = amuletAmount8
playerStats9 = {Group = "Cog", Model = "Gold Cog"}
amuletStats9 = {}
itemData9 = {Select = 1}
fieldData9 = {}
badgeData9 = {
    Type = "BeeAttack",
    Params = {Color = {"Red", "Colorless", "Blue"}},
    Value = {1, 1},
    Op = "Add",
    RandomizedParams = true,
}
v4 = fieldData9

for i64, i602 in ipairs({{Type = "BeeAttackMultiplier", Value = {0.08, 0.1}, Op = "Add", Bias = {3, 1}}, badgeData9}) do
    v4[1 + i64 - 1] = i602
end

itemData9.Pool = fieldData9
amuletData9 = {Select = 1}
eggData9 = {}
upgradeData9 = {Type = "PollenBonus", Value = {0.15, 0.2}, Op = "Add", Params = {Color = "White"}}
leaderboardData9 = {Type = "PollenBonus", Value = {0.15, 0.2}, Op = "Add", Params = {Color = "Red"}}
memoryMatchData9 = {Type = "PollenBonus", Value = {0.15, 0.2}, Op = "Add", Params = {Color = "Blue"}}
v4 = eggData9

for i65, i612 in ipairs({
    upgradeData9,
    leaderboardData9,
    memoryMatchData9,
    {Type = "PollenBonus", Value = {0.02, 0.03}, Op = "Add"},
}) do
    v4[1 + i65 - 1] = i612
end

amuletData9.Pool = eggData9
accessoryData9 = {Select = 1}
planterData9 = {}
profileData9 = {Type = "PollenBonus", Value = {0.15, 0.2}, Op = "Add", Params = {Tag = "Bubble"}}
displayText9 = {Type = "PollenBonus", Value = {0.15, 0.2}, Op = "Add", Params = {Tag = "Flame"}}
descriptionText9 = {Type = "PollenBonus", Value = {0.15, 0.2}, Op = "Add", Params = {Tag = "Bee Gather"}}
formattedText9 = {Type = "PollenBonus", Value = {0.08, 0.1}, Op = "Add", Params = {Tag = "Mark Ability"}}
amount9 = {Type = "PollenBonus", Value = {0.08, 0.1}, Op = "Add", Params = {Tag = "Event Bee"}}
v4 = planterData9

for i66, i622 in ipairs({profileData9, displayText9, descriptionText9, formattedText9, amount9}) do
    v4[1 + i66 - 1] = i622
end

accessoryData9.Pool = planterData9
amuletAmount9 = {Select = 1}
indexValue9 = {}
keyName9 = {Type = "PollenConversion", Value = {0.03, 0.04}, Op = "Add", Params = {Color = "White"}}
lookupTable9 = {Type = "PollenConversion", Value = {0.03, 0.04}, Op = "Add", Params = {Color = "Red"}}
cacheEntry9 = {Type = "PollenConversion", Value = {0.03, 0.04}, Op = "Add", Params = {Color = "Blue"}}
v4 = indexValue9

for i67, i632 in ipairs({keyName9, lookupTable9, cacheEntry9}) do
    v4[1 + i67 - 1] = i632
end

amuletAmount9.Pool = indexValue9
v4 = amuletStats9

for i68, i642 in ipairs({
    {Type = "ContainerSpace", Value = {90000, 110000}, Op = "Add", Resolution = 1000},
    itemData9,
    amuletData9,
    accessoryData9,
    amuletAmount9,
}) do
    v4[1 + i68 - 1] = i642
end

playerStats9.Mods = amuletStats9
u5175["Gold Cog Amulet"] = playerStats9
resultData9 = {Group = "Cog", Model = "Diamond Cog"}
connection9 = {}
callback9 = {Select = 1}
serviceRef9 = {}
partData9 = {
    Type = "BeeAttack",
    Params = {Color = {"Red", "Colorless", "Blue"}},
    Value = {1, 1},
    Op = "Add",
    RandomizedParams = true,
}
v4 = serviceRef9

for i69, i652 in ipairs({{Type = "BeeAttackMultiplier", Value = {0.09, 0.12}, Op = "Add", Bias = {3, 1}}, partData9}) do
    v4[1 + i69 - 1] = i652
end

callback9.Pool = serviceRef9
modelData9 = {Select = 1}
position9 = {}
cframeValue9 = {Type = "PollenBonus", Value = {0.2, 0.25}, Op = "Add", Params = {Color = "White"}}
moduleData10 = {Type = "PollenBonus", Value = {0.2, 0.25}, Op = "Add", Params = {Color = "Red"}}
configData10 = {Type = "PollenBonus", Value = {0.2, 0.25}, Op = "Add", Params = {Color = "Blue"}}
v4 = position9

for i70, i662 in ipairs({
    cframeValue9,
    moduleData10,
    configData10,
    {Type = "PollenBonus", Value = {0.03, 0.05}, Op = "Add"},
}) do
    v4[1 + i70 - 1] = i662
end

modelData9.Pool = position9
entryData10 = {Select = 1}
stateData10 = {}
sourceData10 = {Type = "PollenBonus", Value = {0.2, 0.25}, Op = "Add", Params = {Tag = "Bubble"}}
targetData10 = {Type = "PollenBonus", Value = {0.2, 0.25}, Op = "Add", Params = {Tag = "Flame"}}
playerStats10 = {Type = "PollenBonus", Value = {0.2, 0.25}, Op = "Add", Params = {Tag = "Bee Gather"}}
amuletStats10 = {Type = "PollenBonus", Value = {0.1, 0.15}, Op = "Add", Params = {Tag = "Mark Ability"}}
itemData10 = {Type = "PollenBonus", Value = {0.1, 0.15}, Op = "Add", Params = {Tag = "Event Bee"}}
v4 = stateData10

for i71, i672 in ipairs({sourceData10, targetData10, playerStats10, amuletStats10, itemData10}) do
    v4[1 + i71 - 1] = i672
end

entryData10.Pool = stateData10
fieldData10 = {
    Select = 1,
    Pool = {
        {Type = "SuperCritPower", Value = {0.1, 0.15}, Op = "Add"},
        {Type = "HoneyFromTokens", Value = {0.25, 0.5}, Op = "Add"},
        {Type = "NectarMultiplier", Value = {0.05, 0.05}, Op = "Add"},
        {Type = "AbilityTokenLifespan", Value = {0.05, 0.05}, Op = "Add"},
    },
}
badgeData10 = {Select = 1}
amuletData10 = {}
eggData10 = {Type = "PollenConversion", Value = {0.04, 0.05}, Op = "Add", Params = {Color = "White"}}
upgradeData10 = {Type = "PollenConversion", Value = {0.04, 0.05}, Op = "Add", Params = {Color = "Red"}}
leaderboardData10 = {Type = "PollenConversion", Value = {0.04, 0.05}, Op = "Add", Params = {Color = "Blue"}}
v4 = amuletData10

for i73, i682 in ipairs({eggData10, upgradeData10, leaderboardData10}) do
    v4[1 + i73 - 1] = i682
end

badgeData10.Pool = amuletData10
v4 = connection9

for i74, i692 in ipairs({
    {Type = "ContainerSpace", Value = {125000, 175000}, Op = "Add", Resolution = 2500},
    callback9,
    modelData9,
    entryData10,
    fieldData10,
    badgeData10,
}) do
    v4[1 + i74 - 1] = i692
end

resultData9.Mods = connection9
u5175["Diamond Cog Amulet"] = resultData9
memoryMatchData10 = {Group = "Cog", Model = "Supreme Cog"}
accessoryData10 = {}
planterData10 = {Select = 1}
profileData10 = {}
displayText10 = {
    Type = "BeeAttack",
    Params = {Color = {"Red", "Colorless", "Blue"}},
    Value = {1, 2},
    Resolution = 1,
    Op = "Add",
    RandomizedParams = true,
}
v4 = profileData10

for i75, i702 in ipairs({{Type = "BeeAttackMultiplier", Value = {0.1, 0.15}, Op = "Add", Bias = {3, 1}}, displayText10}) do
    v4[1 + i75 - 1] = i702
end

planterData10.Pool = profileData10
descriptionText10 = {Select = 1}
formattedText10 = {}
amount10 = {Type = "PollenBonus", Value = {0.25, 0.3}, Op = "Add", Params = {Color = "White"}}
amuletAmount10 = {Type = "PollenBonus", Value = {0.25, 0.3}, Op = "Add", Params = {Color = "Red"}}
indexValue10 = {Type = "PollenBonus", Value = {0.25, 0.3}, Op = "Add", Params = {Color = "Blue"}}
v4 = formattedText10

for i76, i712 in ipairs({amount10, amuletAmount10, indexValue10, {Type = "PollenBonus", Value = {0.06, 0.1}, Op = "Add"}}) do
    v4[1 + i76 - 1] = i712
end

descriptionText10.Pool = formattedText10
keyName10 = {Select = 1}
lookupTable10 = {}
cacheEntry10 = {Type = "PollenBonus", Value = {0.25, 0.3}, Op = "Add", Params = {Tag = "Bubble"}}
resultData10 = {Type = "PollenBonus", Value = {0.25, 0.3}, Op = "Add", Params = {Tag = "Flame"}}
connection10 = {Type = "PollenBonus", Value = {0.25, 0.3}, Op = "Add", Params = {Tag = "Bee Gather"}}
callback10 = {Type = "PollenBonus", Value = {0.15, 0.2}, Op = "Add", Params = {Tag = "Mark Ability"}}
serviceRef10 = {Type = "PollenBonus", Value = {0.15, 0.2}, Op = "Add", Params = {Tag = "Event Bee"}}
v4 = lookupTable10

for i77, i722 in ipairs({cacheEntry10, resultData10, connection10, callback10, serviceRef10}) do
    v4[1 + i77 - 1] = i722
end

keyName10.Pool = lookupTable10
v4 = {Select = 1}
v5 = {}
v9 = {Type = "AbilityTokenLifespan"}
local v10 = {0.05, 0.1}
v9.Value = v10
v9.Op = "Add"
v5[1] = {Type = "SuperCritPower", Value = {0.15, 0.25}, Op = "Add"}
v5[2] = {Type = "HoneyFromTokens", Value = {0.5, 0.75}, Op = "Add"}
v5[3] = {Type = "NectarMultiplier", Value = {0.05, 0.05}, Op = "Add"}
v5[4] = v9
v4.Pool = v5
partData10 = v4
modelData10 = {Select = 1}
position10 = {}
cframeValue10 = {Type = "PollenConversion", Value = {0.04, 0.05}, Op = "Add", Params = {Color = "White"}}
moduleData11 = {Type = "PollenConversion", Value = {0.04, 0.05}, Op = "Add", Params = {Color = "Red"}}
configData11 = {Type = "PollenConversion", Value = {0.04, 0.05}, Op = "Add", Params = {Color = "Blue"}}
v4 = position10

for i78, i732 in ipairs({cframeValue10, moduleData11, configData11}) do
    v4[1 + i78 - 1] = i732
end

modelData10.Pool = position10
v4 = accessoryData10

for i79, i742 in ipairs({
    {Type = "ContainerSpace", Value = {200000, 250000}, Op = "Add", Resolution = 5000},
    planterData10,
    descriptionText10,
    keyName10,
    partData10,
    modelData10,
}) do
    v4[1 + i79 - 1] = i742
end

memoryMatchData10.Mods = accessoryData10
u5175["Supreme Cog Amulet"] = memoryMatchData10

if true then
    local v11
    require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Utils")):WaitForChild("Welder"))

    for k3, i752 in pairs(u5175) do
        v1 = script:FindFirstChild("Icons")
        v10 = v1 and v1:FindFirstChild(k3)

        if not v10 then
            v11 = v1 and v1:FindFirstChild("Bronze Ant Amulet")
            i752.Icon = v11 and v11.Texture or ""
        else
            i752.Icon = v10.Texture
        end

        for i80, i762 in ipairs(i752.Mods) do
            if i762.Select ~= nil then
                for i81, i772 in ipairs(i762.Pool) do
                    i772.Src = k3
                    i772.Stack = "Refresh"
                    i772.Transient = true
                end
            else
                i762.Src = k3
                i762.Stack = "Refresh"
                i762.Transient = true
            end
        end

        ;(require(((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Progression")):WaitForChild("Buffs")))).AddType({
            Name = k3,
            Stack = "Refresh",
            Mute = true,
            Equip = true,
            Color = Color3.fromRGB(0, 241, 255),
            Icon = i752.Icon,
            DisplayPermanent = true,
            BackgroundTransparency = 1,
            Mods = {},
        })

        if not i752.Icon then
            i752.Icon = "http://www.roblox.com/asset/?id=400591438"
        end
    end
end

local RandomBias = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("RandomBias"))

function u5174.InitiateModels() -- Line: 3030; upvalues: u5175 (val)
    local Forward, Model_2, Part, PrimaryPart, Rotate, Rotate_2, Unit, Value, v1, v2, v3, v4, v5, v6
    local v7 = {}

    for k, v in pairs(u5175) do
        v5 = script.Models:FindFirstChild(v.Model)

        if not v5 then
            v5 = Instance.new("Model")
            v5.Name = v.Model
            v5.Parent = script.Models
        end

        if not v5:IsA("Model") then
            Model_2 = Instance.new("Model")
            Model_2.Name = v5.Name
            Model_2.Parent = script.Models

            for i, i2 in ipairs(v5:GetChildren()) do
                i2.Parent = Model_2
            end

            v5:Destroy()

            v5 = Model_2
        end

        if not v5:FindFirstChildWhichIsA("BasePart") then
            Part = Instance.new("Part")
            Part.Name = "Star"
            Part.Shape = Enum.PartType.Ball
            Part.Size = Vector3.new(1.5, 1.5, 1.5)
            Part.Anchored = false
            Part.CanCollide = false
            Part.Parent = v5
        end

        if not v7[v5] then
            v7[v5] = true

            if not v5:FindFirstChild("Rotate") then
                v6 = nil
            else
                Rotate = v5.Rotate
                Value = Rotate.Value

                Rotate:Destroy()

                v6 = Instance.new("CFrameValue")
                v6.Name = "Rotate"
                v6.Value = CFrame.Angles(Value.X, Value.Y, Value.Z)
                v6.Parent = v5
            end

            PrimaryPart = v5:IsA("Model") and v5.PrimaryPart or v5:FindFirstChildWhichIsA("BasePart")

            if PrimaryPart and not v5.PrimaryPart then
                v5.PrimaryPart = PrimaryPart
            end

            Forward = PrimaryPart and PrimaryPart:FindFirstChild("Forward")

            if Forward then
                Unit = Forward.Position.Unit
                v2, v3, v4 = CFrame.new(Vector3.new(0, 0, 0), Unit):toEulerAnglesXYZ()
                v1 = v6 or Instance.new("CFrameValue")
                v1.Name = "Rotate"
                v1.Value = CFrame.Angles(v2, v3, v4)
                v1.Parent = v5
            end

            if v.Group == "Cog" then
                Rotate_2 = v5:FindFirstChild("Rotate") or Instance.new("CFrameValue")
                Rotate_2.Name = "Rotate"
                Rotate_2.Value = CFrame.Angles(1.5707963267948966, 0, 0)
                Rotate_2.Parent = v5
            end

            require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Utils")):WaitForChild("Welder"))(
                v5,
                {Anchored = false, CanCollide = false, Lightweight = true}
            )

            if PrimaryPart then
                v6 = Instance.new("BodyPosition", PrimaryPart)
                v6.D = 200
                v6.MaxForce = Vector3.new(30, 30, 30)
                v6.P = 1000
                v6 = Instance.new("BodyGyro", PrimaryPart)
                v6.D = 200
                v6.MaxTorque = Vector3.new(40, 40, 40)
                v6.P = 1000
            end
        end
    end
end

function u5174.GetTypeDef(a1) -- Line: 3112; upvalues: u5175 (val)
    return u5175[a1]
end

function u5174.GetGroup(a1) -- Line: 3116; upvalues: u5175 (val)
    local v1 = u5175[a1]

    if v1 then
        return v1.Group
    end

    return nil
end

function u5174.Generate(a1, a2, a3, a4) -- Line: 3125; upvalues: u5175 (val), RandomBias (val), StatModifiers (val)
    local Bias, v1, v2, v3, v4
    local v5 = u5175[a1]

    if not v5 then
        return nil
    end

    local u164 = a2 or 0
    local u8 = {}

    local function descriptionText11(a1) -- Line: 3133; upvalues: a4 (val), u164 (val), u8 (val)
        local Select, v1, v2, v3, v4, v5

        if not a1.Select then
            table.insert(u8, a1)
            return
        end

        if not a1.Chance then
            Select = a1.Select

            if typeof(Select) == "function" then
                Select = Select(a4, u164)
            end

            v1 = {}

            for i, v in ipairs(a1.Pool) do
                table.insert(v1, v)
            end

            v2 = 0

            while v2 < Select do
                v3 = math.random(#v1)
                v4 = v1[v3]

                if not v4.RandomizedParams then
                    v5 = v4
                else
                    v5 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("DeepCopy"))(v4)

                    for k, i2 in pairs(v5) do
                        v5[k] = i2
                    end

                    for k2, j in pairs(v4.Params) do
                        v5.Params[k2] = j[math.random(#j)]
                    end
                end

                table.remove(v1, v3)
                table.insert(u8, v5)

                v2 = v2 + 1
            end
        elseif math.random() < a1.Chance then
            Select = a1.Select

            if typeof(Select) == "function" then
                Select = Select(a4, u164)
            end

            v1 = {}

            for i3, k3 in ipairs(a1.Pool) do
                table.insert(v1, k3)
            end

            v2 = 0

            while v2 < Select do
                v3 = math.random(#v1)
                v4 = v1[v3]

                if not v4.RandomizedParams then
                    v5 = v4
                else
                    v5 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("DeepCopy"))(v4)

                    for k4, n in pairs(v5) do
                        v5[k4] = n
                    end

                    for k5, m in pairs(v4.Params) do
                        v5.Params[k5] = m[math.random(#m)]
                    end
                end

                table.remove(v1, v3)
                table.insert(u8, v5)

                v2 = v2 + 1
            end
        end
    end

    for i, v in ipairs(v5.Mods) do
        descriptionText11(v)
    end

    local v6 = {}
    local v7, v8 = a1, a3

    for i2, i3 in ipairs(u8) do
        if not i3.Chance then
            v2 = #i3.Value

            if not (v2 > 1) then
                v1 = i3.Value[1]
            else
                v5 = i3.Value[1]
                v2 = i3.Value[2]

                if not i3.LinearWithQuality then
                    Bias = i3.Bias or {1, 1}
                    v4 = Bias[2] * u164 / math.max(1, Bias[1] * (1 - u164))
                    v3 = RandomBias(v5, v2, v5 + (v2 - v5) * v4, 1)
                else
                    v3 = v5 + (v2 - v5) * math.min(1, u164 / i3.LinearWithQuality)
                end

                v2 = i3.Resolution or 0.01
                v1 = math.floor(v3 / v2 + 0.5) * v2
            end
        elseif not (math.random() < i3.Chance) then
            v1 = 0
        else
            v2 = #i3.Value

            if not (v2 > 1) then
                v1 = i3.Value[1]
            else
                v5 = i3.Value[1]
                v2 = i3.Value[2]

                if not i3.LinearWithQuality then
                    Bias = i3.Bias or {1, 1}
                    v4 = Bias[2] * u164 / math.max(1, Bias[1] * (1 - u164))
                    v3 = RandomBias(v5, v2, v5 + (v2 - v5) * v4, 1)
                else
                    v3 = v5 + (v2 - v5) * math.min(1, u164 / i3.LinearWithQuality)
                end

                v2 = i3.Resolution or 0.01
                v1 = math.floor(v3 / v2 + 0.5) * v2
            end
        end

        if v1 ~= 0 then
            v2 = StatModifiers.Clone(i3)
            v2.Bias = nil
            v2.Resolution = nil
            v2.Value = v1

            table.insert(v6, v2)
        end
    end

    local v9 = {Type = v7, Mods = v6}

    if v8 then
        v9.Category = "Amulet"
    end

    return v9
end

function u5174.Test(a1) -- Line: 3222; upvalues: u5174 (val)
    local v1 = u5174.Generate("Diamond Ant Pendant", 1)
    require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Progression")):WaitForChild("Buffs")).Apply("Diamond Ant Pendant", a1, v1)
end

function u5174.Give() -- Line: 3227
end

function u5174.ModsDescription(a1) -- Line: 3228; upvalues: StatModifiers (val)
    local v1
    local v2 = ""

    for i, v in ipairs(a1.Mods) do
        v1 = StatModifiers.Description(v)

        if v1 and v1 ~= "nil" then
            v2 = v2 .. "\n" .. v1
        end
    end

    return v2
end

function u5174.Init(a1, a2) -- Line: 3239
    local Pendant = a2.Pendant

    if not Pendant then
        a2.Pendant = {Type = "None", Mods = {}}
    end

    if Pendant.Type ~= "None" then
        require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Progression")):WaitForChild("Buffs")).Apply(Pendant.Type, a1, Pendant.Mods)
    end
end

function u5174.Exists(a1) -- Line: 3252; upvalues: u5175 (val)
    return u5175[a1] ~= nil
end

function u5174.CreateModel(a1) -- Line: 3256; upvalues: u5175 (val)
    local v1 = u5175[a1]

    if not v1 then
        print("Theres no amulet of type " .. amuletStatsRef1)
        return nil
    end

    local v2 = script.Models:FindFirstChild(v1.Model)

    if v2 and v2:IsA("Model") then
        return v2:Clone()
    end

    print("theres no model of type " .. v1.Model)

    return nil
end

return u5174