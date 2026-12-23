--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Game.BeesAndHive.BeeTypes
-- Decompile time: 17.07 ms

local Basic, Basic_2, Basic_3, GatherAmount, err_2, success_2, v1, v2, v3, v4, v5, v6, v7, v8, v9
local u3697 = {"Common", "Rare", "Epic", "Legendary", "Mythic", "Event"}
local u3701 = {}
local u3705 = {}
local v10 = {
    Common = Color3.fromRGB(160, 95, 53),
    Rare = Color3.fromRGB(159, 159, 159),
    Epic = Color3.fromRGB(229, 207, 56),
    Legendary = Color3.fromRGB(33, 255, 172),
    Mythic = Color3.fromRGB(242, 129, 255),
    Event = Color3.fromRGB(130, 255, 100),
}

for i, v in ipairs(u3697) do
    v9 = script:FindFirstChild("Color" .. v)

    if not v9 then
        v1 = v10[v] or Color3.fromRGB(255, 255, 255)
        u3701[v] = v1
    else
        u3701[v] = v9.Value
    end
end

local u3709 = {}
u3709.None = Color3.fromRGB(230, 235, 238)
u3709.Red = Color3.fromRGB(234, 75, 71)
u3709.Blue = Color3.fromRGB(91, 159, 237)
local u3713 = {"None", "Red", "Blue"}
local v11 = {
    Black = Color3.fromRGB(27, 42, 53),
    Yellow = Color3.fromRGB(229, 207, 56),
    Grey = Color3.fromRGB(159, 159, 159),
    White = Color3.fromRGB(241, 241, 241),
    LionOrange = Color3.fromRGB(229, 178, 56),
    TabbyOrange = Color3.fromRGB(249, 157, 39),
    TabbyBrown = Color3.fromRGB(100, 73, 38),
    RagePeach = Color3.fromRGB(231, 167, 105),
    Maroon = Color3.fromRGB(157, 41, 22),
    Blue = Color3.fromRGB(59, 142, 209),
    Red = Color3.fromRGB(243, 73, 45),
    DarkBlue = Color3.fromRGB(59, 94, 157),
    LightBlue = Color3.fromRGB(175, 215, 246),
    Green = Color3.fromRGB(50, 190, 78),
    Teal = Color3.fromRGB(33, 255, 172),
    Pink = Color3.fromRGB(242, 129, 255),
    BabyBlue = Color3.fromRGB(136, 220, 232),
    BearBrown = Color3.fromRGB(160, 95, 53),
}
local u3799 = {}

function u3705.GetSpecialDiscoveryTypes() -- Line: 57; upvalues: u3799 (val)
    return u3799
end

local Description = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Effects")):WaitForChild("FlameReference")).Description
local v12 = {
    ["Gathering Bubbles"] = "<stroke color=\"#1b2a35\" joins=\"round\" thickness=\"1.5\" transparency=\"0\"><font color=\"#f5e264\">[ Passive: Gathering Bubbles ]</font></stroke>\n35% chance (50% if Gifted) to spawn a Bubble when gathering. If any player touches it, it pops, collecting [4 Red / 6 White / 8 Blue] pollen (+5% per bee's level, +15% per Gifted Blue Bee type in your hive) from 29 nearby flowers and causing them to replenish.",
    ["Gathering Bubbles+"] = "<stroke color=\"#1b2a35\" joins=\"round\" thickness=\"1.5\" transparency=\"0\"><font color=\"#f5e264\">[ Passive: Gathering Bubbles+ ]</font></stroke>\n65% chance (85% if Gifted) to spawn a Bubble when gathering. If any player touches it, it pops, collecting [4 Red / 6 White / 8 Blue] pollen (+5% per bee's level, +15% per Gifted Blue Bee type in your hive) from 29 nearby flowers and causing them to replenish.",
    ["Gathering Flames"] = "<stroke color=\"#1b2a35\" joins=\"round\" thickness=\"1.5\" transparency=\"0\"><font color=\"#f5e264\">"
        .. "[ Passive: Gathering Flames ]"
            .. "</font></stroke>"
                .. "\n35% chance (50% if Gifted) to spawn a Flame when gathering. " .. Description,
    ["Gathering Flames+"] = "<stroke color=\"#1b2a35\" joins=\"round\" thickness=\"1.5\" transparency=\"0\"><font color=\"#f5e264\">"
        .. "[ Passive: Gathering Flames+ ]"
            .. "</font></stroke>"
                .. "\n55% chance (75% if Gifted) to spawn a Flame when gathering. " .. Description,
    ["Steam Engine"] = "<stroke color=\"#1b2a35\" joins=\"round\" thickness=\"1.5\" transparency=\"0\"><font color=\"#f5e264\">[ Passive: Steam Engine ]</font></stroke>\nThis bee's movespeed and gather speed dramatically increase by up to 100% with Flame Heat.",
    ["Fuzzy Coat"] = "<stroke color=\"#1b2a35\" joins=\"round\" thickness=\"1.5\" transparency=\"0\"><font color=\"#f5e264\">[ Passive: Fuzzy Coat ]</font></stroke>\nThis bee may pollinate up to 5 nearby flowers (9 if Gifted) every time it gathers. Pollinated flowers are temporarily upgraded to grant and store more pollen and grow faster. Lower tier flowers have a higher chance of being pollinated.",
    ["Balloon Enthusiast"] = "<stroke color=\"#1b2a35\" joins=\"round\" thickness=\"1.5\" transparency=\"0\"><font color=\"#f5e264\">[ Passive: Balloon Enthusiast ]</font></stroke>\nWhen converting from Balloons, this bee has x3 convert amount. Additionally, this bee's base attack scales up to x3 with Balloon Blessing.",
    ["Shimmering Honey"] = "<stroke color=\"#1b2a35\" joins=\"round\" thickness=\"1.5\" transparency=\"0\"><font color=\"#f5e264\">[ Passive: Shimmering Honey ]</font></stroke>\nWhen converting at the hive, this bee grants 25% bonus honey (+2.5% per lvl). This bonus is doubled if Gifted.",
    Sniper = "<stroke color=\"#1b2a35\" joins=\"round\" thickness=\"1.5\" transparency=\"0\"><font color=\"#f5e264\">[ Passive: Sniper ]</font></stroke>\nIn battle, this bee uses slow long ranged shots that are more accurate and deal x2 damage. The accuracy is calculated as if the bee was 1 level higher (2 if Gifted), and it can never be below 5%. If the shot is a Critical Hit, the reload time after shots is reduced by half. If it's a Super-Crit, it's reduced by 75%.",
    ["Nectar Lover"] = "<stroke color=\"#1b2a35\" joins=\"round\" thickness=\"1.5\" transparency=\"0\"><font color=\"#f5e264\">[ Passive: Nectar Lover ]</font></stroke>\nThis bee is twice as likely to sip Nectar from Planters. When it does, it gathers twice as much Nectar.",
    ["Drive Expansion"] = "<stroke color=\"#1b2a35\" joins=\"round\" thickness=\"1.5\" transparency=\"0\"><font color=\"#f5e264\">[ Passive: Drive Expansion ]</font></stroke>\nUsing a Drive <stroke color=\"#1b2a35\" joins=\"round\" thickness=\"1.5\" transparency=\"0\"><font color=\"#f5e264\"> while this bee is active in Robo Bear's Challenge </font></stroke> permanently enhances the bee, increasing the Corruption of its abilities and granting it stats. Additionally, it Corrupts the field you're standing in by an amount proportional to the number of flowers that match the Drive's color (Glitched Drives corrupt all fields equally). The stats gained per Drive are:\n\n- Red Drive: +0.03 Attack\n- Blue Drive: +2 Convert Amount\n- White Drive: +0.25 Gather Amount\n- Glitched Drive: +0.05% Ability Rate\n\n• Every 10 Glitched Drive Enhancements also grants a Hive Bonus of 0.03% Ability Duplication Chance.\n\n• Digital Bee can be enhanced with up to 500 of each type of Drive. You can view the number of enhancements by clicking on Digital Bee's hive slot.\n\n• Upon maxing out with all 2000 Drives, Digital Bee gains +10 movespeed, and its Ability Duplication Chance Hive Bonus is increased by 0.5%.",
    ["Combined Forces"] = "<stroke color=\"#1b2a35\" joins=\"round\" thickness=\"1.5\" transparency=\"0\"><font color=\"#f5e264\">[ Passive: Combined Forces ]</font></stroke>\nBeing the symbol of all colors in unison, Crimbolt Bee grants +20% Instant Red Conversion, +20% Instant Blue Conversion, +20% Instant White Conversion, +5% Critical Chance, +100% Critical Power, +5% Honey Per Pollen, and +35% Defense Piercing while active in your hive.",
    Trio = "<stroke color=\"#1b2a35\" joins=\"round\" thickness=\"1.5\" transparency=\"0\"><font color=\"#f5e264\">[ Gifted Passive: Trio ]</font></stroke>\nWhile gathering, Gifted Crimbolt Bee independently has a 33% chance every 4.5 seconds to spawn Red Boost, Blue Boost, and White Boost together. This does not replace or reduce any of its other ability chances.",
}

local function mortarHeader(a1) -- Line: 79
    return "<stroke color=\"#1b2a35\" joins=\"round\" thickness=\"1.5\" transparency=\"0\"><font color=\"#f5e264\">[ "
        .. a1 .. " ]</font></stroke>\n"
end

