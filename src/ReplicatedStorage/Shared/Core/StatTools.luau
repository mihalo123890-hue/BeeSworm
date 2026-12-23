--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Shared.Core.StatTools
-- Decompile time: 10.84 ms

local v1
local EconomyNumber = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Utils")):WaitForChild("Utils").EconomyNumber)
local u20 = nil
u20 = {
    Get = function(self, a2) -- Line: 5
        if self == nil then
            return nil
        end

        if type(a2) == "string" then
            return self[a2]
        end

        local v1 = #a2
        local v2 = 1
        local v3 = self

        while v2 <= v1 do
            v3 = v3[a2[v2]]

            if v3 == nil then
                return nil
            end

            v2 = v2 + 1
        end

        return v3
    end,
    Set = function(a1, a2, a3) -- Line: 23
        local v1

        if a1 == nil then
            return
        end

        if type(a2) == "string" then
            a1[a2] = a3
            return
        end

        local v2 = #a2
        local v3 = 1
        local v4, v5, v6 = a2, a1, a3

        while v3 < v2 do
            v1 = v5[v4[v3]]

            if v1 == nil then
                v5[v4[v3]] = {}
            end

            v3 = v3 + 1
            v5 = v1
        end

        v5[v4[#v4]] = v6
    end,
    DiscoveredBeeCount = function(a1, a2, a3, a4) -- Line: 43
        local v1

        if not a1 then
            return 0
        end

        local DiscoveredBees = a1.DiscoveredBees

        if not DiscoveredBees then
            return 0
        end

        if a2 == nil and a3 == nil and a4 == nil then
            return #DiscoveredBees
        end

        local BeeTypes = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("BeesAndHive")):WaitForChild("BeeTypes"))
        local v2 = 0
        local v3, v4, v5 = a2, a3, a4

        for i, v in ipairs(DiscoveredBees) do
            BeeTypes:GetStat(v, "ColorType")

            v1 = if not v3 then true else not (BeeTypes:GetStat(v, "ColorType") ~= v3)

            if v1 and v4 and BeeTypes:GetStat(v, "Rarity") ~= v4 then
                v1 = false
            end

            if v1 and v5 and v ~= v5 then
                v1 = false
            end

            if v1 then
                v2 = v2 + 1
            end
        end

        return v2
    end,
    HasEventBee = function(a1, a2) -- Line: 71
        local v1 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("BeesAndHive")):WaitForChild("BeeTypes")):Get(a2)

        if not v1 or v1.Rarity ~= "Event" then
            return false
        end

        v1 = a2 .. "Bee"
        local v2 = a1.Eggs[v1 .. "Jelly"]

        if v2 ~= nil and v2 > 0 then
            return true
        end

        v2 = a1.Eggs[v1]

        if v2 ~= nil and v2 > 0 then
            return true
        end

        v2 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("StatTools")).DiscoveredBeeCount(a1, nil, nil, a2)
        local v3 = false

        if v2 ~= nil then
            v3 = v2 > 0
        end

        return v3
    end,
    GetSystemTimes = function(a1, a2, a3) -- Line: 92
        local SystemTimes

        if not a2 then
            SystemTimes = a1.SystemTimes

            if not SystemTimes then
                a1.SystemTimes = {}
            end
        else
            SystemTimes = a1.ServerSide.SystemTimes

            if not SystemTimes then
                a1.ServerSide.SystemTimes = {}
            end
        end

        if not a3 then
            return SystemTimes
        end

        local v1 = SystemTimes[a3]

        if v1 then
            return v1
        end

        v1 = {}
        SystemTimes[a3] = v1

        return v1
    end,
    SetCooldown = function(a1, a2, a3, a4) -- Line: 119; upvalues: u20 (ref)
        local v1 = u20.GetSystemTimes(a1, a3, a4)
        v1[a2] = (require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("OsTime"))())
    end,
    CheckCooldown = function(a1, a2, a3, a4, a5) -- Line: 123; upvalues: u20 (ref)
        local v1
        local v2 = u20.GetSystemTimes(a1, a4, a5)
        local v3 = v2[a2]

        if not v3 then
            return true
        end

        if a3
            <= require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("OsTime"))()
                - v3 then
            v2[a2] = nil
        end

        return v1, v3
    end,
    GetLastCooldownTime = function(a1, a2, a3, a4) -- Line: 136; upvalues: u20 (ref)
        return u20.GetSystemTimes(a1, a3, a4)[a2] or 0
    end,
    PrintCooldownTagsSubArray = function(a1, a2, a3) -- Line: 140; upvalues: u20 (ref)
        local v1 = u20.GetSystemTimes(a1, a2, a3)
        local v2 = (game:GetService("HttpService")):JSONEncode(v1)

        print("Str len " .. string.len(v2))
        print(v2)
    end,
    GetFlags = function(a1, a2) -- Line: 147
        local Flags, v1, v2, v3

        if not a2 then
            Flags = a1.Flags

            if not Flags then
                a1.Flags = {}
            end

            if type(Flags) == "table" then
                v1 = {}
                v2 = {}
                v3 = false

                for i, v in ipairs(Flags) do
                    if type(v) == "string" and not v2[v] then
                        table.insert(v1, v)

                        v2[v] = true
                    end
                end

                for k, i2 in pairs(Flags) do
                    if type(k) == "string" and i2 == true and not v2[k] then
                        table.insert(v1, k)

                        v2[k] = true
                        v3 = true
                    end
                end

                if v3 then
                    if not a2 then
                        a1.Flags = v1
                    else
                        a1.ServerSide.Flags = v1
                    end

                    Flags = v1
                end
            end

            return Flags
        end

        local ServerSide = a1.ServerSide or {}
        a1.ServerSide = ServerSide
        Flags = a1.ServerSide.Flags

        if not Flags then
            v1 = {}
            a1.ServerSide.Flags = v1

            return v1
        end

        if type(Flags) == "table" then
            v1 = {}
            v2 = {}
            v3 = false

            for i3, j in ipairs(Flags) do
                if type(j) == "string" and not v2[j] then
                    table.insert(v1, j)

                    v2[j] = true
                end
            end

            for k2, k3 in pairs(Flags) do
                if type(k2) == "string" and k3 == true and not v2[k2] then
                    table.insert(v1, k2)

                    v2[k2] = true
                    v3 = true
                end
            end

            if v3 then
                if not a2 then
                    a1.Flags = v1
                else
                    a1.ServerSide.Flags = v1
                end

                Flags = v1
            end
        end

        return Flags
    end,
    HasFlag = function(a1, a2, a3) -- Line: 192; upvalues: u20 (ref)
        for i, v in ipairs((u20.GetFlags(a1, a3))) do
            if v == a2 then
                return true, i
            end
        end

        return false
    end,
    HasFlags = function(a1, a2, a3) -- Line: 202; upvalues: u20 (ref)
        local v1
        local v2 = u20.GetFlags(a1, a3)

        for i, v in ipairs(a2) do
            v1 = false

            for i2, i3 in ipairs(v2) do
                if v == i3 then
                    v1 = true
                    break
                end
            end

            if not v1 then
                return false
            end
        end

        return true
    end,
    PresentRecipientFromFlag = function(a1) -- Line: 219
        if type(a1) ~= "string" then
            return nil
        end

        local v1 = string.match(a1, "^PresentGiven:(.+)$")

        if v1 and v1 ~= "" then
            return v1
        end

        v1 = string.match(a1, "^(.-)Xmas%d%d%d%dB?$")

        if v1 and v1 ~= "" then
            return v1
        end

        return nil
    end,
    PresentRecipientFlag = function(a1) -- Line: 233; upvalues: u20 (ref)
        local v1 = u20.PresentRecipientFromFlag(a1)

        if not v1 and type(a1) == "string" then
            v1 = a1
        end

        if v1 and v1 ~= "" then
            return "PresentGiven:" .. v1
        end

        return nil
    end,
    HasPresentRecipient = function(a1, a2, a3) -- Line: 244; upvalues: u20 (ref)
        local v1 = u20.PresentRecipientFromFlag(a2)

        if not v1 and type(a2) == "string" then
            v1 = a2
        end

        if v1 and v1 ~= "" then
            if u20.HasFlag(a1, "PresentGiven:" .. v1, a3) then
                return true
            end

            for i, v in ipairs(u20.GetFlags(a1, a3)) do
                if u20.PresentRecipientFromFlag(v) == v1 then
                    return true
                end
            end

            return false
        end

        return false
    end,
    SetPresentRecipient = function(a1, a2, a3) -- Line: 263; upvalues: u20 (ref)
        local v1 = u20.PresentRecipientFlag(a2)

        if not v1 then
            return false
        end

        u20.SetFlag(a1, v1, a3)

        return true
    end,
    SetFlag = function(a1, a2, a3) -- Line: 272; upvalues: u20 (ref)
        if not u20.HasFlag(a1, a2, a3) then
            table.insert(u20.GetFlags(a1, a3), a2)
        end
    end,
    RemoveFlag = function(a1, a2, a3) -- Line: 279; upvalues: u20 (ref)
        local v1, v2 = u20.HasFlag(a1, a2, a3)

        if not v1 then
            return false
        end

        table.remove(u20.GetFlags(a1, a3), v2)

        return true, v2
    end,
    CheckReqs = function(a1, a2, a3) -- Line: 289
        return require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Progression")):WaitForChild("StatReqs")).Check(a1, a2, a3)
    end,
}
u20.HasReqs = u20.CheckReqs

