--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Game.Progression.Leaderboards
-- Decompile time: 9.64 ms

local formatLeaderboardSuffix, leaderboardsModule
local v1 = {}
local u1013 = {}
v1.BoardDefs = u1013
v1.UniversalVersion = 1
local EconomyNumber = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Utils")):WaitForChild("Utils").EconomyNumber)
local TestPlaceAccess = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Config")):WaitForChild("TestPlaceAccess"))

function leaderboardsModule(a1, a2, a3) -- Line: 7; upvalues: EconomyNumber (val), leaderboardsModule (val)
    local v1

    if not a1.Totals.Pollen.ByTag then
        return nil
    end

    local v2 = a1.Totals.Pollen.ByTag[a2]

    if not v2 then
        return nil
    end

    v2 = EconomyNumber.GetExact(
        a1,
        {"Totals", "Pollen", "ByTag", a2},
        v2
    )

    if a1.Totals.ChallengePollen then
        v1 = a1.Totals.ChallengePollen.ByTag[a2]

        if v1 then
            v2 = EconomyNumber.Subtract(
                v2,
                EconomyNumber.GetExact(
                    a1,
                    {"Totals", "ChallengePollen", "ByTag", a2},
                    v1
                )
            )
        end
    end

    if a3 then
        v1 = leaderboardsModule(a1, a3)

        if v1 then
            v2 = EconomyNumber.Subtract(v2, v1)
        end
    end

    return v2
end

local MoneyLib = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Utils")):WaitForChild("Utils").MoneyLib)

local function formatLeaderboardFallback(a1) -- Line: 32; upvalues: MoneyLib (val)
    local success, err = pcall(MoneyLib.NumToString, a1)

    if success and err ~= nil then
        return (tostring(err))
    end

    return (tostring(a1 or 0))
end

local function trimFormattedNumber(a1) -- Line: 39
    return (a1:gsub("(%..-)0+$", "%1"):gsub("%.$", ""))
end