v12["Mortar Shell"] = "<stroke color=\"#1b2a35\" joins=\"round\" thickness=\"1.5\" transparency=\"0\"><font color=\"#f5e264\">[ Passive: Mortar Shell ]</font></stroke>\nThis bee never gathers pollen or makes honey. Instead, it hovers high above the field and fires a mortar shell every 9 seconds, usually aimed at one of your bees in the field, collecting 30 pollen (+10% per level) from 29 flowers. Shells are boosted by Bomb Combo. Each flower hit has a 2% chance (+0.1% per level, +2% if Gifted) to spawn a Flame, and each shell has a 1% chance (+0.5% if Gifted) to degrow the flowers where it lands. Each bee caught in the blast instantly converts 5% of its pollen."
v12["Scorching Shells"] = "<stroke color=\"#1b2a35\" joins=\"round\" thickness=\"1.5\" transparency=\"0\"><font color=\"#f5e264\">[ Passive: Scorching Shells ]</font></stroke>\nIn battle, this bee fires mortar shells at enemies that explode on impact, dealing 50% damage to other enemies within 15 studs. Each hit has a 10% chance (15% if Gifted) to set the enemy on fire, dealing 50% of this bee's attack every second for 5 seconds. Enemies cannot be set on fire again until 10 seconds after the burn ends."
v12["Mortar Steam Engine"] = "<stroke color=\"#1b2a35\" joins=\"round\" thickness=\"1.5\" transparency=\"0\"><font color=\"#f5e264\">[ Passive: Steam Engine ]</font></stroke>\nThis bee's movespeed increases by up to 50% and its fire rate increases by up to 25% with Flame Heat."
v12.Sluggish = "<stroke color=\"#1b2a35\" joins=\"round\" thickness=\"1.5\" transparency=\"0\"><font color=\"#f5e264\">[ Passive: Sluggish ]</font></stroke>\nMovespeed buffs are 50% less effective on this bee."
v12["Inspiring Shell"] = "<stroke color=\"#1b2a35\" joins=\"round\" thickness=\"1.5\" transparency=\"0\"><font color=\"#f5e264\">[ Gifted Passive: Inspiring Shell ]</font></stroke>\nWhen Gifted, this bee has the same chance as other bees to generate Inspire. When it does, it immediately fires an extra bomb-sized shell regardless of cooldown, collecting 15 pollen (+5% per level) from 13 flowers. This shell grants Inspire and pollinates flowers like a Fuzz Bomb, but never spawns Flames."
v9 = {}
v9.GatherTime = 4
v9.GatherAmount = 10
v9.GatherRange = 16
v9.HoneyProductionTime = 4
v9.HoneyProductionAmount = 80
v9.SleepTime = 15
v9.Description = "An ordinary bee. Well rounded and hard working!"
v9.Rarity = "Common"
v9.FaceTexture = "rbxgameasset://Images/BeeFace1 (1)"
v9.AttackPower = 1
v9.AttackMultiplier = 1
v9.AttackDelay = 0.5
v9.MaxEnergy = 20
v9.Movespeed = 14
v9.AbilityRate = 1
v9.ColorType = "None"
v9.FaceColor = v11.White
v9.Stripped = true
v9.WhiteGatherBonus = 1
v9.RedGatherBonus = 1
v9.BlueGatherBonus = 1
v9.CriticalChance = 0
v9.SuperCritChance = 0
v9.InstantConversion = 0
v9.GatherBubbleChance = 0
v9.GatherFlameSpireChance = 0
v9.GatherPollinateChance = 0
v9.PlanterVisitMultiplier = 1
v9.PlanterNectarMultiplier = 1
v9.PlanterGrowthMultiplier = 1
v9.GatherPowers = {White = 10, Red = 10, Blue = 10}
v9.Tastes = {
    Fields = {Likes = {"Clover Field", "Sunflower Field", "Mountain Top Field"}, Hates = {"Spider Field"}},
    Treats = {Likes = {"SunflowerSeed"}},
}
v9.Bonuses = {}
v9.BonusesDesc = ""
v9.Abilities = {{"Inspire", 1}}
v9.PassiveAbilityDescriptions = {}
v9.PassivePerks = nil
v9.GiftedBonuses = {}
v9.GiftedPerk = nil
v9.GiftedPerks = nil
v9.GiftedPerkDesc = "x1.2 Pollen"
v9.HiveConvertBonusHoney = 0
v9.HiveConvertBonusHoneyPerLvl = 0
v9.BalloonConvertMul = 1
v9.BalloonConvertBonusHoney = 0
local u3733 = {}
u3733.Basic = {
    ID = 1,
    StripeColor = Color3.fromRGB(229, 207, 56),
    GiftedPerk = {Type = "PollenBonus", Value = 1.2, Op = "Mul"},
    Abilities = {},
}
u3733.Bomber = {
    Description = "This crafty bee makes bombs which collect pollen from all nearby flowers.",
    FaceTexture = "rbxgameasset://Images/BeeFaceBomber",
    ID = 2,
    Rarity = "Rare",
    StripeColor = v11.Black,
    Bonuses = {Movespeed = {Mul = 1.1}, HoneyProductionAmount = {Add = 40}, AttackPower = {Add = 1}},
    BonusesDesc = "+10% Movespeed, +40 Convert Amount, +1 Attack",
    GiftedPerk = {Type = "PollenBonus", Value = 1.1, Op = "Mul", Params = {Tag = "Bomb"}},
    GiftedPerkDesc = "x1.1 Bomb Pollen",
    Abilities = {{"Buzz Bomb", 1}},
    Tastes = {
        Fields = {Likes = {"Dandelion Field", "Cactus Field"}, Hates = {"Pumpkin Patch"}},
        Treats = {Likes = {"SunflowerSeed"}},
    },
}
u3733.Rascal = {
    Description = "A mischevious bee who moves quick and hits hard. Keep an eye out on this one!",
    FaceTexture = "rbxgameasset://Images/rascal",
    Rarity = "Rare",
    ColorType = "Red",
    ID = 3,
    FaceColor = v11.Red,
    StripeColor = v11.Red,
    Bonuses = {Movespeed = {Mul = 1.15}, AttackPower = {Add = 2}},
    BonusesDesc = "+15% Movespeed, +2 Attack",
    GiftedPerk = {Type = "PollenBonus", Value = 1.25, Op = "Mul", Params = {Tag = "Red Bomb"}},
    GiftedPerkDesc = "x1.25 Red Bomb Pollen",
    Abilities = {{"Red Bomb", 1}},
    Tastes = {
        Fields = {Likes = {"Rose Field", "Mushroom Field"}, Hates = {"Pine Tree Forest"}},
        Treats = {Likes = {"Strawberry"}},
    },
}
u3733.Bumble = {
    Description = "A mellow fellow who moves a little slow, but works harder and longer than others.",
    FaceTexture = "rbxgameasset://Images/BeeFaceBumble",
    Rarity = "Rare",
    ColorType = "Blue",
    FaceColor = v11.Blue,
    StripeColor = v11.Blue,
    ID = 4,
    Bonuses = {MaxEnergy = {Mul = 2}, GatherAmount = {Add = 8}, Movespeed = {Mul = 0.75}},
    BonusesDesc = "+100% Energy, +8 Gather Amount, -25% Movespeed",
    GiftedPerk = {Type = "ContainerSpaceMultiplier", Value = 1.1, Op = "Mul"},
    GiftedPerkDesc = "x1.1 Capacity",
    Abilities = {{"Blue Bomb", 1}},
    Tastes = {
        Fields = {Likes = {"Blue Flower Field", "Stump Field"}, Hates = {"Mushroom Field"}},
        Treats = {Likes = {"Blueberry"}},
    },
}
u3733.Cool = {
    Description = "A sarcastic bee who's a little better than the others. Sometimes boosts pollen from Blue flowers.",
    FaceTexture = "rbxgameasset://Images/cool",
    Rarity = "Rare",
    ColorType = "Blue",
    BodyColor = v11.DarkBlue,
    FaceColor = v11.LightBlue,
    StripeColor = v11.Blue,
    ID = 5,
    Bonuses = {GatherTime = {Mul = 0.75}, HoneyProductionAmount = {Add = 40}, AttackPower = {Add = 1}},
    BonusesDesc = "+25% Gather Speed, +40 Convert Amount, +1 Attack",
    GiftedPerk = {Type = "PollenBonus", Value = 1.1, Op = "Mul", Params = {Color = "Blue"}},
    GiftedPerkDesc = "x1.1 Blue Pollen",
    Abilities = {{"Blue Boost", 1}},
    Tastes = {
        Fields = {Likes = {"Bamboo Field", "Pine Tree Forest"}, Hates = {"Strawberry Field"}},
        Treats = {Likes = {"Blueberry"}},
    },
}
u3733.Brave = {
    Description = "This loyal bee will do anything to protect its owner.",
    FaceTexture = "rbxgameasset://Images/BeeFaceBrave",
    Rarity = "Rare",
    BodyColor = v11.Grey,
    FaceColor = v11.Black,
    StripeColor = v11.White,
    ID = 6,
    Bonuses = {
        Movespeed = {Mul = 1.2},
        MaxEnergy = {Mul = 1.5},
        HoneyProductionAmount = {Add = 120},
        AttackPower = {Add = 5},
    },
    BonusesDesc = "+20% Movespeed, +50% Energy, +120 Convert Amount, +5 Attack",
    GiftedPerk = {Type = "BeeAttack", Value = 1, Op = "Add"},
    GiftedPerkDesc = "+1 Bee Attack",
    Abilities = {},
    Tastes = {
        Fields = {Likes = {"Spider Field", "Clover Field"}, Hates = {"Dandelion Field"}},
        Treats = {Likes = {"Pineapple"}, Hates = {"Blueberry"}},
    },
}
u3733.Hasty = {
    Description = "A quick bee who always zips arounds. Sometimes it even makes YOU move faster.",
    FaceTexture = "rbxgameasset://Images/hasty",
    Rarity = "Rare",
    BodyColor = v11.White,
    FaceColor = v11.Black,
    StripeColor = v11.Yellow,
    ID = 7,
    Bonuses = {Movespeed = {Mul = 1.4}, GatherTime = {Mul = 0.75}, HoneyProductionTime = {Mul = 0.75}},
    BonusesDesc = "+40% Movespeed, +25% Gather and Convert Speed",
    GiftedPerk = {Type = "PlayerMovespeed", Value = 1.15, Op = "Mul"},
    GiftedPerkDesc = "+15% Player Movespeed",
    Abilities = {{"Haste", 1}},
    Tastes = {
        Fields = {Likes = {"Sunflower Field", "Cactus Field"}, Hates = {"Pumpkin Patch", "Stump Field"}},
        Treats = {Likes = {"Pineapple"}, Hates = {"Strawberry"}},
    },
}
u3733.Rad = {
    Description = "A stylish bee with a taste for red flowers. Everyone wants to be this bee.",
    FaceTexture = "rbxgameasset://Images/rad",
    Rarity = "Rare",
    ColorType = "Red",
    FaceColor = v11.Maroon,
    StripeColor = v11.Maroon,
    ID = 8,
    Bonuses = {HoneyProductionTime = {Mul = 0.75}, GatherAmount = {Add = 3}},
    BonusesDesc = "+25% Convert Speed, +3 Gather Amount",
    GiftedPerk = {Type = "PollenBonus", Value = 1.1, Op = "Mul", Params = {Color = "Red"}},
    GiftedPerkDesc = "x1.1 Red Pollen",
    Abilities = {{"Red Boost", 1}},
    Tastes = {
        Fields = {Likes = {"Rose Field", "Mushroom Field"}, Hates = {"Pine Tree Forest"}},
        Treats = {Likes = {"Strawberry"}, Hates = {"Blueberry"}},
    },
}
u3733.Looker = {
    Description = "This silent bee is always watching and gaining valuable insights.",
    Rarity = "Rare",
    StripeColor = v11.Black,
    ID = 9,
    PrecoloredFace = true,
    Bonuses = {HoneyProductionAmount = {Add = 80}, GatherAmount = {Add = 3}, CriticalChance = {Add = 0.05}},
    BonusesDesc = "+80 Convert Amount, +3 Gather Amount, +5% Critical Chance",
    GiftedPerk = {Type = "CriticalPower", Value = 0.25, Op = "Add"},
    GiftedPerkDesc = "+25% Critical Power",
    Abilities = {{"Focus", 1}},
    Tastes = {
        Fields = {Likes = {"Clover Field", "Mountain Top Field"}, Hates = {"Sunflower Field", "Pepper Patch"}},
        Treats = {Likes = {"SunflowerSeed"}},
    },
}
u3733.Stubborn = {
    Description = "A hardheaded bee who can't be bossed around. It tells others where to go.",
    Rarity = "Rare",
    ID = 10,
    Bonuses = {Movespeed = {Mul = 0.85}, HoneyProductionTime = {Mul = 0.75}, AttackPower = {Add = 1}},
    BonusesDesc = "-15% Movespeed, +25% Convert Speed, +1 Attack",
    GiftedPerk = {Type = "AbilityTokenLifespan", Value = 0.15, Op = "Add"},
    GiftedPerkDesc = "+15% Ability Token Lifespan",
    Abilities = {{"Pollen Mark", 1}},
    Tastes = {
        Fields = {Likes = {"Dandelion Field", "Clover Field"}, Hates = {"Rose Field"}},
        Treats = {Likes = {"Strawberry"}},
    },
}
u3733.Shocked = {
    Description = "This bee is startled by everything it comes acrossed. It has learned special talents to cope.",
    FaceTexture = "rbxgameasset://Images/shocked",
    Rarity = "Epic",
    ID = 11,
    StripeColor = v11.White,
    Bonuses = {
        Movespeed = {Mul = 1.4},
        HoneyProductionTime = {Mul = 0.5},
        SleepTime = {Mul = 0.5},
        AttackPower = {Add = 1},
    },
    BonusesDesc = "+40% Movespeed, +50% Convert Speed, +1 Attack, -50% Sleep Time",
    GiftedPerk = {Type = "PollenBonus", Value = 1.1, Op = "Mul", Params = {Color = "White"}},
    GiftedPerkDesc = "x1.1 White Pollen",
    Abilities = {{"Haste", 1}, {"Token Link", 1}},
    Tastes = {
        Fields = {Likes = {"Spider Field", "Pineapple Patch"}, Hates = {"Mushroom Field"}},
        Treats = {Likes = {"Pineapple"}},
    },
}
u3733.Demo = {
    Description = "An elite Bomber Bee who has worked its way up the ranks. It is an expert in explosives.",
    FaceTexture = "rbxgameasset://Images/demo",
    Rarity = "Epic",
    FaceColor = v11.Yellow,
    StripeColor = v11.Yellow,
    ID = 12,
    Bonuses = {Movespeed = {Mul = 1.2}, HoneyProductionAmount = {Add = 250}, AttackPower = {Add = 2}},
    GiftedPerk = {Type = "PollenBonus", Value = 1.25, Op = "Mul", Params = {Tag = "Buzz Bomb"}},
    GiftedPerkDesc = "x1.25 Buzz Bomb Pollen",
    BonusesDesc = "+20% Movespeed, +170 Convert Amount, +2 Attack",
    Abilities = {{"Buzz Bomb+", 1}},
    Tastes = {
        Fields = {Likes = {"Cactus Field", "Dandelion Field"}, Hates = {"Rose Field"}},
        Treats = {Likes = {"SunflowerSeed"}},
    },
}
u3733.Bubble = {
    Description = "As a larva, this bee lived in the ocean. It loves Blue flowers cause they remind it of home.",
    FaceTexture = "rbxgameasset://Images/BeeFaceBubble",
    Rarity = "Epic",
    ColorType = "Blue",
    FaceColor = v11.Blue,
    StripeColor = v11.Blue,
    ID = 13,
    Bonuses = {
        Movespeed = {Mul = 1.15},
        HoneyProductionAmount = {Add = 80},
        AttackPower = {Add = 2},
        GatherBubbleChance = {Add = 0.35},
    },
    GiftedBonuses = {GatherBubbleChance = {Add = 0.15}},
    BonusesDesc = "+15% Movespeed, +80 Convert Amount, +2 Attack.",
    GiftedPerk = {Type = "PollenBonus", Params = {Tag = "Bubble"}, Value = 1.25, Op = "Mul"},
    GiftedPerkDesc = "x1.25 Bubble Pollen",
    Abilities = {{"Blue Bomb", 1}},
    PassiveAbilityDescriptions = {v12["Gathering Bubbles"]},
    Tastes = {
        Fields = {Likes = {"Pine Tree Forest", "Blue Flower Field"}, Hates = {"Strawberry Field"}},
        Treats = {Likes = {"Blueberry"}},
    },
}
u3733.Rage = {
    Description = "A very angry bee who has been wronged its whole life. It harnesses its rage to become more powerful.",
    FaceTexture = "rbxgameasset://Images/rage",
    Rarity = "Epic",
    ColorType = "Red",
    ID = 14,
    FaceColor = v11.Red,
    StripeColor = v11.Red,
    Bonuses = {Movespeed = {Mul = 1.1}, AttackPower = {Add = 4}},
    BonusesDesc = "+4 Attack, +10% Movespeed",
    GiftedPerk = {Type = "BeeAttackMultiplier", Value = 0.1, Op = "Add"},
    GiftedPerkDesc = "+10% Bee Attack",
    Abilities = {{"Rage", 1}, {"Token Link", 1}},
    Tastes = {
        Fields = {Likes = {"Rose Field", "Spider Field", "Clover Field"}, Hates = {"Blue Flower Field"}},
        Treats = {Likes = {"Strawberry"}},
    },
}
u3733.Frosty = {
    Description = "A bee made of snow. It magically came to life after someone put a top hat on its head.",
    FaceTexture = "rbxgameasset://Images/frosty",
    Rarity = "Epic",
    ColorType = "Blue",
    ID = 15,
    FaceColor = v11.Blue,
    StripeColor = v11.Blue,
    Bonuses = {MaxEnergy = {Mul = 1.25}, Movespeed = {Mul = 0.8}, AttackPower = {Add = 1}},
    BonusesDesc = "+25% Energy, -20% Movespeed, +1 Attack",
    GiftedPerk = {Type = "PollenBonus", Value = 1.25, Op = "Mul", Params = {Tag = "Blue Bomb"}},
    GiftedPerkDesc = "x1.25 Blue Bomb Pollen",
    Abilities = {{"Blue Boost", 1}, {"Blue Bomb+", 1}},
    Tastes = {
        Fields = {
            Likes = {"Blue Flower Field", "Mountain Top Field"},
            Hates = {"Mushroom Field", "Pepper Patch"},
        },
        Treats = {Likes = {"Blueberry"}},
    },
}
u3733.Exhausted = {
    Description = "This bee suffers from insomnia. It moves slowly, but it never has to sleep.",
    FaceTexture = "rbxgameasset://Images/exhausted",
    Rarity = "Epic",
    ID = 16,
    StripeColor = v11.Grey,
    Bonuses = {
        Movespeed = {Mul = 0.75},
        GatherTime = {Mul = 1.15},
        HoneyProductionAmount = {Add = 160},
        AttackPower = {Add = 1},
        MaxEnergy = {Mul = 999999999999, Desc = "Never has to sleep."},
    },
    BonusesDesc = "-15% Movespeed and Gather Speed, +160 Convert Amount, +1 Attack.\n Doesn't require sleep.",
    GiftedPerk = {Type = "ContainerSpaceMultiplier", Value = 0.2, Params = {Color = "White"}, Op = "Add"},
    GiftedPerkDesc = "+20% White Field Capacity",
    Abilities = {{"Buzz Bomb", 1}, {"Token Link", 1}},
    Tastes = {
        Fields = {Likes = {"Sunflower Field", "Dandelion Field", "Stump Field"}, Hates = {"Cactus Field"}},
        Treats = {Likes = {"Pineapple"}},
    },
}
u3733.Bucko = {
    Description = "Leader of the Blue bees, and a long time rival of Riley Bee. Its tenacity is its greatest strength.",
    FaceTexture = "rbxgameasset://Images/BeeFaceBucko",
    Rarity = "Epic",
    ColorType = "Blue",
    FaceColor = v11.Blue,
    StripeColor = v11.Blue,
    ID = 17,
    Bonuses = {
        Movespeed = {Mul = 1.1},
        MaxEnergy = {Mul = 1.5},
        AttackPower = {Add = 5},
        HoneyProductionTime = {Mul = 0.75},
        GatherAmount = {Add = 7},
    },
    GiftedPerk = {Type = "ContainerSpaceMultiplier", Value = 0.2, Params = {Color = "Blue"}, Op = "Add"},
    GiftedPerkDesc = "+20% Blue Field Capacity",
    BonusesDesc = "+10% Movespeed, +50% Energy, +5 Attack, +7 Gather Amount, +25% Convert Speed",
    Abilities = {{"Blue Boost", 1}},
    Tastes = {
        Fields = {
            Likes = {"Pine Tree Forest", "Bamboo Field", "Blue Flower Field"},
            Hates = {"Rose Field", "Strawberry Field"},
        },
        Treats = {Likes = {"Blueberry"}},
    },
}
u3733.Riley = {
    Description = "Leader of the Red bees, and a long time rival of Bucko Bee. Its fiery nature has elevated it above the rest.",
    FaceTexture = "rbxgameasset://Images/riley",
    Rarity = "Epic",
    ColorType = "Red",
    FaceColor = v11.Red,
    StripeColor = v11.Red,
    ID = 18,
    Bonuses = {
        Movespeed = {Mul = 1.1},
        MaxEnergy = {Mul = 1.25},
        AttackPower = {Add = 5},
        HoneyProductionAmount = {Add = 60},
        GatherTime = {Mul = 0.5},
    },
    BonusesDesc = "+10% Movespeed, +25% Energy, +5 Attack, +50% Gather Speed, +60 Convert Amount",
    GiftedPerk = {Type = "ContainerSpaceMultiplier", Value = 0.2, Params = {Color = "Red"}, Op = "Add"},
    GiftedPerkDesc = "+20% Red Field Capacity",
    Abilities = {{"Red Boost", 1}},
    Tastes = {
        Fields = {
            Likes = {"Rose Field", "Strawberry Field", "Mushroom Field"},
            Hates = {"Pine Tree Forest", "Bamboo Field"},
        },
        Treats = {Likes = {"Strawberry"}},
    },
}
u3733.Honey = {
    Description = "A satisfied bee always full with the finest honey. If you're lucky it will share some.",
    Rarity = "Epic",
    FaceColor = v11.Black,
    StripeColor = v11.Black,
    ID = 19,
    Bonuses = {HoneyProductionAmount = {Add = 280}, HoneyProductionTime = {Mul = 0.5}, AttackPower = {Add = 1}},
    BonusesDesc = "+280 Convert Amount, +50% Convert Speed, +1 Attack",
    GiftedPerk = {Type = "HoneyFromTokens", Value = 1.5, Op = "Mul"},
    GiftedPerkDesc = "x1.5 Honey From Tokens",
    Abilities = {{"Honey Gift", 1}, {"Honey Mark", 1}},
    Tastes = {
        Fields = {Likes = {"Mountain Top Field", "Pumpkin Patch"}, Hates = {"Spider Field"}},
        Treats = {Likes = {"Pineapple"}},
    },
}
u3733.Fire = {
    Description = "As an egg, this bee was accidentally left in the trunk of a car in the middle of the summer for over 3 days!",
    FaceTexture = "",
    Rarity = "Epic",
    ColorType = "Red",
    FaceColor = v11.Yellow,
    StripeColor = v11.Red,
    ID = 20,
    Bonuses = {
        Movespeed = {Mul = 0.8},
        MaxEnergy = {Mul = 1.25},
        AttackPower = {Add = 3},
        GatherFlameSpireChance = {Add = 0.35},
    },
    GiftedBonuses = {GatherFlameSpireChance = {Add = 0.15}},
    BonusesDesc = "-20% Movespeed, +25% Energy, +3 Attack.",
    GiftedPerk = {Type = "PollenBonus", Params = {Tag = "Flame"}, Value = 1.25, Op = "Mul"},
    GiftedPerkDesc = "x1.25 Flame Pollen",
    Abilities = {{"Red Bomb+", 1}},
    PassiveAbilityDescriptions = {v12["Gathering Flames"]},
    Tastes = {
        Fields = {Likes = {"Mushroom Field", "Strawberry Field"}, Hates = {"Pine Tree Forest"}},
        Treats = {Likes = {"Pineapple"}},
    },
}
u3733.Commander = {
    Description = "A strong, no-nonsense bee who stays level headed when things get rough.",
    Rarity = "Epic",
    FaceColor = v11.Black,
    StripeColor = v11.Black,
    ID = 21,
    Bonuses = {
        MaxEnergy = {Mul = 1.5},
        GatherAmount = {Add = 5},
        AttackPower = {Add = 3},
        CriticalChance = {Add = 0.05},
    },
    BonusesDesc = "+50% Energy, +5 Gather Amount, +5% Critical Chance, +3 Attack",
    GiftedPerk = {Type = "CriticalChance", Value = 0.03, Op = "Add"},
    GiftedPerkDesc = "+3% Critical Chance",
    Abilities = {{"Focus", 1}, {"Buzz Bomb", 1}},
    Tastes = {
        Fields = {Likes = {"Cactus Field", "Spider Field", "Clover Field"}, Hates = {"Dandelion Field"}},
        Treats = {Likes = {"SunflowerSeed"}},
    },
}
u3733.Baby = {
    Description = "This little bee isn't very good at bee tasks yet, but it's guaranteed to bring you joy (and luck).",
    FaceTexture = "rbxgameasset://Images/baby",
    Rarity = "Legendary",
    ID = 22,
    StripeColor = v11.BabyBlue,
    Attackless = true,
    Bonuses = {
        Movespeed = {Mul = 0.75},
        GatherTime = {Mul = 1.25},
        HoneyProductionTime = {Mul = 1.25},
        MaxEnergy = {Mul = 0.75},
        AttackPower = {Add = -1},
    },
    BonusesDesc = "-25% Speed and Energy. Can't attack.",
    GiftedPerk = {Type = "Luck", Value = 0.25, Op = "Add"},
    GiftedPerkDesc = "+25% Loot Luck",
    Abilities = {{"Baby Love", 1}},
    Tastes = {
        Fields = {
            Likes = {
                "Dandelion Field",
                "Sunflower Field",
                "Clover Field",
                "Mushroom Field",
                "Blue Flower Field",
            },
            Hates = {
                "Spider Field",
                "Cactus Field",
                "Pine Tree Forest",
                "Rose Field",
                "Stump Field",
                "Pepper Patch",
            },
        },
        Treats = {Likes = {"Strawberry"}},
    },
}
u3733.Diamond = {
    Description = "An extremely wealthy and pompous bee who has the money and talent to justify its attitude.",
    FaceTexture = "rbxgameasset://Images/diamond",
    Rarity = "Legendary",
    ColorType = "Blue",
    ID = 23,
    StripeColor = v11.White,
    BonusesDesc = "+920 Convert Amount",
    Bonuses = {
        HoneyProductionAmount = {Add = 920},
        HiveConvertBonusHoney = {Add = 0.25},
        HiveConvertBonusHoneyPerLvl = {Add = 0.025},
    },
    GiftedPerkDesc = "x1.2 Convert Rate",
    GiftedPerk = {Type = "BaseProductionRate", Value = 1.2, Op = "Mul"},
    Abilities = {{"Blue Boost", 1}, {"Honey Gift+", 1}},
    PassiveAbilityDescriptions = {v12["Shimmering Honey"]},
    Tastes = {
        Fields = {Likes = {"Blue Flower Field", "Pineapple Patch"}, Hates = {"Rose Field"}},
        Treats = {Likes = {"Blueberry"}},
    },
}
u3733.Lion = {
    Description = "Half lion, half bee. This is the king of both the jungle and the bee hive.",
    FaceTexture = "rbxgameasset://Images/lion",
    Rarity = "Legendary",
    ID = 24,
    FaceColor = v11.Black,
    StripeColor = v11.Yellow,
    Bonuses = {
        Movespeed = {Mul = 1.4},
        MaxEnergy = {Mul = 3},
        HoneyProductionTime = {Mul = 0.5},
        HoneyProductionAmount = {Add = 100},
        GatherAmount = {Add = 10},
        AttackPower = {Add = 9},
    },
    BonusesDesc = "+200% Energy, +40% Movespeed, +50% Convert Speed, +100 Convert Amount, +10 Gather Amount, +9 Attack",
    GiftedPerk = {Type = "PollenBonus", Value = 0.05, Op = "Add", Params = {Tag = "Gifted Bee"}},
    GiftedPerkDesc = "+5% Gifted Bee Pollen",
    Abilities = {{"Buzz Bomb+", 1}},
    Tastes = {
        Fields = {Likes = {"Pineapple Patch", "Ant Field"}, Hates = {"Clover Field"}},
        Treats = {Likes = {"Pineapple"}},
    },
}
u3733.Shy = {
    Description = "This talented bee doesn't like to socialize, it just wants to work and be left alone.",
    FaceTexture = "rbxgameasset://Images/shy",
    Rarity = "Legendary",
    ColorType = "Red",
    ID = 25,
    StripeColor = v11.Red,
    Stripped = false,
    Bonuses = {
        Movespeed = {Mul = 1.3},
        MaxEnergy = {Mul = 2},
        GatherTime = {Mul = 0.5},
        HoneyProductionAmount = {Add = 240},
        AttackPower = {Add = 1},
        PlanterVisitMultiplier = {Add = 1},
        PlanterNectarMultiplier = {Add = 1},
        PlanterGrowthMultiplier = {Add = 1},
    },
    BonusesDesc = "+100% Energy, +30% Movespeed, +50% Gather Speed, +240 Convert Amount, +1 Attack",
    GiftedPerk = {Type = "PollenBonus", Value = 0.05, Op = "Add", Params = {Tag = "Bee Ability"}},
    GiftedPerkDesc = "+5% Bee Ability Pollen",
    Abilities = {{"Red Boost", 1}, {"Red Bomb", 1}},
    PassiveAbilityDescriptions = {v12["Nectar Lover"]},
    Tastes = {
        Fields = {Likes = {"Strawberry Field", "Pumpkin Patch"}, Hates = {"Pine Tree Forest"}},
        Treats = {Likes = {"Strawberry"}},
    },
}
u3733.Demon = {
    Description = "A powerful bee with magical powers fueled by pure hatred.",
    FaceTexture = "rbxgameasset://Images/demon",
    Rarity = "Legendary",
    ColorType = "Red",
    FaceColor = v11.Red,
    StripeColor = v11.Red,
    ID = 26,
    Bonuses = {
        Movespeed = {Mul = 0.75},
        AttackPower = {Add = 7},
        GatherAmount = {Add = 25},
        HoneyProductionAmount = {Add = -20},
        GatherFlameSpireChance = {Add = 0.55},
        InstantConversion = {Add = 0.2},
    },
    GiftedBonuses = {GatherFlameSpireChance = {Add = 0.2}, InstantConversion = {Add = 0.1}},
    BonusesDesc = "-25% Movespeed, +25 Gather Amount, -20 Convert Amount, +10% Instant Conversion (20% if Gifted), +6 Attack",
    GiftedPerk = {Type = "PollenConversion", Value = 0.2, Op = "Add", Params = {Tag = "Bomb"}},
    GiftedPerkDesc = "+20% Instant Bomb Conversion",
    Abilities = {{"Red Bomb", 1}, {"Red Bomb+", 1}},
    PassiveAbilityDescriptions = {v12["Gathering Flames+"]},
    Tastes = {
        Fields = {Likes = {"Mushroom Field", "Spider Field"}, Hates = {"Mountain Top Field"}},
        Treats = {Likes = {"Pineapple"}},
    },
}
u3733.Ninja = {
    ColorType = "Blue",
    Description = "This bee trained vigorously for years to become the swiftest bee that has ever lived.",
    FaceTexture = "rbxgameasset://Images/ninja",
    Rarity = "Legendary",
    ID = 27,
    FaceColor = v11.Blue,
    StripeColor = v11.Blue,
    Stripped = false,
    Bonuses = {
        Movespeed = {Mul = 1.5},
        GatherTime = {Mul = 0.5},
        HoneyProductionTime = {Mul = 0.5},
        AttackPower = {Add = 3},
        CriticalChance = {Add = 0.1},
    },
    BonusesDesc = "+50% Movespeed, Gather Speed, and Convert Speed, +3 Attack, +10% Critical Chance",
    GiftedPerk = {Type = "BeeMovespeedMultiplier", Value = 0.05, Op = "Add"},
    GiftedPerkDesc = "+5% Bee Movespeed",
    Abilities = {{"Haste", 1}, {"Blue Bomb+", 1}},
    Tastes = {
        Fields = {Likes = {"Bamboo Field", "Blue Flower Field"}, Hates = {"Mushroom Field"}},
        Treats = {Likes = {"SunflowerSeed"}},
    },
}
u3733.Music = {
    Description = "This bee's buzz is so beautiful it can bring anyone to tears. It uses this gift to motivate others.",
    Rarity = "Legendary",
    FaceColor = v11.White,
    StripeColor = v11.White,
    ID = 28,
    Bonuses = {Movespeed = {Mul = 1.15}, GatherAmount = {Add = 6}, HoneyProductionAmount = {Add = 160}},
    BonusesDesc = "+15% Movespeed, +6 Gather Amount, +160 Convert Amount",
    GiftedPerk = {Type = "PollenBonus", Params = {Tag = "Bee Gather"}, Value = 0.25, Op = "Add"},
    GiftedPerkDesc = "+25% Pollen From Bee Gathering",
    Abilities = {{"Melody", 1}, {"Focus", 1}, {"Token Link", 1}},
    Tastes = {
        Fields = {Likes = {"Clover Field", "Dandelion Field"}, Hates = {"Cactus Field"}},
        Treats = {Likes = {"Blueberry"}},
    },
}
u3733.Carpenter = {
    Description = "A bee with a knack for construction. It built its own body out of wood.",
    Rarity = "Legendary",
    ID = 29,
    PrecoloredFace = true,
    Bonuses = {
        Movespeed = {Mul = 0.8},
        MaxEnergy = {Mul = 1.25},
        GatherTime = {Mul = 0.75},
        HoneyProductionAmount = {Add = 40},
        AttackPower = {Add = 4},
    },
    BonusesDesc = "-20% Movespeed, +25% Energy, +25% Gather Speed, +40 Convert Amount, +4 Attack",
    GiftedPerk = {Type = "PollenBonus", Params = {Tag = "Tool"}, Value = 0.25, Op = "Add"},
    GiftedPerkDesc = "+25% Tool Pollen",
    Abilities = {{"Honey Mark+", 1}, {"Pollen Mark", 1}},
    Tastes = {
        Fields = {Likes = {"Pine Tree Forest", "Bamboo Field"}, Hates = {"Mountain Top Field"}},
        Treats = {Likes = {"SunflowerSeed"}},
    },
}
u3733.Bear = {
    Description = "A friendly bee who periodically transforms you into a bear!",
    Rarity = "Event",
    Unique = true,
    Permanent = true,
    ID = 30,
    FaceColor = v11.Black,
    StripeColor = v11.Black,
    Bonuses = {
        GatherTime = {Mul = 0.5},
        GatherAmount = {Add = 5},
        HoneyProductionAmount = {Add = 120},
        HoneyProductionTime = {Mul = 0.5},
        MaxEnergy = {Mul = 1.75},
        AttackPower = {Add = 4},
    },
    BonusesDesc = "+75% Energy, +50% Gather and Convert Speed, +5 Gather Amount, +120 Convert Amount, +4 Attack",
    GiftedPerk = {Type = "PollenBonus", Value = 0.1, Op = "Add"},
    GiftedPerkDesc = "+10% Pollen",
    Abilities = {{"Bear Morph", 1}},
    Tastes = {
        Fields = {Likes = {"Pumpkin Patch", "Pine Tree Forest"}, Hates = {"Blue Flower Field"}},
        Treats = {Likes = {}},
    },
}
u3733.Photon = {
    Description = "An entity made of pure light temporarily taking on the form of a bee.",
    Rarity = "Event",
    ID = 31,
    PromoDescription = "An entity made of pure light! Fires beams from the sky to collect massive amounts of pollen at once.",
    Unique = true,
    Permanent = true,
    FaceColor = v11.Black,
    StripeColor = v11.White,
    TicketCost = 500,
    Bonuses = {
        Movespeed = {Mul = 1.5},
        GatherTime = {Mul = 0.5},
        GatherAmount = {Add = 10},
        HoneyProductionTime = {Mul = 0.5},
        HoneyProductionAmount = {Add = 160},
        AttackPower = {Add = 3},
        MaxEnergy = {Mul = 999999999999999, Desc = "Never has to sleep."},
    },
    BonusesDesc = "+50% Movespeed, +50% Gather and Convert Speed, +10 Gather Amount, +160 Convert Amount, +20% Instant Conversion, +3 Attack. Doesn't require sleep.",
    GiftedPerk = {Type = "PollenConversion", Value = 0.05, Op = "Add"},
    GiftedPerkDesc = "+5% Instant Conversion",
    Abilities = {{"Beamstorm", 1}, {"Haste", 1}},
    Tastes = {
        Fields = {Likes = {"Pineapple Patch", "Pumpkin Patch"}, Hates = {"Clover Field"}},
        Treats = {Likes = {}},
    },
}
u3733.Tabby = {
    Description = "This affectionate bee was raised by cats. It becomes a better worker as it warms up to you.",
    Rarity = "Event",
    ID = 32,
    PromoDescription = "An affectionate bee who becomes a harder worker as it warms up to you.",
    Unique = true,
    Permanent = true,
    TicketCost = 500,
    FaceColor = v11.Black,
    StripeColor = v11.TabbyBrown,
    Bonuses = {
        MaxEnergy = {Mul = 1.4},
        Movespeed = {Mul = 1.15},
        HoneyProductionAmount = {Add = 80},
        HoneyProductionTime = {Mul = 0.75},
        AttackPower = {Add = 3},
    },
    BonusesDesc = "+50% Energy, +15% Movespeed, +25% Convert Speed, +3 Attack, up to +1680 Convert Amount, up to +100 Gather Amount.",
    GiftedPerk = {Type = "CriticalPower", Value = 0.5, Op = "Add"},
    GiftedPerkDesc = "+50% Critical Power",
    Abilities = {{"Scratch", 1}, {"Tabby Love", 1}},
    Tastes = {
        Fields = {Likes = {"Clover Field", "Spider Field"}, Hates = {"Cactus Field"}},
        Treats = {Likes = {}},
    },
}
u3733.Gummy = {
    Description = "A squishy bee who's sweet as sugar. Covers flowers in goo to grant you bonus honey!",
    Rarity = "Event",
    ID = 33,
    PromoDescription = "A squishy bee who's sweet as sugar. Covers flowers in goo to grant you bonus honey!",
    Unique = true,
    Permanent = true,
    TicketCost = 500,
    FaceColor = v11.Teal,
    StripeColor = v11.Teal,
    Bonuses = {MaxEnergy = {Mul = 2.5}, HoneyProductionAmount = {Add = 620}, AttackPower = {Add = 3}},
    BonusesDesc = "+150% Energy, +720 Convert Amount, +3 Attack",
    GiftedPerk = {Type = "PollenValue", Value = 0.05, Op = "Add"},
    GiftedPerkDesc = "+5% Honey Per Pollen",
    Abilities = {{"Gumdrop Barrage", 1}, {"Glob", 1}},
    Tastes = {
        Fields = {Likes = {"Mountain Top Field", "Pineapple Patch", "Stump Field"}, Hates = {"Pumpkin Patch"}},
        Treats = {Likes = {}},
    },
}
u3733.Cobalt = {
    Description = "A superhero and defender of all things Blue! Together with Crimson Bee it works to unite bees of all colors.",
    Rarity = "Event",
    ColorType = "Blue",
    ID = 34,
    PromoDescription = "Defender of all things Blue! Excels in hives with many Blue Bees. Has enhanced abilities when working with Crimson Bee.",
    Unique = true,
    Permanent = true,
    FaceColor = v11.White,
    StripeColor = v11.White,
    TicketCost = 250,
    Bonuses = {
        MaxEnergy = {Mul = 1.75},
        Movespeed = {Mul = 1.3},
        HoneyProductionAmount = {Add = 60},
        HoneyProductionTime = {Mul = 0.75},
        AttackPower = {Add = 6},
        CriticalChance = {Add = 0.05},
        InstantConversion = {Add = 0.1},
    },
    BonusesDesc = "+75% Energy, +30% Movespeed, +25% Convert Speed, +60 Convert Amount, +10% Instant Conversion, +6 Attack, +5% Critical Chance",
    GiftedPerk = {Type = "PollenConversion", Value = 0.15, Op = "Add", Params = {Color = "Blue"}},
    GiftedPerkDesc = "+15% Instant Blue Conversion",
    Abilities = {{"Blue Pulse", 1}, {"Blue Bomb Sync", 1}},
    Tastes = {
        Fields = {Likes = {"Pine Tree Forest", "Clover Field"}, Hates = {"Pineapple Patch"}},
        Treats = {Likes = {}},
    },
}
u3733.Crimson = {
    Description = "A superhero and defender of all things Red! Together with Cobalt Bee it works to unite bees of all colors.",
    Rarity = "Event",
    ColorType = "Red",
    ID = 35,
    PromoDescription = "Defender of all things Red! Excels in hives with many Red Bees. Has enhanced abilities when working with Cobalt Bee.",
    Unique = true,
    Permanent = true,
    FaceColor = v11.White,
    StripeColor = v11.White,
    TicketCost = 250,
    Bonuses = {
        MaxEnergy = {Mul = 1.75},
        Movespeed = {Mul = 1.3},
        HoneyProductionAmount = {Add = 60},
        HoneyProductionTime = {Mul = 0.75},
        AttackPower = {Add = 6},
        CriticalChance = {Add = 0.05},
        InstantConversion = {Add = 0.1},
    },
    BonusesDesc = "+75% Energy, +30% Movespeed, +25% Convert Speed, +60 Convert Amount, +10% Instant Conversion, +6 Attack, +5% Critical Chance",
    GiftedPerk = {Type = "PollenConversion", Value = 0.15, Op = "Add", Params = {Color = "Red"}},
    GiftedPerkDesc = "+15% Instant Red Conversion",
    Abilities = {{"Red Pulse", 1}, {"Red Bomb Sync", 1}},
    Tastes = {
        Fields = {Likes = {"Rose Field", "Clover Field"}, Hates = {"Pineapple Patch"}},
        Treats = {Likes = {}},
    },
}
u3733.Crimbolt = {
    Description = "A harmonious bee embodying the united force of red, white, and blue.",
    PromoDescription = "The symbol of all colors in unison. Uses Token Link, Haste, and Crimbolt Rockets, and empowers its hive through Combined Forces.",
    Rarity = "Event",
    ColorType = "None",
    ID = 47,
    Unique = true,
    Permanent = true,
    ModelName = "Crimbolt",
    GiftedModelName = "Crimbolt",
    HiveIconName = "CrimboltFace",
    ThumbnailName = "Crimbolt",
    GiftedThumbnailName = "Crimbolt",
    ThumbnailRectOffset = Vector2.new(89, 15),
    ThumbnailRectSize = Vector2.new(541, 312),
    GiftedThumbnailRectOffset = Vector2.new(71, 28),
    GiftedThumbnailRectSize = Vector2.new(456, 256),
    FaceColor = v11.White,
    StripeColor = v11.White,
    GatherAmount = 75,
    GatherTime = 4,
    GatherFlowerCount = 1,
    HoneyProductionAmount = 280,
    HoneyProductionTime = 3,
    MaxEnergy = 1500,
    Movespeed = 21,
    AttackPower = 12,
    Bonuses = {},
    BonusesDesc = "+7,400% Energy, +50% Movespeed, +25% Convert Speed, +50% Gather Amount, +180 Convert Amount, +11 Attack",
    GiftedPerks = {
        {Type = "PollenBonus", Value = 1.2, Op = "Mul"},
        {Type = "PollenConversion", Value = 0.08, Op = "Add"},
        {Type = "BeeAttack", Value = 2, Op = "Add"},
    },
    GiftedPerkDesc = "x1.2 Pollen, +8% Instant Conversion, +2 Attack\n\n[ Gifted Passive: Trio ] While gathering, has an independent 33% chance every 4.5 seconds to spawn Red Boost, Blue Boost, and White Boost together. Does not reduce other ability chances.",
    PassivePerks = {
        {Type = "PollenConversion", Value = 0.2, Op = "Add", Params = {Color = "Red"}},
        {Type = "PollenConversion", Value = 0.2, Op = "Add", Params = {Color = "Blue"}},
        {Type = "PollenConversion", Value = 0.2, Op = "Add", Params = {Color = "White"}},
        {Type = "CriticalChance", Value = 0.05, Op = "Add"},
        {Type = "CriticalPower", Value = 1, Op = "Add"},
        {Type = "PollenValue", Value = 0.05, Op = "Add"},
        {Type = "DefensePiercing", Value = 0.35, Op = "Add"},
    },
    Abilities = {{"Token Link", 1}, {"Haste", 1}, {"Crimbolt Rockets", 1}},
    PassiveAbilityDescriptions = {v12["Combined Forces"], v12.Trio},
    Tastes = {
        Fields = {Likes = {"Rose Field", "Clover Field"}, Hates = {"Pineapple Patch"}},
        Treats = {Likes = {}},
    },
}
u3733.Puppy = {
    Rarity = "Event",
    Description = "A playful bee who only cares about two things, its tennis ball and you!",
    PromoDescription = "This bee loves to play! Throw it's tennis ball around to collect pollen! Keep the ball going to win Treats!",
    Unique = true,
    Permanent = true,
    ID = 36,
    TicketCost = 500,
    Sale = {Expiration = 1537664400, Discount = 0.5},
    Bonuses = {
        MaxEnergy = {Mul = 2},
        GatherAmount = {Add = 15},
        Movespeed = {Mul = 1.15},
        HoneyProductionAmount = {Add = 200},
        AttackPower = {Add = 1},
    },
    BonusesDesc = "+100% Energy, +15% Movespeed, +15 Gather Amount, +200 Convert Amount, +1 Attack",
    GiftedPerk = {Type = "TreatBondMultiplier", Value = 0.2, Op = "Add"},
    GiftedPerkDesc = "+20% Bond From Treats",
    Abilities = {{"Fetch", 1}, {"Puppy Love", 1}},
    Tastes = {
        Fields = {Likes = {"Clover Field", "Pumpkin Patch"}, Hates = {"Rose Field"}},
        Treats = {Likes = {}},
    },
}
u3733.Vicious = {
    Rarity = "Event",
    Description = "This cold-blooded bee takes great pleasure in inflicting pain.",
    ColorType = "Blue",
    ID = 37,
    Unique = true,
    Permanent = true,
    TicketCost = 50000000000000,
    Bonuses = {MaxEnergy = {Mul = 2.5}, Movespeed = {Mul = 1.25}, AttackPower = {Add = 8}},
    BonusesDesc = "+150% Energy, +25% Movespeed, +8 Attack",
    GiftedPerk = {Type = "MonsterCooldownReduction", Value = 0.15, Op = "Add"},
    GiftedPerkDesc = "-15% Monster Respawn Times",
    Abilities = {{"Impale", 1}, {"Blue Bomb+", 1}},
    Tastes = {
        Fields = {Likes = {"Cactus Field", "Rose Field"}, Hates = {"Dandelion Field"}},
        Treats = {Likes = {}},
    },
}
u3733.Festive = {
    Description = "A jolly bee who loves giving gifts! It's purely motivated by the joy of others.",
    Rarity = "Event",
    PromoDescription = "A generous bee who hands out random gifts to every player on your server!",
    ID = 38,
    FirstEditionDeadline = 1549172804,
    FirstEditionChecks = {
        {Type = "Bought Robux Deal", Name = "Festive Bee Pack"},
        {Type = "Completed Quests", Quests = {"Festive Bee Workshop 3"}},
    },
    ColorType = "Red",
    FlagOffset = Vector3.new(0, 0, 0.75),
    Unique = true,
    Permanent = true,
    TicketCost = 500,
    Bonuses = {
        Movespeed = {Mul = 1.15},
        GatherAmount = {Add = 30},
        HoneyProductionAmount = {Add = 70},
        HoneyProductionTime = {Mul = 0.25},
    },
    BonusesDesc = "+20% Movespeed, +30 Gather Amount, +70 Convert Amount, +75% Convert Speed",
    GiftedPerk = {Type = "ConversionAtHive", Value = 1.25, Op = "Mul"},
    GiftedPerkDesc = "x1.25 Convert Rate at Hive",
    Abilities = {{"Festive Gift", 1}, {"Honey Mark", 1}, {"Red Bomb+", 1}},
    Tastes = {
        Fields = {
            Likes = {"Mountain Top Field", "Pine Tree Forest", "Mushroom Field"},
            Hates = {"Blue Flower Field"},
        },
        Treats = {Likes = {}},
    },
}
u3733.Windy = {
    Description = "An ethereal bee as powerful and unpredictable as the weather.",
    Rarity = "Event",
    ID = 39,
    PromoDescription = "Placeholder",
    FirstEditionDeadline = 1572328800,
    FirstEditionChecks = {{Type = "Bought Robux Deal", Name = "Windy Bee"}},
    Unique = true,
    Permanent = true,
    Bonuses = {
        Movespeed = {Mul = 1.4},
        GatherTime = {Mul = 0.75},
        HoneyProductionTime = {Mul = 0.5},
        HoneyProductionAmount = {Add = 100},
        AttackPower = {Add = 3},
    },
    BonusesDesc = "+40% Movespeed, +50% Convert Speed, +25% Gather Speed, +100 Convert Amount, +3 Attack.",
    GiftedPerk = {Type = "PollenConversion", Value = 0.15, Op = "Add", Params = {Color = "White"}},
    GiftedPerkDesc = "+15% Instant White Conversion, x2 Boosts From Clouds",
    Abilities = {{"White Boost", 1}, {"Rain Cloud", 1}, {"Tornado", 1}},
    Tastes = {
        Fields = {Likes = {"Dandelion Field", "Coconut Field"}, Hates = {"Bamboo Field", "Strawberry Field"}},
        Treats = {Likes = {}},
    },
}
u3733.Digital = {
    Description = "A virtual bee with malfunctioning AI. It corrupts the game itself.",
    Rarity = "Event",
    ID = 46,
    FirstEditionDeadline = 1682838000,
    FlagOffset = Vector3.new(0, 0, 0.1899999976158142),
    PromoDescription = "Placeholder",
    BodyColor = Color3.fromRGB(22, 70, 31),
    GiftedBodyColor = Color3.fromRGB(14, 0, 213),
    Unique = true,
    Permanent = true,
    Bonuses = {Movespeed = {Mul = 0.85}, CriticalChance = {Add = 0.1}},
    BonusesDesc = "-15% Movespeed, +10% Critical Chance, up to +1000 Convert Amount, up to +125 Gather Amount, up to +15 Attack, up to +25% Ability Rate",
    GiftedPerk = {Type = "AbilityDupeChance", Value = 0.01, Op = "Add"},
    GiftedPerkDesc = "+1% Ability Duplication Chance",
    Abilities = {{"Glitch", 1}, {"Mind Hack", 1}, {"Map Corruption", 1, true}},
    PassiveAbilityDescriptions = {v12["Drive Expansion"]},
    Tastes = {
        Fields = {
            Likes = {"Coconut Field", "Mountain Top Field", "Dandelion Field"},
            Hates = {"Pine Tree Forest"},
        },
        Treats = {Likes = {"CausticWax", "SunflowerSeed", "Pineapple", "MoonCharm"}, Hates = {"Blueberry"}},
    },
}
u3733.Tadpole = {
    Description = "A tiny amphibious bee who wants to become a frog when it grows up.",
    Rarity = "Mythic",
    ColorType = "Blue",
    ID = 40,
    Bonuses = {
        Movespeed = {Mul = 0.8},
        GatherTime = {Mul = 1.5},
        MaxEnergy = {Mul = 0.5},
        GatherBubbleChance = {Add = 0.65},
        HoneyProductionAmount = {Add = 40},
    },
    GiftedBonuses = {GatherBubbleChance = {Add = 0.2}},
    BonusesDesc = "+40 Convert Amount, -20% Movespeed, -50% Gather Speed and Energy.",
    GiftedPerks = {{Type = "BubbleDurationMultiplier", Value = 0.25, Op = "Add"}},
    GiftedPerkDesc = "+25% Bubble Duration",
    Abilities = {{"Blue Boost", 1}, {"Summon Frog", 1}, {"Baby Love", 1, true}},
    PassiveAbilityDescriptions = {v12["Gathering Bubbles+"]},
    Tastes = {
        Fields = {Likes = {"Pine Tree Forest", "Stump Field"}, Hates = {"Cactus Field"}},
        Treats = {Likes = {"Blueberry"}},
    },
}
u3733.Vector = {
    Description = "A bee brought to life by an extremely complex trigonometric equation.",
    Rarity = "Mythic",
    ID = 41,
    Bonuses = {
        AttackPower = {Add = 4},
        GatherAmount = {Add = 8},
        Movespeed = {Mul = 1.16},
        HoneyProductionTime = {Mul = 0.68},
        HoneyProductionAmount = {Add = 64},
        MaxEnergy = {Mul = 2.28},
    },
    BonusesDesc = "+4 Attack, +8 Gather Amount, +16% Movespeed, +32% Convert Speed, +64 Convert Amount, +128% Energy",
    GiftedPerk = {Type = "MarkDurationMultiplier", Value = 0.15, Op = "Add"},
    GiftedPerkDesc = "+15% Mark Duration",
    Abilities = {{"Pollen Mark+", 1}, {"Triangulate", 1}, {"Mark Surge", 1, true}},
    Tastes = {
        Fields = {Likes = {"Coconut Field", "Spider Field"}, Hates = {"Pineapple Patch"}},
        Treats = {Likes = {"SunflowerSeed"}},
    },
}
u3733.Spicy = {
    Description = "Some like it hot - this bee likes it scorching. Even the honey it makes is spicy.",
    Rarity = "Mythic",
    ColorType = "Red",
    ID = 42,
    Gifted2DColors = {Body = Color3.fromRGB(255, 75, 51), Face = Color3.fromRGB(86, 25, 17)},
    Bonuses = {
        AttackPower = {Add = 4},
        HoneyProductionTime = {Mul = 0.5},
        HoneyProductionAmount = {Add = 220},
        GatherAmount = {Add = 4},
    },
    BonusesDesc = "+220 Convert Amount, +50% Convert Speed, +4 Gather Amount, +4 Attack",
    GiftedPerk = {Type = "FlameDurationMultiplier", Value = 0.25, Op = "Add"},
    GiftedPerkDesc = "+25% Flame Duration",
    Abilities = {{"Inferno", 1}, {"Rage", 1}, {"Flame Fuel", 1, true}},
    PassiveAbilityDescriptions = {v12["Steam Engine"]},
    Tastes = {Fields = {Likes = {"Pepper Patch"}, Hates = {"Stump Field"}}, Treats = {Likes = {"Strawberry"}}},
}
u3733.Fuzzy = {
    Description = "This unkempt ball of fluff is actually a bee. Its fur aids in the pollination of flowers.",
    Rarity = "Mythic",
    ID = 43,
    Bonuses = {
        MaxEnergy = {Mul = 2.5},
        AttackPower = {Add = 2},
        GatherTime = {Mul = 1.5},
        GatherAmount = {Add = 90},
        Movespeed = {Mul = 0.85},
        HoneyProductionTime = {Mul = 1.5},
        HoneyProductionAmount = {Add = -40},
        GatherPollinateChance = {Add = 1},
    },
    BonusesDesc = "+150% Energy, -15% Movespeed, -50% Gather and Convert Speed, -40 Convert Amount, +90 Gather Amount, +2 Attack",
    GiftedPerk = {Type = "BombPower", Value = 1.1, Op = "Mul", Transient = true},
    GiftedPerkDesc = "x1.1 Bomb Power",
    Abilities = {{"Fuzz Bombs", 1}, {"Buzz Bomb+", 1}, {"Pollen Haze", 1, true}},
    PassiveAbilityDescriptions = {v12["Fuzzy Coat"]},
    Tastes = {
        Fields = {Likes = {"Dandelion Field", "Pine Tree Forest"}, Hates = {"Pepper Patch"}},
        Treats = {Likes = {"Pineapple"}},
    },
}
u3733.Buoyant = {
    Description = "Just like a balloon, nothing can keep this bee down. It's always ready to party!",
    Rarity = "Mythic",
    ColorType = "Blue",
    Gifted2DColors = {Body = Color3.fromRGB(89, 76, 230), Face = Color3.fromRGB(214, 213, 170)},
    ID = 44,
    Bonuses = {
        MaxEnergy = {Mul = 3},
        GatherAmount = {Add = 5},
        GatherTime = {Mul = 1.25},
        HoneyProductionAmount = {Add = 70},
        HoneyProductionTime = {Mul = 0.75},
        AttackPower = {Add = 3},
        BalloonConvertMul = {Add = 2},
    },
    BonusesDesc = "+200% Energy, +5 Gather Amount, -25% Gather Speed, +70 Convert Amount, +25% Convert Speed, +3 Attack",
    GiftedPerk = {Type = "ContainerSpaceMultiplier", Value = 1.2, Op = "Mul"},
    GiftedPerkDesc = "x1.2 Capacity",
    Abilities = {{"Blue Bomb", 1}, {"Inflate Balloons", 1}, {"Surprise Party", 1, true}},
    PassiveAbilityDescriptions = {v12["Balloon Enthusiast"]},
    Tastes = {
        Fields = {
            Likes = {"Bamboo Field", "Blue Flower Field", "Mountain Top Field", "Coconut Field"},
            Hates = {},
        },
        Treats = {Likes = {"Blueberry"}},
    },
}
u3733.Precise = {
    Description = "This sharpshooting bee is always on point and expects the same of you.",
    Rarity = "Mythic",
    ColorType = "Red",
    ID = 45,
    Bonuses = {
        MaxEnergy = {Mul = 2},
        GatherAmount = {Add = 10},
        Movespeed = {Mul = 0.8},
        AttackPower = {Add = 7},
        CriticalChance = {Add = 0.05},
        SuperCritChance = {Add = 0.03},
    },
    BonusesDesc = "+100% Energy, -20% Movespeed, +10 Gather Amount, +5% Critical Chance, +3% Super-Crit Chance, +7 Attack",
    GiftedPerk = {Type = "SuperCritChance", Value = 0.03, Op = "Add"},
    GiftedPerkDesc = "+3% Super-Crit Chance",
    Abilities = {{"Target Practice", 1}},
    PassiveAbilityDescriptions = {v12.Sniper},
    Tastes = {
        Fields = {Likes = {"Rose Field", "Mountain Top Field"}, Hates = {"Bamboo Field", "Pine Tree Forest"}},
        Treats = {Likes = {"SunflowerSeed"}},
    },
}