function u20.GetSetting(a1, a2) -- Line: 294
    if not a1.Settings then
        a1.Settings = {}
    end

    return a1.Settings[a2]
end

function u20.GetBadgeTier(a1, a2) -- Line: 300
    require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Progression")):WaitForChild("Badges"))

    if not a1.Badges then
        return 0
    end

    local v1 = a1.Badges[a2]

    if not v1 then
        return 0
    end

    return v1
end

function u20.HasBadge(a1, a2, a3) -- Line: 304
    return require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Progression")):WaitForChild("Badges")).StatsHas(a1, a2, a3)
end

function u20.GetCubInfo(a1) -- Line: 307
    local Cubs = a1.Cubs

    if not Cubs then
        a1.Cubs = {
            TotalGiven = 0,
            Active = true,
            EquippedID = nil,
            Skins = {},
            Files = {},
        }
    end

    return Cubs
end

function u20.GetEquippedCubFile(a1) -- Line: 321; upvalues: u20 (ref)
    local v1 = u20.GetCubInfo(a1)

    if not v1 or not v1.EquippedID then
        return nil
    end

    return v1.Files[tostring(v1.EquippedID)]
end

function u20.HasCubBuddy(a1) -- Line: 334; upvalues: u20 (ref)
    return u20.GetEquippedCubFile(a1) ~= nil
