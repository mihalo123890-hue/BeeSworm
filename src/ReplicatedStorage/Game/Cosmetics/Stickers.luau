--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Game.Cosmetics.Stickers
-- Decompile time: 8.14 ms

local u0 = {
    ID_OFFSET_VOUCHER = 5500,
    ID_OFFSET_HIVE_SKINS = 6000,
    ID_OFFSET_CUB_SKINS = 7000,
    CANVAS_ID_PUBLIC = 3,
    CANVAS_ID_INVALID = 4,
}

local function waitForTradeInventory(a1) -- Line: 9
    if not game:GetService("RunService"):IsServer() then
        return true
    end

    local TradeManager = (game:GetService("ServerStorage")):FindFirstChild("TradeManager")

    return not TradeManager or require(TradeManager).WaitForInventoryMutation(a1, 60)
end

local u7 = {}

function u0.BookUpgradeToCost(a1) -- Line: 18; upvalues: u7 (val)
    local v1

    if u7[a1] then
        return u7[a1]
    end

    local v2 = 20
    local v3 = 25
    local v4 = a1 - 1

    for i = 1, v4 do
        v1 = v2 + v3
        v3 = v3 + 10
        v2 = (math.floor(v1 / 10) + 1) * 10
    end

    v3 = math.min(1000, v2)
    u7[a1] = v3

    return v3
end

function u0.GetBookUpgradeCostForPlayer(a1) -- Line: 35; upvalues: u0 (val)
    local BookSize = u0.GetPlayerData(a1).BookSize

    if u0.MAX_BOOK_SIZE <= BookSize then
        return nil
    end

    local v1 = math.floor((BookSize - u0.START_BOOK_SIZE) / u0.BOOK_EXPANSION_SIZE) + 1

    return (u0.BookUpgradeToCost(v1)), v1
end

u0.BOOK_SIZE_X = 4
u0.START_BOOK_SIZE = 16
u0.BOOK_EXPANSION_SIZE = 8
u0.MAX_BOOK_SIZE = 400
u0.MAX_INBOX_SIZE = 200
u0.INBOX_MAX_DUR = 172800

function u0.CullExpiredInboxStickers(a1, a2) -- Line: 52; upvalues: u0 (val)
    local err, success, v1, v2
    local Stickers = a1 and a1.Stickers
    local Inbox = Stickers and Stickers.Inbox

    if type(Inbox) ~= "table" then
        return 0
    end

    local v3 = require(script.StickerFile)
    local OsTime = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("OsTime"))
    local v4 = tonumber(a2) or OsTime()
    local v5 = 0

    for i = #Inbox, 1, -1 do
        v2 = Inbox[i]

        if type(v2) == "table" then
            success, err = pcall(v3.FromData, v2)
            v1 = success and err and tonumber((err:GetInboxAddedTime())) or nil

            if v2.CatalogProtected ~= true then
                if not v1 or u0.INBOX_MAX_DUR <= v4 - v1 then
                    table.remove(Inbox, i)

                    v5 = v5 + 1
                end
            end
        else
            table.remove(Inbox, i)

            v5 = v5 + 1
        end
    end

    return v5
end

function u0.IsInboxStickerExpired(a1, a2) -- Line: 82; upvalues: u0 (val)
    if type(a1) ~= "table" then
        return true
    end

    if a1.CatalogProtected == true then
        return false
    end

    local success, err = pcall((require(script.StickerFile)).FromData, a1)

    if success and err then
        local v1 = tonumber(a2)
            or require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("OsTime"))()
        local v2 = tonumber((err:GetInboxAddedTime()))

        return not v2 or u0.INBOX_MAX_DUR <= v1 - v2
    end

    return true
end

function u0.NewPlayerData() -- Line: 99; upvalues: u0 (val)
    local v1 = {BookSize = 16, Book = {}, Inbox = {}}
    u0.AssignSpreadID(v1)

    return v1
end