local function _buildMortarModel(a1) -- Line: 2391
    local v1, v2, v3

    local function newPart(a1, a2, a3, a4, a5, a6) -- Line: 2392
        local Part = Instance.new("Part")
        Part.Name = a1
        Part.Size = a2
        Part.CFrame = a3
        Part.Color = a4
        Part.Material = a5 or Enum.Material.SmoothPlastic
        Part.Transparency = a6 or 0
        Part.Anchored = true
        Part.CanCollide = false
        Part.CanTouch = false
        Part.CanQuery = false
        Part.CastShadow = false
        Part.TopSurface = Enum.SurfaceType.Smooth
        Part.BottomSurface = Enum.SurfaceType.Smooth

        return Part
    end

    local v4 = Color3.fromRGB(150, 3, 0)
    local v5 = Color3.fromRGB(114, 8, 0)
    local v6 = Color3.fromRGB(99, 95, 98)
    local v7 = CFrame.new(0, 0, 0)
    local v8 = newPart("Mortar", Vector3.new(1.7000000476837158, 1.2000000476837158, 1.7000000476837158), v7, v4)
    local Decal = Instance.new("Decal")
    Decal.Name = "FaceTexture"
    Decal.Face = Enum.NormalId.Front
    Decal.Texture = "rbxassetid://110087848045107"
    Decal.Color3 = Color3.fromRGB(242, 242, 242)
    Decal.Parent = v8
    local Attachment = Instance.new("Attachment")
    Attachment.Name = "Attachment"
    Attachment.Parent = v8
    local v9 = CFrame.new(0, -0.72, 0.1)
    newPart("Platform", Vector3.new(3.0999999046325684, 0.25, 3.5), v9, v6, Enum.Material.Metal).Parent = v8
    v9 = CFrame.new(0, -0.54, 1.72)
    newPart("PlatformTrim", Vector3.new(3.0999999046325684, 0.11999999731779099, 0.3499999940395355), v9, v5).Parent = v8
    local v10 = (CFrame.new(0, 0.95, -0.35)) * CFrame.Angles(-0.6981317007977318, 0, 0)
        * CFrame.Angles(0, 0, 1.5707963267948966)
    v6 = newPart("Barrel", Vector3.new(2.0999999046325684, 1, 1), v10, v5)
    v6.Shape = Enum.PartType.Cylinder
    v6.Parent = v8
    v6 = v10 * CFrame.new(1.05, 0, 0)
    v10 = newPart("BarrelRim", Vector3.new(0.30000001192092896, 1.25, 1.25), v6, v4)
    v10.Shape = Enum.PartType.Cylinder
    v10.Parent = v8
    local v11 = v6 * CFrame.new(0.1, 0, 0)
    v10 = newPart("BarrelMuzzle", Vector3.new(0.11999999731779099, 0.800000011920929, 0.800000011920929), v11, Color3.fromRGB(20, 8, 8))
    v10.Shape = Enum.PartType.Cylinder
    v10.Parent = v8

    if not a1 then
        v1 = CFrame.new(0, 0.95, 0.75)
        v2 = Color3.fromRGB(175, 221, 255)
        v3 = newPart("Wings", Vector3.new(4.489999771118164, 0.09600000083446503, 1.4900000095367432), v1, v2, Enum.Material.Plastic, 0.6)
    else
        v1 = CFrame.new(0, 0.95, 0.75)
        v2 = Color3.fromRGB(33, 255, 202)
        v3 = newPart("Wings", Vector3.new(4.489999771118164, 0.09600000083446503, 1.4900000095367432), v1, v2, Enum.Material.Glass, 0.3)
        v3.Reflectance = 0.2
    end

    v3.Parent = v8
    v10 = Instance.new("Decal")
    v10.Name = "Decal"
    v10.Face = Enum.NormalId.Top
    v10.Texture = ""
    v10.Transparency = if not a1 then 0 else 1
    v10.Parent = v3

    return v8