end

function u20.CubIsActive(a1) -- Line: 338; upvalues: u20 (ref)
    local v1 = u20.GetCubInfo(a1)

    if v1 then
        return v1.Active
    end

    return false
end

function u20.HasCubSkin(a1, a2) -- Line: 347; upvalues: u20 (ref)
    if a2 == "Black" then
        return u20.HasCubBuddy(a1)
    end

    local v1 = u20.GetCubInfo(a1)

    if not v1 then
        return false
    end

    local Skins = v1.Skins or {}

    for i, v in ipairs(Skins) do
        if v == a2 then
            return true
        end
    end

    return false
end

function u20.GiveCubSkin(a1, a2) -- Line: 364; upvalues: u20 (ref)
    if u20.HasCubSkin(a1, a2) then
        return
    end

    if a2 == "Black" then
        warn("trying to give cub skin: Black Cub")
        return
    end

    local v1 = u20.GetCubInfo(a1)

    if not v1.Skins then
        v1.Skins = {}
    end

    table.insert(v1.Skins, a2)
end

function u20.RemoveCubSkin(a1, a2) -- Line: 379; upvalues: u20 (ref)
    local v1 = u20.GetCubInfo(a1)

    if not v1 then
        return
    end

    if a2 == "Black" then
        warn("trying to remove Black Cub Skin from inventory")
        return
    end

    local v2 = {}

    for i, v in ipairs(v1.Skins) do
        if v ~= a2 then
            table.insert(v2, v)
        end
    end

    v1.Skins = v2
end

