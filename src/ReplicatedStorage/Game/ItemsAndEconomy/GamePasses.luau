--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Game.ItemsAndEconomy.GamePasses
-- Decompile time: 5.36 ms

local v1
local MarketplaceService = game:GetService("MarketplaceService")
local RobuxDeals = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("ItemsAndEconomy")):WaitForChild("RobuxDeals"))
local u24 = {}
local u25 = {}
local u29 = setmetatable(
    {},
    {__mode = "k"}
)
local u30 = {
    ["50% Instant Conversion"] = "Gamepass: 50% Instant Conversion",
    ["Permanent Wealth Clock"] = "Gamepass: Permanent Wealth Clock",
    ["x1.5 Bee Ability Rate"] = "Gamepass: x1.5 Bee Ability Rate",
    ["-50% Monster Respawn Time"] = "Gamepass: -50% Monster Respawn Time",
    ["x2 Item Loot"] = "Gamepass: x2 Item Loot",
}
local u36 = {}
local u37 = {
    ["50% Instant Conversion"] = "50% Instant Conversion",
    ["Permanent Wealth Clock"] = "Permanent Wealth Clock",
    ["x1.5 Bee Ability Rate"] = "x1.5 Bee Ability Rate",
    ["Petal Magnet"] = "Petal Magnet",
    ["Half Item Cooldown"] = "Half Item Cooldown",
    ["x1.5 Digital Bee Dupe Chance"] = "x1.5 Digital Bee Dupe Chance",
    ["-50% Monster Respawn Time"] = "-50% Monster Respawn Time",
    ["x2 Item Loot"] = "x2 Item Loot",
    ["Auto Coconut Combo"] = "Auto Coconut Combo",
}

local function applyPassIconBuff(a1, a2) -- Line: 27; upvalues: u37 (val)
    local v1 = u37[a2]

    if v1 then
        require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Progression")):WaitForChild("Buffs")).Apply(v1, a1)
    end
end

local function removePassIconBuff(a1, a2) -- Line: 34; upvalues: u37 (val)
    local v1 = u37[a2]

    if v1 then
        require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Progression")):WaitForChild("Buffs")).RemoveByName(v1, a1, nil, true)
    end
end

for k, v in pairs(RobuxDeals) do
    if v.PassID ~= nil then
        u24[k] = v
    end
end

local function getOwnershipPassIDs(a1) -- Line: 46
    local u1 = {}
    local u2 = {}

    local function add(a1) -- Line: 49; upvalues: u2 (val), u1 (val)
        local v1 = tonumber(a1)

        if v1 and not u2[v1] then
            u2[v1] = true
            table.insert(u1, v1)
        end
    end

    if type(a1) == "table" and type(a1.OwnershipPassIDs) == "table" then
        local v1

        for i, v in ipairs(a1.OwnershipPassIDs) do
            v1 = tonumber(v)

            if v1 and not u2[v1] then
                u2[v1] = true
                table.insert(u1, v1)
            end
        end
    end

    if type(a1) == "table" then
        local v2 = tonumber(a1.PassID)

        if v2 and not u2[v2] then
            u2[v2] = true
            table.insert(u1, v2)
        end

        v2 = tonumber(a1.PassId)

        if v2 and not u2[v2] then
            u2[v2] = true
            table.insert(u1, v2)
        end
    end

    return u1
end

function u25.GetPasses() -- Line: 68; upvalues: u24 (val)
    return u24
end

function u25.Get(a1) -- Line: 72; upvalues: u24 (val)
    return u24[a1]
end

function u25.GetOwnershipPassIDs(a1) -- Line: 76; upvalues: getOwnershipPassIDs (val), u24 (val)
    return (getOwnershipPassIDs(u24[a1]))
end

function u25.GetByID(a1) -- Line: 80; upvalues: u24 (val), getOwnershipPassIDs (val)
    local v1 = tonumber(a1)

    for k, v in pairs(u24) do
        for i, i2 in ipairs((getOwnershipPassIDs(v))) do
            if i2 == v1 then
                return v
            end
        end
    end

    return nil
