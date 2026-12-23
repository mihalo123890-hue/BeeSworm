--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Game.Equipment.Beequips
-- Decompile time: 8.34 ms

local u0 = {
    MAX_PER_BEE = 1,
    STORAGE_ARRAY_NAMES = {"Storage", "Inbox", "Permanents"},
    INBOX_MAX_DUR = 172800,
    INBOX_CAPACITY = 25,
    PERMANENT_CAPACITY = 1000,
    CASE_SIZE_START = 0,
    CASE_SIZE_MAX = 25,
    STORAGE_SIZE_START = 10,
    STORAGE_SIZE_MAX = 100,
}

function u0.BeeFileHasSpace(a1) -- Line: 11
    if a1.Equips == nil then
        return true
    end

    return #a1.Equips < beequipRegistry1.MAX_PER_BEE
end

function u0.BeeFileCanEquip(a1, a2) -- Line: 15
    return beequipRegistry1.BeeFileHasSpace(a1) and a2:BeeFileMeetsReqs(a1)
end

function u0.ResolveBeeFileStatMods(a1) -- Line: 23
    local Base, Op, v1, v2, v3
    local v4 = {}
    local Equips = a1.Equips

    if not Equips then
        a1.BeequipMods = v4
        return v4
    end

    local BeeStatMods = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("BeesAndHive")):WaitForChild("BeeStats").BeeStatMods)
    BeeStatMods.GetTypes()

    for i, v in ipairs(Equips) do
        v3 = v:GenerateModifiers()

        if v3 then
            for i2, i3 in ipairs(v3) do
                v2 = BeeStatMods.GetTags(i3.Stat, i3.Params)

                if v2 then
                    for i4, j in ipairs(v2) do
                        v1 = BeeStatMods.TagToStatMod(j)

                        if v1 then
                            Base = v4[j] or v1.Base
                            Op = v1.Op

                            if Op == "Add" then
                                Base = Base + i3.Value
                            elseif Op == "Mul" then
                                Base = Base + (i3.Value - 1)
                            elseif Op == "Set" then
                                Base = i3.Value
                            end

                            v4[j] = Base
                        end
                    end
                end
            end
        end
    end

    a1.BeequipMods = v4

    return v4
end

function u0.CreatePlayerBeequipsFile() -- Line: 61
    return {
        CaseType = "Basic",
        Case = {},
        CaseSize = beequipRegistry1.CASE_SIZE_START,
        Storage = {},
        StorageSize = beequipRegistry1.STORAGE_SIZE_START,
        Inbox = {},
        Permanents = {},
    }
end

function u0.PlayerStatsToMaxCaseSize(a1) -- Line: 73
    local Beequips = a1.Beequips
    return (math.min(a1.Beequips.CaseSize or 0, beequipRegistry1.CASE_SIZE_MAX))
end

function u0.PlayerStatsCullEmptyCaseEntries(a1) -- Line: 80
    local v1
    local Case = a1.Beequips.Case

    if #Case <= 0 then
        return
    end

    local BeequipCaseEntry = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Equipment")):WaitForChild("Beequips").BeequipCaseEntry)
    local v2 = beequipRegistry1.PlayerStatsToMaxCaseSize(a1)
    local v3 = {}

    for i, v in ipairs(Case) do
        if v2 < i then
            break
        end

        if v ~= nil then
            v1 = BeequipCaseEntry.FromData(v)

            if v1:FetchBeequip(a1) then
                table.insert(v3, v1)
            end
        end
    end

    a1.Beequips.Case = v3
end

function u0.PlayerStatsToEmptyCaseEntry(a1) -- Line: 102
    beequipRegistry1.PlayerStatsCullEmptyCaseEntries(a1)

    local Case = a1.Beequips.Case
    local v1 = #Case

    if beequipRegistry1.PlayerStatsToMaxCaseSize(a1) <= v1 then
        return nil, nil
    end

    local v2 = require(script.BeequipCaseEntry).new()
    table.insert(Case, v2)

    return v2, v1 + 1
end