function u20.GetTotal(a1, a2) -- Line: 398; upvalues: EconomyNumber (val)
    local v1

    if type(a1) ~= "table" then
        return 0
    end

    local Totals = a1.Totals

    if type(Totals) ~= "table" then
        return 0
    end

    local v2 = {"Totals"}

    if type(a2) ~= "string" then
        local v3
        v1 = #a2
        local v4 = v1 - 1

        for i = 1, v4 do
            v3 = a2[i]
            v2[#v2 + 1] = v3
            Totals = Totals[v3]

            if Totals == nil or type(Totals) ~= "table" then
                return 0
            end
        end

        a2 = a2[v1]
    end

    v2[#v2 + 1] = a2
    v1 = Totals[a2] or 0

    if type(a1.ExactNumbers) == "table"
        and a1.ExactNumbers[EconomyNumber.PathKey(v2)] ~= nil then
        return EconomyNumber.GetExact(a1, v2, v1)
    end

    return v1
end

function u20.IncrementTotalOld(a1, a2, a3) -- Line: 429
    local v1 = (a1.Totals[a2] or 0) + (a3 or 1)
    a1.Totals[a2] = v1

    return v1
end

function u20.IncrementTotal(a1, a2, a3) -- Line: 434; upvalues: EconomyNumber (val)
    local v1, v2
    local v3 = a3 or 1

    if type(a1.Totals) ~= "table" then
        a1.Totals = {}
    end

    local Totals_2 = a1.Totals
    local v4 = {"Totals"}

    if type(a2) == "string" then
        v2, v1 = a2, a1
    else
        local v5
        local v6 = #a2
        local v7 = v6 - 1
        v2 = a2

        for i = 1, v7 do
            v5 = v2[i]
            v4[#v4 + 1] = v5

            if type(Totals_2[v5]) ~= "table" then
                Totals_2[v5] = {}
            end

            Totals_2 = Totals_2[v5]
        end

        v2 = v2[v6]
    end

    v4[#v4 + 1] = v2

    return EconomyNumber.ToNumber(EconomyNumber.AddToStat(v1, v4, v3))
end

function u20.CountBees(a1, a2) -- Line: 456
    if a1 and a1.Honeycomb then
        return (require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("BeesAndHive")):WaitForChild("HoneycombFileTools")).Count(a1.Honeycomb, a2))
    end

    return 0
end

function u20.GetDiscoveredGiftedTypesCount(a1) -- Line: 459; upvalues: u20 (ref)
    return u20.ResolveDiscoveredGiftedTypesCount(a1)
end

function u20.GetBeeFile(a1, a2, a3) -- Line: 463
    local HoneycombFileTools = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("BeesAndHive")):WaitForChild("HoneycombFileTools"))

    if type(a2) == "string" then
        a2 = tonumber((string.match(a2, "%d+")))
    end

    return HoneycombFileTools.GetBeeFile(a1.Honeycomb, a2, if type(a3) ~= "string" then a3 else tonumber((string.match(a3, "%d+"))))
end

function u20.ResolveDiscoveredGiftedTypesCount(a1) -- Line: 475
    local ByID

    if not a1.DiscGiftTypes then
        a1.DiscGiftTypes = {}
    end

    local v1 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("BeesAndHive")):WaitForChild("HoneycombFileTools")).GetGiftedMap(a1.Honeycomb)
    local BeeTypes = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("BeesAndHive")):WaitForChild("BeeTypes"))
    local v2 = false

    for i, v in ipairs(a1.DiscGiftTypes) do
        ByID = BeeTypes:GetByID(v)

        if not v1[ByID.Name] then
            v1[ByID.Name] = true
            v2 = true
        end
    end

    local v3 = {}

    for k, i2 in pairs(v1) do
        table.insert(v3, (BeeTypes:Get(k)).ID)
    end

    a1.DiscGiftTypes = v3

    return #a1.DiscGiftTypes, v2
end

function u20.AddDiscoveredGiftedType(a1, a2) -- Line: 497; upvalues: u20 (ref)
    if not a1.DiscGiftTypes then
        u20.ResolveDiscoveredGiftedTypesCount(a1)
    end

    local ID = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("BeesAndHive")):WaitForChild("BeeTypes")):Get(a2).ID
    local v1 = false

    for i, v in ipairs(a1.DiscGiftTypes) do
        if v == ID then
            v1 = true
            break
        end
    end

    if v1 then
        return false
    end

    table.insert(a1.DiscGiftTypes, ID)

    return true
end

function u20.GetDiscoveredGiftedTypesMap(a1) -- Line: 517
    local ByID

    if not a1.DiscGiftTypes then
        a1.DiscGiftTypes = {}
    end

    local v1 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("BeesAndHive")):WaitForChild("HoneycombFileTools")).GetGiftedMap(a1.Honeycomb)
    local BeeTypes = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("BeesAndHive")):WaitForChild("BeeTypes"))

    for i, v in ipairs(a1.DiscGiftTypes) do
        ByID = BeeTypes:GetByID(v)

        if not v1[ByID.Name] then
            v1[ByID.Name] = true
        end
    end

    return v1
