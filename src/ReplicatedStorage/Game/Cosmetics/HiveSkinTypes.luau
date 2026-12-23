--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Game.Cosmetics.HiveSkinTypes
-- Decompile time: 1.55 ms

local PlatformOffset, v1
local v2 = {}
local u277 = {}
local Arimo = Enum.Font.Arimo
v2.Types = u277
v2.TypesByID = {}
u277.Basic = {
    ID = 1,
    Image = "rbxassetid://15451172765",
    System = true,
    StackBuffDesc = "+1% Honey At Hive",
    StackBuffs = {{Type = "HoneyAtHive", Value = 0.01, Op = "Add"}},
}
u277["Basic Red"] = {
    ID = 2,
    Image = "rbxassetid://15451172073",
    StackBuffDesc = "+1% Honey At Hive",
    StackBuffs = {{Type = "HoneyAtHive", Value = 0.01, Op = "Add"}},
    Description = "A recolored version of your everyday hive.",
    DescSources = {
        "Completing 64 Riley Bee Quests",
        "Dropped by King Beetle (Unbelievably Rare)",
        "Sticker-Seeker Quest Reward (Very Rare)",
        "Sticker Planter in the Rose Field or Pepper Patch (Extremely Rare)",
        "Sticker Printer (Basic, Silver, Gold, and Diamond Egg)",
    },
}
u277["Basic Blue"] = {
    ID = 3,
    Image = "rbxassetid://15451172479",
    StackBuffDesc = "+1% Honey At Hive",
    StackBuffs = {{Type = "HoneyAtHive", Value = 0.01, Op = "Add"}},
    Description = "A recolored version of your everyday hive.",
    DescSources = {
        "Completing 64 Bucko Bee Quests",
        "Dropped by King Beetle (Unbelievably Rare)",
        "Sticker-Seeker Quest Reward (Very Rare)",
        "Sticker Planter in the Blue Flower Field or Bamboo Field (Extremely Rare)",
        "Sticker Printer (Basic, Silver, Gold, and Diamond Egg)",
    },
}
u277["Basic Pink"] = {
    ID = 4,
    Image = "rbxassetid://15451172191",
    StackBuffDesc = "+1% Honey At Hive",
    StackBuffs = {{Type = "HoneyAtHive", Value = 0.01, Op = "Add"}},
    Description = "A recolored version of your everyday hive.",
    DescSources = {
        "Reward for finishing in the top 25 of the Daily Haste Tokens Leaderboard",
        "Dropped by Mondo Chick (Extremely Rare)",
        "Sticker-Seeker Quest Reward (Extremely Rare)",
        "Sticker Planter in the Strawberry Field or Pineapple Patch (Extremely Rare)",
        "Sticker Printer (Basic, Silver, Gold, and Diamond Egg)",
    },
}
u277["Basic Green"] = {
    ID = 5,
    Image = "rbxassetid://15451172333",
    StackBuffDesc = "+1% Honey At Hive",
    StackBuffs = {{Type = "HoneyAtHive", Value = 0.01, Op = "Add"}},
    Description = "A recolored version of your everyday hive.",
    DescSources = {
        "Reward for finishing in the top 25 of the Daily Sprout Tokens Leaderboard",
        "Dropped by Stump Snail (Extremely Rare)",
        "Sticker-Seeker Quest Reward (Extremely Rare)",
        "Sticker Planter in the Clover Field or Cactus Field (Extremely Rare)",
        "Sticker Printer (Basic, Silver, Gold, and Diamond Egg)",
    },
}
u277["Basic White"] = {
    ID = 6,
    Image = "rbxassetid://15451171951",
    StackBuffDesc = "+1% Honey At Hive",
    StackBuffs = {{Type = "HoneyAtHive", Value = 0.01, Op = "Add"}},
    Description = "A recolored version of your everyday hive.",
    DescSources = {
        "Reward for finishing in the top 10 of the Daily White Pollen Leaderboard",
        "Dropped by Coconut Crab (Extremely Rare)",
        "Sticker-Seeker Quest Reward (Extremely Rare)",
        "Sticker Planter in the Dandelion Field or Coconut Field (Unbelievably Rare)",
        "Sticker Printer (Basic, Gold, Diamond, Star, Gifted Silver, and Gifted Diamond Eggs)",
    },
}
u277["Basic Black"] = {
    ID = 7,
    Image = "rbxassetid://15451172610",
    StackBuffDesc = "+1% Honey At Hive",
    StackBuffs = {{Type = "HoneyAtHive", Value = 0.01, Op = "Add"}},
    Description = "A recolored version of your everyday hive.",
    DescSources = {
        "Reward for finishing in the top 10 of the Daily Buzz Bomb Pollen Leaderboard",
        "Dropped by Tunnel Bear (Extremely Rare)",
        "Sticker-Seeker Quest Reward (Extremely Rare)",
        "Sticker Planter in the Sunflower Field or Stump Field (Unbelievably Rare)",
        "Sticker Printer (Basic, Gold, Diamond, Mythic, Gifted Gold, and Gifted Mythic Eggs)",
    },
}
u277["Wavy Yellow"] = {
    ID = 8,
    Image = "rbxassetid://17047452307",
    StackBuffDesc = "+1% Honey At Hive",
    StackBuffs = {{Type = "HoneyAtHive", Value = 0.01, Op = "Add"}},
    Description = "A hive with curvy, undulating edges.",
    {Category = "Eggs", Type = "Ticket", Amount = 10},
    DescSources = {
        "Dropped by Golden Cogmower (Unbelievably Rare)",
        "Epic Puffshrooms+ in the Sunflower Field or Pineapple Patch (Unfathomably Rare)",
        "Sticker Printer (Gold Egg, Gifted Gold Egg)",
    },
}
u277["Wavy Cyan"] = {
    ID = 9,
    Image = "rbxassetid://17047452700",
    StackBuffDesc = "+1% Honey At Hive",
    StackBuffs = {{Type = "HoneyAtHive", Value = 0.01, Op = "Add"}},
    Description = "A hive with curvy, undulating edges.",
    {Category = "Eggs", Type = "Ticket", Amount = 10},
    DescSources = {
        "Dropped by Diamond Aphid (Unbelievably Rare)",
        "Reward for finishing in the top 5 of the Daily Aphid Exterminators Leaderboard",
        "Legendary+ Puffshrooms in Blue fields (Unfathomably Rare)",
        "Sticker Printer (Diamond Egg, Gifted Diamond Egg)",
    },
}
u277["Wavy Purple"] = {
    ID = 10,
    Image = "rbxassetid://17047452423",
    StackBuffDesc = "+1% Honey At Hive",
    StackBuffs = {{Type = "HoneyAtHive", Value = 0.01, Op = "Add"}},
    Description = "A hive with curvy, undulating edges.",
    {Category = "Eggs", Type = "Ticket", Amount = 10},
    DescSources = {"Mythic Puffshrooms (Unfathomably Rare)", "Sticker Printer (Mythic Egg, Gifted Mythic Egg)"},
}
u277["Wavy Festive"] = {
    ID = 11,
    Image = "rbxassetid://17047452521",
    Font = Enum.Font.Fondamento,
    StackBuffDesc = "+1% Honey At Hive",
    StackBuffs = {{Type = "HoneyAtHive", Value = 0.01, Op = "Add"}},
    Description = "A hive with undulating edges in the color scheme of Festive Bee.",
    Beesmas = true,
    {Category = "Eggs", Type = "Ticket", Amount = 10},
    DescSources = {
        "Purchased in Bee Bear's Catalog",
        "Was a reward for completing Bee Bear's 10th quest of Summer 2024",
    },
}
u277["Wavy Doodle"] = {
    ID = 12,
    Image = "rbxassetid://17047452612",
    Font = Enum.Font.PermanentMarker,
    StackBuffDesc = "+10,000 Capacity",
    StackBuffs = {{Type = "ContainerSpace", Value = 10000, Op = "Add"}},
    Description = "A hive with undulating edges that's been drawn on in crayon.",
    Limited = true,
    {Category = "Eggs", Type = "Ticket", Amount = 10},
    DescSources = {"Exclusive to the Wavy Doodle Hive Bundle of Summer 2024"},
}
u277["Icy Crowned"] = {
    ID = 13,
    Image = "rbxassetid://93142744406707",
    Font = Enum.Font.Merriweather,
    StackBuffDesc = "+10,000 Capacity",
    StackBuffs = {{Type = "ContainerSpace", Value = 10000, Op = "Add"}},
    Description = "A hive adorned with curved ascending peaks carved from ice.",
    Limited = true,
    {Category = "Eggs", Type = "Ticket", Amount = 10},
    DescSources = {"Exclusive to the Royal Winter Wonder Haul of Winter 2024/25"},
}
local v3 = {
    ID = 14,
    Image = "",
    ClientEffect = "SmoothPurple",
    StackBuffDesc = "+1% Honey At Hive",
    StackBuffs = {{Type = "HoneyAtHive", Value = 0.01, Op = "Add"}},
    Description = "A wavy hive wrapped in a smoothly shifting purple nebula.",
    StackReward = {Category = "Eggs", Type = "Ticket", Amount = 10},
    DescSources = {},
}
u277["Wavy Nebula"] = v3