end

local function _ensureMortarModels() -- Line: 2461; upvalues: _buildMortarModel (val)
    local success, err = pcall(function() -- Line: 2462; upvalues: _buildMortarModel (upval)
        local Mortar, v1
        local RunService = game:GetService("RunService")
        local v2 = RunService:IsClient() and not RunService:IsServer()
        local v3 = (game:GetService("ReplicatedStorage")):WaitForChild("Assets")

        for k, v in pairs({BeeModels = false, GiftedBeeModels = true}) do
            v1 = v3:WaitForChild(k)
            Mortar = v1:FindFirstChild("Mortar")

            if not Mortar and v2 then
                Mortar = v1:WaitForChild("Mortar", 5)
            end

            if not Mortar then
                _buildMortarModel(v).Parent = v1
            end
        end
    end)

    if not success then
        warn("[BeeTypes] Could not create Mortar Bee models: " .. tostring(err))
    end
end

local success, err = pcall(function() -- Line: 2462; upvalues: _buildMortarModel (val)
    local Mortar, v1
    local RunService = game:GetService("RunService")
    local v2 = RunService:IsClient() and not RunService:IsServer()
    local v3 = (game:GetService("ReplicatedStorage")):WaitForChild("Assets")

    for k, v in pairs({BeeModels = false, GiftedBeeModels = true}) do
        v1 = v3:WaitForChild(k)
        Mortar = v1:FindFirstChild("Mortar")

        if not Mortar and v2 then
            Mortar = v1:WaitForChild("Mortar", 5)
        end

        if not Mortar then
            _buildMortarModel(v).Parent = v1
        end
    end
end)