end

function u20.GetSessionTime(a1) -- Line: 531
    local LoadTime = a1.LoadTime
        or a1.SessionStartTime
            or require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("OsTime"))()
    return require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("OsTime"))()
        - LoadTime
end

function u20.GetTotalPlaytime(a1, a2) -- Line: 535; upvalues: u20 (ref)
    local v1 = a1.PlaytimeAtLoad + u20.GetSessionTime(a1)

    if a2 then
        v1 = v1 + (a1.OfflineProgressTime or 0)
    end

    return v1
end

local u64 = {
    Common = 1,
    Rare = 2,
    Epic = 3,
    Legendary = 4,
    Mythic = 5,
}
local v2 = {}

for k, v in pairs(u64) do
    v2[v] = k
end

function u20.GetShroomTotals(a1) -- Line: 554
    local Puffshrooms = a1.Totals.Puffshrooms

    if not Puffshrooms then
        a1.Totals.Puffshrooms = {Total = 0, ByLvl = {}, ByZone = {}, ByRarity = {}}
    end

    return Puffshrooms
end

function u20.GetShroomZoneRarityTotal(a1, a2, a3, a4) -- Line: 567; upvalues: u20 (ref), u64 (val)
    local ByZone = u20.GetShroomTotals(a1).ByZone
    local v1 = ByZone[a3]

    if not v1 then
        ByZone[a3] = {}
    end

    local v2 = "r" .. (u64[a2 or "Common"] or 1)
    local v3 = v1[v2] or 0

    if a4 ~= nil then
        v1[v2] = v3 + a4
    end

    return v3
end

function u20.ResetShroomTotals(a1) -- Line: 582
    a1.Totals.Puffshrooms = {Total = 0, ByLvl = {}, ByZone = {}, ByRarity = {}}
end

function u20.IncrementShroomTotal(a1, a2, a3, a4, a5) -- Line: 590; upvalues: u20 (ref)
    local v1 = a5 or 1
    local v2 = u20.GetShroomTotals(a1)

    if a4 then
        u20.GetShroomZoneRarityTotal(a1, a3, a4, v1)
    end

    v2.Total = v2.Total + v1

    if a2 ~= nil then
        local v3 = "_" .. math.clamp(a2, 1, 30)
        local ByLvl = v2.ByLvl
        ByLvl[v3] = (ByLvl[v3] or 0) + v1
    end

    if a3 then
        local ByRarity = a1.Totals.Puffshrooms.ByRarity
        ByRarity[a3] = (ByRarity[a3] or 0) + v1
    end
end

function u20.GetShroomLevelCount(a1, a2) -- Line: 608; upvalues: u20 (ref)
    local v1
    local ByLvl = u20.GetShroomTotals(a1).ByLvl
    local v2 = 0

    for i = if not (a2 > 30) then a2 else 30, 30 do
        v1 = ByLvl["_" .. i]

        if v1 ~= nil then
            v2 = v2 + v1
        end
    end

    return v2
end

function u20.GetShroomRarityCount(a1, a2) -- Line: 620; upvalues: u20 (ref), u64 (val)
    local ByRarity = u20.GetShroomTotals(a1).ByRarity
    local v1 = u64[a2] or 1
    local v2 = 0

    for k, v in pairs(u64) do
        if v1 <= v then
            v2 = v2 + (ByRarity[k] or 0)
        end
    end

    return v2
end

function u20.GetShroomZoneCount(a1, a2, a3) -- Line: 632; upvalues: u20 (ref), u64 (val)
    local v1
    local ByZone = u20.GetShroomTotals(a1).ByZone
    local v2 = ByZone[a2]

    if not v2 then
        ByZone[a2] = {}
    end

    local v3 = 0

    for i = a3 ~= nil and u64[a3] or 1, 5 do
        v1 = v2["r" .. i]

        if v1 ~= nil then
            v3 = v3 + v1
        end
    end

    return v3
end

function u20.GetTotalShroomCount(a1) -- Line: 649; upvalues: u20 (ref)
    return u20.GetShroomTotals(a1).Total
end

function u20.GetRoboChallengeLog(a1) -- Line: 653
    return a1.RoboChallenges
end

