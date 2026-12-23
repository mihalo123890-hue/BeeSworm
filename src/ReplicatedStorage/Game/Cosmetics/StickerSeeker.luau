--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Game.Cosmetics.StickerSeeker
-- Decompile time: 5.59 ms

local function getSeedUserId(a1) -- Line: 1
    if type(a1) ~= "table" then
        return 0
    end

    local Transient = a1.Transient
    local UserId = a1.UserId

    if not UserId then
        UserId = a1.UserID

        if not UserId then
            UserId = a1.PlayerId

            if not UserId then
                UserId = a1.PlayerID

                if not UserId then
                    UserId = false

                    if type(Transient) == "table" then
                        UserId = Transient.UserId
                    end
                end
            end
        end
    end

    return tonumber(UserId) or 0
end

local u1 = nil
u1 = {
    ResolveQuestState = function(a1) -- Line: 12
        if not (require(((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("ItemsAndEconomy")):WaitForChild("ItemPackages")))).PlayerHasEquipped(
            {Category = "Collector", Type = "Sticker-Seeker"},
            a1
        ) then
            return "No Sticker-Seeker Equipped"
        end

        local v1 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Progression")):WaitForChild("Quests")):Progress("Sticker-Seeker", a1)

        if not v1 then
            return "No Quest"
        end

        local v2 = true

        for i, v in ipairs(v1) do
            if (tonumber(v[1]) or 0) < 1 then
                v2 = false
                break
            end
        end

        if v2 then
            return "Quest Complete"
        end

        return "Quest Unfinished"
    end,
    GetSeekerData = function(a1) -- Line: 35
        local v1 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Cosmetics")):WaitForChild("Stickers")).GetPlayerData(a1)
        local Seeker = v1.Seeker

        if not Seeker then
            v1.Seeker = {CachedID = 0, CachedTasks = {}}
        end

        return Seeker
    end,
    GetQuestID = function(a1) -- Line: 47
        if not a1 then
            return 0
        end

        local Totals = a1.Totals
        local QuestPoolCounts = Totals and Totals.QuestPoolCounts

        return (QuestPoolCounts and QuestPoolCounts["Sticker-Seeker"] or 0) + 1
    end,
    GetQuestTasks = function(a1) -- Line: 55; upvalues: u1 (ref)
        local v1 = u1.GetQuestID(a1)
        local v2 = u1.GetSeekerData(a1)

        if v2.CachedID == v1 then
            return v2.CachedTasks
        end

        local CachedTasks = v2.CachedTasks
        local v3 = {
            u1.GenerateHiddenStickersTask(a1, v1),
            (u1.GeneratePollenCollectionTask(a1, v1)),
        }
        local v4 = {}

        for i, v in ipairs(CachedTasks) do
            if v.TaskTag then
                v4[v.TaskTag] = true
            end
        end

        local v5 = 1

        if v1 >= 100 then
            v5 = v5 + 1

            if v1 >= 250 then
                v5 = v5 + 1
            end
        end

        for i2, i3 in ipairs((u1.GenerateRandomBonusTasks(a1, v1, v5, v4))) do
            table.insert(v3, i3)
        end

        if v1 % 10 == 0 then
            table.insert(
                v3,
                {Type = "Sticker Stack Height", Amount = math.floor(v1 / 2 + 0.5)}
            )
        end

        v2.CachedID = v1
        v2.CachedTasks = v3

        return v3
    end,
    GenerateQuestTasks = function(a1, a2) -- Line: 93; upvalues: u1 (ref)
        local v1 = a2 or u1.GetQuestID(a1)
        local v2 = u1.GenerateHiddenStickersTask(a1, v1)
        local v3 = u1.GeneratePollenCollectionTask(a1, v1)
        local v4, v5 = u1.GenerateRandomBonusTask(a1, v1)
        local v6 = {v2, v3, v4}

        if v1 >= 100 then
            u1.GenerateRandomBonusTask(
                a1,
                v1,
                {[v5] = true}
            )
        end

        if v1 % 10 == 0 then
            table.insert(
                v6,
                {Type = "Sticker Stack Height", Amount = math.floor(v1 / 2 + 0.5)}
            )
        end

        return v6
    end,
}
local u9 = {
    ["Starter Zone"] = "the Starter Zone",
    ["5 Bee Zone"] = "the 5 Bee Zone",
    ["10 Bee Zone"] = "the 10 Bee Zone",
    ["15 Bee Zone"] = "the 15 Bee Zone",
    ["20 Bee Zone"] = "the 20 Bee Zone",
    ["25 Bee Zone"] = "the 25 Bee Zone",
    ["30 Bee Zone"] = "the 30 Bee Zone",
    ["35 Bee Zone"] = "the 35 Bee Zone",
    HQ = "HQs",
    Shop = "Shops",
}
local u20 = {
    {Amount = 2, Tags = {"5 Bee Zone"}},
    {Amount = 2, Tags = {"10 Bee Zone"}},
    {Amount = 2, Tags = {"Starter Zone"}},
    {Amount = 2, Tags = {"20 Bee Zone", "5 Bee Zone"}},
    {Amount = 3, Tags = {"10 Bee Zone", "Starter Zone"}},
    {Amount = 3, Tags = {"5 Bee Zone", "10 Bee Zone"}},
    {Amount = 3, Tags = {"HQ"}},
    {Amount = 3, Tags = {"5 Bee Zone", "20 Bee Zone"}},
    {Amount = 3, Tags = {"Starter Zone", "10 Bee Zone"}},
    {
        Amount = 3,
        Tags = {"Starter Zone", "5 Bee Zone", "10 Bee Zone"},
        Desc = "Zones that require 10 Bees or less",
    },
    {Amount = 4, Tags = {"25 Bee Zone"}},
    {Amount = 4, Tags = {"10 Bee Zone", "15 Bee Zone"}},
    {Amount = 4, Tags = {"Shop"}},
    {Amount = 4, Tags = {"15 Bee Zone", "20 Bee Zone"}},
    {
        Amount = 4,
        Tags = {"Starter Zone", "5 Bee Zone", "10 Bee Zone", "15 Bee Zone"},
        Desc = "Zones that require 15 Bees or less",
    },
    {Amount = 4, Tags = {"Starter Zone", "25 Bee Zone"}},
    {Amount = 4, Tags = {"15 Bee Zone", "HQ"}},
    {Amount = 4, Tags = {"5 Bee Zone", "10 Bee Zone", "25 Bee Zone"}},
    {Amount = 4, Tags = {"Starter Zone", "20 Bee Zone"}},
    {
        Amount = 4,
        Tags = {"Starter Zone", "5 Bee Zone", "10 Bee Zone", "15 Bee Zone", "20 Bee Zone"},
        Desc = "Zones that require up to 20 Bees",
    },
    {Amount = 5, Tags = {"25 Bee Zone", "30 Bee Zone"}},
    {
        Amount = 4,
        Tags = {"Starter Zone", "5 Bee Zone", "10 Bee Zone", "15 Bee Zone"},
        Desc = "Zones that require 15 Bees or less",
    },
    {Amount = 4, Tags = {"20 Bee Zone", "25 Bee Zone", "HQ"}},
    {Amount = 5, Tags = {"Starter Zone"}},
    {Amount = 5, Tags = {"5 Bee Zone", "10 Bee Zone"}},
    {
        Amount = 5,
        Tags = {
            "Starter Zone",
            "5 Bee Zone",
            "10 Bee Zone",
            "15 Bee Zone",
            "20 Bee Zone",
            "25 Bee Zone",
            "30 Bee Zone",
        },
        Desc = "Zones that require up to 30 Bees",
    },
}