if not success then
    warn("[BeeTypes] Could not create Mortar Bee models: " .. tostring(err))
end

local v13 = {
    Description = "A lazy artillery bee who would rather shell the field than work.",
    Rarity = "Mythic",
    ColorType = "Red",
    ID = 48,
    BodyColor = Color3.fromRGB(255, 175, 170),
    Bonuses = {
        GatherAmount = {Mul = 0},
        HoneyProductionAmount = {Mul = 0},
        MaxEnergy = {Mul = 2.5},
        Movespeed = {Mul = 0.5714285714285714},
        AttackPower = {Add = 19},
    },
    BonusesDesc = "Does not collect pollen or make honey. 50 Energy, 8 Movespeed, 20 Attack.",
    GiftedPerk = {Type = "BombPollen", Value = 1.75, Op = "Mul"},
    GiftedPerkDesc = "x1.75 Bomb Pollen",
    Abilities = {},
    PassiveAbilityDescriptions = {
        v12["Mortar Shell"],
        v12["Scorching Shells"],
        v12["Mortar Steam Engine"],
        v12.Sluggish,
        v12["Inspiring Shell"],
    },
}
local v14 = {Fields = {Likes = {}, Hates = {}}}
local v15 = {}
local v16 = {"Strawberry"}
v15.Likes = v16
v14.Treats = v15
v13.Tastes = v14
u3733.Mortar = v13
v12 = 0
local u3717 = {}
local u3737 = {}
local TopDecals = script:FindFirstChild("TopDecals")
local RightDecals = script:FindFirstChild("RightDecals")
local LeftDecals = script:FindFirstChild("LeftDecals")
local FaceOutlines = script:FindFirstChild("FaceOutlines")
local Thumbnails = script:FindFirstChild("Thumbnails")
local GiftedThumbnails = script:FindFirstChild("GiftedThumbnails")
local BeeModels = ((game:GetService("ReplicatedStorage")):WaitForChild("Assets")):WaitForChild("BeeModels")
local GiftedBeeModels = ((game:GetService("ReplicatedStorage")):WaitForChild("Assets")):WaitForChild("GiftedBeeModels")