function u20.GetActiveRoboBearChallenge(a1) -- Line: 656
    local RoboChallenges = a1.RoboChallenges

    if RoboChallenges then
        return RoboChallenges.ActiveChallenge
    end

    return nil
end

function u20.CheckIfRoboBearChallengeIsActive(a1) -- Line: 664
    local RoboChallenges = a1.RoboChallenges
    local ActiveChallenge = RoboChallenges and RoboChallenges.ActiveChallenge

    if not ActiveChallenge then
        return false
    end

    local v1 = false

    if ActiveChallenge.PendingSummary == nil then
        v1 = ActiveChallenge.RoundState ~= "Lost"
    end

    return v1
end

function u20.CheckIfRoboBearChallengeRoundIsRunning(a1) -- Line: 672
    local RoboChallenges = a1.RoboChallenges

    if not RoboChallenges then
        return false
    end

    local ActiveChallenge = RoboChallenges.ActiveChallenge

    if not ActiveChallenge then
        return false
    end

    local v1 = tonumber(a1.SessionStartTime)
    local v2 = tonumber(ActiveChallenge.RoundStartSessionTime)

    if not v2 then
        return false
    end

    if v1 and v2 ~= v1 then
        return false
    end

    if ActiveChallenge.RoundState ~= "Running" then
        return false
    end

    local RoundEndTime = ActiveChallenge.RoundEndTime

    if type(RoundEndTime) == "number" then
        local v3 = workspace:FindFirstChild("ServerTime")

        if RoundEndTime <= (v3 and v3.Value or os.time()) then
            return false
        end
    end

    return true
end

