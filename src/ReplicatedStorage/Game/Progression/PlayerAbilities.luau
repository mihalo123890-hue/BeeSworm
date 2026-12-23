--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Game.Progression.PlayerAbilities
-- Decompile time: 2.67 ms

local v1
local u642 = {}
u642["X-Flame"] = {
    Description = "Every 25th Battle Ability Token (any token that can spawn during battle) spawns 29 Flames in an X shape around you.\nPollen collected by these Flames is increased by the number of Red Bees in your hive (+2% per red bee, 4% if Gifted).",
    Cooldown = 20,
    Trigger = {{Type = "Collect Tokens", Tag = "Battle", Amount = 25}},
    Effect = {{Type = "FlameSpireX"}},
    Color = Color3.fromRGB(0, 255, 0),
}
u642.Ignite = {
    Description = "Every 15th Red Ability Token spawns 5 Flames for 4s.\nPollen from these Flames is increased by the number of Red Bees in your hive (+2% per red bee, 4% if Gifted).",
    Trigger = {{Type = "Collect Tokens", Tag = "Red Ability", Amount = 15}},
    Effect = {{Type = "Ignite"}},
    Color = Color3.fromRGB(0, 255, 0),
}
u642["Diamond Drain"] = {
    Description = "Every 30th Blue Ability Token converts 5m pollen plus a percentage of the Convert Amount\nof all your bees combined (10% per blue bee + 50% per Gifted blue bee type),\nand pollinates 10 (+3 per blue bee) blue flowers within the field. (Cooldown: 45s)",
    Cooldown = 45,
    Trigger = {{Type = "Collect Tokens", Tag = "Blue", Amount = 30}},
    Effect = {{Type = "DiamondDrain"}},
    Color = Color3.fromRGB(0, 255, 0),
}
u642["Gummy Morph"] = {
    Description = "After collecting 10 Gummy Bee Ability Tokens or using 30 Gumdrops, covers the entire field in Goo and transforms you into Gummy Bear,\ngranting +75% Goo, 100% Instant Goo Conversion and greatly enhancing your Gummy Bee for 10 seconds.",
    Cooldown = 0,
    Trigger = {{Type = "Use Gumdrops Or Gummy Bee", Amount = 30}},
    Effect = {{Type = "GummyMorph"}},
    Color = Color3.fromRGB(0, 255, 0),
}
u642["Emergency Coconut Shield"] = {
    Description = "Upon taking damage, activates a shield that grants 100% Defense and x1.25 Bee Attack for 10 seconds,\n and drops 5 Falling Coconuts into the field. (Cooldown: 5 minutes)",
    Cooldown = 300,
    HideTriggerCount = true,
    Trigger = {{Type = "Take Damage", Amount = 1}},
    Effect = {{Type = "CoconutShield"}},
    Color = Color3.fromRGB(0, 255, 0),
}
u642["Inspire Coconuts"] = {
    Description = "Every 5th stack of Inspire you obtain spawns 5 Falling Coconuts into the field, which collect pollen and damage enemies.\nCatching a Falling Coconut converts pollen equal to 100% (+25% per Field's Boost Stack) of your swarm's Convert Total into honey tokens.",
    Trigger = {{Type = "Have Total", Tag = "Inspire BuffStacks", Amount = 5}},
    Effect = {{Type = "InspireCoconuts"}},
    Color = Color3.fromRGB(0, 255, 0),
}
u642["Focus Pulser"] = {
    Description = "Every 30th Focus Token releases a Red Pulse, which hops to each red bee collecting pollen around them.\nPower increases with each hop.",
    Cooldown = 0,
    Trigger = {{Type = "Collect Tokens", Tag = "Focus", Amount = 30}},
    Effect = {{Type = "Pulse", Color = "Red"}},
    Color = Color3.fromRGB(0, 255, 0),
}
u642["Haste Pulser"] = {
    Description = "Every 30th Haste Token releases a Blue Pulse, which hops to each blue bee collecting pollen around them.\nPower increases with each hop.",
    Cooldown = 0,
    Trigger = {{Type = "Collect Tokens", Tag = "Haste", Amount = 30}},
    Effect = {{Type = "Pulse", Color = "Blue"}},
    Color = Color3.fromRGB(0, 255, 0),
}
u642["Flame Slash"] = {
    Description = "Every 10th collector swing spawns 3 Flame Spires.\nSpires collect (3R/1W/1B) per second from 9 flowers for 5 second.\nPollen is increased by 20% per red bee.",
    Cooldown = 0,
    Trigger = {{Type = "Collect Tokens", Tag = "Red", Amount = 50}},
    Effect = {{Type = "FlameSpireX"}},
    Color = Color3.fromRGB(0, 255, 0),
}
u642["Petal Storm"] = {
    Description = "Every 30th \"Boost\" Token fires 30 Petal Shurikens around you.\nWhen a shuriken passes through a bee, it instantly converts 10,000 Pollen + 6% of that bee's Convert Amount, plus another 6% per active boost stack for your current field.\n(Cooldown: 30 seconds)",
    Cooldown = 30,
    Trigger = {{Type = "Collect Tokens", Tag = "Boost", Amount = 30}},
    Effect = {{Type = "PetalStorm"}},
    Color = Color3.fromRGB(0, 255, 0),
}
u642["Coin Scatter"] = {
    Description = "Every 20th \"Mark\" Token converts Pollen equal to 300% of your Convert Total into Honey Tokens and scatters them over the field.\n(Cooldown: 2m)",
    Cooldown = 120,
    Trigger = {{Type = "Collect Tokens", Tag = "Mark", Amount = 20}},
    Effect = {{Type = "HoneyScatter"}},
    Color = Color3.fromRGB(0, 255, 0),
}
u642["Bubble Bombs"] = {
    Description = "Every 25th \"Bomb\" Token spawns 25 Bubbles on the field that last for 8s.\nIf any player touches them, they pop, collecting 4R/6W/8B (+15% per Gifted Blue Type) pollen\nfrom 29 nearby flowers and causes them to fully replenish..\n(Cooldown: 2m)",
    Cooldown = 120,
    Trigger = {{Type = "Collect Tokens", Tag = "Bomb", Amount = 25}},
    Effect = {{Type = "BubbleBombs", Count = 30}},
    Color = Color3.fromRGB(0, 255, 0),
}
u642["Coconut Haste"] = {
    Description = "Catching a Falling Coconut grants a stack of \"Haste\" and a 2 second surge in both bee and player movespeed.",
    Cooldown = 0,
    HideTriggerCount = true,
    Trigger = {{Type = "Catch Falling Coconuts", Amount = 1}},
    Effect = {
        {
            Type = "ItemAction",
            Action = "Give",
            Items = {
                {
                    Category = "Buff",
                    Type = "Haste",
                    Amount = 1,
                    Source = "Coconut Haste",
                    Alert = false,
                    Logged = false,
                },
                {
                    Category = "Buff",
                    Type = "Coconut Haste Surge",
                    Amount = 1,
                    Source = "Coconut Haste",
                    Alert = false,
                    Logged = false,
                },
            },
        },
    },
    Color = Color3.fromRGB(0, 255, 0),
}
u642["Pop Star"] = {
    Description = "Permanently grants x1.25 Blue Field Capacity.\nEvery 30th Boost Token summons a Pop Star which grants 10% Instant Blue Conversion and x2 Blue Pollen for 45s.\nIt also grants 2m of Bubble Bloat, which increases Blue Field Capacity and Convert Rate At Hive up to a max of x6 for 2.5 hours.\nWhile the star is active, any Bubble you pop increases the Blue Pollen by 1% (up to x4.5), and\ngrants 4s of Bubble Bloat (6s if Bubble is Gold, 1s if the Bubble isn't yours). When the Pop Star ends,\nit spawns a number of Bubbles over the field that increases with number of Bubbles popped. (Cooldown: 60s)",
    Cooldown = 60,
    Trigger = {{Type = "Collect Tokens", Tag = "Boost", Amount = 30}},
    Effect = {{Type = "PopStar"}},
    Color = Color3.fromRGB(0, 255, 0),
}
u642["Guiding Star"] = {
    Description = "Permanently grants x1.25 Capacity.\nEvery 250th \"Boost\" Token summons a Guiding Star over a random field for 10 minutes, which grants x2.5 Pollen, Capacity, and Convert Rate to you\nand x1.25 Pollen, Capacity, and Convert Rate to any other players in the field. Chooses 1 of the 5 fields you have collected the least from.\nWhile active, the star pollinates 15 (+1 per Gifted Bee Type) flowers every 15 seconds. (Cooldown: 5m)",
    Cooldown = 300,
    Trigger = {{Type = "Collect Tokens", Tag = "Boost", Amount = 250}},
    Effect = {{Type = "GuidingStar"}},
    OnRemove = function(a1) -- Line: 289
        (require(game.ServerStorage.GameEffectsServer)).Run({Type = "RemoveGuidingStar", Player = a1})
    end,
    Color = Color3.fromRGB(0, 255, 0),
}
u642["Star Shurikens"] = {
    Description = "Using a Stinger grants 5 Star Shurikens, which are launched when using your collector. Hitting enemies with a star deals damage equal to 5x your swarm's total attack, and marks the enemy for 30s, causing it to take 2% more damage from all sources (stacks up to 10 times).\nThe stars also collect 20 pollen from flowers they touch, and increases it by 1% of your swarm's total attack.",
    Cooldown = 0,
    Trigger = {{Type = "Use Items", Item = "Stinger", Amount = 1}},
    Effect = {{Type = "StingingStars"}},
    Color = Color3.fromRGB(0, 255, 0),
}
u642["Gummy Star"] = {
    Description = "Permanently grants x1.25 White Field Capacity.\nUsing Gumdrops while in a field has a 2% chance to summon a Gummy Star which grants\n+10% Instant White and Goo Conversion for 45s. The Gummy Star grows as you collect Goo, granting\nbonus Goo and White Pollen (up to x2) the larger it gets. After 45s, the Gummy Star pops,\nscattering Honey Tokens equal to 1.5% per Gifted Colorless Bee Type of the Goo\ncollected and Gumdrops Tokens over the field (increases with goo collected). (Cooldown: 60s)\n(Activates at least once every 75 Gumdrops used while in a flower field\nwhile this ability is off cooldown)",
    Cooldown = 60,
    HideTriggerCount = true,
    Chance = function(a1) -- Line: 320
        local PlayerTools = require(game.ServerStorage.PlayerTools)
        local v1 = PlayerTools.GetStats(a1)

        if not v1 or not PlayerTools.PlayerToFlowerZone(a1) then
            return 0
        end

        local v2 = (v1.Transient.GDCount or 0) + 1
        v1.Transient.GDCount = v2

        if v2 < 75 then
            return 0.02
        end

        v1.Transient.GDCount = 0

        return 1
    end,
    Trigger = {{Type = "Use Items", Item = "Gumdrops", Amount = 1}},
    Effect = {{Type = "GummyStar"}},
    Color = Color3.fromRGB(0, 255, 0),
}
u642["Scorching Star"] = {
    Description = "Permanently grants x1.25 Red Field Capacity.\nEvery 30th Boost Token summons a Scorching Star for 45s, which grants 50% Instant Flame Conversion,\n+5 Conversion Links, and x2 Red Pollen and Convert Rate. Standing near Flames causes the star to grow,\nincreasing the bonus Red Pollen and Convert Rate up to x5 and the number of Conversion Links up to 30.\nWhen the star expires, all pollen in your container is instantly converted.\n(Cooldown: 60s)",
    Cooldown = 60,
    Trigger = {{Type = "Collect Tokens", Tag = "Boost", Amount = 30}},
    Effect = {{Type = "ScorchingStar"}},
    Color = Color3.fromRGB(0, 255, 0),
}
u642["Star Shower"] = {
    Description = "Permanently grants x1.25 Capacity.\nEvery 40th \"Boost\" or \"Mark\" Token causes 10 shooting stars to fall on the field, which\ncollect and instantly convert 30 pollen (+50% per Gifted Bee Type) from 5 flowers.\nCatching a shooting star grants a stack of Inspire, and instantly converts\npollen equal to 1m + 200% of your Convert Total (+100% per Field Boost stack). (Cooldown: 30s)",
    Cooldown = 30,
    Trigger = {{Type = "Collect Tokens", Tags = {"Boost", "Mark"}, Amount = 40}},
    Effect = {{Type = "StarShower"}},
    Color = Color3.fromRGB(0, 255, 0),
}
u642["Beesmas Lights"] = {
    Cooldown = 30,
    StartOffCooldown = false,
    Hidden = true,
    Description = "",
    RBCDisable = true,
    Trigger = {{Type = "Collect Tokens", Tags = {"Ability"}, Amount = 25}},
    Effect = {{Type = "BeesmasLightsStars", Count = 5}},
    Color = Color3.fromRGB(0, 255, 0),
}
u642["Star Saw"] = {
    Description = "Every 3rd Stinger you use is refunded and summons a Star Saw for 30s.\nIt circles around you, damaging enemies (equal to 15% your Attack Total,\nwith accuracy equal to the average bee lvl of your hive not including summons),\ncollecting Tokens, and collecting and instantly converting 3 pollen (+0.5 per 100 Attack Total)\nfrom 5 flowers 10 times a second.\nThe saw converts additional pollen in your container equal to the amount it gathers.",
    Cooldown = 0,
    Trigger = {{Type = "Use Items", Item = "Stinger", Amount = 3}},
    Effect = {{Type = "StarSaw"}},
    Color = Color3.fromRGB(0, 255, 0),
}
u642["Combo Coconuts"] = {
    Description = "Every 20th Coconut you drop onto a field (through items or abilities) becomes a Combo Coconut.\nWhen caught by any player, Combo Coconuts are kicked and fall again, onto your own field if caught on the first drop\nwithin the blue circle, or onto another players field. Every time they are kicked, they speed up, and gain stacks of\nCoconut Combo. Many more stacks are granted if caught by other players in fields with different colors.\nCatching the Coconut grants a buff that grants between +10% to +75% Unique Instant Conversion, between x1.1 to x1.5 Pollen\nand between +1% to +50% Pollen, Red Pollen, Blue Pollen, White Pollen, Bee Attack, and Honey From Tokens.\nWhen the Coconut fails to be caught it despawns and reapplies the buff to all players who caught it at least once.",
    Trigger = {{Type = "Have Total", Tag = "RegularCoconutsSpawned", Amount = 20}},
    Effect = {{Type = "MakeNextCoconutCombo"}},
    Color = Color3.fromRGB(0, 255, 0),
}
u642.TestAbility = {
    Description = "Every 10th token you collect grants a Frosty Bee egg.",
    Cooldown = 0,
    Trigger = {{Type = "Collect Tokens", Amount = 1}},
    Effect = {{Type = "FlameSpireX"}},
    Color = Color3.fromRGB(0, 255, 0),
}
u642.TestAbility2 = {
    Description = "Every 10th token you collect grants a Frosty Bee egg.",
    Cooldown = 0,
    Trigger = {{Type = "Collect Tokens", Amount = 10}},
    Effect = {{Type = "ItemAction", Action = "Give", Item = {Category = "Eggs", Type = "FrostyBee", Amount = 1}}},
    Color = Color3.fromRGB(0, 255, 0),
}
u642.BlackBearEH2020 = {
    Hidden = true,
    Description = "NA",
    Cooldown = 30,
    StartOffCooldown = true,
    Trigger = {{Type = "Use Items", Item = "Stinger", Amount = 9999999999999}},
    Effect = {
        {
            Type = "SpawnChick",
            Zone = "Sunflower Field",
            Lvl = function(a1) -- Line: 504
                local PlayerTools = require(game.ServerStorage.PlayerTools)
                local v1 = PlayerTools.ModelToPlayer(a1)

                if not v1 then
                    return 1
                end

                local v2 = PlayerTools.GetAverageBeeLevel(v1)
                local v3 = math.random()

                if (v2 + 8) / 16 < v3 then
                    return 1
                end

                return (math.floor((require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("RandomBias"))(1, math.max(2, (math.floor(v2 + 0.5)) + 2), 1, 0.25)) + 0.5))
            end,
        },
    },
    Color = Color3.fromRGB(0, 255, 0),
}
u642.PolarBearEH2020 = {
    Hidden = true,
    Description = "NA",
    Cooldown = 30,
    StartOffCooldown = true,
    Trigger = {{Type = "Collect Goo", Amount = 20000, Zone = "Pumpkin Patch"}},
    Effect = {
        {
            Type = "SpawnChick",
            Zone = "Pumpkin Patch",
            Lvl = function(a1) -- Line: 541
                return 4 + math.random(5)
            end,
        },
    },
    Color = Color3.fromRGB(0, 255, 0),
}
u642["Blue Screen"] = {
    Hidden = true,
    HideClientTile = true,
    Description = "Blue Boost tokens also grant x1.03 Bee Attack and Blue Bee Attack.",
    RBCOnly = true,
    Trigger = {{Type = "Collect Tokens", Amount = 1, Tag = "Blue Boost"}},
    Effect = {
        {
            Type = "ItemAction",
            Action = "Give",
            Item = {
                Category = "Buff",
                Type = "Blue Screen Bonus",
                Amount = 1,
                Mute = true,
                Logged = false,
            },
        },
    },
    Color = Color3.fromRGB(0, 255, 0),
}
u642.APM = {
    Hidden = true,
    HideClientTile = true,
    Description = "Focus Tokens boost collector pollen and speed.",
    RBCOnly = true,
    Trigger = {{Type = "Collect Tokens", Amount = 1, Tag = "Focus"}},
    Effect = {
        {
            Type = "ItemAction",
            Action = "Give",
            Item = {
                Category = "Buff",
                Type = "APM Bonus",
                Amount = 1,
                Mute = true,
                Logged = false,
            },
        },
    },
    Color = Color3.fromRGB(0, 255, 0),
}
u642.Demarcate = {
    Hidden = true,
    HideClientTile = true,
    Description = "Mark Tokens grant x1.03 Critical Power.",
    RBCOnly = true,
    Trigger = {{Type = "Collect Tokens", Amount = 1, Tag = "Mark"}},
    Effect = {
        {
            Type = "ItemAction",
            Action = "Give",
            Item = {
                Category = "Buff",
                Type = "Demarcate Bonus",
                Amount = 1,
                Mute = true,
                Logged = false,
            },
        },
    },
    Color = Color3.fromRGB(0, 255, 0),
}
u642.Proxy = {
    Hidden = true,
    HideClientTile = true,
    Description = "Haste grants dodge.",
    RBCOnly = true,
    Trigger = {{Type = "Collect Tokens", Amount = 1, Tag = "Haste"}},
    Effect = {
        {
            Type = "ItemAction",
            Action = "Give",
            Item = {
                Category = "Buff",
                Type = "Proxy Bonus",
                Amount = 1,
                Mute = true,
                Logged = false,
            },
        },
    },
    Color = Color3.fromRGB(0, 255, 0),
}
local Children = script:FindFirstChild("Init") and script.Init:GetChildren() or {}
local v2 = {}

for i, v in ipairs(Children) do
    for k, i2 in pairs((require(v))) do
        u642[k] = i2
    end
end

local PassiveTile = (((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").TileDisplay.PassiveTile

for k2, j in pairs(u642) do
    v1 = PassiveTile:FindFirstChild(k2 .. " Icon")

    if v1 then
        j.Icon = v1.Texture
    end
end

function v2.Get(a1) -- Line: 680; upvalues: u642 (val)
    return u642[a1]
end

function v2.GetAll() -- Line: 684; upvalues: u642 (val)
    return u642
end

function v2.GetNames(a1) -- Line: 688; upvalues: u642 (val)
    local v1 = {}

    for k, v in pairs(u642) do
        if a1 or type(v) ~= "table" or not v.Hidden then
            table.insert(v1, k)
        end
    end

    table.sort(v1)

    return v1
end

return v2