function u0.GiveBeequipToPlayerStats(a1, a2) -- Line: 114
    if (a2:LocationInPlayerStats(a1)) then
        return false, "You already have this Beequip"
    end

    local TypeDef = a2:GetTypeDef()

    if TypeDef.Unique and beequipRegistry1.PlayerHasBeequipOfType(a1, TypeDef.Name) then
        return false, "You may only have 1 Beequip of this type at a time"
    end

    if beequipRegistry1.AddBeequipToPlayerCase(a1, a2) then
        return true, "Case"
    end

    local v1, v2 = beequipRegistry1.AddBeequipToPlayerStorage(a1, a2)

    return v1, v2
end

function u0.AddBeequipToPlayerCase(a1, a2) -- Line: 130
    local v1 = beequipRegistry1.PlayerStatsToEmptyCaseEntry(a1)

    if not v1 then
        return false
    end

    v1:SetBeequip(a2)

    return true
end

function u0.AddBeequipToPlayerStorage(a1, a2) -- Line: 139
    local INBOX_CAPACITY, v1
    local TypeDef = a2:GetTypeDef()

    if not TypeDef then
        return false
    end

    if not TypeDef.Permanent then
        local Beequips = a1.Beequips

        if not (Beequips.StorageSize <= #Beequips.Storage) then
            INBOX_CAPACITY = math.min(Beequips.StorageSize, beequipRegistry1.STORAGE_SIZE_MAX)
            v1 = "Storage"
        else
            INBOX_CAPACITY = beequipRegistry1.INBOX_CAPACITY
            a2:SetInboxTime((require(((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("OsTime")))()))

            v1 = "Inbox"
        end
    else
        v1 = "Permanents"
        INBOX_CAPACITY = 1000000
    end

    local v2 = a1.Beequips[v1]
    table.insert(v2, 1, a2)

    while INBOX_CAPACITY < #v2 do
        table.remove(v2, #v2)
    end

    return true, v1
end

function u0.CullStorageArray(a1, a2) -- Line: 169
    if not a1.Beequips then
        return false
    end

    local INBOX_CAPACITY = if a2 == "Permanent" then
        1000000
    else
        if a2 ~= "Inbox" then
            math.min(a1.Beequips.StorageSize, beequipRegistry1.STORAGE_SIZE_MAX)
        else
            beequipRegistry1.INBOX_CAPACITY
    local v1 = a1.Beequips[a2]

    if not v1 then
        return false
    end

    while INBOX_CAPACITY < #v1 do
        table.remove(v1, #v1)
    end

    return true
end

function u0.MoveBeequipFromStorageToCase() -- Line: 193
end

local function beequipState1(a1) -- Line: 195
    if a1.Equips then
        local BeequipFile = require(script.BeequipFile)

        for i, v in ipairs(a1.Equips) do
            BeequipFile.FromData(v)
        end
    end
end

function u0.CullExpiredInboxBeequips(a1, a2) -- Line: 203; upvalues: u0 (val)
    local err, success, v1, v2
    local Beequips = a1 and a1.Beequips
    local Inbox = Beequips and Beequips.Inbox

    if type(Inbox) ~= "table" then
        return 0
    end

    local v3 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Equipment")):WaitForChild("Beequips").BeequipFile)
    local OsTime = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("OsTime"))
    local v4 = tonumber(a2) or OsTime()
    local v5 = 0

    for i = #Inbox, 1, -1 do
        v2 = Inbox[i]

        if type(v2) == "table" then
            success, err = pcall(v3.FromData, v2)
            v1 = success and err and tonumber((err:GetInboxTime())) or nil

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

function u0.IsInboxBeequipExpired(a1, a2) -- Line: 233; upvalues: u0 (val)
    if type(a1) ~= "table" then
        return true
    end

    local success, err = pcall((require(((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Equipment")):WaitForChild("Beequips")).BeequipFile)).FromData, a1)

    if success and err then
        local v1 = tonumber(a2)
            or require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("OsTime"))()
        local v2 = tonumber((err:GetInboxTime()))

        return not v2 or u0.INBOX_MAX_DUR <= v1 - v2
    end

    return true
end

function u0.InitializePlayerStatClasses(a1) -- Line: 248; upvalues: u0 (val), beequipState1 (val)
    if not a1 then
        warn("trying to initialize nil player stats", debug.traceback())
        return
    end

    local Beequips = a1.Beequips

    if not a1.Beequips then
        a1.Beequips = (u0.CreatePlayerBeequipsFile())
    end

    u0.CullExpiredInboxBeequips(a1)

    local HoneycombFileTools = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("BeesAndHive")):WaitForChild("HoneycombFileTools"))
    local BeequipFile = require(script.BeequipFile)

    HoneycombFileTools.ForEachBee(a1.Honeycomb, beequipState1)

    local v1 = require(script.BeequipCaseEntry)

    for i, v in ipairs(Beequips.Case) do
        v1.FromData(v)
    end

    for i2, i3 in ipairs(u0.STORAGE_ARRAY_NAMES) do
        for i4, j in ipairs(Beequips[i3]) do
            BeequipFile.FromData(j)
        end
    end
end

function u0.EquipToPlayerStatsBeeAt(a1, a2, a3, a4) -- Line: 273
end

function u0.GetFilesForPlayerStats(a1, a2) -- Line: 274; upvalues: u0 (val)
    local v1, v2, v3
    u0.CullExpiredInboxBeequips(a1)

    local u79 = {}

    if not a2 then
        function v2(a1, a2, a3) -- Line: 292; upvalues: u79 (val)
            table.insert(u79, a1)
        end

        v3 = nil
    else
        local u9 = {}

        function v2(a1, a2, a3) -- Line: 281; upvalues: u79 (val), u9 (val)
            table.insert(u79, a1)

            u9[a1] = {Space = a2, Index = a3}
        end

        v3 = u9
    end

    local BeequipCaseEntry = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Equipment")):WaitForChild("Beequips").BeequipCaseEntry)
    local Beequips = a1.Beequips

    for i, v in ipairs(Beequips.Case) do
        v1 = BeequipCaseEntry.FromData(v):FetchBeequip(a1)

        if v1 then
            v2(v1, "Case", i)
        end
    end

    for i2, i3 in ipairs(u0.STORAGE_ARRAY_NAMES) do
        for i4, j in ipairs(Beequips[i3]) do
            v2(j, i3, i4)
        end
    end

    return u79, v3
end

function u0.SearchPlayerStatsForFile(a1, a2, a3) -- Line: 314; upvalues: u0 (val)
    local v1
    u0.CullExpiredInboxBeequips(a1)

    local Beequips = a1.Beequips

    if not a3 then
        for i, v in ipairs(u0.STORAGE_ARRAY_NAMES) do
            for i2, i3 in ipairs(Beequips[v]) do
                if a2:Equals(i3) then
                    return true, v, i2, i3
                end
            end
        end
    end

    for i4, j in ipairs(a1.Beequips.Case) do
        v1 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Equipment")):WaitForChild("Beequips").BeequipCaseEntry).FromData(j)

        if v1:BeequipEquals(a2) then
            return true, "Case", i4, v1:FetchBeequip(a1)
        end
    end

    return false
end

function u0.SearchForCaseEntry(a1, a2) -- Line: 336
    local v1

    for i, v in ipairs(a1.Beequips.Case) do
        v1 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Equipment")):WaitForChild("Beequips").BeequipCaseEntry).FromData(v)

        if v1:BeequipEquals(a2) then
            return v1
        end
    end

    return nil
end

function u0.ForEachBeequipFile(a1, a2, a3, a4) -- Line: 346; upvalues: u0 (val)
    u0.CullExpiredInboxBeequips(a1)

    local Beequips = a1.Beequips

    if Beequips then
        local v1
        local BeequipFile = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Equipment")):WaitForChild("Beequips").BeequipFile)

        if not a4 then
            for i, v in ipairs(u0.STORAGE_ARRAY_NAMES) do
                for i2, i3 in ipairs(Beequips[v]) do
                    a2((BeequipFile.FromData(i3)))

                    if a3 and a3.Break then
                        return
                    end
                end
            end
        end

        local Beequips_2 = a1.Beequips
        local BeequipCaseEntry = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Equipment")):WaitForChild("Beequips").BeequipCaseEntry)

        for i4, j in ipairs(Beequips_2.Case) do
            v1 = BeequipCaseEntry.FromData(j):FetchBeequip(a1)

            if v1 then
                BeequipFile.FromData(v1)
                a2(v1)

                if a3 and a3.Break then
                    return
                end
            end
        end
    end
end

function u0.PlayerHasBeequipOfType(a1, a2, a3) -- Line: 376; upvalues: u0 (val)
    local v1 = a2

    if typeof(v1) ~= "string" then
        a2 = a2.Name
    end

    local u7 = false
    local u8 = {Break = false}
    local BeequipFile = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Equipment")):WaitForChild("Beequips").BeequipFile)

    u0.ForEachBeequipFile(
        a1,
        function(a1) -- Line: 386; upvalues: BeequipFile (val), a2 (ref), u8 (val), u7 (ref)
            if (BeequipFile.FromData(a1):GetType()) == a2 then
                u8.Break = true
                u7 = true
            end
        end,
        u8,
        a3
    )

    return u7
end

function u0.PlayerUnequipAll(a1) -- Line: 396
    for i, v in ipairs(a1.Beequips.Case) do
        v:Unequip(a1)
    end
end

function u0.UnequipBee(a1, a2) -- Line: 402
    local v1
    local BeequipCaseEntry = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Equipment")):WaitForChild("Beequips").BeequipCaseEntry)
    local v2 = nil

    for i, v in ipairs(a1.Beequips.Case) do
        v1 = BeequipCaseEntry.FromData(v)

        if v1:FetchBeeFile(a1) == a2 then
            v2 = v1
            break
        end
    end

    if not v2 then
        return false
    end

    return (v2:Unequip(a1))
end

function u0.CountEquipped(a1) -- Line: 418
    local BeequipCaseEntry = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Equipment")):WaitForChild("Beequips").BeequipCaseEntry)
    local v1 = 0

    for i, v in ipairs(a1.Beequips.Case) do
        if BeequipCaseEntry.FromData(v):IsEquipped() then
            v1 = v1 + 1
        end
    end

    return v1
end

function u0.CountEquippedByType(a1, a2) -- Line: 428
    local v1, v2
    local BeequipCaseEntry = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Equipment")):WaitForChild("Beequips").BeequipCaseEntry)
    local v3 = 0

    for i, v in ipairs(a1.Beequips.Case) do
        v2 = BeequipCaseEntry.FromData(v)

        if v2:IsEquipped() then
            v1 = v2:FetchBeequip(a1)

            if v1 and v1:GetType() == a2 then
                v3 = v3 + 1
            end
        end
    end

    return v3
end

function u0.BeequipFileToBee(a1, a2) -- Line: 442
    local v1, v2
    local v3 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Equipment")):WaitForChild("Beequips").BeequipFile).FromData(a2)
    local BeequipCaseEntry = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Equipment")):WaitForChild("Beequips").BeequipCaseEntry)

    for i, v in ipairs(a1.Beequips.Case) do
        v2, v1 = BeequipCaseEntry.FromData(v):FetchBeequip(a1)

        if v2:Equals(v3) then
            return v1
        end
    end

    return nil
end

function u0.BeeFileHasSpace(a1) -- Line: 458; upvalues: u0 (val)
    if a1.Equips == nil then
        return true
    end

    return #a1.Equips < u0.MAX_PER_BEE
end

function u0.BeeFileCanEquip(a1, a2) -- Line: 462; upvalues: u0 (val)
    return u0.BeeFileHasSpace(a1) and a2:BeeFileMeetsReqs(a1)
end

function u0.CreatePlayerBeequipsFile() -- Line: 470; upvalues: u0 (val)
    return {
        CaseType = "Basic",
        Case = {},
        CaseSize = u0.CASE_SIZE_START,
        Storage = {},
        StorageSize = u0.STORAGE_SIZE_START,
        Inbox = {},
        Permanents = {},
    }
end

function u0.PlayerStatsToMaxCaseSize(a1) -- Line: 482; upvalues: u0 (val)
    return (math.min(a1.Beequips.CaseSize or 0, u0.CASE_SIZE_MAX))
end

function u0.PlayerStatsCullEmptyCaseEntries(a1) -- Line: 488; upvalues: u0 (val)
    local v1
    local Case = a1.Beequips.Case

    if #Case <= 0 then
        return
    end

    local BeequipCaseEntry = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Equipment")):WaitForChild("Beequips").BeequipCaseEntry)
    local v2 = u0.PlayerStatsToMaxCaseSize(a1)
    local v3 = {}

    for i, v in ipairs(Case) do
        if v2 < i then
            break
        end

        if v ~= nil then
            v1 = BeequipCaseEntry.FromData(v)

            if v1:FetchBeequip(a1) then
                table.insert(v3, v1)
            end
        end
    end

    a1.Beequips.Case = v3
end

function u0.PlayerStatsToEmptyCaseEntry(a1) -- Line: 506; upvalues: u0 (val)
    u0.PlayerStatsCullEmptyCaseEntries(a1)

    local Case = a1.Beequips.Case
    local v1 = #Case

    if u0.PlayerStatsToMaxCaseSize(a1) <= v1 then
        return nil, nil
    end

    local v2 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Equipment")):WaitForChild("Beequips").BeequipCaseEntry).new()
    table.insert(Case, v2)

    return v2, v1 + 1
end

function u0.AddBeequipToPlayerCase(a1, a2) -- Line: 518; upvalues: u0 (val)
    local v1 = u0.PlayerStatsToEmptyCaseEntry(a1)

    if not v1 then
        return false
    end

    v1:SetBeequip(a2)

    return true
end

function u0.AddBeequipToPlayerStorage(a1, a2) -- Line: 525; upvalues: u0 (val)
    local INBOX_CAPACITY, v1, v2, v3
    local TypeDef = a2:GetTypeDef()

    if not TypeDef then
        return false
    end

    if not TypeDef.Permanent then
        local Beequips = a1.Beequips

        if not (Beequips.StorageSize <= #Beequips.Storage) then
            INBOX_CAPACITY = math.min(Beequips.StorageSize, u0.STORAGE_SIZE_MAX)
            v1 = "Storage"
        else
            INBOX_CAPACITY = u0.INBOX_CAPACITY
            pcall(function() -- Line: 536; upvalues: a2 (val)
                a2:SetInboxTime((require(((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("OsTime")))()))
            end)

            v1 = "Inbox"
        end
    else
        v1 = "Permanents"
        INBOX_CAPACITY = 1000000
    end

    local v4 = a1.Beequips[v1]
    table.insert(v4, 1, a2)

    while INBOX_CAPACITY < #v4 do
        v2 = nil

        for i = #v4, 1, -1 do
            v3 = v4[i]

            if type(v3) == "table" and v3.CatalogProtected == true then
                continue
            end

            v2 = i
            break
        end

        if not v2 then
            break
        end

        table.remove(v4, v2)
    end

    return true, v1
end

local function waitForTradeInventory(a1) -- Line: 564
    if not game:GetService("RunService"):IsServer() then
        return true
    end

    local TradeManager = (game:GetService("ServerStorage")):FindFirstChild("TradeManager")

    return not TradeManager or require(TradeManager).WaitForInventoryMutation(a1, 60)
end

function u0.GiveBeequipToPlayerStats(a1, a2) -- Line: 572; upvalues: waitForTradeInventory (val), u0 (val)
    if not waitForTradeInventory(a1) then
        return false, "Inventory is locked by a resolving trade"
    end

    if (a2:LocationInPlayerStats(a1)) then
        return false, "You already have this Beequip"
    end

    local TypeDef = a2:GetTypeDef()

    if TypeDef and TypeDef.Unique and u0.PlayerHasBeequipOfType(a1, TypeDef.Name) then
        return false, "You may only have 1 Beequip of this type at a time"
    end

    if u0.AddBeequipToPlayerCase(a1, a2) then
        return true, "Case"
    end

    return u0.AddBeequipToPlayerStorage(a1, a2)
end

function u0.CullStorageArray(a1, a2) -- Line: 588; upvalues: u0 (val)
    if not a1.Beequips then
        return false
    end

    if a2 == "Inbox" then
        u0.CullExpiredInboxBeequips(a1)
    end

    local INBOX_CAPACITY = if a2 == "Permanent" then
        1000000
    else
        if a2 ~= "Inbox" then
            math.min(a1.Beequips.StorageSize, u0.STORAGE_SIZE_MAX)
        else
            u0.INBOX_CAPACITY
    local v1 = a1.Beequips[a2]

    if not v1 then
        return false
    end

    while INBOX_CAPACITY < #v1 do
        table.remove(v1, #v1)
    end

    return true
end

return u0