local function parseLeaderboardMagnitude(a1) -- Line: 44
    local v1, v2, v3, v4
    local v5 = tonumber(a1)

    if v5 and v5 == v5 and math.abs(v5) ~= (1 / 0) then
        v1 = v5 < 0
        v5 = math.abs(v5)

        if v5 <= 0 then
            return v1, 0, 0, v5
        end

        v2 = math.floor((math.log(v5)) / 2.302585092994046)

        return v1, v5 / 10 ^ v2, v2, v5
    end

    v5 = (tostring(a1 or ""):gsub(",", "")):gsub("%s+", "")

    if v5 == "" then
        return nil
    end

    if v5:sub(1, 1) == "-" then
        v5 = v5:sub(2)
    end

    v2, v3 = v5:match("^([%d%.]+)[eE]([%+%-]%d+)$")

    if not v2 then
        local v6
        v4, v6 = v5:match("^([%d%.]+)[eE](%d+)$")
        v2 = v4
        v3 = v6
    end

    if v2 and v3 then
        v4 = tonumber(v2)
        local v7 = tonumber((v3:gsub("^%+", "")))

        if v4 and v7 then
            while v4 >= 10 do
                v4 = v4 / 10
                v7 = v7 + 1
            end

            while v4 > 0 do
                if not (v4 < 1) then
                    break
                end

                v4 = v4 * 10
                v7 = v7 - 1
            end

            return v1, v4, v7, nil
        end
    end

    v3 = v5:match("^(%d+)%.?%d*$")

    if not v3 then
        return nil
    end

    v3 = v3:gsub("^0+", "")

    if v3 == "" then
        return v1, 0, 0, 0
    end

    v2 = v3:sub(1, (math.min(15, #v3)))

    return v1, (tonumber(v2)) / 10 ^ (#v2 - 1), #v3 - 1, nil
end

function formatLeaderboardSuffix(a1, a2) -- Line: 96; upvalues: MoneyLib (val), formatLeaderboardSuffix (val)
    local Suffixes = MoneyLib.Suffixes or {}
    local v1 = Suffixes[a2]

    if not v1 then
        return nil
    end

    local v2 = string.format("%." .. (if not (a1 >= 100) then if not (a1 >= 10) then 4 else 3 else 2) .. "f", a1)
    local v3 = tonumber(v2)

    if v3 and v3 >= 1000 and Suffixes[a2 + 1] then
        return formatLeaderboardSuffix(a1 / 1000, a2 + 1)
    end

    return (v2:gsub("(%..-)0+$", "%1"):gsub("%.$", "")) .. " " .. v1
end

local function stateData(a1)
    -- Line: 117
    -- upvalues: parseLeaderboardMagnitude (val), MoneyLib (val), formatLeaderboardSuffix (val)
    local v1, v2, v3, v4 = parseLeaderboardMagnitude(a1)

    if v1 == nil then
        local success, err = pcall(MoneyLib.NumToString, a1)

        if success and err ~= nil then
            return (tostring(err))
        end

        return (tostring(a1 or 0))
    end

    if v4 and v4 < 1000 then
        local v5 = v1 and -v4 or v4
        local success_2, err_2 = pcall(MoneyLib.NumToString, v5)

        if success_2 and err_2 ~= nil then
            return (tostring(err_2))
        end

        return (tostring(v5 or 0))
    end

    v4 = math.floor(v3 / 3)

    if v4 < 1 then
        local success_3, err_3 = pcall(MoneyLib.NumToString, a1)

        if success_3 and err_3 ~= nil then
            return (tostring(err_3))
        end

        return (tostring(a1 or 0))
    end

    v2 = v2 * 10 ^ (v3 - v4 * 3)
    v3 = formatLeaderboardSuffix(v2, v4)

    if v3 then
        if v1 then
            return "-" .. v3
        end

        return v3
    end

    local success_4, err_4 = pcall(MoneyLib.NumToString, a1)

    if success_4 and err_4 ~= nil then
        return (tostring(err_4))
    end

    return (tostring(a1 or 0))
end

u1013.Honey = {
    Title = "Top Honeymakers",
    Intervals = {"All-Time", "Daily", "Monthly"},
    UpdatePriorities = {
        ["All-Time"] = 100,
        Hourly = 101,
        Daily = 99,
        Weekly = 50,
        Monthly = 49,
    },
    MinScores = {
        ["All-Time"] = 100000000,
        Hourly = 500000,
        Daily = 100000000,
        Weekly = 100000000,
        Monthly = 100000000,
    },
    Rewards = {
        Daily = {
            Ranks = 25,
            Top100Tickets = 100,
            Item = {
                Category = "Sticker",
                Type = {"Left Gold Swirl Fleuron", "Right Gold Swirl Fleuron"},
                Amount = 1,
            },
        },
    },
    PlayerSaveCooldown = 180,
    Calculation = function(a1, a2, a3) -- Line: 170
        return require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("StatTools")).GetRealHoneyTotal(a1)
    end,
    ScoreToDisplayedValue = stateData,
}
u1013.Goo = {
    Title = "Top Gummy Soldiers",
    Intervals = {"All-Time", "Daily"},
    GuiResolution = "Low",
    UpdatePriority = 40,
    PlayerSaveCooldown = 180,
    MinScores = {["All-Time"] = 100000000, Daily = 100000000, Weekly = 100000000, Monthly = 100000000},
    Calculation = function(a1) -- Line: 188; upvalues: EconomyNumber (val)
        local v1 = EconomyNumber.GetExact(
            a1,
            {"Totals", "Goo", "All"},
            a1.Totals.Goo.All or 0
        )

        if a1.Totals.ChallengeGoo then
            local All = a1.Totals.ChallengeGoo.All

            if All then
                v1 = EconomyNumber.Subtract(
                    v1,
                    EconomyNumber.GetExact(
                        a1,
                        {"Totals", "ChallengeGoo", "All"},
                        All
                    )
                )
            end
        end

        return v1
    end,
    Rewards = {
        Daily = {
            Ranks = 1,
            Top100Tickets = 50,
            MinScore = 100000000,
            Item = {Category = "Sticker", Type = "Glowering Gummy Bear", Amount = 1},
        },
    },
    ScoreToDisplayedValue = stateData,
}

local function amuletData(a1) -- Line: 214; upvalues: EconomyNumber (val), stateData (val), u1013 (val)
    local v1 = {
        Title = "Top " .. a1 .. " Pollen Collectors",
        Intervals = {"All-Time", "Daily"},
        UpdatePriorities = {["All-Time"] = 80, Daily = 70, Weekly = 50, Monthly = 40},
        MinScores = {["All-Time"] = 100000000, Daily = 100000000, Weekly = 100000000, Monthly = 100000000},
        GuiLightInfluence = 0.25,
        PlayerSaveCooldown = 180,
        GuiResolution = "Low",
        Calculation = function(a1_2) -- Line: 234; upvalues: EconomyNumber (upval), a1 (val)
            local Totals = a1_2.Totals or {}
            local Pollen = Totals.Pollen or {}
            local Colors = Pollen.Colors or {}
            local v1 = EconomyNumber.GetExact(
                a1_2,
                {"Totals", "Pollen", "Colors", a1},
                Colors[a1] or 0
            )
            local ChallengePollen = Totals.ChallengePollen
            local Colors_2 = ChallengePollen and ChallengePollen.Colors or nil
            local v2 = Colors_2 and Colors_2[a1]

            if v2 then
                v1 = EconomyNumber.Subtract(
                    v1,
                    EconomyNumber.GetExact(
                        a1_2,
                        {"Totals", "ChallengePollen", "Colors", a1},
                        v2
                    )
                )
            end

            return v1
        end,
        ScoreToDisplayedValue = stateData,
    }
    u1013[a1 .. "Pollen"] = v1

    if a1 == "Blue" then
        v1.Rewards = {
            Daily = {
                Ranks = 25,
                Top100Tickets = 25,
                MinScore = 1000000000000,
                Item = {
                    Category = "Sticker",
                    Type = {"Left Shining Diamond Fleuron", "Right Shining Diamond Fleuron"},
                    Amount = 1,
                },
            },
        }
        return
    end

    if a1 == "Red" then
        v1.Rewards = {
            Daily = {
                Ranks = 25,
                Top100Tickets = 25,
                MinScore = 1000000000000,
                Item = {
                    Category = "Sticker",
                    Type = {"Left Mythic Gem Fleuron", "Right Mythic Gem Fleuron"},
                    Amount = 1,
                },
            },
        }
        return
    end

    v1.Rewards = {
        Daily = {
            Ranks = 10,
            Top100Tickets = 25,
            MinScore = 1000000000000,
            Item = {Category = "Sticker", Type = {"Basic White Hive Skin"}, Amount = 1},
        },
    }
end

amuletData("Red")
amuletData("White")
amuletData("Blue")

local u131 = {
    ["Ant Field"] = true,
    ["Mixed Brick Field"] = true,
    ["Red Brick Field"] = true,
    ["White Brick Field"] = true,
    ["Blue Brick Field"] = true,
}
local v2 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("LocalFlowerTools")).GetZones()

local function descriptionText(a1)
    -- Line: 307
    -- upvalues: u131 (val), u1013 (val), EconomyNumber (val), stateData (val)
    if not u131[a1] then
        local v1 = a1 .. " Pollen"
        u1013[v1] = {
            Title = "Top " .. a1 .. " Collectors",
            MinScores = {["All-Time"] = 100000000, Daily = 10000000, Weekly = 100000000, Monthly = 100000000},
            Rewards = {
                Daily = {
                    Ranks = 25,
                    Top100Tickets = 25,
                    MinScore = 1000000000000,
                    Item = {Category = "Sticker", Type = a1 .. " Stamp", Amount = 1},
                },
            },
            PlayerSaveCooldown = 180,
            Intervals = {"All-Time", "Daily"},
            GuiResolution = "Low",
            UpdatePriority = 20,
            Calculation = function(a1_2) -- Line: 338; upvalues: a1 (val), EconomyNumber (upval)
                local v1 = a1_2.Totals.Pollen.Zones[a1]

                if not v1 then
                    return nil
                end

                v1 = EconomyNumber.GetExact(
                    a1_2,
                    {"Totals", "Pollen", "Zones", a1},
                    v1
                )

                if a1_2.Totals.ChallengePollen then
                    local v2 = a1_2.Totals.ChallengePollen.Zones[a1]

                    if v2 then
                        v1 = EconomyNumber.Subtract(
                            v1,
                            EconomyNumber.GetExact(
                                a1_2,
                                {"Totals", "ChallengePollen", "Zones", a1},
                                v2
                            )
                        )
                    end
                end

                return v1
            end,
            ScoreToDisplayedValue = stateData,
        }
    end
end

for k, v in pairs(v2) do
    descriptionText(k)
end

local function resultData(a1, a2, a3) -- Line: 360; upvalues: leaderboardsModule (val), stateData (val), u1013 (val)
    local v1 = {
        Title = "Top " .. a1 .. " Pollen Collectors",
        Intervals = {"Daily"},
        MinScores = {["All-Time"] = 10000000, Daily = 10000000, Weekly = 10000000, Monthly = 10000000},
        PlayerSaveCooldown = 300,
        GuiResolution = "Low",
        UpdatePriority = 6,
        Calculation = function(a1_2) -- Line: 374; upvalues: leaderboardsModule (upval), a1 (val), a3 (val)
            return (leaderboardsModule(a1_2, a1, a3))
        end,
        ScoreToDisplayedValue = stateData,
    }
    u1013[a1 .. " Pollen"] = v1

    if a2 then
        v1.Rewards = {Daily = a2}
    end
end

resultData(
    "Rare Bee",
    {
        Ranks = 25,
        UnfoundMinScore = 1000000000000,
        Top100Tickets = 25,
        Item = {Category = "Eggs", Type = "GiftedMythic", Amount = 1},
    }
)

resultData(
    "Epic Bee",
    {
        Ranks = 25,
        UnfoundMinScore = 1000000000000,
        Top100Tickets = 25,
        Item = {Category = "Eggs", Type = "GiftedGold", Amount = 1},
    },
    "Summoned Epic Bee"
)

resultData(
    "Legendary Bee",
    {
        Ranks = 25,
        UnfoundMinScore = 1000000000000,
        Top100Tickets = 25,
        Item = {Category = "Eggs", Type = "GiftedSilver", Amount = 1},
    }
)

resultData(
    "Mythic Bee",
    {
        Ranks = 5,
        UnfoundMinScore = 1000000000000,
        Top100Tickets = 25,
        Item = {Category = "Sticker", Type = "Mythic M", Amount = 1},
    }
)

resultData(
    "Common Bee",
    {
        Ranks = 5,
        Top100Tickets = 50,
        UnfoundMinScore = 1000000000000,
        Item = {Category = "Sticker", Type = "Round Basic Bee", Amount = 1},
    }
)

resultData(
    "Buzz Bomb",
    {
        Ranks = 10,
        Top100Tickets = 25,
        UnfoundMinScore = 1000000000000,
        Item = {Category = "Sticker", Type = "Basic Black Hive Skin", Amount = 1},
    }
)

local function getDirectStatPathTotal(a1, a2) -- Line: 453
    local v1 = a1

    for i, v in ipairs(a2) do
        if type(v1) ~= "table" then
            return 0
        end

        v1 = v1[v]
    end

    return tonumber(v1) or 0
end

local function getStatPathTotal(a1, a2) -- Line: 463
    local v1
    local v2 = a1

    for i, v in ipairs(a2) do
        if type(v2) == "table" then
            v2 = v2[v]
            continue
        else
            v1 = 0
        end

        if v1 > 0 then
            return v1
        end

        return tonumber(((require(((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("StatTools")))).GetTotal(a1, a2)))
            or v1
    end

    v1 = tonumber(v2) or 0

    if v1 > 0 then
        return v1
    end

    return tonumber(((require(((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("StatTools")))).GetTotal(a1, a2)))
        or v1
end

local function getFirstPositiveStatTotal(a1, a2) -- Line: 471; upvalues: getStatPathTotal (val)
    local v1
    local v2 = 0

    for i, v in ipairs(a2) do
        v1 = tonumber((getStatPathTotal(a1, v))) or 0

        if v1 > 0 then
            return v1
        end

        if v2 < v1 then
            v2 = v1
        end
    end

    return v2
end

local function moduleData23(a1, a2, a3, a4, a5, a6)
    -- Line: 484
    -- upvalues: getFirstPositiveStatTotal (val), getStatPathTotal (val), u1013 (val)
    local v1 = {
        Title = a2,
        Intervals = {"Daily"},
        MinScores = {["All-Time"] = a3, Daily = a3, Weekly = a3, Monthly = a3},
        PlayerSaveCooldown = 300,
        GuiResolution = "Low",
        UpdatePriority = 4,
        Calculation = function(a1)
            -- Line: 498
            -- upvalues: a6 (val), a4 (val), getFirstPositiveStatTotal (upval), getStatPathTotal (upval)
            if not a6 then
                return (getStatPathTotal(a1, a4))
            end

            local v1 = {a4}

            for i, v in ipairs(a6) do
                table.insert(v1, v)
            end

            return (getFirstPositiveStatTotal(a1, v1))
        end,
        ScoreToDisplayedValue = function(a1) -- Line: 509
            return require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("NumberCommas"))(a1)
        end,
    }
    u1013[a1] = v1

    if a5 then
        v1.Rewards = {Daily = a5}
    end
end

moduleData23(
    "Haste Tokens",
    "Top Haste Token Collectors",
    50,
    {"Collectibles", "Haste"},
    {
        Ranks = 25,
        Top100Tickets = 50,
        Item = {Category = "Sticker", Type = "Basic Pink Hive Skin", Amount = 1},
    },
    {
        {"Totals", "Collectibles", "Haste"},
        {"Collectibles", "Haste Token"},
        {"Totals", "Collectibles", "Haste Token"},
    }
)

moduleData23(
    "Sprout Tokens",
    "Top Sprout Token Collectors",
    50,
    {"Collectibles", "Sprout"},
    {
        Ranks = 25,
        Top100Tickets = 50,
        Item = {Category = "Sticker", Type = "Basic Green Hive Skin", Amount = 1},
    },
    {
        {"Totals", "Collectibles", "Sprout"},
        {"Collectibles", "Festive Sprout"},
        {"Totals", "Collectibles", "Festive Sprout"},
    }
)

moduleData23(
    "HoneyGift",
    "Top Honey Gift Receivers",
    50,
    {"Collectibles", "Honey Gift"},
    {Ranks = 25, Top100Tickets = 50, Item = {Category = "Eggs", Type = "GiftedDiamond", Amount = 1}},
    {
        {"Totals", "Collectibles", "Honey Gift"},
        {"Collectibles", "Honey Gift+"},
        {"Totals", "Collectibles", "Honey Gift+"},
        {"Collectibles", "Honey Gift++"},
        {"Totals", "Collectibles", "Honey Gift++"},
    }
)

moduleData23(
    "WindyBeeTokens",
    "Top Wild Windy Token Collectors",
    50,
    {"Collectibles", "Windy Bee"},
    {Ranks = 10, Top100Tickets = 50, Item = {Category = "Sticker", Type = "Tornado", Amount = 1}},
    {
        {"Totals", "Collectibles", "Windy Bee"},
        {"Collectibles", "Wild Windy Bee"},
        {"Totals", "Collectibles", "Wild Windy Bee"},
        {"Collectibles", "WindyBee"},
        {"Totals", "Collectibles", "WindyBee"},
    }
)

moduleData23(
    "AphidExterminators",
    "Top Aphid Exterminators",
    5,
    {"AphidsDefeated"},
    {
        Ranks = 5,
        Top100Tickets = 50,
        Item = {Category = "Sticker", Type = "Wavy Cyan Hive Skin", Amount = 1},
    }
)

moduleData23(
    "FirefliesChased",
    "Top Firefly Chasers",
    25,
    {"Happenings", "ChasedFireflies"},
    {Ranks = 25, Top100Tickets = 50, Item = {Category = "Sticker", Type = "Glowing Smile", Amount = 1}},
    {
        {"Totals", "Happenings", "ChasedFireflies"},
        {"Happenings", "FirefliesChased"},
        {"Totals", "Happenings", "FirefliesChased"},
        {"ChasedFireflies"},
        {"FirefliesChased"},
    }
)

moduleData23(
    "MemoryMatch",
    "Top Memory Matchers",
    5,
    {"MemoryMatchPairs"},
    {Ranks = 25, Top100Tickets = 50, Item = {Category = "Eggs", Type = "Mythic", Amount = 1}},
    {{"Totals", "MemoryMatchPairs"}, {"Memory Match Pairs"}, {"Totals", "Memory Match Pairs"}}
)

u1013.Playtime = {
    Title = "Total Time Played",
    Intervals = {"All-Time"},
    MinScore = 60,
    PlayerSaveCooldown = 600,
    MinScores = {["All-Time"] = 60},
    GuiResolution = "Low",
    PhysicalBoardName = "TotalTimePlayed",
    PhysicalGuiName = "TimePlayedGui",
    UpdatePriority = 4,
    Calculation = function(a1) -- Line: 633
        return require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("StatTools")).GetTotalPlaytime(a1, true)
    end,
    ScoreToDisplayedValue = function(a1) -- Line: 636
        return require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("ReadableTimeString"))(a1, true, true)
    end,
}
u1013.BattlePoints = {
    Title = "Top Battlers (Most Battle Points)",
    MinScore = 100000,
    Intervals = {"All-Time"},
    GuiResolution = "Low",
    UpdatePriority = 30,
    Calculation = function(a1) -- Line: 646
        return require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Combat")):WaitForChild("MonsterTypes")).CalculateBattlePoints(a1)
    end,
}

if game.ReplicatedFirst.IsBeesmas.Value then
    u1013.Snowbear = {
        Title = "Highest Snowbear Level",
        MinScore = 2,
        Intervals = {"All-Time"},
        GuiResolution = "Low",
        UpdatePriority = 31,
        Calculation = function(a1) -- Line: 657
            local Snowbear = a1.Totals.Kills.Snowbear

            if Snowbear then
                return Snowbear + 1
            end

            return nil
        end,
    }
    u1013.RoboCake = {
        Title = "Highest Robo Party Cake Rank",
        MinScore = 1,
        Intervals = {"All-Time"},
        GuiResolution = "Low",
        UpdatePriority = 21,
        Calculation = function(a1) -- Line: 672
            if not a1.MiscInfo.RoboInvasions then
                return nil
            end

            local RoboPartyInvasion = a1.MiscInfo.RoboInvasions.RoboPartyInvasion

            if RoboPartyInvasion then
                return RoboPartyInvasion.MaxRank or nil
            end

            return nil
        end,
    }
end

u1013.StickerStack = {
    Title = "Tallest Sticker Stack",
    MinScore = 1,
    Intervals = {"All-Time"},
    UpdatePriority = 34,
    Calculation = function(a1) -- Line: 691
        return #require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Cosmetics")):WaitForChild("StickerStack")).GetStackData(a1).IDs
    end,
}
u1013.AntChallenge = {
    Title = "Top Ant Exterminators",
    Intervals = {"All-Time", "Daily"},
    Rewards = {
        Daily = {
            Ranks = 25,
            Top100Tickets = 0,
            Top100TicketVoucher = true,
            MinScore = 100,
            Item = {Category = "Sticker", Type = "Ant Field Stamp", Amount = 1},
        },
    },
    MinScores = {
        ["All-Time"] = 10,
        Hourly = 10,
        Daily = 10,
        Weekly = 10,
        Monthly = 10,
    },
    GuiResolution = "Low",
    UpdatePriority = 33,
    Calculation = function(a1, a2, a3) -- Line: 722
        return (require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Combat")):WaitForChild("ChallengeTools")).GetScore(a1, "AntChallenge", a2, a3)),
            true
    end,
}
u1013.StickBug = {
    Title = "Top Stick Bug Fighters",
    Intervals = {"All-Time", "Daily"},
    Versions = {["All-Time"] = 3},
    Rewards = {
        Daily = {
            Ranks = 5,
            MinScore = 500000,
            Top100Tickets = 0,
            Top100TicketVoucher = true,
            Item = {Category = "Sticker", Type = "Stick Cub Skin", Amount = 1},
        },
    },
    MinScores = {["All-Time"] = 1000000, Daily = 1000, Weekly = 1000, Monthly = 1000},
    GuiResolution = "Low",
    UpdatePriority = 32,
    Calculation = function(a1, a2, a3) -- Line: 755
        return (require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Combat")):WaitForChild("ChallengeTools")).GetScore(a1, "StickBug", a2, a3)),
            true
    end,
}
u1013.DmgToAPuffshroom = {
    Title = "Top Damage to A Single Puffshroom",
    Intervals = {"All-Time", "Daily"},
    MinScores = {["All-Time"] = 1000000, Daily = 100000, Weekly = 100000, Monthly = 100000},
    Rewards = {
        Daily = {
            Ranks = 10,
            Top100Tickets = 0,
            Top100TicketVoucher = true,
            MinScore = 1000000,
            Item = {Category = "Sticker", Type = "Black Truffle Mushroom", Amount = 1},
        },
    },
    GuiResolution = "SuperLow",
    UpdatePriority = 1,
    Calculation = function(a1, a2, a3) -- Line: 785
        return (require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Combat")):WaitForChild("ChallengeTools")).GetScore(a1, "DmgToAPuffshroom", a2, a3)),
            true
    end,
    ScoreToDisplayedValue = stateData,
}
u1013.CoconutCrab = {
    Title = "Fastest Crab Slayers",
    MinScore = 1,
    Intervals = {"All-Time", "Daily"},
    GuiResolution = "SuperLow",
    UpdatePriority = 29,
    Versions = {["All-Time"] = 3},
    Rewards = {
        Daily = {
            Ranks = 5,
            Top100Tickets = 25,
            MinScore = 1000,
            Item = {Category = "Sticker", Type = "Cyan Hilted Sword", Amount = 1},
        },
    },
    Calculation = function(a1, a2, a3) -- Line: 814
        local v1 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Combat")):WaitForChild("ChallengeTools")).GetScore(a1, "CoconutCrab", a2, a3, true)

        if v1 and not (v1 <= 0) and not (v1 > 7200) then
            return (math.floor((7200 - v1) * 100000 + 0.5)), true
        end

        return nil
    end,
    ScoreToDisplayedValue = function(a1) -- Line: 822
        if a1 and not (a1 <= 0) then
            local v1 = 7200 - a1 / 100000

            if v1 and v1 == v1 and v1 ~= (1 / 0) and v1 ~= (-1 / 0) and not (v1 < 0) then
                return string.format("%.3f seconds", v1)
            end

            return ""
        end

        return ""
    end,
}
u1013.RoboBear = {
    Title = "Top Robo Bear Challenge Scores",
    MinScore = 5,
    Intervals = {"All-Time", "Daily"},
    Rewards = {
        Daily = {
            Ranks = 5,
            Top100Tickets = 0,
            Top100TicketVoucher = true,
            MinScore = 100000,
            Item = {Category = "Sticker", Type = "Robo Cub Skin", Amount = 1},
        },
    },
    GuiResolution = "Low",
    UpdatePriority = 28,
    Calculation = function(a1, a2, a3) -- Line: 854
        return (require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Combat")):WaitForChild("ChallengeTools")).GetScore(a1, "RoboBear", a2, a3)),
            true
    end,
}
local v3 = {
    Title = "Top Retro Swarm Hive Defenders",
    MinScore = 10000,
    Intervals = {"All-Time", "Daily"},
    Versions = {["All-Time"] = 4},
}
local v4 = {}
local v5 = {
    Ranks = 25,
    Top100Tickets = 0,
    Top100TicketVoucher = true,
    MinScore = 10000,
    Item = {Category = "Eggs", Type = "Turpentine", Amount = 1},
}
v4.Daily = v5
v3.Rewards = v4
v3.GuiResolution = "Low"
v3.UpdatePriority = 28

function v3.Calculation(a1, a2, a3) -- Line: 882
    return (require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Combat")):WaitForChild("ChallengeTools")).GetScore(a1, "RetroSwarm", a2, a3)),
        true
end

u1013.RetroSwarm = v3
u1013.RoboCakeRank = {
    Title = "Highest Robo Party Cake Rank",
    MinScore = 1,
    Intervals = {"All-Time"},
    GuiResolution = "Low",
    UpdatePriority = 28,
    Versions = {["All-Time"] = 2},
    Calculation = function(a1, a2, a3) -- Line: 895
        if not a1.MiscInfo.RoboInvasions then
            return nil
        end

        local RoboPartyInvasion = a1.MiscInfo.RoboInvasions.RoboPartyInvasion

        if RoboPartyInvasion then
            return RoboPartyInvasion.MaxRank or nil
        end

        return nil
    end,
}
u1013.SnowbearKills = {
    Title = "Highest Snowbear Level",
    MinScore = 1,
    Intervals = {"All-Time"},
    GuiResolution = "Low",
    UpdatePriority = 28,
    Versions = {["All-Time"] = 2},
    Calculation = function(a1, a2, a3) -- Line: 918
        local Totals = a1.Totals
            and a1.Totals.Kills and a1.Totals.Kills.Snowbear
        local v1 = tonumber(Totals) or 0

        if v1 >= 1 then
            return v1
        end

        return nil
    end,
    ScoreToDisplayedValue = function(a1) -- Line: 926
        return require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("NumberCommas"))((math.max(0, (math.floor((tonumber(a1)) or 0)))))
    end,
}
u1013.CommandoChickKills = {
    Title = "Most Commando Chick Kills",
    MinScore = 1,
    Intervals = {"All-Time"},
    GuiResolution = "SuperLow",
    UpdatePriority = 28,
    PhysicalBoardName = "CommandoChick",
    PhysicalGuiName = "CommandoChickKillsUI",
    Calculation = function(a1) -- Line: 940
        local Totals = a1.Totals
            and a1.Totals.Kills and a1.Totals.Kills["Commando Chick"]
        local v1 = tonumber(Totals) or 0

        if v1 > 0 then
            return v1
        end

        return nil
    end,
    ScoreToDisplayedValue = function(a1) -- Line: 948
        local v1 = math.max(0, (math.floor((tonumber(a1)) or 0)))
        return (require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("NumberCommas"))(v1))
            .. (if v1 ~= 1 then " Kills" else " Kill")
    end,
}
u1013.RileyQuests = {
    Title = "Top Riley Bee Helpers",
    MinScore = 1,
    Intervals = {"All-Time"},
    GuiResolution = "SuperLow",
    UpdatePriority = 23,
    Calculation = function(a1) -- Line: 960
        local QuestPoolCounts = a1.Totals.QuestPoolCounts

        if QuestPoolCounts then
            return QuestPoolCounts["Riley Bee"]
        end

        return nil
    end,
}
u1013.BuckoQuests = {
    Title = "Top Bucko Bee Helpers",
    MinScore = 1,
    Intervals = {"All-Time"},
    GuiResolution = "SuperLow",
    GuiLightInfluence = 0.25,
    UpdatePriority = 23,
    Calculation = function(a1) -- Line: 976
        local QuestPoolCounts = a1.Totals.QuestPoolCounts

        if QuestPoolCounts then
            return QuestPoolCounts["Bucko Bee"]
        end

        return nil
    end,
}
u1013.BrownBearQuests = {
    Title = "Top Brown Bear Helpers",
    MinScore = 1,
    Intervals = {"All-Time"},
    GuiResolution = "SuperLow",
    GuiLightInfluence = 0.25,
    UpdatePriority = 23,
    Calculation = function(a1) -- Line: 992
        local QuestPoolCounts = a1.Totals.QuestPoolCounts

        if QuestPoolCounts then
            return QuestPoolCounts["Brown Bear 2"]
                or QuestPoolCounts["Brown Bear"] or QuestPoolCounts.BrownBear
        end

        return nil
    end,
}
u1013.PolarBearQuests = {
    Title = "Top Polar Bear Helpers",
    MinScore = 1,
    Intervals = {"All-Time"},
    GuiResolution = "SuperLow",
    GuiLightInfluence = 0.25,
    UpdatePriority = 22,
    Calculation = function(a1) -- Line: 1008
        local QuestPoolCounts = a1.Totals.QuestPoolCounts

        if QuestPoolCounts then
            return QuestPoolCounts["Polar Bear"]
        end

        return nil
    end,
}
u1013.HoneyBeeQuests = {
    Title = "Top Honey Bee Helpers",
    MinScore = 1,
    Intervals = {"All-Time"},
    GuiResolution = "SuperLow",
    GuiLightInfluence = 0.25,
    UpdatePriority = 22,
    Calculation = function(a1) -- Line: 1024
        local QuestPoolCounts = a1.Totals.QuestPoolCounts

        if QuestPoolCounts then
            return QuestPoolCounts["Honey Bee"]
        end

        return nil
    end,
}
u1013.StickerSeekerQuests = {
    Title = "Top Sticker-Seekers",
    MinScore = 1,
    HiveHub = true,
    PhysicalGuiName = "All-TimeStickerSeekerGui",
    Intervals = {"All-Time"},
    GuiLightInfluence = 0.25,
    UpdatePriority = 23,
    Calculation = function(a1) -- Line: 1041
        local QuestPoolCounts = a1.Totals.QuestPoolCounts

        if QuestPoolCounts then
            return QuestPoolCounts["Sticker-Seeker"]
        end

        return nil
    end,
}

if TestPlaceAccess.AreRebirthsEnabled() then
    u1013.Rebirths = {
        Title = "Highest Rebirth",
        MinScore = 1,
        Intervals = {"All-Time"},
        GuiResolution = "SuperLow",
        UpdatePriority = 30,
        PhysicalBoardName = "Rebirths",
        PhysicalGuiName = "All-TimeHoneyGui",
        Calculation = function(a1) -- Line: 1059
            local v1 = math.max(0, (math.floor((tonumber(a1 and a1.Rebirths)) or 0)))
            return v1 > 0 and v1 or nil
        end,
        ScoreToDisplayedValue = function(a1) -- Line: 1063
            return "Rebirth " .. tostring((math.max(0, (math.floor((tonumber(a1)) or 0)))))
        end,
    }
end

for k2 in pairs({
    FirefliesChased = true,
    MemoryMatch = true,
    WindyBeeTokens = true,
    ["Haste Tokens"] = true,
    HoneyGift = true,
    ["Sprout Tokens"] = true,
    ["Legendary Bee Pollen"] = true,
    ["Epic Bee Pollen"] = true,
    ["Rare Bee Pollen"] = true,
    ["Common Bee Pollen"] = true,
    Nectar = true,
}) do
    u1013[k2] = nil
end

for k3, i in pairs(u1013) do
    i.Name = k3
end

v1.GuiArrangement = {
    {"Honey", "All-Time"},
    {"Honey", "Monthly"},
    {"Honey", "Daily"},
    {"Playtime", "All-Time"},
    {"Goo", "All-Time"},
    {"Goo", "Daily"},
    {"Nectar", "All-Time"},
    {"Nectar", "Daily"},
    {"WhitePollen", "All-Time"},
    {"WhitePollen", "Daily"},
    {"RedPollen", "All-Time"},
    {"RedPollen", "Daily"},
    {"BluePollen", "All-Time"},
    {"BluePollen", "Daily"},
    {"BrownBearQuests", "All-Time"},
    {"PolarBearQuests", "All-Time"},
    {"RileyQuests", "All-Time"},
    {"BuckoQuests", "All-Time"},
    {"HoneyBeeQuests", "All-Time"},
    {"StickerSeekerQuests", "All-Time"},
    {"StickerStack", "All-Time"},
    {"BattlePoints", "All-Time"},
    {"CommandoChickKills", "All-Time"},
    {"AntChallenge", "All-Time"},
    {"AntChallenge", "Daily"},
    {"StickBug", "All-Time"},
    {"StickBug", "Daily"},
    {"RoboBear", "All-Time"},
    {"RoboBear", "Daily"},
    {"RoboCakeRank", "All-Time"},
    {"RetroSwarm", "All-Time"},
    {"RetroSwarm", "Daily"},
    {"DmgToAPuffshroom", "All-Time"},
    {"DmgToAPuffshroom", "Daily"},
    {"CoconutCrab", "All-Time"},
    {"SnowbearKills", "All-Time"},
    {"CoconutCrab", "Daily"},
    {"Sunflower Field Pollen", "Daily"},
    {"Dandelion Field Pollen", "Daily"},
    {"Mushroom Field Pollen", "Daily"},
    {"Blue Flower Field Pollen", "Daily"},
    {"Clover Field Pollen", "Daily"},
    {"Strawberry Field Pollen", "Daily"},
    {"Spider Field Pollen", "Daily"},
    {"Bamboo Field Pollen", "Daily"},
    {"Pineapple Patch Pollen", "Daily"},
    {"Stump Field Pollen", "Daily"},
    {"Cactus Field Pollen", "Daily"},
    {"Pumpkin Patch Pollen", "Daily"},
    {"Pine Tree Forest Pollen", "Daily"},
    {"Rose Field Pollen", "Daily"},
    {"Hub Field Pollen", "Daily"},
    {"Mountain Top Field Pollen", "Daily"},
    {"Pepper Patch Pollen", "Daily"},
    {"Coconut Field Pollen", "Daily"},
    {"Common Bee Pollen", "Daily"},
    {"Rare Bee Pollen", "Daily"},
    {"Epic Bee Pollen", "Daily"},
    {"Legendary Bee Pollen", "Daily"},
    {"Mythic Bee Pollen", "Daily"},
    {"Buzz Bomb Pollen", "Daily"},
    {"Haste Tokens", "Daily"},
    {"Sprout Tokens", "Daily"},
    {"HoneyGift", "Daily"},
    {"WindyBeeTokens", "Daily"},
    {"AphidExterminators", "Daily"},
    {"MemoryMatch", "Daily"},
    {"FirefliesChased", "Daily"},
}

if u1013.Rebirths then
    table.insert(
        v1.GuiArrangement,
        {"Rebirths", "All-Time"}
    )
end

v3 = {}

for i2, j in ipairs(v1.GuiArrangement) do
    v4 = j[1]
    v5 = j[2]

    if u1013[v4] then
        if v4 ~= "Playtime" or v5 == "All-Time" then
            table.insert(v3, j)
        end
    end
end

v1.GuiArrangement = v3

return v1