for k, v in pairs(u277) do
    v.Name = k
    v3 = script:FindFirstChild("HiveModels")

    if v3 then
        v1 = "HiveModel" .. k
        v.Model = v3:FindFirstChild(v1)

        if v.Model then
            PlatformOffset = script:FindFirstChild("PlatformOffset")

            if PlatformOffset then
                v.Model.OriginPart.PlatformOffset.Value = PlatformOffset.Value
            end
        end
    end

    v2.TypesByID[v.ID] = v
end

function v2.Get(a1) -- Line: 314; upvalues: u277 (val)
    return u277[a1]
end

function v2.PushStickers(a1, a2) -- Line: 318; upvalues: u277 (val)
    local StackReward, v1

    for k, v in pairs(u277) do
        v1 = {
            Name = k .. " Hive Skin",
            ID = a2 + v.ID,
            Image = v.Image,
            Description = v.Description,
            DescSources = v.DescSources,
            CosmeticType = "Hive Skin",
            HiveSkinType = k,
            StackBuffDesc = v.StackBuffDesc,
            Beesmas = v.Beesmas,
            Limited = v.Limited,
            StackBuffs = v.StackBuffs,
        }
        StackReward = v.StackReward or {Category = "Eggs", Type = "Ticket", Amount = 5}
        v1.StackReward = StackReward
        v1.System = v.System
        v.StickerID = v1.ID
        v2[v1.Name] = v1
    end
end

return v2