for k, i2 in pairs(u3733) do
    i2.Name = k
    v12 = v12 + 1
    u3717[v12] = i2

    for k2, j in pairs(v9) do
        if i2[k2] == nil then
            i2[k2] = j
        end
    end

    for k3, k4 in pairs(i2.Bonuses) do
        v7 = i2[k3]

        if v7 == nil then
            error("no stat named " .. k3)
        end

        if k4.Add then
            v7 = v7 + k4.Add
        end

        if k4.Mul then
            v7 = v7 * k4.Mul
        end

        i2[k3] = v7
    end

    for k5, n in pairs(i2.GiftedBonuses) do
        v7 = 0

        if n.Add then
            v7 = v7 + n.Add
        end

        if n.Mul then
            v7 = v7 * n.Mul
        end

        i2.GiftedBonuses[k5] = v7
    end

    v2 = 1
    v3 = 1

    if i2.ColorType == "Blue" then
        i2.ColorTag = "Blue"
        v2 = 2
    elseif i2.ColorType ~= "Red" then
        i2.ColorTag = "Colorless"
    else
        i2.ColorTag = "Red"
        v3 = 2
    end

    GatherAmount = i2.GatherAmount
    v5 = {
        White = GatherAmount,
        Red = math.floor(GatherAmount * v3 + 0.5),
        Blue = math.floor(GatherAmount * v2 + 0.5),
    }
    i2.GatherPowers = v5
    i2.GatherMultipliers = {White = 1, Red = v3, Blue = v2}

    if i2.ColorType ~= "None" then
        i2[i2.ColorType .. "GatherBonus"] = 2
    end

    i2.RarityColor3 = u3701[i2.Rarity]
    i2.ColorType3 = u3709[i2.ColorType]

    if not Thumbnails then
        i2.Thumbnail = ""
    else
        v6 = Thumbnails:FindFirstChild(k) or Thumbnails:FindFirstChild(i2.ThumbnailName or k)

        if not v6 then
            v5 = Thumbnails:FindFirstChild("Basic")
            i2.Thumbnail = v5 and v5.Texture or ""
        else
            i2.Thumbnail = v6.Texture
        end
    end

    if not GiftedThumbnails then
        i2.GiftedThumbnail = ""
    else
        v4 = GiftedThumbnails:FindFirstChild(k)
            or GiftedThumbnails:FindFirstChild(i2.GiftedThumbnailName or k)

        if not v4 then
            v3 = GiftedThumbnails:FindFirstChild("Basic")
            i2.GiftedThumbnail = v3 and v3.Texture or ""
        else
            i2.GiftedThumbnail = v4.Texture
        end
    end

    if TopDecals then
        v2 = TopDecals:FindFirstChild(k) or TopDecals:FindFirstChild("Basic")
        i2.TopDecal = v2 and v2.Texture or ""
    end

    if RightDecals then
        Basic = RightDecals:FindFirstChild(k) or RightDecals:FindFirstChild("Basic")
        i2.RightDecal = Basic and Basic.Texture or ""
    end

    if LeftDecals then
        Basic_2 = LeftDecals:FindFirstChild(k) or LeftDecals:FindFirstChild("Basic")
        i2.LeftDecal = Basic_2 and Basic_2.Texture or ""
    end

    if FaceOutlines then
        Basic_3 = FaceOutlines:FindFirstChild(k) or FaceOutlines:FindFirstChild("Basic")
        i2.FaceOutline = Basic_3 and Basic_3.Texture or ""
    end

    local u3065 = i2.ModelName or k

    if BeeModels and BeeModels:FindFirstChild(u3065) then
        success_2, err_2 = pcall(function()
            -- Line: 2634
            -- upvalues: BeeModels (val), u3065 (val), i2 (val), k (val), GiftedBeeModels (val)
            local v1 = BeeModels[u3065]:Clone()
            local FaceTexture = v1:FindFirstChild("FaceTexture")
            i2.FaceOutline = FaceTexture and FaceTexture.Texture or ""

            if FaceTexture and FaceTexture.Texture ~= "" then
                i2.FaceTexture = FaceTexture.Texture

                if not i2.Thumbnail or i2.Thumbnail == "" then
                    i2.Thumbnail = FaceTexture.Texture
                end
            end

            if not i2.BodyColor then
                if v1:FindFirstChild("BodyColor") then
                    i2.BodyColor = v1.BodyColor.Value
                elseif not v1:IsA("BasePart") then
                    i2.BodyColor = Color3.new(1, 1, 1)
                else
                    i2.BodyColor = v1.Color
                end
            end

            local v2 = i2
            local Color3_2 = v1:FindFirstChild("FaceTexture") and v1.FaceTexture.Color3
                or Color3.fromRGB(255, 255, 255)
            v2.FaceColor = Color3_2

            require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Utils")):WaitForChild("Welder"))(
                v1,
                {Lightweight = true, CastShadow = false, CanTouch = false}
            )

            local BodyVelocity = v1:FindFirstChild("BodyVelocity")

            if BodyVelocity and BodyVelocity:IsA("BodyVelocity") then
                BodyVelocity.P = 800
                BodyVelocity.MaxForce = Vector3.new(4000, 4000, 4000)
            end

            local GiftedModelName = i2.GiftedModelName or k

            if GiftedBeeModels and GiftedBeeModels:FindFirstChild(GiftedModelName) then
                v2 = GiftedBeeModels[GiftedModelName]:Clone()
                local FaceTexture_2 = v2:FindFirstChild("FaceTexture")

                if FaceTexture_2 and FaceTexture_2.Texture ~= "" then
                    if not i2.GiftedThumbnail or i2.GiftedThumbnail == "" then
                        i2.GiftedThumbnail = FaceTexture_2.Texture
                    end
                end

                if not i2.GiftedBodyColor then
                    if not v2:FindFirstChild("BodyColor") then
                        i2.GiftedBodyColor = if not i2.Gifted2DColors then
                            if not v2:IsA("BasePart") then Color3.new(1, 1, 1) else v2.Color
                        else
                            i2.Gifted2DColors.Body
                    else
                        i2.GiftedBodyColor = v2.BodyColor.Value
                    end
                end

                local Face = nil

                if i2.Gifted2DColors then
                    Face = i2.Gifted2DColors.Face
                elseif v2 and v2:FindFirstChild("FaceTexture") then
                    Face = v2.FaceTexture.Color3
                end

                i2.GiftedFaceColor = Face
            end

            i2.Model = v1
        end)

        if not success_2 then
            warn("[BeeTypes] Failed to setup model for " .. k .. ": " .. tostring(err_2))
        end
    end

    if i2.DiscoveryOdds then
        table.insert(u3799, i2)
    end

    if i2.ID then
        u3737[i2.ID] = i2
    end

    v8 = {"Bee", k .. " Bee", i2.Rarity .. " Bee", i2.ColorTag .. " Bee"}
    i2.Tags = v8
