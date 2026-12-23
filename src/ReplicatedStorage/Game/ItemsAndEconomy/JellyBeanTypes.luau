--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Game.ItemsAndEconomy.JellyBeanTypes
-- Decompile time: 1.04 ms

local u261 = {}
local v1 = {
    "rbxassetid://3081464022",
    "rbxassetid://3081469216",
    "rbxassetid://3081472818",
    "rbxassetid://3081472987",
    "rbxassetid://3081473780",
}
u261.Red = {
    Color = Color3.fromRGB(237, 49, 22),
    Mod = {
        Type = "PollenBonus",
        Value = 0.25,
        ValuePerStack = 0.125,
        Op = "Add",
        Params = {Color = "Red"},
    },
    Sound = v1[1],
    Odds = 1,
}
u261.Blue = {
    Color = Color3.fromRGB(121, 180, 240),
    Mod = {
        Type = "PollenBonus",
        Value = 0.25,
        ValuePerStack = 0.125,
        Op = "Add",
        Params = {Color = "Blue"},
    },
    Sound = v1[2],
    Odds = 1,
}
u261.White = {
    Color = Color3.fromRGB(245, 239, 245),
    Mod = {
        Type = "PollenBonus",
        Value = 0.25,
        ValuePerStack = 0.125,
        Op = "Add",
        Params = {Color = "White"},
    },
    Sound = v1[3],
    Odds = 1,
}
u261.Yellow = {
    Color = Color3.fromRGB(246, 244, 69),
    Mod = {Type = "BaseProductionRate", Value = 1.1, ValuePerStack = 0.05, Op = "Mul"},
    Sound = v1[4],
    Odds = 0.3,
}
u261.Green = {
    Color = Color3.fromRGB(26, 203, 23),
    Mod = {Type = "CriticalChance", Value = 0.03, ValuePerStack = 0.01, Op = "Add"},
    Sound = v1[4],
    Odds = 0.3,
}
u261.Pink = {
    Color = Color3.fromRGB(244, 115, 233),
    Mod = {
        Type = "PollenConversion",
        Value = 0.25,
        ValuePerStack = 0.05,
        Op = "Add",
        Params = {Tag = "Bee Gather"},
    },
    Sound = v1[5],
    Odds = 0.15,
}
u261.Teal = {
    Color = Color3.fromRGB(74, 247, 186),
    Mod = {
        Type = "PollenConversion",
        Value = 0.25,
        ValuePerStack = 0.05,
        Op = "Add",
        Params = {Tag = "Tool"},
    },
    Sound = v1[5],
    Odds = 0.15,
}
u261.Brown = {
    Color = Color3.fromRGB(147, 86, 53),
    Mod = {
        Type = "PollenConversion",
        Value = 0.25,
        ValuePerStack = 0.05,
        Op = "Add",
        Params = {Tag = "Bomb"},
    },
    Sound = v1[5],
    Odds = 0.15,
}
u261.Black = {
    Color = Color3.fromRGB(50, 50, 50),
    Mod = {
        Type = "PollenBonus",
        Value = 0.25,
        ValuePerStack = 0.125,
        Op = "Add",
        Params = {Tag = "Bomb"},
    },
    Sound = v1[5],
    Odds = 0.15,
}
u261.Navy = {
    Color = Color3.fromRGB(45, 46, 145),
    Mod = {
        Type = "PollenConversion",
        Value = 0.1,
        ValuePerStack = 0.025,
        Op = "Add",
        Params = {Color = "Blue"},
    },
    Sound = v1[5],
    Glow = true,
    Odds = 0.03,
}
u261.Maroon = {
    Color = Color3.fromRGB(157, 34, 54),
    Mod = {
        Type = "PollenConversion",
        Value = 0.1,
        ValuePerStack = 0.025,
        Op = "Add",
        Params = {Color = "Red"},
    },
    Sound = v1[5],
    Glow = true,
    Odds = 0.03,
}
u261.Slate = {
    Color = Color3.fromRGB(163, 186, 202),
    Mod = {
        Type = "PollenConversion",
        Value = 0.1,
        ValuePerStack = 0.025,
        Op = "Add",
        Params = {Color = "White"},
    },
    Sound = v1[5],
    Glow = true,
    Odds = 0.03,
}
u261.Periwinkle = {
    Color = Color3.fromRGB(183, 162, 219),
    Mod = {Type = "PollenBonus", Value = 0.25, ValuePerStack = 0.125, Op = "Add"},
    Sound = v1[5],
    Glow = true,
    Odds = 0.01,
}
u261.Merigold = {
    Color = Color3.fromRGB(218, 168, 28),
    Mod = {Type = "PollenConversion", Value = 0.1, ValuePerStack = 0.025, Op = "Add"},
    Sound = v1[5],
    Glow = true,
    Odds = 0.01,
}
u261.Spoiled = {
    Color = Color3.fromRGB(209, 255, 211),
    Mod = {Type = "BeeMovespeedMultiplier", Value = -0.3, ValuePerStack = -0.2, Op = "Add"},
    Sound = v1[5],
    Glow = true,
    MaxCombo = 1,
    Odds = 0.001,
}
local v2 = 0
local v3 = 0
v1 = {}

for k, v in pairs(u261) do
    if not v.MaxCombo then
        v.MaxCombo = 3
    end

    v2 = v2 + v.Odds

    if v.Glow then
        v3 = v3 + v.Odds
    end
end

function v1.GetTypes() -- Line: 248; upvalues: u261 (val)
    return u261
end

function v1.GetType(a1) -- Line: 252; upvalues: u261 (val)
    return u261[a1]
end

function v1.RandomPick() -- Line: 256; upvalues: u261 (val)
    local v1 = 0

    for k, v in pairs(u261) do
        v1 = v1 + v.Odds
    end

    local v2 = math.random() * v1

    for k2, i in pairs(u261) do
        v2 = v2 - i.Odds

        if v2 <= 0 then
            return k2
        end
    end

    return "Red"
end

return v1