--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Game.ItemsAndEconomy.PetalTypes
-- Decompile time: 0.89 ms

return {
    Red = {
        Color = Color3.fromRGB(249, 34, 34),
        BuffMods = {
            {
                Type = "PollenBonus",
                MinValue = 1.25,
                MaxValue = 2,
                Op = "Mul",
                Params = {Color = "Red"},
            },
            {Type = "PollenPreserved", MinValue = 0.6, MaxValue = 0.4, Op = "Mul"},
        },
    },
    Blue = {
        Color = Color3.fromRGB(33, 66, 249),
        BuffMods = {
            {
                Type = "PollenBonus",
                MinValue = 1.25,
                MaxValue = 2,
                Op = "Mul",
                Params = {Color = "Blue"},
            },
            {Type = "PollenPreserved", MinValue = 0.6, MaxValue = 0.4, Op = "Mul"},
        },
    },
    White = {
        Color = Color3.fromRGB(249, 249, 249),
        BuffMods = {
            {
                Type = "PollenBonus",
                MinValue = 1.25,
                MaxValue = 2,
                Op = "Mul",
                Params = {Color = "White"},
            },
            {Type = "PollenPreserved", MinValue = 0.6, MaxValue = 0.4, Op = "Mul"},
        },
    },
    Green = {
        Color = Color3.fromRGB(35, 232, 5),
        BuffMods = {
            {Type = "CriticalChance", MinValue = 0.01, MaxValue = 0.1, Op = "Add"},
            {Type = "PollenPreserved", MinValue = 0.6, MaxValue = 0.4, Op = "Mul"},
        },
    },
    Black = {
        Color = Color3.fromRGB(11, 11, 11),
        BuffMods = {
            {
                Type = "PollenBonus",
                MinValue = 2,
                MaxValue = 3,
                Op = "Mul",
                Params = {Tag = "Bomb"},
            },
            {Type = "PollenPreserved", MinValue = 0.6, MaxValue = 0.4, Op = "Mul"},
        },
    },
    Yellow = {
        Color = Color3.fromRGB(238, 204, 79),
        BuffMods = {
            {
                Type = "PollenBonus",
                MinValue = 2,
                MaxValue = 3,
                Op = "Mul",
                Params = {Tag = "Tool"},
            },
            {Type = "PollenPreserved", MinValue = 0.6, MaxValue = 0.4, Op = "Mul"},
        },
    },
    Scarlet = {
        Color = Color3.fromRGB(171, 19, 19),
        Sparkles = true,
        BuffMods = {
            {
                Type = "PollenBonus",
                MinValue = 2,
                MaxValue = 3,
                Op = "Mul",
                Params = {Tag = "Flame"},
            },
            {Type = "PollenPreserved", MinValue = 0.6, MaxValue = 0.4, Op = "Mul"},
        },
    },
    Cyan = {
        Color = Color3.fromRGB(29, 196, 222),
        BuffMods = {
            {
                Type = "PollenBonus",
                MinValue = 2,
                MaxValue = 3,
                Op = "Mul",
                Params = {Tag = "Bubble"},
            },
            {Type = "PollenPreserved", MinValue = 0.6, MaxValue = 0.4, Op = "Mul"},
        },
    },
    Grey = {
        Color = Color3.fromRGB(127, 127, 127),
        BuffMods = {
            {
                Type = "PollenBonus",
                MinValue = 2,
                MaxValue = 3,
                Op = "Mul",
                Params = {Tag = "Mark Ability"},
            },
            {Type = "PollenPreserved", MinValue = 0.6, MaxValue = 0.4, Op = "Mul"},
        },
    },
    Violet = {
        Color = Color3.fromRGB(94, 38, 177),
        Sparkles = true,
        BuffMods = {
            {Type = "SuperCritChance", MinValue = 0.05, MaxValue = 0.1, Op = "Add"},
            {Type = "PollenPreserved", MinValue = 0.6, MaxValue = 0.4, Op = "Mul"},
        },
    },
    Pink = {
        Color = Color3.fromRGB(255, 130, 201),
        BuffMods = {
            {
                Type = "PollenBonus",
                MinValue = 2,
                MaxValue = 3,
                Op = "Mul",
                Params = {Tag = "Bee Gather"},
            },
            {Type = "PollenPreserved", MinValue = 0.6, MaxValue = 0.4, Op = "Mul"},
        },
    },
    Merigold = {
        Color = Color3.fromRGB(218, 168, 28),
        Sparkles = true,
        BuffMods = {{Type = "PollenPreserved", MinValue = 0.3, MaxValue = 0.1, Op = "Mul"}},
    },
    Periwinkle = {
        Color = Color3.fromRGB(150, 156, 236),
        Sparkles = true,
        BuffMods = {
            {
                Type = "PollenBonus",
                MinValue = 1.25,
                MaxValue = 1.5,
                Op = "Mul",
                Params = {Tag = "Mythic Bee"},
            },
            {Type = "PollenPreserved", MinValue = 0.6, MaxValue = 0.4, Op = "Mul"},
        },
    },
}