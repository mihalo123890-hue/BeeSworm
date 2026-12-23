--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Game.Equipment.Accessories
-- Decompile time: 8.71 ms

local BoolValue, Buffs_3, Children, MaxLevel, MaxLevel_2, configData
local Buffs = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Progression")):WaitForChild("Buffs"))
local u19 = {}
local u2218 = {}

for k, v in pairs({
    Hat = {Attachment = {"Head", "HatAttachment"}},
    ["Right Shoulder"] = {Attachment = {"RightUpperArm", "RightShoulderAttachment"}},
    ["Left Shoulder"] = {Attachment = {"LeftUpperArm", "LeftShoulderAttachment"}},
    ["Left Wing"] = {Attachment = {"UpperTorso", "BodyBackAttachment"}},
    ["Right Wing"] = {Attachment = {"UpperTorso", "BodyBackAttachment"}},
    Belt = {Attachment = {"LowerTorso", "WaistCenterAttachment"}},
    Boots = {Attachment = {"LeftFoot", "LeftFootAttachment"}},
    Container = {Attachment = {"BodyBackAttachment"}},
}) do
    table.insert(u19, k)
end

function u2218.GetSlotNames() -- Line: 32; upvalues: u19 (val)
    return u19
end

local u2231 = {}
u2231["Strange Goggles"] = {
    Cost = 77,
    Description = "This futuristic looking headset doesn't seem to do very much...",
    Slot = "Hat",
    BuffHidden = true,
    Buff = {
        {Type = "ContainerSpace", Value = 77, Op = "Add"},
        {Type = "DamageReduction", Value = 0.07, Op = "Add"},
    },
    Ingredients = {{"Micro-Converter", 1}, {"7ProngedCog", 7}},
    PurchaseEffect = function(a1, a2, a3) -- Line: 58
    end,
}
u2231.Helmet = {
    Cost = 30000,
    Description = "A hard hat that grants bonus pollen and helps prevent head injuries.",
    Slot = "Hat",
    Buff = {
        {Type = "PollenBonus", Value = 0.1, Op = "Add"},
        {Type = "DamageReduction", Value = 0.25, Op = "Add"},
    },
    Ingredients = {{"Pineapple", 5}, {"MoonCharm", 1}},
}
u2231["Propeller Hat"] = {
    Cost = 2500000,
    Description = "A playful hat that keeps the sun out of your eyes.",
    Slot = "Hat",
    Buff = {
        {Type = "PollenBonus", Value = 0.15, Op = "Add", Transient = false},
        {Type = "BeeAbilityRate", Value = 0.05, Op = "Add", Transient = false},
        {Type = "DamageReduction", Value = 0.1, Op = "Add"},
        {Type = "JumpPower", Value = 10, Op = "Add"},
    },
    Ingredients = {{"Gumdrops", 25}, {"Pineapple", 100}, {"MoonCharm", 5}},
}
u2231["Beekeeper's Mask"] = {
    Cost = 20000000,
    Description = "A veiled hat only worn by real-deal beekeepers.",
    Slot = "Hat",
    Buff = {
        {Type = "PollenBonus", Value = 0.2, Op = "Add", Transient = false},
        {
            Type = "PollenBonus",
            Value = 0.2,
            Op = "Add",
            Params = {Tag = "Bee Gather"},
            Transient = false,
        },
        {Type = "BeeAbilityRate", Value = 0.1, Op = "Add", Transient = false},
        {Type = "DamageReduction", Value = 0.25, Op = "Add", Transient = false},
    },
    Ingredients = {{"Enzymes", 5}, {"Glue", 3}, {"Glitter", 1}},
}
u2231["B.B.M. Mask"] = {
    Cost = 999999999999,
    Restricted = true,
    Description = "A strange looking hat brought back from ROBLOX retirement.",
    Slot = "Hat",
    Buff = {
        {Type = "ContainerSpace", Value = 75000, Op = "Add"},
        {Type = "BaseConversionRate", Value = 25, Op = "Add", Transient = false},
        {Type = "HoneyFromTokens", Value = 0.5, Op = "Add"},
        {Type = "BeeAttack", Value = 1, Op = "Add", Params = {Color = "Blue"}},
    },
}
u2231["Mondo B.B.M. Mask"] = {
    Cost = 999999999999,
    Restricted = true,
    Description = "A strange looking hat brought back from ROBLOX retirement.",
    Slot = "Hat",
    Buff = {
        {Type = "ContainerSpace", Value = 500000, Op = "Add"},
        {Type = "PollenBonus", Value = 0.1, Op = "Add", Transient = false},
        {
            Type = "PollenBonus",
            Value = 0.1,
            Op = "Add",
            Params = {Tag = "Bee Gather"},
            Transient = false,
        },
        {Type = "BaseConversionRate", Value = 50, Op = "Add", Transient = false},
        {Type = "HoneyFromTokens", Value = 0.5, Op = "Add"},
        {Type = "BeeAttack", Value = 1, Op = "Add"},
    },
}
local v1 = {
    Cost = 5000000000,
    Description = "Embrace hate to take on the form of a Demon Bee. Become both extremely unpleasant and powerful.",
    Slot = "Hat",
    Ingredients = {{"Stinger", 500}, {"RedExtract", 250}, {"Enzymes", 150}, {"Glue", 100}, {"InvigoratingVial", 1}},
}
local v2 = {}
local v3 = {Type = "PlayerAbility", Value = 1, Op = "Add"}
local v4 = {Ability = "X-Flame"}
v3.Params = v4
v2[1] = {Type = "PollenBonus", Value = 1.5, Op = "Mul", Params = {Color = "Red"}}
v2[2] = {Type = "PollenBonus", Value = 0.25, Op = "Add", Transient = false}
v2[3] = {Type = "ContainerSpaceMultiplier", Value = 1.5, Op = "Mul"}
v2[4] = {Type = "ContainerSpaceMultiplier", Value = 1.5, Params = {Color = "Red"}, Op = "Mul"}
v2[5] = {Type = "PollenConversion", Value = 0.2, Op = "Add", Params = {Color = "Red"}}
v2[6] = {Type = "PollenConversion", Value = 0.5, Op = "Add", Params = {Tag = "Flame"}}
v2[7] = {Type = "PollenBonus", Value = 1.25, Op = "Mul", Params = {Tag = "Flame"}}
v2[8] = {Type = "BeeAttackMultiplier", Value = 0.25, Op = "Add"}
v2[9] = {Type = "DamageReduction", Value = 0.35, Op = "Add"}
v2[10] = {Type = "BeeAbilityRate", Value = 0.2, Op = "Add"}
v2[11] = {
    Type = "PlayerAbility",
    Value = 1,
    Op = "Add",
    Params = {Ability = "Ignite", RequiredAccessory = "Fire Mask"},
}
v2[12] = v3
v1.Buff = v2
u2231["Demon Mask"] = v1
u2231["Diamond Mask"] = {
    Cost = 5000000000,
    Description = "Proudly show your extreme wealth to the world. Shine so brightly that others will complain.",
    Slot = "Hat",
    Ingredients = {{"BlueExtract", 250}, {"Oil", 150}, {"Glitter", 100}, {"Diamond", 5}, {"ComfortingVial", 1}},
    Buff = {
        {Type = "PollenBonus", Value = 1.5, Op = "Mul", Params = {Color = "Blue"}},
        {Type = "PollenConversion", Value = 0.15, Op = "Add", Params = {Color = "Blue"}},
        {Type = "PollenBonus", Value = 0.25, Op = "Add"},
        {Type = "ContainerSpaceMultiplier", Value = 3, Op = "Mul"},
        {Type = "PollenBonus", Value = 1.5, Op = "Mul", Params = {Tag = "Bubble"}},
        {Type = "DamageReduction", Value = 0.35, Op = "Add", Transient = false},
        {Type = "BeeAbilityRate", Value = 0.2, Op = "Add"},
        {
            Type = "PlayerAbility",
            Value = 1,
            Op = "Add",
            Params = {Ability = "Bubble Bombs", RequiredAccessory = "Bubble Mask"},
        },
        {Type = "PlayerAbility", Value = 1, Op = "Add", Params = {Ability = "Diamond Drain"}},
    },
}
u2231["Gummy Mask"] = {
    Cost = 5000000000,
    Description = "The official mask of a Gummy Soldier.",
    Slot = "Hat",
    Ingredients = {{"Glue", 250}, {"Enzymes", 100}, {"Oil", 100}, {"Glitter", 100}, {"SatisfyingVial", 1}},
    Buff = {
        {Type = "GooAmount", Value = 0.75, Op = "Add"},
        {Type = "GooConversion", Value = 0.1, Op = "Add"},
        {Type = "PollenBonus", Value = 1.25, Op = "Mul", Params = {Color = "White"}},
        {Type = "PollenBonus", Value = 0.25, Op = "Add", Transient = false},
        {Type = "ContainerSpaceMultiplier", Value = 1.5, Op = "Mul"},
        {Type = "ContainerSpaceMultiplier", Value = 1.5, Params = {Color = "White"}, Op = "Mul"},
        {Type = "DamageReduction", Value = 0.3, Op = "Add"},
        {Type = "BeeAbilityRate", Value = 0.2, Op = "Add"},
        {
            Type = "PlayerAbility",
            Value = 1,
            Op = "Add",
            Params = {Ability = "Coin Scatter", RequiredAccessory = "Honey Mask"},
        },
        {Type = "PlayerAbility", Value = 1, Op = "Add", Params = {Ability = "Gummy Morph"}},
    },
}
u2231["Honey Mask"] = {
    Cost = 100000000,
    Description = "This handsome mask is guaranteed to bring satisfaction into your life.",
    Slot = "Hat",
    Ingredients = {{"Treat", 9999}, {"Oil", 50}, {"Enzymes", 25}, {"Gold", 5}},
    Buff = {
        {Type = "PollenBonus", Value = 0.25, Op = "Add", Transient = false},
        {
            Type = "PollenBonus",
            Value = 0.25,
            Op = "Add",
            Params = {Tag = "Bee Gather"},
            Transient = false,
        },
        {Type = "ContainerSpaceMultiplier", Value = 1.25, Op = "Mul"},
        {Type = "HoneyFromTokens", Value = 0.5, Op = "Add"},
        {Type = "BaseConversionRate", Value = 80, Op = "Add", Transient = false},
        {Type = "DamageReduction", Value = 0.3, Op = "Add", Transient = false},
        {Type = "BeeAbilityRate", Value = 0.15, Op = "Add", Transient = false},
        {Type = "PlayerAbility", Value = 1, Op = "Add", Params = {Ability = "Coin Scatter"}},
    },
}
u2231["Bubble Mask"] = {
    Cost = 100000000,
    Description = "Harness the power of the sea to enhance your Blue pollen gathering.",
    Slot = "Hat",
    Ingredients = {{"Blueberry", 500}, {"BlueExtract", 50}, {"Oil", 25}, {"Glitter", 15}},
    Buff = {
        {Type = "PollenBonus", Value = 1.5, Op = "Mul", Params = {Color = "Blue"}},
        {Type = "ContainerSpaceMultiplier", Value = 1.5, Op = "Mul"},
        {
            Type = "ContainerSpaceMultiplier",
            Color = "Blue",
            Value = 1.25,
            Op = "Mul",
            Params = {Color = "Blue"},
        },
        {Type = "PollenBonus", Value = 1.25, Op = "Mul", Params = {Tag = "Bubble"}},
        {Type = "DamageReduction", Value = 0.3, Op = "Add", Transient = false},
        {Type = "BeeAbilityRate", Value = 0.15, Op = "Add", Transient = false},
        {Type = "PlayerAbility", Value = 1, Op = "Add", Params = {Ability = "Bubble Bombs"}},
    },
}
u2231["Fire Mask"] = {
    Cost = 100000000,
    Description = "Ignite your mind to enhance your Red bees.",
    Slot = "Hat",
    Ingredients = {{"Strawberry", 500}, {"RedExtract", 50}, {"Enzymes", 25}, {"Glue", 15}},
    Buff = {
        {Type = "PollenBonus", Value = 1.5, Op = "Mul", Params = {Color = "Red"}},
        {Type = "ContainerSpaceMultiplier", Value = 1.5, Op = "Mul"},
        {Type = "PollenConversion", Value = 0.15, Op = "Add", Params = {Color = "Red"}},
        {Type = "PollenConversion", Value = 0.5, Op = "Add", Params = {Tag = "Flame"}},
        {Type = "BeeAttackMultiplier", Value = 0.15, Op = "Add"},
        {Type = "DamageReduction", Value = 0.35, Op = "Add", Transient = false},
        {Type = "BeeAbilityRate", Value = 0.15, Op = "Add", Transient = false},
        {Type = "PlayerAbility", Value = 1, Op = "Add", Params = {Ability = "Ignite"}},
    },
}
u2231["Brave Guard"] = {
    Cost = 300000,
    Description = "A right shoulder pad crafted by a Brave Bee.",
    Slot = "Right Shoulder",
    Buff = {
        {Type = "ContainerSpace", Value = 15000, Op = "Add"},
        {Type = "PollenBonus", Value = 0.05, Op = "Add", Params = {Color = "White"}},
        {Type = "BeeAttack", Value = 1, Op = "Add", Params = {Color = "Colorless"}},
    },
    Ingredients = {{"Stinger", 3}},
}
u2231["Hasty Guard"] = {
    Cost = 300000,
    Description = "A right shoulder pad crafted by a Hasty Bee.",
    Slot = "Right Shoulder",
    Buff = {
        {Type = "ContainerSpace", Value = 15000, Op = "Add"},
        {Type = "BeeMovespeedMultiplier", Value = 0.01, Op = "Add"},
        {Type = "PlayerMovespeed", Value = 1.1, Op = "Mul"},
    },
    Ingredients = {{"MoonCharm", 5}},
}
u2231["Bomber Guard"] = {
    Cost = 300000,
    Description = "A left shoulder pad crafted by a Bomber Bee.",
    Slot = "Left Shoulder",
    Buff = {
        {Type = "ContainerSpace", Value = 15000, Op = "Add"},
        {Type = "PollenBonus", Value = 0.05, Op = "Add", Params = {Color = "White"}},
        {Type = "PollenBonus", Value = 0.15, Op = "Add", Params = {Tag = "Bomb"}},
    },
    Ingredients = {{"SunflowerSeed", 25}},
}
u2231["Looker Guard"] = {
    Cost = 300000,
    Description = "A left shoulder pad crafted by a Looker Bee.",
    Slot = "Left Shoulder",
    Buff = {
        {Type = "ContainerSpace", Value = 15000, Op = "Add"},
        {Type = "CriticalChance", Value = 0.01, Op = "Add"},
        {Type = "CriticalPower", Value = 0.25, Op = "Add"},
    },
    Ingredients = {{"SunflowerSeed", 25}},
}
u2231["Blue Guard"] = {
    Cost = 1000000,
    Description = "A durable pad worn on the right shoulder of Blue Beekeepers.",
    Slot = "Right Shoulder",
    Buff = {
        {Type = "ContainerSpace", Value = 25000, Op = "Add"},
        {Type = "PollenBonus", Value = 0.15, Op = "Add", Params = {Color = "Blue"}},
        {Type = "DamageReduction", Value = 0.05, Op = "Add"},
        {Type = "BeeAttack", Value = 1, Op = "Add", Params = {Color = "Blue"}},
    },
    Ingredients = {{"Blueberry", 50}, {"RoyalJelly", 1}, {"MoonCharm", 3}},
}
u2231["Elite Blue Guard"] = {
    Cost = 5000000,
    Description = "A Blue Guard reserved for the most dedicated Blue Beekeepers.",
    Slot = "Right Shoulder",
    Buff = {
        {Type = "ContainerSpace", Value = 75000, Op = "Add"},
        {Type = "PollenBonus", Value = 0.25, Op = "Add", Params = {Color = "Blue"}},
        {Type = "DamageReduction", Value = 0.07, Op = "Add"},
        {Type = "CriticalPower", Value = 0.5, Op = "Add"},
        {Type = "BeeAttack", Value = 1, Op = "Add", Params = {Color = "Blue"}},
    },
    Ingredients = {{"BlueExtract", 3}, {"Blueberry", 50}, {"RoyalJelly", 5}, {"MoonCharm", 15}},
}
u2231["Bucko Guard"] = {
    Cost = 30000000,
    Description = "A piece of armor forged by the leader of the Blue Bees!",
    Slot = "Right Shoulder",
    Buff = {
        {Type = "ContainerSpace", Value = 150000, Op = "Add"},
        {Type = "PollenBonus", Value = 0.35, Op = "Add", Params = {Color = "Blue"}},
        {Type = "PollenBonus", Value = 0.1, Op = "Add", Params = {Tag = "Blue Bomb"}},
        {Type = "DamageReduction", Value = 0.1, Op = "Add"},
        {Type = "CriticalPower", Value = 0.75, Op = "Add"},
        {Type = "BeeAttack", Value = 2, Op = "Add", Params = {Color = "Blue"}},
    },
    Ingredients = {{"BlueExtract", 10}, {"Blueberry", 100}, {"Glue", 5}, {"MoonCharm", 75}},
}
u2231["Cobalt Guard"] = {
    Cost = 200000000,
    Description = "A guard bestowed with the heroic power of Cobalt Bee - Defender of the Blue Bees.",
    Slot = "Right Shoulder",
    Ingredients = {{"BlueExtract", 100}, {"Stinger", 100}, {"Enzymes", 50}, {"Glitter", 25}},
    Buff = {
        {Type = "ContainerSpace", Value = 250000, Op = "Add"},
        {Type = "PollenBonus", Value = 0.5, Op = "Add", Params = {Color = "Blue"}},
        {Type = "PollenBonus", Value = 0.2, Op = "Add", Params = {Tag = "Blue Bomb"}},
        {Type = "DamageReduction", Value = 0.1, Op = "Add"},
        {Type = "CriticalPower", Value = 1, Op = "Add"},
        {Type = "BeeAttack", Value = 3, Op = "Add", Params = {Color = "Blue"}},
        {Type = "PlayerAbility", Value = 1, Op = "Add", Params = {Ability = "Haste Pulser"}},
    },
}
u2231["Red Guard"] = {
    Cost = 750000,
    Description = "A durable pad worn on the left shoulder of Red Beekeepers.",
    Slot = "Left Shoulder",
    Buff = {
        {Type = "ContainerSpace", Value = 25000, Op = "Add"},
        {Type = "PollenBonus", Value = 0.15, Op = "Add", Params = {Color = "Red"}},
        {Type = "DamageReduction", Value = 0.05, Op = "Add"},
        {Type = "BeeAttack", Value = 1, Op = "Add", Params = {Color = "Red"}},
    },
    Ingredients = {{"Strawberry", 50}, {"RoyalJelly", 1}, {"Stinger", 1}},
}
u2231["Elite Red Guard"] = {
    Cost = 5000000,
    Description = "A Red Guard reserved for the most dedicated Red Beekeepers.",
    Slot = "Left Shoulder",
    Buff = {
        {Type = "ContainerSpace", Value = 75000, Op = "Add"},
        {Type = "PollenBonus", Value = 0.25, Op = "Add", Params = {Color = "Red"}},
        {Type = "DamageReduction", Value = 0.07, Op = "Add"},
        {Type = "CriticalChance", Value = 0.05, Op = "Add"},
        {Type = "BeeAttack", Value = 1, Op = "Add", Params = {Color = "Red"}},
    },
    Ingredients = {{"RedExtract", 3}, {"Strawberry", 50}, {"RoyalJelly", 5}, {"Stinger", 5}},
}
u2231["Riley Guard"] = {
    Cost = 30000000,
    Description = "A piece of armor forged by the leader of the Red Bees!",
    Slot = "Left Shoulder",
    Buff = {
        {Type = "ContainerSpace", Value = 150000, Op = "Add"},
        {Type = "PollenBonus", Value = 0.35, Op = "Add", Params = {Color = "Red"}},
        {Type = "PollenBonus", Value = 0.1, Op = "Add", Params = {Tag = "Red Bomb"}},
        {Type = "DamageReduction", Value = 0.1, Op = "Add"},
        {Type = "CriticalChance", Value = 0.08, Op = "Add"},
        {Type = "BeeAttack", Value = 2, Op = "Add", Params = {Color = "Red"}},
    },
    Ingredients = {{"RedExtract", 10}, {"Strawberry", 100}, {"Glue", 5}, {"Stinger", 25}},
}
u2231["Crimson Guard"] = {
    Cost = 200000000,
    Description = "A guard bestowed with the heroic power of Crimson Bee - Defender of the Red Bees.",
    Slot = "Left Shoulder",
    Ingredients = {{"RedExtract", 100}, {"Stinger", 100}, {"Oil", 50}, {"Glitter", 25}},
    Buff = {
        {Type = "ContainerSpace", Value = 250000, Op = "Add"},
        {Type = "PollenBonus", Value = 0.5, Op = "Add", Params = {Color = "Red"}},
        {Type = "PollenBonus", Value = 0.2, Op = "Add", Params = {Tag = "Red Bomb"}},
        {Type = "DamageReduction", Value = 0.1, Op = "Add"},
        {Type = "CriticalChance", Value = 0.1, Op = "Add"},
        {Type = "BeeAttack", Value = 3, Op = "Add", Params = {Color = "Red"}},
        {Type = "PlayerAbility", Value = 1, Op = "Add", Params = {Ability = "Focus Pulser"}},
    },
}
u2231["Belt Pocket"] = {
    Cost = 14000,
    Description = "Attaches to your waist to expand the size of your container.",
    Slot = "Belt",
    Buff = {
        {Type = "ContainerSpace", Value = 5000, Op = "Add"},
        {Type = "BaseConversionRate", Value = 10, Op = "Add", Transient = false},
        {Type = "Luck", Value = 0.25, Op = "Add", Transient = false},
    },
    Ingredients = {{"SunflowerSeed", 10}},
}
u2231["Belt Bag"] = {
    Cost = 440000,
    Description = "A convenient pouch designed for easy access.",
    Slot = "Belt",
    Buff = {
        {Type = "ContainerSpace", Value = 25000, Op = "Add"},
        {Type = "BaseConversionRate", Value = 20, Op = "Add", Transient = false},
        {Type = "Luck", Value = 0.5, Op = "Add", Transient = false},
    },
    Ingredients = {{"Pineapple", 50}, {"SunflowerSeed", 50}, {"Stinger", 3}},
}
u2231["Mondo Belt Bag"] = {
    Cost = 12400000,
    Description = "A highly-embelished Belt Bag imported from a far away land.",
    Slot = "Belt",
    Buff = {
        {Type = "ContainerSpace", Value = 100000, Op = "Add"},
        {Type = "BaseConversionRate", Value = 50, Op = "Add", Transient = false},
        {Type = "Luck", Value = 0.75, Op = "Add", Transient = false},
        {Type = "PollenBonus", Value = 0.1, Op = "Add", Params = {Tag = "Buzz Bomb"}},
        {Type = "BeeAttack", Value = 1, Op = "Add", Params = {Color = "Colorless"}},
    },
    Ingredients = {{"SoftWax", 1}, {"Pineapple", 150}, {"SunflowerSeed", 150}, {"Stinger", 10}},
}
u2231["Honeycomb Belt"] = {
    Cost = 75000000,
    Description = "A luxurious faux honeycomb you can wear as a belt to greatly enhance your pollen capacity.",
    Slot = "Belt",
    Buff = {
        {Type = "ContainerSpace", Value = 150000, Op = "Add"},
        {Type = "ContainerSpaceMultiplier", Value = 0.25, Op = "Add"},
        {Type = "BaseConversionRate", Value = 75, Op = "Add", Transient = false},
        {Type = "Luck", Value = 1, Op = "Add", Transient = false},
        {Type = "PollenBonus", Value = 0.2, Op = "Add", Params = {Tag = "Buzz Bomb"}},
        {Type = "HoneyFromTokens", Value = 0.5, Op = "Add"},
        {Type = "BeeAttack", Value = 1, Op = "Add", Params = {Color = "Colorless"}},
    },
    Ingredients = {{"Enzymes", 50}, {"Glue", 50}, {"Oil", 25}},
}
u2231["Petal Belt"] = {
    Cost = 15000000000,
    Description = "Drape these petals about your waist to harness unlimited flower power.",
    Slot = "Belt",
    Buff = {
        {Type = "ContainerSpace", Value = 250000, Op = "Add"},
        {Type = "ContainerSpaceMultiplier", Value = 0.5, Op = "Add"},
        {Type = "BaseConversionRate", Value = 100, Op = "Add", Transient = false},
        {Type = "Luck", Value = 1.01, Op = "Add", Transient = false},
        {Type = "HoneyFromTokens", Value = 0.75, Op = "Add"},
        {Type = "PollenBonus", Value = 0.3, Op = "Add", Params = {Tag = "Buzz Bomb"}},
        {Type = "BeeAttack", Value = 1, Op = "Add", Params = {Color = "Colorless"}},
        {Type = "PlayerAbility", Value = 1, Op = "Add", Params = {Ability = "Petal Storm"}},
    },
    Ingredients = {{"SpiritPetal", 1}, {"StarJelly", 25}, {"Glitter", 50}, {"Glue", 100}},
}
u2231["Coconut Belt"] = {
    Cost = 7500000000000,
    Description = "This cumberbund creates Combo Coconuts that can be juggled for massive boosts!",
    Slot = "Belt",
    Buff = {
        {Type = "ContainerSpace", Value = 350000, Op = "Add"},
        {Type = "ContainerSpaceMultiplier", Value = 0.75, Op = "Add"},
        {Type = "BaseConversionRate", Value = 120, Op = "Add", Transient = false},
        {Type = "Luck", Value = 1.02, Op = "Add", Transient = false},
        {Type = "HoneyFromTokens", Value = 1, Op = "Add"},
        {Type = "PollenBonus", Value = 1.1, Op = "Mul", Params = {Zone = "Coconut Field"}},
        {Type = "PollenBonus", Value = 0.1, Op = "Add", Params = {Tag = "Gifted Bee"}},
        {Type = "BeeAttack", Value = 1, Op = "Add"},
        {
            Type = "PlayerAbility",
            Value = 1,
            Op = "Add",
            Params = {Ability = "Petal Storm", RequiredAccessory = "Petal Belt"},
        },
        {Type = "PlayerAbility", Value = 1, Op = "Add", Params = {Ability = "Combo Coconuts"}},
    },
    Ingredients = {
        {"Coconut", 500},
        {"TropicalDrink", 1500},
        {"PurplePotion", 200},
        {"HardWax", 200},
        {"RefreshingVial", 3},
        {"Turpentine", 3},
    },
}
u2231["Basic Boots"] = {
    Cost = 4400,
    Description = "Collect pollen as you walk through flowers!",
    Slot = "Boots",
    Buff = {
        {Type = "PlayerMovespeed", Value = 4, Op = "Add"},
        {Type = "MovementCollection", Value = 2, Op = "Add"},
    },
    Ingredients = {{"SunflowerSeed", 3}, {"Blueberry", 3}},
}
u2231["Hiking Boots"] = {
    Cost = 2200000,
    Description = "A durable pair of boots helpful for traversing the mountain.",
    Slot = "Boots",
    Buff = {
        {Type = "BeeAttack", Value = 1, Op = "Add"},
        {Type = "PlayerMovespeed", Value = 5, Op = "Add"},
        {Type = "JumpPower", Value = 10, Op = "Add"},
        {Type = "MovementCollection", Value = 6, Op = "Add"},
    },
    Ingredients = {{"Blueberry", 50}, {"Strawberry", 50}},
}
u2231["Beekeeper's Boots"] = {
    Cost = 15000000,
    Description = "Practical and stylish boots that aid in the beekeeping process.",
    Slot = "Boots",
    Buff = {
        {
            Type = "PollenBonus",
            Params = {Tag = "Bee Gather"},
            Value = 0.25,
            Op = "Add",
            Transient = false,
        },
        {Type = "BeeAttack", Value = 1, Op = "Add"},
        {Type = "PlayerMovespeed", Value = 6, Op = "Add"},
        {Type = "JumpPower", Value = 20, Op = "Add"},
        {Type = "MovementCollection", Value = 10, Op = "Add"},
    },
    Ingredients = {{"Oil", 5}, {"BlueExtract", 3}, {"RedExtract", 3}},
}
u2231["Coconut Clogs"] = {
    Cost = 10000000000,
    Description = "Kick around Coconuts with this pair of clunky kicks for a surge of speed.",
    Slot = "Boots",
    Buff = {
        {Type = "PollenBonus", Value = 0.15, Op = "Add"},
        {Type = "PollenBonus", Value = 1.15, Op = "Mul", Params = {Zone = "Coconut Field"}},
        {Type = "HoneyFromTokens", Value = 0.25, Op = "Add"},
        {Type = "BeeAttack", Value = 2, Op = "Add"},
        {Type = "PlayerMovespeed", Value = 7, Op = "Add"},
        {Type = "JumpPower", Value = 22, Op = "Add"},
        {Type = "MovementCollection", Value = 14, Op = "Add"},
        {Type = "PlayerAbility", Value = 1, Op = "Add", Params = {Ability = "Coconut Haste"}},
    },
    Ingredients = {{"Coconut", 150}, {"TropicalDrink", 50}, {"Glue", 100}, {"Oil", 100}, {"RefreshingVial", 1}},
}
u2231["Gummy Boots"] = {
    Cost = 100000000000,
    Description = "Squishy boots that leave a trail of Goo wherever you go.",
    Slot = "Boots",
    Buff = {
        {Type = "GooAmount", Value = 0.25, Op = "Add", Transient = false},
        {Type = "PollenBonus", Value = 0.2, Op = "Add"},
        {Type = "HoneyFromTokens", Value = 0.5, Op = "Add", Transient = false},
        {Type = "BeeAttack", Value = 3, Op = "Add"},
        {Type = "PlayerMovespeed", Value = 9, Op = "Add"},
        {Type = "JumpPower", Value = 22, Op = "Add"},
        {Type = "MovementCollection", Value = 16, Op = "Add"},
        {
            Type = "PlayerAbility",
            Value = 1,
            Op = "Add",
            Params = {Ability = "Coconut Haste"},
            RequiredAccessory = "Coconut Clogs",
        },
        {Type = "MovementGoo", Value = 1, Op = "Add"},
    },
    Ingredients = {
        {"Glue", 500},
        {"RedExtract", 250},
        {"BlueExtract", 250},
        {"Glitter", 250},
        {"SatisfyingVial", 1},
        {"MotivatingVial", 1},
    },
}
u2231.Pouch = {
    Cost = 0,
    Description = "A small bag.",
    Slot = "Container",
    Buff = {{Type = "ContainerSpace", Value = 200, Op = "Add"}},
}
u2231.Jar = {
    Cost = 650,
    Description = "A durable plastic jar. Holds over twice as much as the Pouch!",
    Slot = "Container",
    Buff = {{Type = "ContainerSpace", Value = 750, Op = "Add"}},
}
u2231.Backpack = {
    Cost = 5500,
    Description = "A heavy-duty backpack.",
    Slot = "Container",
    Buff = {{Type = "ContainerSpace", Value = 3500, Op = "Add"}},
}
u2231.Canister = {
    Cost = 22000,
    Description = "A high-tech container that improves conversion speed.",
    Slot = "Container",
    Buff = {
        {Type = "ContainerSpace", Value = 10000, Op = "Add"},
        {Type = "BaseProductionRate", Value = 0.3, Op = "Add"},
    },
}
u2231["Mega-Jug"] = {
    Cost = 50000,
    Description = "A humongous jug!",
    Slot = "Container",
    Buff = {
        {Type = "ContainerSpace", Value = 25000, Op = "Add"},
        {Type = "BaseProductionRate", Value = 0.4, Op = "Add"},
    },
}
u2231.Compressor = {
    Cost = 160000,
    Description = "A machine which packs pollen to increase space.",
    Slot = "Container",
    Buff = {
        {Type = "ContainerSpace", Value = 50000, Op = "Add"},
        {Type = "BaseProductionRate", Value = 0.55, Op = "Add"},
    },
}
u2231["Elite Barrel"] = {
    Cost = 650000,
    Description = "The worlds most advanced barrel. Increases pollen from certain fields.",
    Slot = "Container",
    Buff = {
        {Type = "ContainerSpace", Value = 125000, Op = "Add"},
        {Type = "BaseProductionRate", Value = 0.7, Op = "Add"},
    },
}
u2231["Port-O-Hive"] = {
    Cost = 1250000,
    Description = "A miniature hive you can wear on your back! Instantly converts some pollen to honey.",
    Slot = "Container",
    Buff = {
        {Type = "ContainerSpace", Value = 250000, Op = "Add"},
        {Type = "BaseProductionRate", Value = 1, Op = "Add"},
        {Type = "PollenConversion", Value = 0.05, Op = "Add"},
    },
}
u2231["Red Port-O-Hive"] = {
    Cost = 12500000,
    Description = "A Port-O-Hive dipped in shiney red paint.",
    Slot = "Container",
    Ingredients = {{"RedExtract", 2}, {"SoftWax", 2}},
    Buff = {
        {Type = "ContainerSpace", Value = 400000, Op = "Add"},
        {Type = "BaseProductionRate", Value = 1.5, Op = "Add"},
        {Type = "BaseProductionRate", Value = 0.1, Op = "Add", Params = {Color = "Red"}},
        {Type = "PollenConversion", Value = 0.1, Op = "Add", Params = {Color = "Red"}},
        {Type = "PollenBonus", Value = 0.1, Op = "Add", Params = {Color = "Red"}},
    },
}
u2231["Blue Port-O-Hive"] = {
    Cost = 12500000,
    Description = "A Port-O-Hive dipped in shiney blue paint.",
    Slot = "Container",
    Ingredients = {{"BlueExtract", 2}, {"SoftWax", 2}},
    Buff = {
        {Type = "ContainerSpace", Value = 400000, Op = "Add"},
        {Type = "BaseProductionRate", Value = 1.5, Op = "Add"},
        {Type = "BaseProductionRate", Value = 0.1, Op = "Add", Params = {Color = "Blue"}},
        {Type = "PollenConversion", Value = 0.1, Op = "Add", Params = {Color = "Blue"}},
        {Type = "PollenBonus", Value = 0.1, Op = "Add", Params = {Color = "Blue"}},
    },
}
u2231["Porcelain Port-O-Hive"] = {
    Cost = 250000000,
    Description = "A rare and precious Port-O-Hive that boosts white pollen.",
    Slot = "Container",
    Buff = {
        {Type = "ContainerSpace", Value = 600000, Op = "Add"},
        {Type = "BaseProductionRate", Value = 2.5, Op = "Add"},
        {Type = "ConversionAtHive", Value = 1.25, Op = "Mul"},
        {Type = "PollenConversion", Value = 0.1, Op = "Add"},
        {Type = "PollenBonus", Value = 0.5, Op = "Add", Params = {Color = "White"}},
    },
    Ingredients = {{"Glitter", 3}, {"SoftWax", 3}, {"MoonCharm", 10}},
}
v1 = {
    Cost = 25000000000,
    Description = "A back-mounted coconut that protects you during emergencies.",
    Slot = "Container",
    Ingredients = {
        {"Coconut", 250},
        {"TropicalDrink", 150},
        {"RedExtract", 150},
        {"BlueExtract", 150},
        {"RefreshingVial", 2},
    },
}
v2 = {}
local v5 = {Type = "PlayerAbility", Value = 1, Op = "Add", Params = {Ability = "Inspire Coconuts"}}
local v6 = {Type = "PlayerAbility", Value = 1, Op = "Add"}
local v7 = {Ability = "Emergency Coconut Shield"}
v6.Params = v7
v2[1] = {Type = "ContainerSpace", Value = 1000000, Op = "Add"}
v2[2] = {Type = "ContainerSpace", Value = 1.25, Op = "Mul", Params = {Zone = "Coconut Field"}}
v2[3] = {Type = "BaseProductionRate", Value = 4, Op = "Add"}
v2[4] = {Type = "ConversionAtHive", Value = 1.5, Op = "Mul"}
v2[5] = {Type = "PollenConversion", Value = 0.1, Op = "Add"}
v2[6] = {Type = "PollenConversion", Value = 0.1, Op = "Add", Params = {Color = "White"}}
v2[7] = {Type = "PollenBonus", Value = 1, Op = "Add", Params = {Color = "White"}}
v2[8] = v5
v2[9] = v6
v1.Buff = v2
u2231["Coconut Canister"] = v1