end

local function isGiftedPass(a1, a2) -- Line: 91
    local v1 = false

    if type(a1) == "table" then
        v1 = false

        if type(a1.GiftedPasses) == "table" then
            v1 = a1.GiftedPasses[a2] == true
        end
    end

    return v1
end

local function hasOwnedPass(a1, a2) -- Line: 94
    return a1 and a1.RobuxPurchases and 0 < (a1.RobuxPurchases[a2] or 0)
end

function u25.UserOwnsAnyPassAsync(a1, a2)
    -- Line: 98
    -- upvalues: u24 (val), u29 (val), getOwnershipPassIDs (val), MarketplaceService (val)
    local v1 = u24[a2]

    if a1 and v1 then
        local err, success
        local v2 = u29[a1]
        local v3 = v2 and v2[a2]

        if v3 and os.clock() - v3.CheckedAt < 30 then
            return v3.Owns, v3.PassID, true
        end

        v3 = getOwnershipPassIDs(v1)
        v1 = 0

        for i, v in ipairs(v3) do
            success, err = pcall(function() -- Line: 113; upvalues: MarketplaceService (upval), a1 (val), v (val)
                return MarketplaceService:UserOwnsGamePassAsync(a1.UserId, v)
            end)

            if success then
                v1 = v1 + 1

                if err then
                    v2 = v2 or {}
                    u29[a1] = v2
                    v2[a2] = {Owns = true, PassID = v, CheckedAt = os.clock()}

                    return true, v, true
                end
            end
        end

        local v4 = false

        if #v3 > 0 then
            v4 = v1 == #v3
        end

        if v4 then
            v2 = v2 or {}
            u29[a1] = v2
            v2[a2] = {Owns = false, CheckedAt = os.clock()}
        end

        return false, nil, v4
    end

    return false, nil, false
end

function u25.MarkPassOwned(a1, a2, a3) -- Line: 144; upvalues: u24 (val), u29 (val)
    if a1 and u24[a2] then
        local v1 = u29[a1] or {}
        u29[a1] = v1
        v1[a2] = {Owns = true, PassID = tonumber(a3), CheckedAt = os.clock()}

        return true
    end

    return false
end

function u25.PlayerOwns(a1, a2, a3) -- Line: 158
    local v1 = a3 or require(game.ServerStorage.PlayerStatManager).GetStats(a1)
    return v1 and v1.RobuxPurchases and 0 < (v1.RobuxPurchases[a2] or 0)
end

local function removeOfflineLimitFromSource(a1, a2) -- Line: 163
    local StatModManager = require(game.ServerStorage.StatModManager)
    local _ipairs = ipairs

    for i, v in _ipairs(
        StatModManager.GetModsBySource(a1, a2) or {}
    ) do
        v.OfflineLimit = nil
    end
end

local function replayBuffTile(a1, a2, a3) -- Line: 170
    local Buffs = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Progression")):WaitForChild("Buffs"))
    local v1 = Buffs.Get(a2)

    if not v1 then
        return
    end

    Buffs.ServerSendBuffsApply(
        a1,
        {{Type = a2, Combo = a3, Mods = v1.Mods}}
    )
end

u36["Permanent Wealth Clock"] = function(a1, a2)
    -- Line: 185
    -- upvalues: applyPassIconBuff (val), removeOfflineLimitFromSource (val), replayBuffTile (val)
    local StatModManager = require(game.ServerStorage.StatModManager)
    local Buffs = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Progression")):WaitForChild("Buffs"))

    Buffs.RemoveByName("Permanent Wealth Clock", a1, nil, true)
    applyPassIconBuff(a1, "Permanent Wealth Clock")

    local v1 = StatModManager.GetStacksBySource(a1, "Wealth Clock") or 0

    if v1 < 5 then
        for i = v1 + 1, 5 do
            Buffs.Apply("Wealth Clock", a1)
        end
    end

    removeOfflineLimitFromSource(a1, "Wealth Clock")
    replayBuffTile(a1, "Wealth Clock", 5)
    StatModManager.UpdatePlayer(a1)