function u1.GenerateHiddenStickersTask(a1, a2) -- Line: 263; upvalues: u1 (ref), u20 (val), u9 (val)
    local v1, v2
    local v3 = a2 or u1.GetQuestID(a1)

    if not (v3 <= #u20) then
        local v4, v5
        v1 = {Amount = 5, Tags = {}}

        if v3 >= 500 then
            v1.Amount = v1.Amount + 1
        end

        v2 = {
            {Tag = "Starter Zone"},
            {Tag = "5 Bee Zone"},
            {Tag = "10 Bee Zone"},
            {Tag = "15 Bee Zone"},
            {Tag = "20 Bee Zone"},
            {Tag = "25 Bee Zone"},
            {Tag = "Shop"},
            {Tag = "HQ"},
        }

        if v3 >= 40 then
            table.insert(
                v2,
                {Tag = "30 Bee Zone"}
            )
        end

        if v3 >= 80 then
            table.insert(
                v2,
                {Tag = "35 Bee Zone"}
            )
        end

        if type(a1) == "table" then
            local Transient = a1.Transient
            local UserId = a1.UserId

            if not UserId then
                UserId = a1.UserID

                if not UserId then
                    UserId = a1.PlayerId

                    if not UserId then
                        UserId = a1.PlayerID

                        if not UserId then
                            UserId = false

                            if type(Transient) == "table" then
                                UserId = Transient.UserId
                            end
                        end
                    end
                end
            end

            v5 = tonumber(UserId) or 0
        else
            v5 = 0
        end

        v5 = math.floor(v5 % 100000000) + v3
        local v6 = Random.new(v5)

        for i = 1, 3 do
            v5 = v6:NextInteger(1, #v2)
            v4 = v2[v5]

            table.remove(v2, v5)
            table.insert(v1.Tags, v4.Tag)
        end
    else
        v2 = u20[v3]
        v1 = {Amount = v2.Amount, Tags = v2.Tags}
    end

    if not v1.Desc then
        v3 = ""

        if #v1.Tags ~= 1 then
            local v7

            for i2, v in ipairs(v1.Tags) do
                v7 = u9[v] or v

                if i2 ~= #v1.Tags then
                    v3 = v3 .. v7

                    if i2 < #v1.Tags - 1 then
                        v3 = v3 .. ", "
                    end
                else
                    v3 = v3 .. " or " .. v7
                end
            end
        else
            v2 = v1.Tags[1]
            v3 = u9[v2] or v2
        end

        v1.Desc = v3
    end

    v1.Desc = "Find " .. v1.Amount .. " Seeker-Stickers Hidden in " .. v1.Desc .. "."

    return {
        Type = "Have Total",
        Temporary = true,
        UnitName = "Stickers",
        Tag = {"Stickers", "HiddenFound", "Sticker-Seeker"},
        Amount = v1.Amount,
        WallTags = v1.Tags,
        Description = v1.Desc,
    }
end

function u1.InitHiddenStickerTask(a1) -- Line: 360; upvalues: u1 (ref)
    local v1 = require(game.ServerStorage.PlayerTools).GetStats(a1)

    if not v1 then
        return
    end

    u1.DestroySeekerStickers(a1)

    local v2 = u1.GenerateHiddenStickersTask(v1)
    local HiddenStickerManager = require(game.ServerStorage.HiddenStickerManager)

    HiddenStickerManager.DestroyBySource(a1, "Sticker-Seeker")

    return HiddenStickerManager.CreateStickers(
        a1,
        {
            StickerType = "Seeker",
            Count = v2.Amount + 2,
            WallTags = v2.WallTags,
            Lifespan = 172800,
            ExpireRegen = true,
            Source = "Sticker-Seeker",
        }
    )
end

function u1.DestroySeekerStickers(a1) -- Line: 378
    require(game.ServerStorage.HiddenStickerManager).DestroyBySource(a1, "Sticker-Seeker")
end

local function stickerState5(a1) -- Line: 381
    local v1
    local v2 = math.pow(math.clamp((a1 - 1) / 499, 0, 1), 2.25) * 99900000 + 100000
        + 25000 * (a1 - 1)

    if a1 > 500 then
        v2 = v2 + 1000000 * (a1 - 500)
    end

    return math.floor(v2 / (if not (v2 >= 25000) then 1000 else if not (v2 >= 100000) then 5000 else if not (v2 >= 500000) then 10000 else if not (v2 >= 1000000) then 25000 else 50000))
        * v1
end

u1._QuestIDToPollenAmount = stickerState5

function u1.GeneratePollenCollectionTask(a1, a2) -- Line: 393; upvalues: stickerState5 (val), u1 (ref)
    return {
        Type = "Collect Pollen",
        Tag = "Sticker-Seeker",
        Amount = stickerState5(a2 or u1.GetQuestID(a1)),
    }
end

local u169 = {
    {
        Tag = "Stickers Without Trading",
        QuestCountReq = 0,
        Odds = 7,
        Task = {
            Type = "Have Total",
            Temporary = true,
            UnitName = "Stickers",
            Tag = {"Stickers", "AnyReceivedWithoutTrade"},
            Amount = {6, 20},
            Description = "Collect %amount Stickers (without Trading).",
        },
    },
    {
        Tag = "Donate To Sticker Board",
        QuestCountReq = 0,
        Odds = 10,
        Task = {
            Type = "Have Total",
            Temporary = true,
            UnitName = "Stickers",
            Tag = {"Stickers", "PublicBoardDonos", "All"},
            Amount = {1, 7},
            Description = "Donate %amount Stickers to the Public Sticker Board.",
            DescriptionSingular = "Donate a Sticker to the Public Sticker Board.",
        },
    },
    {
        Tag = "Collect Stickers Tokens",
        QuestCountReq = 0,
        Odds = 6,
        Task = {
            Type = "Collect Tokens",
            Tag = "Sticker",
            Amount = {3, 12},
            Description = "Collect %amount Sticker Tokens.",
        },
    },
    {
        Tag = "Stickers From Sprouts",
        QuestCountReq = 8,
        Odds = 3,
        Task = {
            Type = "Have Total",
            Temporary = true,
            UnitName = "Stickers",
            Tag = {"Stickers", "ReceivedBySource", "Sprout"},
            Amount = {1, 3},
            Description = "Collect %amount Stickers from Sprouts.",
            DescriptionSingular = "Collect a Sticker from Sprouts.",
        },
    },
    {
        Tag = "Find Hidden Stickers",
        QuestCountReq = 10,
        Odds = 8,
        Task = {
            Type = "Have Total",
            Temporary = true,
            UnitName = "Stickers",
            Tag = {"Stickers", "HiddenFound", "All"},
            Amount = {7, 8},
            Description = "Find %amount Hidden Stickers on Surfaces around the Map.",
        },
    },
    {
        Tag = "Stickers From Tool Gathering",
        QuestCountReq = 10,
        Odds = 6,
        Task = {
            Type = "Have Total",
            Temporary = true,
            UnitName = "Stickers",
            Tag = {"Stickers", "ReceivedBySource", "Found By Tool"},
            Amount = {1, 5},
            Description = "Collect %amount Stickers spawned by your Tool while Gathering.",
        },
    },
    {
        Tag = "Stickers From Leaves",
        QuestCountReq = 15,
        Odds = 6,
        Task = {
            Type = "Have Total",
            Temporary = true,
            UnitName = "Stickers",
            Tag = {"Stickers", "ReceivedBySource", "Leaves"},
            Amount = {1, 1},
            Description = "Collect %amount Stickers from Leaves.",
            DescriptionSingular = "Collect a Sticker from Leaves.",
        },
    },
    {
        Tag = "Stickers From Bees Gathering",
        QuestCountReq = 20,
        Odds = 5,
        Task = {
            Type = "Have Total",
            Temporary = true,
            UnitName = "Stickers",
            Tag = {"Stickers", "ReceivedBySource", "Found By Bee"},
            Amount = {1, 3},
            Description = "Collect %amount Stickers found by your Bees while Gathering.",
            DescriptionSingular = "Collect a Sticker found by your Bees while Gathering.",
        },
    },
    {
        Tag = "Stickers From Sticker Printer",
        QuestCountReq = 25,
        Odds = 7,
        Task = {
            Type = "Have Total",
            Temporary = true,
            UnitName = "Stickers",
            Tag = {"Stickers", "ReceivedBySource", "Sticker Printer"},
            Amount = {1, 3},
            Description = "Print %amount Stickers with the Sticker Printer.",
            DescriptionSingular = "Print a Sticker with the Sticker Printer.",
        },
    },
    {
        Tag = "Stickers From Puffshrooms",
        QuestCountReq = 30,
        Odds = 4,
        Task = {
            Type = "Have Total",
            Temporary = true,
            UnitName = "Stickers",
            Tag = {"Stickers", "ReceivedBySource", "Puffshroom"},
            Amount = {1, 2},
            Description = "Collect %amount Stickers from Puffshrooms.",
            DescriptionSingular = "Collect a Sticker from Puffshrooms.",
        },
    },
    {
        Tag = "Stickers From Wild Windy Bee",
        QuestCountReq = 35,
        Odds = 4,
        Task = {
            Type = "Have Total",
            Temporary = true,
            UnitName = "Stickers",
            Tag = {"Stickers", "ReceivedBySource", "Windy Bee"},
            Amount = {1, 1},
            Description = "Collect %amount Stickers from Wild Windy Bee.",
            DescriptionSingular = "Collect a Sticker from Wild Windy Bee.",
        },
    },
    {
        Tag = "Discard Stickers",
        QuestCountReq = 40,
        Odds = 10,
        Task = {
            Type = "Have Total",
            Temporary = true,
            UnitName = "Stickers",
            Tag = {"Stickers", "Discarded", "All"},
            Amount = {5, 25},
            Description = "Discard %amount Stickers.",
        },
    },
    {
        Tag = "Stickers From Planters",
        QuestCountReq = 45,
        Odds = 3,
        Task = {
            Type = "Have Total",
            Temporary = true,
            UnitName = "Stickers",
            Tag = {"Stickers", "ReceivedBySource", "Planter"},
            Amount = {1, 3},
            Description = "Collect %amount Stickers from Planters.",
            DescriptionSingular = "Collect a Sticker from Planters.",
        },
    },
    {
        Tag = "Stickers From Fireflies",
        QuestCountReq = 50,
        Odds = 4,
        Task = {
            Type = "Have Total",
            Temporary = true,
            UnitName = "Stickers",
            Tag = {"Stickers", "ReceivedBySource", "Fireflies"},
            Amount = {1, 1},
            Description = "Collect %amount Stickers from Fireflies.",
            DescriptionSingular = "Collect a Sticker from Fireflies.",
        },
    },
    {
        Tag = "Claim From Sticker Board",
        QuestCountReq = 100,
        Odds = 4,
        Task = {
            Type = "Have Total",
            Temporary = true,
            UnitName = "Stickers",
            Tag = {"Stickers", "ReceivedBySource", "Public Sticker Board"},
            Amount = {1, 1},
            Description = "Collect a Sticker from the Public Sticker Board.",
        },
    },
}

function u1.GenerateRandomBonusTasks(a1, a2, a3, a4) -- Line: 619; upvalues: u1 (ref), u169 (val)
    local Task, v1, v2, v3, v4, v5, v6, v7, v8
    local v9 = a2 or u1.GetQuestID(a1)
    local v10 = {}
    local v11 = 0
    local v12, v13, v14 = a1, a3, a4

    for i, v in ipairs(u169) do
        if v.QuestCountReq <= v9 then
            if not v14 or not v14[v.Tag] then
                table.insert(
                    v10,
                    {v, v.Odds}
                )

                v11 = v11 + v.Odds
            end
        end
    end

    if type(v12) == "table" then
        local Transient = v12.Transient
        local UserId = v12.UserId

        if not UserId then
            UserId = v12.UserID

            if not UserId then
                UserId = v12.PlayerId

                if not UserId then
                    UserId = v12.PlayerID

                    if not UserId then
                        UserId = false

                        if type(Transient) == "table" then
                            UserId = Transient.UserId
                        end
                    end
                end
            end
        end

        v8 = tonumber(UserId) or 0
    else
        v8 = 0
    end

    v8 = ((math.floor(v8 % 99111111)) + v9 * 2) % 200000000
    local v15 = math.floor(v8)
    local u59 = Random.new(v15)
    local v16 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("RandomPools"))

    local function stickerAmount133() -- Line: 636; upvalues: u59 (val)
        return u59:NextNumber()
    end

    local v17 = {}

    for i2 = 1, v13 do
        v1 = v16.SelectFromOrderedList(v10, stickerAmount133, v11)
        Task = v1.Task
        v11 = v11 - v1.Odds

        for i3, j in ipairs(v10) do
            if j[1] == v1 then
                table.remove(v10, i3)
            end
        end

        v3 = {}

        for k, k2 in pairs(Task) do
            v3[k] = k2
        end

        v2 = v3.Amount[1]
        v4 = v3.Amount[2]
        v7 = math.clamp(math.floor((v9 - 1) / 149), 0, 1)
        v7 = v2 + (v4 - v2) * v7
        v5 = math.floor(v7 + 0.5)
        v3.Amount = v5
        v6 = tostring(v3.Description or "")
        v3.Description = if v5 ~= 1 or not v3.DescriptionSingular then
            string.gsub(v6, "%%amount", tostring(v5), 1)
        else
            v3.DescriptionSingular
        v3.DescriptionSingular = nil
        v3.TaskTag = v1.Tag

        table.insert(v17, v3)
    end

    return v17
end

function u1.GetQuestRewards(a1) -- Line: 677
    return require(script.StickerSeekerRewardGen).GenerateRewards(a1)
end

function u1.Test() -- Line: 680; upvalues: u1 (ref)
    local QuestPoolCounts, v1
    local v2 = {UserId = 1}
    local v3 = {QuestPoolCounts = {["Sticker-Seeker"] = 499}}
    v2.Totals = v3

    for i = 1, 501 do
        v3 = u1.GetQuestTasks(v2)
        v1 = u1.GetQuestID(v2)

        print("QUEST ", v1, ": ", v3)

        QuestPoolCounts = v2.Totals.QuestPoolCounts
        QuestPoolCounts["Sticker-Seeker"] = QuestPoolCounts["Sticker-Seeker"] + 1
    end
end

return u1