function configData(a1) -- Line: 2026; upvalues: configData (val)
    if a1:IsA("BasePart") then
        a1.CanCollide = false
        a1.Anchored = false
        a1.Massless = true
    end

    for i, v in ipairs(a1:GetChildren()) do
        configData(v)
    end
end

local function resetGeneratedContainerChildren(a1) -- Line: 2037
    for i, v in ipairs(a1:GetChildren()) do
        if not v:IsA("Script") then
            if v:IsA("BoolValue") and v.Name == "NoMorph" then
                v:Destroy()
            end
        elseif v.Name == "UpdateMeter" or v:IsA("BoolValue") and v.Name == "NoMorph" then
            v:Destroy()
        end
    end
end

local Welder = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Utils")):WaitForChild("Welder"))
local GearAttachmentManager = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Utils")):WaitForChild("GearAttachmentManager"))

for k2, i in pairs(u2231) do
    i.Name = k2

    if i.Buff then
        if typeof(i.Buff) ~= "function" then
            for i2, j in ipairs(i.Buff) do
                j.Transient = true
            end

            Buffs.AddType({
                Name = i.Name,
                Stack = "Refresh",
                Hidden = if i.Slot ~= "Container" then i.BuffHidden else true,
                Mute = true,
                Transient = true,
                DisplayPermanent = true,
                Equip = true,
                Color = Color3.fromRGB(255, 241, 128),
                BackgroundTransparency = 1,
                Mods = i.Buff,
            })

            if not i.Buffs then
                i.Buffs = {}
            end

            table.insert(
                i.Buffs,
                {i.Name, 1}
            )
        else
            if not i.MaxLevel then
                i.MaxLevel = 10
            end

            i.LevelToBuffs = {}
            MaxLevel = i.MaxLevel

            for k3 = 1, MaxLevel do
                v3 = i.Buff(k3)
                v4 = i.Name .. " (Lvl " .. k3 .. ")"

                Buffs.AddType({
                    Name = v4,
                    Stack = "Refresh",
                    VisualCount = k3,
                    DisplayPermanent = true,
                    Mute = true,
                    Transient = true,
                    Equip = true,
                    Color = Color3.fromRGB(255, 241, 128),
                    BackgroundTransparency = 1,
                    Mods = v3,
                    Hidden = i.BuffHidden,
                })

                i.LevelToBuffs[k3] = {{v4, 1}}
            end
        end
    end

    v5 = script:FindFirstChild(k2)

    if v5 then
        if not v5:IsA("Folder") then
            configData(v5)
            Welder(v5)
            v5.DescendantAdded:Connect(configData)
            v5.DescendantRemoving:Connect(configData)

            i.Model = v5

            if i.Slot == "Container" then
                resetGeneratedContainerChildren(v5)

                script.UpdateMeter:Clone().Parent = v5
                BoolValue = Instance.new("BoolValue")
                BoolValue.Name = "NoMorph"
                BoolValue.Value = true
                BoolValue.Parent = v5
            end
        else
            Children = v5:GetChildren()

            for i3, n in ipairs(Children) do
                configData(n)
                Welder(n)
                n.DescendantAdded:Connect(configData)
                n.DescendantRemoving:Connect(configData)
            end

            i.Models = Children
        end
    end

    i.Description = i.Description .. "\n\n[" .. i.Slot .. "]"
    Buffs_3 = i.Buffs or i.LevelToBuffs[1]

    if #Buffs_3 == 1 then
        v6 = Buffs_3[1][1]
        v7 = Buffs.GetDesc(v6, nil, true)

        if not v7 then
            error("no desc for " .. v6)
        end

        i.Description = i.Description .. v7
    end

    if i.UpgradeQuestTasks then
        MaxLevel_2 = i.MaxLevel or 10
        v6 = MaxLevel_2 - 1

        for m = 1, v6 do
            v5 = i.UpgradeQuestTasks(m)
            ;(require(((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Progression")):WaitForChild("Quests")))):Create({
                Name = "Upgrade: " .. i.Name .. " (Lvl " .. m + 1 .. ")",
                Tasks = v5,
                Rewards = {},
                OnComplete = function(a1) -- Line: 2146; upvalues: i (val)
                    local AccessoryTools = require(game.ServerStorage.AccessoryTools)
                    AccessoryTools.SetLevel(a1, i.Name, AccessoryTools.GetLevel(a1, i.Name) + 1)
                end,
            })
        end
    end
end

function u2218.Exists(a1) -- Line: 2156; upvalues: u2231 (val)
    return u2231[a1] ~= nil
end

function u2218.Get(a1) -- Line: 2160; upvalues: u2231 (val)
    return u2231[a1]
end

function u2218.GetTypes() -- Line: 2164; upvalues: u2231 (val)
    return u2231
end

function u2218.GetStat(a1, a2) -- Line: 2168; upvalues: u2218 (val)
    local v1 = u2218.Get(a1)

    if v1 then
        return v1[a2]
    end

    return nil
end

function u2218.Make(a1) -- Line: 2177; upvalues: u2231 (val), GearAttachmentManager (val)
    local v1 = u2231[a1]

    if not v1 then
        return nil
    end

    if not v1.Models then
        return GearAttachmentManager.Prepare(v1.Model:Clone())
    end

    local v2 = {}

    for i, v in ipairs(v1.Models) do
        table.insert(v2, (GearAttachmentManager.Prepare((v:Clone()))))
    end

    return v2, true
end

return u2218