function u0.AssignSpreadID(a1) -- Line: 109
    local v1 = a1.SpreadEpoch or 0
    local v2 = math.floor(((require(((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("CentralTime")))).GetMonthSinceEpoch()) / 6)

    if v1 < v2 then
        a1.SpreadEpoch = v2
        a1.SpreadID = math.random(2000000000)
    end

    return a1.SpreadID
end

function u0.GetPlayerSpreadID(a1) -- Line: 119; upvalues: u0 (val)
    local v1 = u0.GetPlayerData(a1)

    if not v1 then
        return 0
    end

    local SpreadID = v1.SpreadID

    if not SpreadID then
        return 0
    end

    return SpreadID
end

function u0.GetPlayerStickerTypeSpread(a1, a2) -- Line: 124; upvalues: u0 (val)
    local v1 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Cosmetics")):WaitForChild("Stickers").StickerTypes).Get(a2)

    if v1 and v1.PlayerSpread then
        local v2 = u0.GetPlayerSpreadID(a1)
        local PlayerSpread = v1.PlayerSpread
        v1 = PlayerSpread[3]

        if v1 then
            v2 = math.floor(v2 / v1)
        end

        if v2 % PlayerSpread[1] == PlayerSpread[2] then
            return 2
        end

        return 0
    end

    return 1
end

function u0.NewTotalsData() -- Line: 139
    return {
        AnyCreated = 0,
        AnyReceived = 0,
        AnyReceivedWithoutTrade = 0,
        AnyTraded = 0,
        AddedToInbox = 0,
        HiddenFound = {},
        Received = {},
        Traded = {},
        Discarded = {},
        PutOnBoard = {},
        Redeemed = {},
    }
end

function u0.GetPlayerData(a1) -- Line: 154; upvalues: u0 (val)
    if not a1 then
        warn("trying to get sticker data for nil pstats", debug.traceback())
        return nil
    end

    local Stickers = a1.Stickers

    if Stickers == nil then
        warn("player file did not have Stickers initiated")

        a1.Stickers = (u0.NewPlayerData())
    end

    local START_BOOK_SIZE = tonumber(Stickers.BookSize) or u0.START_BOOK_SIZE
    Stickers.BookSize = START_BOOK_SIZE
    local Book = Stickers.Book or {}
    Stickers.Book = Book
    local Inbox = Stickers.Inbox or {}
    Stickers.Inbox = Inbox
    local Field = Stickers.Field or {}
    Stickers.Field = Field
    local Stack = Stickers.Stack or {}
    Stickers.Stack = Stack
    local Printer = Stickers.Printer or {}
    Stickers.Printer = Printer

    return Stickers
end

function u0.PlayerStatsToBookMap(a1) -- Line: 174; upvalues: u0 (val)
    local v1 = u0.GetPlayerData(a1)
    local StickerFile = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Cosmetics")):WaitForChild("Stickers").StickerFile)
    local v2 = {}

    for i, v in ipairs(v1.Book) do
        v2[StickerFile.FromData(v).BookIndex] = v
    end

    return v2
end

function u0.GetStickerAtBookIndex(a1, a2) -- Line: 184; upvalues: u0 (val)
    local v1 = u0.GetPlayerData(a1)
    local StickerFile = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Cosmetics")):WaitForChild("Stickers").StickerFile)

    for i, v in ipairs(v1.Book) do
        if StickerFile.FromData(v).BookIndex == a2 then
            return v
        end
    end

    return nil
end

function u0.CountStickersOnHive(a1) -- Line: 195; upvalues: u0 (val)
    local v1
    local v2 = u0.GetPlayerData(a1)
    local StickerFile = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Cosmetics")):WaitForChild("Stickers").StickerFile)
    local v3 = 0

    for i, v in ipairs(v2.Book) do
        v1 = StickerFile.FromData(v)

        if v1:IsPlaced() and v1:GetCosmeticType() == "Sticker" then
            v3 = v3 + 1
        end
    end

    return v3
end

function u0.PlayerStatsToFirstEmptyBookIndex(a1) -- Line: 208; upvalues: u0 (val)
    local v1 = u0.GetPlayerData(a1)

    if v1.BookSize <= #v1.Book then
        return nil
    end

    local v2 = u0.PlayerStatsToBookMap(a1)
    local BookSize = v1.BookSize

    for i = 1, BookSize do
        if v2[i] == nil then
            return i
        end
    end

    return nil
end

function u0.AddStickerToPlayerBook(a1, a2, a3) -- Line: 222; upvalues: waitForTradeInventory (val), u0 (val)
    if not waitForTradeInventory(a1) then
        return false
    end

    if a3 then
        if u0.GetStickerAtBookIndex(a1, a3) then
            return false
        end

        table.insert((u0.GetPlayerData(a1)).Book, a2)
        a2:RemoveInboxAddedTime()
        a2:ClearLocationData()

        a2.BookIndex = a3

        return true
    end

    a3 = u0.PlayerStatsToFirstEmptyBookIndex(a1)

    if not a3 then
        return false
    end

    table.insert((u0.GetPlayerData(a1)).Book, a2)
    a2:RemoveInboxAddedTime()
    a2:ClearLocationData()

    a2.BookIndex = a3

    return true
end

function u0.AddStickerToPlayerInbox(a1, a2) -- Line: 243; upvalues: waitForTradeInventory (val), u0 (val)
    if not waitForTradeInventory(a1) then
        return false
    end

    local v1 = a1.Totals.Stickers.AddedToInbox or 0
    a1.Totals.Stickers.AddedToInbox = v1 + 1

    a2:SetInboxAddedTime()

    local Inbox = u0.GetPlayerData(a1).Inbox
    table.insert(Inbox, 1, a2)

    while #Inbox > 200 do
        table.remove(Inbox, #Inbox)
    end

    a2:ClearLocationData()

    if game:GetService("RunService"):IsServer() then
        task.defer(function() -- Line: 257; upvalues: a1 (val)
            local StickerManager = (game:GetService("ServerStorage")):FindFirstChild("StickerManager")
            local v1 = StickerManager and require(StickerManager)

            if v1 and v1.ScheduleInboxExpirationForStats then
                v1.ScheduleInboxExpirationForStats(a1)
            end
        end)
    end

    return true
end

function u0.CheckPlayerHasStickerInBook(a1, a2) -- Line: 267; upvalues: u0 (val)
    for i, v in ipairs((u0.GetPlayerData(a1)).Book) do
        if a2:Equals(v) then
            return true, i
        end
    end

    return false
end

function u0.SearchPlayerStatsForFile(a1, a2, a3) -- Line: 277; upvalues: u0 (val)
    local v1, v2 = u0.CheckPlayerHasStickerInBook(a1, a2)

    if v1 then
        return true, "Book", v2
    end

    for i, v in ipairs((u0.GetPlayerData(a1)).Inbox) do
        if a2:Equals(v) then
            return true, "Inbox", i
        end
    end

    return false
end

function u0.CountStickersOfTypeInBook(a1, a2) -- Line: 291; upvalues: u0 (val)
    local v1 = require(script.StickerTypes).NameToID(a2)

    if not v1 then
        return 0
    end

    local v2 = 0

    for i, v in ipairs((u0.GetPlayerData(a1)).Book) do
        if v.TypeID == v1 then
            v2 = v2 + 1
        end
    end

    return v2
end

function u0.GetTypesInBookMap(a1) -- Line: 306; upvalues: u0 (val)
    local CosmeticType, TypeName
    local v1 = {}
    local v2 = 0
    local v3 = {}

    for i, v in ipairs((u0.GetPlayerData(a1)).Book) do
        TypeName = v:GetTypeName()

        if not v1[TypeName] then
            v1[TypeName] = 0
            v2 = v2 + 1
            CosmeticType = v:GetCosmeticType()
            v3[CosmeticType] = (v3[CosmeticType] or 0) + 1
        end

        v1[TypeName] = v1[TypeName] + 1
    end

    return v1, v2, v3
end

function u0.GetStickersOnHive(a1) -- Line: 324; upvalues: u0 (val)
    local v1 = {}

    for i, v in ipairs((u0.GetPlayerData(a1)).Book) do
        if v:IsOnHive() then
            table.insert(v1, v)
        end
    end

    return v1
end

function u0.GetStickersArray(a1) -- Line: 335; upvalues: u0 (val)
    local v1 = u0.GetPlayerData(a1)
    local v2 = {v1.Book, v1.Inbox}
    v1 = {}

    for i, v in ipairs(v2) do
        for i2, i3 in ipairs(v) do
            table.insert(v1, i3)
        end
    end

    return v1
end

function u0.PlayerHasInStack(a1, a2) -- Line: 347
    return require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Cosmetics")):WaitForChild("StickerStack")).StickerIsInStack(a1, a2)
end

function u0.RepairInvalidStickersInBook(a1) -- Line: 350; upvalues: u0 (val)
    local BookIndex, BookSize, v1
    local v2 = u0.GetPlayerData(a1)

    if not v2 then
        return false
    end

    local v3 = {}
    local v4 = {}
    local v5 = a1

    for i, v in ipairs(v2.Book) do
        BookIndex = v.BookIndex

        if v3[BookIndex] then
            warn("Stickers.RepairInvalidStickersInBook: there are multiple stickers in the same slot ", BookIndex)
            table.insert(v4, v)
        elseif BookIndex <= 0 then
            warn("Stickers.RepairInvalidStickersInBook: a sticker has out of bounds book index")
            table.insert(v4, v)
        elseif not (v2.BookSize < BookIndex) then
            v3[BookIndex] = v
        else
            warn("Stickers.RepairInvalidStickersInBook: a sticker has out of bounds book index")
            table.insert(v4, v)
        end
    end

    if #v4 <= 0 then
        return false
    end

    while #v4 > 0 do
        v2 = v4[1]
        v1 = false

        for i2 = 1, BookSize do
            if not v3[i2] then
                v2.BookIndex = i2
                v3[i2] = v2
                v1 = true
                break
            end
        end

        if not v1 then
            break
        end

        table.remove(v4, 1)
    end

    print("corrupted SFs: ", #v4)

    for i3, j in ipairs(v4) do
        warn("Stickers.RepairInvalidStickersInBook: straggler corrupted SF")

        if u0.RemoveStickerFromPlayerStats(v5, j) then
            warn("Stickers.RepairInvalidStickersInBook: adding corrupted sticker to inbox")
            u0.AddStickerToPlayerInbox(v5, j)
        end
    end

    return true
end

function u0.GetFileFromPlayerStats(a1, a2) -- Line: 400; upvalues: u0 (val)
    local v1 = require(script.StickerFile).FromData(a2)

    if not v1 then
        return nil
    end

    local v2, v3, v4 = u0.SearchPlayerStatsForFile(a1, v1)

    if v2 then
        return u0.GetPlayerData(a1)[v3][v4], v3, v4
    end

    return nil
end

function u0._ResolveTypeID(a1) -- Line: 414
    local v1 = type(a1)

    if v1 == "number" then
        return a1
    end

    if v1 == "string" then
        return require(script.StickerTypes).NameToID(a1)
    end

    if v1 == "table" then
        return a1.ID
    end

    error("error: Invalid sticker type", a1, debug.traceback())

    return nil
end

function u0.SearchPlayerStatsForType(a1, a2, a3, a4) -- Line: 429; upvalues: u0 (val)
    local v1 = u0._ResolveTypeID(a2)
    local v2 = u0.GetPlayerData(a1)

    for i, v in ipairs(
        if not a3 then {v2.Book, v2.Inbox} else {v2[a3]}
    ) do
        for i2, i3 in ipairs(v) do
            if i3.TypeID == v1 then
                if v3 and not i3:IsOnHive() then
                    continue
                end

                return true, i3, v, i2
            end
        end
    end

    return false
end

function u0.GetTakablesOfType(a1, a2, a3) -- Line: 448; upvalues: u0 (val)
    local v1 = u0._ResolveTypeID(a2)
    local v2 = {}
    local v3 = 0

    for i, v in ipairs((u0.GetPlayerData(a1)).Book) do
        if v.TypeID == v1 then
            if not v:IsPlaced() then
                v3 = v3 + 1
                table.insert(v2, v3, v)

                if a3 and a3 <= v3 then
                    break
                end
            else
                table.insert(v2, v)
            end
        end
    end

    if not a3 or #v2 <= a3 then
        return v2
    end

    v3 = table.create(a3)
    table.move(v2, 1, a3, 1, v3)

    return v3
end

function u0.GetStickerFromBookByIDs(a1, a2) -- Line: 477; upvalues: u0 (val)
    for i, v in ipairs((u0.GetPlayerData(a1)).Book) do
        if v[1] == a2[1] and v[2] == a2[2] then
            return v, i
        end
    end

    return nil
end

function u0.ChangeStickerBookIndex(a1, a2, a3) -- Line: 487; upvalues: u0 (val)
    local v1 = u0.GetPlayerData(a1)

    if not (a3 <= 0) and not (v1.BookSize < a3) then
        local v2, v3 = u0.CheckPlayerHasStickerInBook(a1, a2)

        if not v2 then
            return false, "Not in book"
        end

        if v3 == a3 then
            return false, "Already there"
        end

        v2 = nil

        for i, v in ipairs(v1.Book) do
            if v.BookIndex == a3 then
                v2 = v
                break
            end
        end

        if v2 then
            v2.BookIndex = v3
        end

        a2.BookIndex = a3

        return true
    end

    warn("Trying to change Sticker's book index to invalid index ", a3)

    return false, "Invalid book index"
end

function u0.GiveStickerToPlayerStats(a1, a2, a3, a4) -- Line: 514; upvalues: waitForTradeInventory (val), u0 (val)
    if not waitForTradeInventory(a1) then
        return false
    end

    local v1 = require(script.StickerFile).FromData(a2)
    local v2, v3, v4 = u0.SearchPlayerStatsForFile(a1, v1)

    if v2 then
        return false, v3, v4
    end

    local v5 = if not a4 then u0.AddStickerToPlayerBook(a1, v1) else false
    v4 = nil

    if v5 then
        v4 = "Book"
    elseif (u0.AddStickerToPlayerInbox(a1, v1)) then
        v4 = "Inbox"
    end

    if not v5 then
        return false
    end

    v3 = tostring(v1.TypeID)
    local Stickers = a1.Totals.Stickers
    local ReceivedBySource = Stickers.ReceivedBySource

    if not ReceivedBySource then
        Stickers.ReceivedBySource = {}
    end

    v1 = tonumber(Stickers.AnyReceived) or 0

    if Stickers.AnyReceivedWithoutTradeInitialized ~= true then
        Stickers.AnyReceivedWithoutTrade = math.max(0, v1 - ((tonumber(ReceivedBySource.Trade)) or 0))
        Stickers.AnyReceivedWithoutTradeInitialized = true
    elseif Stickers.AnyReceivedWithoutTrade == nil then
        Stickers.AnyReceivedWithoutTrade = 0
    end

    Stickers.AnyReceived = v1 + 1
    v1 = a3 == "Trade"

    if type(a3) == "table" then
        for i, v in ipairs(a3) do
            if v == "Trade" then
                v1 = true
                break
            end
        end
    end

    if not v1 then
        Stickers.AnyReceivedWithoutTrade = (tonumber(Stickers.AnyReceivedWithoutTrade) or 0) + 1
    end

    v1 = Stickers.Received[v3] or 0
    Stickers.Received[v3] = v1 + 1

    if a3 then
        if type(a3) ~= "string" then
            for i2, i3 in ipairs(a3) do
                ReceivedBySource[i3] = (ReceivedBySource[i3] or 0) + 1
            end
        else
            ReceivedBySource[a3] = (ReceivedBySource[a3] or 0) + 1
        end
    end

    return true, v4
end

function u0.RemoveStickerFromPlayerStats(a1, a2) -- Line: 585; upvalues: u0 (val)
    if game:GetService("RunService"):IsServer() then
        local TradeManager = (game:GetService("ServerStorage")):FindFirstChild("TradeManager")

        if TradeManager and not require(TradeManager).CanRemoveTradableFromStats(a1, "Sticker", a2) then
            return false
        end
    end

    local v1, v2, v3 = u0.SearchPlayerStatsForFile(a1, a2)

    if not v1 then
        return false
    end

    table.remove(u0.GetPlayerData(a1)[v2], v3)
    a2:ClearLocationData()

    return true, v2, v3
end

function u0.InitializePlayerStatClasses(a1) -- Line: 603; upvalues: u0 (val)
    local StickerFile = require(script.StickerFile)
    local v1 = u0.GetPlayerData(a1)

    if not v1 then
        warn("Cannot initialize player sticker classes, nil data", debug.traceback())
        return
    end

    for i, v in ipairs(v1.Book) do
        StickerFile.FromData(v)
    end

    for i2, i3 in ipairs(v1.Inbox) do
        StickerFile.FromData(i3)
    end
end

function u0.MoveStickerFromInboxToBook(a1, a2, a3) -- Line: 618; upvalues: u0 (val)
    local v1 = u0.GetPlayerData(a1)
    local Inbox = v1.Inbox
    local v2 = 0

    for i, v in ipairs(Inbox) do
        if a2:Equals(v) then
            v2 = i
            break
        end
    end

    if v2 == 0 or u0.GetStickerAtBookIndex(a1, a3) then
        return false
    end

    local v3 = v1.Inbox[v2]
    table.remove(Inbox, v2)
    u0.AddStickerToPlayerBook(a1, v3, a3)

    return true
end

function u0.UpdateStickerOnClient(a1) -- Line: 640; upvalues: u0 (val)
    local StickerFile = require(script.StickerFile)
    StickerFile.FromData(a1)

    local v1 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("ClientStatCache")):Get()

    if not v1 then
        return
    end

    local v2, v3, v4 = u0.GetFileFromPlayerStats(v1, a1)

    if not v2 then
        return
    end

    local v5 = u0.GetPlayerData(v1)
    local v6 = StickerFile.FromData(a1)
    local BookIndex_2 = v2.BookIndex
    local BookIndex = v6.BookIndex

    if BookIndex_2 ~= BookIndex then
        if v3 ~= "Inbox" then
            u0.ChangeStickerBookIndex(v1, v2, BookIndex)
        else
            table.remove(v5.Inbox, v4)
            u0.AddStickerToPlayerBook(v1, v2, BookIndex)
        end
    end

    v2:SetLocationData((v6:GetLocationData()))
    require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").StickerMenus.StickerBookMenu).UpdateSticker(v2)
end

function u0.InitClientListeners() -- Line: 667; upvalues: u0 (val)
    local Events = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Network")):WaitForChild("Events"))
    Events.ClientListen(
        "StickerPlacement",
        function(a1) -- Line: 670; upvalues: u0 (upval)
            u0.UpdateStickerOnClient(a1)
        end
    )

    Events.ClientListen(
        "StickerPeel",
        function(a1) -- Line: 674; upvalues: u0 (upval)
            u0.UpdateStickerOnClient(a1)
        end
    )

    local PublicStickers = workspace:WaitForChild("PublicStickers", 15)

    if not PublicStickers then
        return
    end

    local PublicStickerBoard = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Cosmetics")):WaitForChild("PublicStickerBoard"))

    local function lookupTable3(a1) -- Line: 683; upvalues: PublicStickerBoard (val), Events (val)
        local u7 = require(script.StickerFile).FromPart(a1)

        if not u7 then
            warn("invalid part added to public sticker folder")
            return
        end

        if a1:FindFirstChildOfClass("ClickDetector") then
            return
        end

        local ClickDetector = Instance.new("ClickDetector")
        ClickDetector.Parent = a1
        ClickDetector.MaxActivationDistance = 50

        ClickDetector.MouseClick:Connect(function()
            -- Line: 693
            -- upvalues: PublicStickerBoard (upval), Events (upval), u7 (val)
            if PublicStickerBoard.ConfirmClientClaim() then
                Events.ClientCall("StickerPublicClick", u7)
            end
        end)
    end

    for i, v in ipairs(PublicStickers:GetChildren()) do
        lookupTable3(v)
    end

    PublicStickers.ChildAdded:Connect(function(a1) -- Line: 705; upvalues: lookupTable3 (val)
        if a1:IsA("BasePart") then
            lookupTable3(a1)
        end
    end)
end

function u0.SortBook(a1) -- Line: 712; upvalues: u0 (val)
    local Book = u0.GetPlayerData(a1).Book
    table.sort(
        Book,
        function(a1, a2) -- Line: 715
            local SortID = a1:GetSortID()
            local SortID_2 = a2:GetSortID()

            if SortID_2 < SortID then
                return false
            end

            if SortID < SortID_2 then
                return true
            end

            local v1 = a1:IsPlaced()

            if v1 ~= a2:IsPlaced() then
                return v1
            end

            if a1.CreationTime ~= a2.CreationTime then
                return a1.CreationTime < a2.CreationTime
            end

            if a1.CreatorID == a2.CreatorID then
                return a1.CreationID < a2.CreationID
            end

            return a1.CreatorID < a2.CreatorID
        end
    )

    local v1 = false

    for k, v in pairs(Book) do
        if v.BookIndex ~= k then
            v.BookIndex = k
            v1 = true
        end
    end

    return v1
end

return u0