end

local u2478 = {}

function assembleRarityGroup(a1) -- Line: 2717; upvalues: u3733 (val), u2478 (val)
    local v1 = {}

    for k, v in pairs(u3733) do
        if u3733[k].Rarity == a1 then
            table.insert(v1, k)
        end
    end

    u2478[a1] = v1
end

assembleRarityGroup("Common")
assembleRarityGroup("Rare")
assembleRarityGroup("Epic")
assembleRarityGroup("Legendary")
assembleRarityGroup("Mythic")
assembleRarityGroup("Event")

for k6, m in pairs(u2478) do
    table.sort(
        m,
        function(a1, a2) -- Line: 2733
            return a1 < a2
        end
    )
end

local u2512 = {}

for i3, i5 in ipairs(u2478.Common) do
    table.insert(u2512, i5)
end

for i4, i6 in ipairs(u2478.Rare) do
    table.insert(u2512, i6)
end

for i7, i72 in ipairs(u2478.Epic) do
    table.insert(u2512, i72)
end

for i8, i82 in ipairs(u2478.Legendary) do
    table.insert(u2512, i82)
end

for i9, i92 in ipairs(u2478.Mythic) do
    table.insert(u2512, i92)
end

for i10, i102 in ipairs(u2478.Event) do
    table.insert(u2512, i102)
