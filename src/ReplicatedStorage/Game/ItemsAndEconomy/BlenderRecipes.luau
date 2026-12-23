--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Game.ItemsAndEconomy.BlenderRecipes
-- Decompile time: 1.34 ms

local v1 = {}
local u1 = {
    RedExtract = {
        Time = 300,
        AutoCompletePerTicket = 1,
        Requirements = {},
        Ingredients = {
            {Category = "Eggs", Type = "Strawberry", Amount = 50},
            {Category = "Eggs", Type = "RoyalJelly", Amount = 10},
        },
    },
    BlueExtract = {
        Time = 300,
        AutoCompletePerTicket = 1,
        Requirements = {},
        Ingredients = {
            {Category = "Eggs", Type = "Blueberry", Amount = 50},
            {Category = "Eggs", Type = "RoyalJelly", Amount = 10},
        },
    },
    Glue = {
        Time = 300,
        AutoCompletePerTicket = 1,
        Requirements = {},
        Ingredients = {
            {Category = "Eggs", Type = "Gumdrops", Amount = 50},
            {Category = "Eggs", Type = "RoyalJelly", Amount = 10},
        },
    },
    Enzymes = {
        Time = 300,
        AutoCompletePerTicket = 1,
        Requirements = {},
        Ingredients = {
            {Category = "Eggs", Type = "Pineapple", Amount = 50},
            {Category = "Eggs", Type = "RoyalJelly", Amount = 10},
        },
    },
    Oil = {
        Time = 300,
        AutoCompletePerTicket = 1,
        Requirements = {},
        Ingredients = {
            {Category = "Eggs", Type = "SunflowerSeed", Amount = 50},
            {Category = "Eggs", Type = "RoyalJelly", Amount = 10},
        },
    },
    Gumdrops = {
        Time = 300,
        AutoCompletePerTicket = 10,
        Requirements = {},
        Ingredients = {
            {Category = "Eggs", Type = "Blueberry", Amount = 3},
            {Category = "Eggs", Type = "Strawberry", Amount = 3},
            {Category = "Eggs", Type = "Pineapple", Amount = 3},
        },
    },
    MoonCharm = {
        Time = 300,
        AutoCompletePerTicket = 10,
        Requirements = {},
        Ingredients = {
            {Category = "Eggs", Type = "Pineapple", Amount = 5},
            {Category = "Eggs", Type = "Gumdrops", Amount = 5},
            {Category = "Eggs", Type = "RoyalJelly", Amount = 1},
        },
    },
    Glitter = {
        Time = 300,
        AutoCompletePerTicket = 1,
        Requirements = {},
        Ingredients = {
            {Category = "Eggs", Type = "MoonCharm", Amount = 25},
            {Category = "Eggs", Type = "MagicBean", Amount = 1},
        },
    },
    StarJelly = {
        Time = 300,
        AutoCompletePerTicket = 1,
        Requirements = {},
        Ingredients = {
            {Category = "Eggs", Type = "RoyalJelly", Amount = 100},
            {Category = "Eggs", Type = "Glitter", Amount = 3},
        },
    },
    TropicalDrink = {
        Time = 300,
        AutoCompletePerTicket = 1,
        Requirements = {},
        Ingredients = {
            {Category = "Eggs", Type = "Coconut", Amount = 10},
            {Category = "Eggs", Type = "Enzymes", Amount = 2},
            {Category = "Eggs", Type = "Oil", Amount = 2},
        },
    },
    PurplePotion = {
        Time = 300,
        AutoCompletePerTicket = 1,
        Requirements = {},
        Ingredients = {
            {Category = "Eggs", Type = "Neonberry", Amount = 3},
            {Category = "Eggs", Type = "RedExtract", Amount = 3},
            {Category = "Eggs", Type = "BlueExtract", Amount = 3},
            {Category = "Eggs", Type = "Glue", Amount = 3},
        },
    },
    SuperSmoothie = {
        Time = 300,
        AutoCompletePerTicket = 1,
        Requirements = {},
        Ingredients = {
            {Category = "Eggs", Type = "Neonberry", Amount = 3},
            {Category = "Eggs", Type = "StarJelly", Amount = 3},
            {Category = "Eggs", Type = "PurplePotion", Amount = 3},
            {Category = "Eggs", Type = "TropicalDrink", Amount = 6},
        },
    },
    SoftWax = {
        Time = 300,
        AutoCompletePerTicket = 1,
        Requirements = {},
        Ingredients = {
            {Category = "Eggs", Type = "Honeysuckle", Amount = 5},
            {Category = "Eggs", Type = "Oil", Amount = 1},
            {Category = "Eggs", Type = "Enzymes", Amount = 1},
            {Category = "Eggs", Type = "RoyalJelly", Amount = 10},
        },
    },
    HardWax = {
        Time = 300,
        AutoCompletePerTicket = 1,
        Requirements = {},
        Ingredients = {
            {Category = "Eggs", Type = "SoftWax", Amount = 3},
            {Category = "Eggs", Type = "Enzymes", Amount = 3},
            {Category = "Eggs", Type = "Bitterberry", Amount = 33},
            {Category = "Eggs", Type = "RoyalJelly", Amount = 33},
        },
    },
    CausticWax = {
        Time = 300,
        AutoCompletePerTicket = 1,
        Requirements = {},
        Ingredients = {
            {Category = "Eggs", Type = "HardWax", Amount = 5},
            {Category = "Eggs", Type = "Enzymes", Amount = 5},
            {Category = "Eggs", Type = "Neonberry", Amount = 25},
            {Category = "Eggs", Type = "RoyalJelly", Amount = 5252},
        },
    },
    SwirledWax = {
        Time = 300,
        AutoCompletePerTicket = 1,
        Requirements = {},
        Ingredients = {
            {Category = "Eggs", Type = "HardWax", Amount = 3},
            {Category = "Eggs", Type = "SoftWax", Amount = 9},
            {Category = "Eggs", Type = "PurplePotion", Amount = 6},
            {Category = "Eggs", Type = "RoyalJelly", Amount = 3333},
        },
    },
    FieldDice = {
        Time = 300,
        AutoCompletePerTicket = 1,
        Requirements = {},
        Ingredients = {
            {Category = "Eggs", Type = "SoftWax", Amount = 1},
            {Category = "Eggs", Type = "Whirligig", Amount = 1},
            {Category = "Eggs", Type = "RedExtract", Amount = 1},
            {Category = "Eggs", Type = "BlueExtract", Amount = 1},
        },
    },
    SmoothDice = {
        Time = 300,
        AutoCompletePerTicket = 1,
        Requirements = {},
        Ingredients = {
            {Category = "Eggs", Type = "FieldDice", Amount = 3},
            {Category = "Eggs", Type = "SoftWax", Amount = 3},
            {Category = "Eggs", Type = "Whirligig", Amount = 3},
            {Category = "Eggs", Type = "Oil", Amount = 3},
        },
    },
    LoadedDice = {
        Time = 300,
        AutoCompletePerTicket = 1,
        Requirements = {},
        Ingredients = {
            {Category = "Eggs", Type = "SmoothDice", Amount = 3},
            {Category = "Eggs", Type = "HardWax", Amount = 3},
            {Category = "Eggs", Type = "Oil", Amount = 3},
            {Category = "Eggs", Type = "Glue", Amount = 1},
        },
    },
    Turpentine = {
        Time = 300,
        AutoCompletePerTicket = 1,
        Requirements = {},
        Ingredients = {
            {Category = "Eggs", Type = "SuperSmoothie", Amount = 10},
            {Category = "Eggs", Type = "CausticWax", Amount = 10},
            {Category = "Eggs", Type = "StarJelly", Amount = 100},
            {Category = "Eggs", Type = "Honeysuckle", Amount = 1000},
        },
    },
    BloomShaker = {
        Time = 300,
        AutoCompletePerTicket = 1,
        Requirements = {},
        Ingredients = {
            {Category = "Eggs", Type = "SuperSmoothie", Amount = 1},
            {Category = "Eggs", Type = "PurplePotion", Amount = 3},
            {Category = "Eggs", Type = "Neonberry", Amount = 3},
        },
    },
    ["Box-O-Frogs"] = {
        Time = 300,
        AutoCompletePerTicket = 1,
        Requirements = {},
        Ingredients = {
            {Category = "Eggs", Type = "Stinger", Amount = 25},
            {Category = "Eggs", Type = "SoftWax", Amount = 9},
            {Category = "Eggs", Type = "PurplePotion", Amount = 3},
        },
    },
}

function v1.Get(a1) -- Line: 498; upvalues: u1 (val)
    return u1[a1]
end

return v1