function u20.GetRoboBearChallengeRound(a1) -- Line: 703
    local RoboChallenges = a1.RoboChallenges

    if not RoboChallenges then
        return nil
    end

    local ActiveChallenge = RoboChallenges.ActiveChallenge

    if not ActiveChallenge then
        return nil
    end

    local v1 = tonumber(ActiveChallenge.Round) or 1

    if ActiveChallenge.RoundState == "Complete" then
        return (math.clamp(v1 + 1, 1, (require(((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Combat")):WaitForChild("RoboBearChallengeConstants")))).MAX_ROUND or 25))
    end

    return v1
end

function u20.GetRealHoneyTotal(a1) -- Line: 721; upvalues: EconomyNumber (val)
    if type(a1) ~= "table" then
        return "0"
    end

    local Totals = a1.Totals or {}

    return EconomyNumber.ClampMin(
        EconomyNumber.Subtract(
            EconomyNumber.GetExact(
                a1,
                {"Totals", "Honey"},
                Totals.Honey or 0
            ),
            (EconomyNumber.GetExact(
                a1,
                {"Totals", "ChallengeHoney"},
                Totals.ChallengeHoney or 0
            ))
        ),
        0
    )
end

function u20.IsInBoostingChallenge(a1) -- Line: 731; upvalues: u20 (ref)
    if require(game.ReplicatedFirst.PlaceInfo).PlaceType == "Classic Minigame" then
        return true, true
    end

    return (u20.CheckIfRoboBearChallengeRoundIsRunning(a1)), false
end

local function extendTotalPath(a1, ...) -- Line: 740
    local v1 = {}
    local _ipairs = ipairs

    for i, v in _ipairs(
        a1 or {}
    ) do
        v1[#v1 + 1] = v
    end

    for i2 = 1, (select("#", ...)) do
        v1[#v1 + 1] = (select(i2, ...))
    end

    return v1
end

local function getExactTotal(a1, a2, a3, ...) -- Line: 750; upvalues: EconomyNumber (val), extendTotalPath (val)
    local v1 = a3 or 0

    if type(a1) ~= "table" then
        return v1
    end

    return EconomyNumber.GetExact(a1, extendTotalPath(a2, ...), v1)
end

local function resolveFilteredTotal(a1, a2, a3, a4) -- Line: 757; upvalues: getExactTotal (val), EconomyNumber (val)
    local v1
    local v2 = a2 or {}

    if type(a1) == "number" then
        return a1
    end

    if type(a1) ~= "table" then
        return 0
    end

    if v2.Zone ~= nil then
        if v2.Color == nil then
            return getExactTotal(a3, a4, a1.Zones and a1.Zones[v2.Zone] or 0, "Zones", v2.Zone)
        end

        local ZoneColors = a1.ZoneColors and a1.ZoneColors[v2.Zone]

        return getExactTotal(a3, a4, ZoneColors and ZoneColors[v2.Color] or 0, "ZoneColors", v2.Zone, v2.Color)
    end

    if v2.Color ~= nil then
        return getExactTotal(a3, a4, a1.Colors and a1.Colors[v2.Color] or 0, "Colors", v2.Color)
    end

    if v2.Tag then
        return getExactTotal(a3, a4, a1.ByTag and a1.ByTag[v2.Tag] or 0, "ByTag", v2.Tag)
    end

    if not v2.Tags then
        return getExactTotal(a3, a4, a1.All or 0, "All")
    end

    local v3 = "0"
    local v4 = a1

    for i, v in ipairs(v2.Tags) do
        v1 = v4.ByTag and v4.ByTag[v] or 0
        v3 = EconomyNumber.Add(v3, getExactTotal(v5, v6, v1, "ByTag", v))
    end

    return v3
end

function u20.GetRawPollenTotal(a1, a2, a3) -- Line: 788; upvalues: resolveFilteredTotal (val)
    return resolveFilteredTotal(
        a1.Totals and a1.Totals.Pollen or 0,
        a2,
        a1,
        {"Totals", "Pollen"}
    )
end

function u20.GetPollenTotal(a1, a2, a3) -- Line: 793; upvalues: resolveFilteredTotal (val)
    local v1, v2, v3

    if not a3 and not a2.Challenge then
        v3 = a1.Totals and a1.Totals.Pollen
        v2, v1 = a2, a1

        return resolveFilteredTotal(
            v3,
            v2,
            v1,
            {"Totals", "Pollen"}
        )
    end

    v3 = a1.Totals and a1.Totals.ChallengePollen

    if not v3 then
        return 0
    end

    v2, v1 = a2, a1

    return resolveFilteredTotal(
        v3,
        v2,
        v1,
        {"Totals", "ChallengePollen"}
    )
end

function u20.GetRawGooTotal(a1, a2, a3) -- Line: 809; upvalues: resolveFilteredTotal (val)
    return resolveFilteredTotal(
        a1.Totals and a1.Totals.Goo or 0,
        a2,
        a1,
        {"Totals", "Goo"}
    )
end

function u20.GetGooTotal(a1, a2, a3) -- Line: 814; upvalues: resolveFilteredTotal (val)
    local v1, v2, v3

    if not a3 and not a2.Challenge then
        v3 = a1.Totals and a1.Totals.Goo
        v2, v1 = a2, a1

        return resolveFilteredTotal(
            v3,
            v2,
            v1,
            {"Totals", "Goo"}
        )
    end

    v3 = a1.Totals and a1.Totals.ChallengeGoo

    if not v3 then
        return 0
    end

    v2, v1 = a2, a1

    return resolveFilteredTotal(
        v3,
        v2,
        v1,
        {"Totals", "ChallengeGoo"}
    )
end

function u20.HasItem(a1, a2) -- Line: 830
    return require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("ItemsAndEconomy")):WaitForChild("ItemPackages")).PlayerHas(a2, a1)
end

function u20.HasItems(a1, a2) -- Line: 833
    local ItemPackages = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("ItemsAndEconomy")):WaitForChild("ItemPackages"))

    for i, v in ipairs(a2) do
        if not ItemPackages.PlayerHas(v, a1) then
            return false
        end
    end

    return true
end

function u20.ValidateIndexFormat(a1) -- Line: 842
    local v1 = type(a1)

    if v1 == "string" then
        return true
    end

    if v1 ~= "table" then
        return false
    end

    v1 = #a1

    if v1 > 20 then
        return false
    end

    for i = 1, v1 do
        if type(a1[i]) ~= "string" then
            return false
        end
    end

    return true
end

function u20.GetIntervalBackup(a1, a2) -- Line: 862
    if not a1 or not a1.ServerSide then
        return nil
    end

    if a2 == "All-Time" then
        return a1
    end

    local IntervalBackups = a1.ServerSide.IntervalBackups

    if not IntervalBackups then
        warn("nil interval backups", debug.traceback())
        return nil
    end

    local v1 = IntervalBackups[a2]

    if v1 then
        return v1.Stats, v1.ID
    end

    warn("no interval backup for interval name " .. tostring(a2), debug.traceback())

    return nil
end

return u20