end

function u3705.GetSorted(a1) -- Line: 2758; upvalues: u2512 (val)
    return u2512
end

function u3705.GetTypes(a1) -- Line: 2762; upvalues: u3733 (val)
    return u3733
end

function u3705.GetByID(a1, a2) -- Line: 2766; upvalues: u3737 (val)
    return u3737[a2]
end

function u3705.GetNumberedTypes(a1) -- Line: 2770; upvalues: u3717 (val)
    return u3717
end

function u3705.GetType(a1, a2) -- Line: 2774; upvalues: u3733 (val)
    return u3733[a2]
end

function u3705.Get(a1, a2) -- Line: 2778; upvalues: u3733 (val)
    return u3733[a2]
end

function u3705.GetAllTypes(a1) -- Line: 2782; upvalues: u3733 (val)
    return u3733
end

function u3705.GetTypesOfRarity(a1, a2) -- Line: 2786; upvalues: u2478 (val)
    return u2478[a2]
end

function u3705.GetStat(a1, a2, a3) -- Line: 2790; upvalues: u3733 (val)
    local v1 = u3733[a2]

    if v1 then
        return v1[a3]
    end

    return nil
end

function u3705.GetGiftedStat(a1, a2, a3) -- Line: 2799; upvalues: u3733 (val)
    local v1 = u3733[a2]

    if v1 then
        return v1.GiftedBonuses[a3]
    end

    return nil
end

function u3705.GetRarityNames() -- Line: 2808; upvalues: u3697 (val)
    return u3697
end

function u3705.GetRarityColors(a1) -- Line: 2812; upvalues: u3701 (val)
    return u3701
end

function u3705.RarityColor(a1) -- Line: 2816; upvalues: u3701 (val)
    return u3701[a1]
end

function u3705.ColorNameToColor3(a1) -- Line: 2820; upvalues: u3709 (val)
    return u3709[a1]
end

function u3705.GetColorNames() -- Line: 2824; upvalues: u3713 (val)
    return u3713
end

function u3705.GetAbilityNames(a1) -- Line: 2828; upvalues: u3705 (val)
    local v1 = u3705:Get(a1)

    if not v1 or not v1.Abilities then
        return {}
    end

    local v2 = {}

    for i, v in ipairs(v1.Abilities) do
        table.insert(v2, v[1])
    end

    return v2
end

function u3705.GetTasteFor(a1, a2, a3) -- Line: 2844; upvalues: u3733 (val)
    local v1 = u3733[a1]

    if not v1 then
        return nil
    end

    local Tastes = v1.Tastes
    v1 = Tastes and Tastes[a2]

    if not v1 then
        return nil
    end

    local _ipairs = ipairs
    local Likes = v1.Likes or {}

    for i, v in _ipairs(Likes) do
        if v == a3 then
            return "Like"
        end
    end

    local _ipairs_2 = ipairs
    local Hates = v1.Hates or {}

    for i2, i3 in _ipairs_2(Hates) do
        if i3 == a3 then
            return "Hate"
        end
    end

    return nil
end

function u3705.GetLvlStats(a1, a2) -- Line: 2867; upvalues: u3733 (val)
    local v1 = u3733[a1]

    if not v1 then
        return nil
    end

    local BonusesPerLevel = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("BeesAndHive")):WaitForChild("BeeStats")).BonusesPerLevel
    local v2 = a2 - 1

    return {
        Gather = 1 + v2 * BonusesPerLevel.Gather,
        Conversion = math.floor(v1.HoneyProductionAmount * (1 + v2 * BonusesPerLevel.Conversion) + 0.5),
        Movespeed = v1.Movespeed * (1 + v2 * BonusesPerLevel.Movespeed),
        Energy = math.floor(v1.MaxEnergy * (1 + v2 * BonusesPerLevel.Energy) + 0.5),
    }
end

u3705.GetLvlStats("Basic", 5)

function u3705.GetLvlSummary(a1, a2, a3) -- Line: 2886; upvalues: u3705 (val), u3733 (val)
    local v1 = u3705.GetLvlStats(a1, a2)

    if not v1 then
        return nil
    end

    local v2 = {Energy = v1.Energy, Movespeed = v1.Movespeed}
    local v3 = u3733[a1]
    local BeeStats = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("BeesAndHive")):WaitForChild("BeeStats"))
    local GatherAmount = v3.GatherAmount
    local Conversion = v1.Conversion

    if a3 then
        GatherAmount = GatherAmount * (1 + BeeStats.GiftedBonuses.Gather)
        Conversion = Conversion * (1 + BeeStats.GiftedBonuses.Conversion)
    end

    v2.GatherPerSecond = (math.floor(GatherAmount * v1.Gather + 0.5)) / v3.GatherTime
    v2.ConversionPerSecond = Conversion / v3.HoneyProductionTime

    return v2
end

function u3705.GetTags(a1) -- Line: 2909; upvalues: u3705 (val)
    local v1 = u3705:Get(a1)

    if not v1 then
        return {"Bee"}
    end

    local Tags = v1.Tags

    return {Tags[1], Tags[2], Tags[3], Tags[4]}
end

local v17 = ((game:GetService("ReplicatedStorage")):WaitForChild("Assets")):WaitForChild("BeeModels")

if v17 then
    for k7, i11 in pairs(u3733) do
        if type(k7) == "string" and type(i11) == "table" then
            v16 = v17:FindFirstChild(i11.ModelName or k7)

            if v16 then
                i11.Model = v16
            end
        end
    end
end

function u3705.ApplyMortarViewport(a1, a2, a3) -- Line: 2938
    print("[MortarView] called:", a2, a3)

    if not a1 then
        return
    end

    local MortarView = a1:FindFirstChild("MortarView")

    if MortarView then
        MortarView:Destroy()
    end

    if a2 ~= "Mortar" then
        a1.ImageTransparency = 0
        return
    end

    local v1 = if not a3 then "BeeModels" else "GiftedBeeModels"
    local v2 = ((game:GetService("ReplicatedStorage")):WaitForChild("Assets")):WaitForChild(v1)
    local v3 = v2:FindFirstChild("Mortar")

    if not v3 then
        warn("[MortarView] no Mortar model found in", v2.Name)
        return
    end

    a1.ImageTransparency = 1
    local ViewportFrame = Instance.new("ViewportFrame")
    ViewportFrame.Name = "MortarView"
    ViewportFrame.BackgroundTransparency = 1
    ViewportFrame.Size = UDim2.fromScale(1, 1)
    ViewportFrame.ZIndex = a1.ZIndex + 1
    ViewportFrame.Ambient = Color3.fromRGB(190, 190, 190)
    ViewportFrame.LightColor = Color3.new(1, 1, 1)
    local v4 = v3:Clone()
    v3 = (CFrame.new(0, 0, 0)) * CFrame.Angles(0, 0.6108652381980153, 0)
    v1 = v3 * v4.CFrame:Inverse()
    v4.CFrame = v3

    for i, v in ipairs(v4:GetDescendants()) do
        if v:IsA("BasePart") then
            v.CFrame = v1 * v.CFrame
        end
    end

    v4.Parent = ViewportFrame
    local Camera = Instance.new("Camera")
    Camera.FieldOfView = 40
    Camera.CFrame = CFrame.new(Vector3.new(0, 2.4000000953674316, 7.5), (Vector3.new(0, 0.20000000298023224, 0)))
    Camera.Parent = ViewportFrame
    ViewportFrame.CurrentCamera = Camera
    ViewportFrame.Parent = a1
end

return u3705