end

u36["x1.5 Bee Ability Rate"] = function(a1, a2) -- Line: 202; upvalues: applyPassIconBuff (val)
    applyPassIconBuff(a1, "x1.5 Bee Ability Rate")

    local StatModManager = require(game.ServerStorage.StatModManager)
    StatModManager.FlagForRemovalBySource(a1, "Gamepass: x1.5 Bee Ability Rate")

    StatModManager.Apply(
        a1,
        {Type = "BeeAbilityRate", Value = 0.5, Op = "Add", Src = "Gamepass: x1.5 Bee Ability Rate"}
    )

    StatModManager.UpdatePlayer(a1)
end

u36["Petal Magnet"] = function(a1, a2) -- Line: 215; upvalues: applyPassIconBuff (val)
    if a1 then
        a1:SetAttribute("HasPetalMagnetGamepassH", true)
    end

    applyPassIconBuff(a1, "Petal Magnet")
end

u36["Half Item Cooldown"] = function(a1, a2) -- Line: 222; upvalues: applyPassIconBuff (val)
    if a1 then
        a1:SetAttribute("HasHalfItemCooldownGamepass", true)
    end

    applyPassIconBuff(a1, "Half Item Cooldown")
end

u36["x1.5 Digital Bee Dupe Chance"] = function(a1, a2) -- Line: 229; upvalues: applyPassIconBuff (val)
    if a1 then
        a1:SetAttribute("HasDigitalBeeDupeChanceGamepass", true)
    end

    applyPassIconBuff(a1, "x1.5 Digital Bee Dupe Chance")
end

u36["-50% Monster Respawn Time"] = function(a1, a2) -- Line: 236; upvalues: applyPassIconBuff (val)
    applyPassIconBuff(a1, "-50% Monster Respawn Time")

    local StatModManager = require(game.ServerStorage.StatModManager)
    StatModManager.FlagForRemovalBySource(a1, "Gamepass: -50% Monster Respawn Time")

    StatModManager.Apply(
        a1,
        {
            Type = "MonsterCooldownReduction",
            Value = 0.5,
            Op = "Add",
            Src = "Gamepass: -50% Monster Respawn Time",
        }
    )

    StatModManager.UpdatePlayer(a1)
end

u36["x2 Item Loot"] = function(a1, a2) -- Line: 249; upvalues: applyPassIconBuff (val)
    applyPassIconBuff(a1, "x2 Item Loot")

    local StatModManager = require(game.ServerStorage.StatModManager)
    StatModManager.FlagForRemovalBySource(a1, "Gamepass: x2 Item Loot")

    StatModManager.Apply(
        a1,
        {Type = "MobLootMultiplier", Value = 2, Op = "Mul", Src = "Gamepass: x2 Item Loot"}
    )

    StatModManager.UpdatePlayer(a1)
end

u36["Auto Coconut Combo"] = function(a1, a2) -- Line: 261; upvalues: applyPassIconBuff (val)
    applyPassIconBuff(a1, "Auto Coconut Combo")
end

u36["50% Instant Conversion"] = function(a1, a2) -- Line: 265; upvalues: applyPassIconBuff (val)
    applyPassIconBuff(a1, "50% Instant Conversion")

    local StatModManager = require(game.ServerStorage.StatModManager)
    StatModManager.FlagForRemovalBySource(a1, "Gamepass: 50% Instant Conversion")

    StatModManager.Apply(
        a1,
        {Type = "PollenConversion", Value = 0.5, Op = "Add", Src = "Gamepass: 50% Instant Conversion"}
    )

    StatModManager.UpdatePlayer(a1)
end

function u25.ApplyEffect(a1, a2, a3) -- Line: 278; upvalues: u24 (val), u36 (val)
    local v1
    local v2 = u24[a2]

    if not v2 then
        return
    end

    local v3 = a3 or require(game.ServerStorage.PlayerStatManager).GetStats(a1)

    if not v3 then
        return
    end

    local v4 = u36[a2]

    if v4 then
        v4(a1, v3)
    end

    local ItemPackages = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("ItemsAndEconomy")):WaitForChild("ItemPackages"))
    local Items = v2.Items or {}

    for i, v in ipairs(Items) do
        v1 = {}

        for k, i2 in pairs(v) do
            v1[k] = i2
        end

        if ItemPackages.CanGive(v1, v3, v5) then
            ItemPackages.Give(v1, v3, v5)
        end
    end
end

function u25.ValidateGamePasses(a1, a2)
    -- Line: 304
    -- upvalues: u24 (val), u25 (val), removePassIconBuff (val), u30 (val)
    local v1, v2, v3, v4, v5

    if not a2.RobuxPurchases then
        a2.RobuxPurchases = {}
    end

    local ServerType = game.Workspace:FindFirstChild("ServerType")
    local v6 = if not ServerType then
        false
    else
        if ServerType.Value ~= "Release" then game.PlaceId ~= 114529519679270 else false
    local v7 = a2

    for k in pairs(u24) do
        v4 = v6
        v5 = v6
        v1 = false

        if type(v7) == "table" then
            v1 = false

            if type(v7.GiftedPasses) == "table" then
                v1 = v7.GiftedPasses[k] == true
            end
        end

        if v1 then
            v4 = true
            v5 = true
        elseif not v6 then
            v1, v2, v3 = u25.UserOwnsAnyPassAsync(v8, k)
            _ = v2
            v4 = v1
            v5 = v3
        end

        if v4 then
            v7.RobuxPurchases[k] = 1
            u25.ApplyEffect(v8, k, v7)
        elseif not v5 then
            if v7 and v7.RobuxPurchases and 0 < (v7.RobuxPurchases[k] or 0) then
                u25.ApplyEffect(v8, k, v7)
            end
        else
            v7.RobuxPurchases[k] = nil

            if k == "Petal Magnet" then
                v8:SetAttribute("HasPetalMagnetGamepass", false)
            elseif k == "Half Item Cooldown" then
                v8:SetAttribute("HasHalfItemCooldownGamepass", false)
            elseif k == "x1.5 Digital Bee Dupe Chance" then
                v8:SetAttribute("HasDigitalBeeDupeChanceGamepass", false)
            end

            removePassIconBuff(v8, k)

            v1 = u30[k]

            if v1 then
                require(game.ServerStorage.StatModManager).FlagForRemovalBySource(v8, v1)
                require(game.ServerStorage.StatModManager).UpdatePlayer(v8)
            end
        end
    end
end

function u25.GiftPass(a1, a2, a3) -- Line: 353; upvalues: u24 (val), u25 (val)
    if a1 and u24[a2] and type(a3) == "table" then
        a3.GiftedPasses = not (type(a3.GiftedPasses) ~= "table") and a3.GiftedPasses or {}
        a3.GiftedPasses[a2] = true
        local RobuxPurchases = a3.RobuxPurchases or {}
        a3.RobuxPurchases = RobuxPurchases
        a3.RobuxPurchases[a2] = 1

        u25.ApplyEffect(a1, a2, a3)

        return true
    end

    return false
end

function u25.RemoveGift(a1, a2, a3) -- Line: 365; upvalues: u24 (val), u29 (val), u25 (val)
    if a1 and u24[a2] and type(a3) == "table" then
        if type(a3.GiftedPasses) == "table" then
            a3.GiftedPasses[a2] = nil
        end

        local v1 = u29[a1]

        if v1 then
            v1[a2] = nil
        end

        u25.ValidateGamePasses(a1, a3)

        return true
    end

    return false
end

return u25