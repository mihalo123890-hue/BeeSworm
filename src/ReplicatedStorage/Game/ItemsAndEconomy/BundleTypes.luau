--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Game.ItemsAndEconomy.BundleTypes
-- Decompile time: 6.11 ms

local v1
local u495 = {}
local u445 = {}
u495.Types = u445

for i, v in ipairs(script:GetChildren()) do
    for k, i2 in pairs((require(v))) do
        u445[k] = i2
    end
end

u495.XMAS_SORTED_LIST_25 = {
    "Xmas Present 25",
    "Xmas Cloud Bundle 25",
    "Xmas Bean Soup Bundle 25",
    "Xmas White Beesmas Bundle 25",
    "Xmas Festive Floral Bundle 25",
    "Xmas Night-Before Bundle 25",
    "Xmas Super Snowman Bundle 25",
    "Xmas Festive Fun Pack 25",
    "Xmas Poinsettia Bundle 25",
    "Xmas Saintly Puff Pack 25",
    "Xmas Pinecone Pack 25",
    "Xmas Season's Sharing Bundle 25",
    "Xmas Radioactive Bundle 25",
    "Xmas Snow Queen Bundle 25",
    "Xmas Rapid Reindeer Bundle 25",
    "Xmas Tempting Ticket Pack 25",
    "Xmas Triumphant Turp Pack 25",
    "Xmas Silver Egg 25",
    "Xmas Gold Egg 25",
    "Xmas Diamond Egg 25",
    "Xmas Mythic Egg 25",
    "Xmas Gifted Silver Egg 25",
    "Xmas Gifted Gold Egg 25",
    "Xmas Gifted Diamond Egg 25",
    "Xmas Gifted Mythic Egg 25",
    "Xmas Star Treat 25",
    "Xmas Super Smoothies 25",
    "Xmas Wavy Festive Hive Skin 25",
    "Xmas Flying Festive Bee Sticker 25",
}

for j = 1, 6 do
    v1 = "Dapper Bundle " .. j
    u445[v1] = {Tag = "DapBS" .. j, Generator = "DapperShopGenerator"}
end

local function packageState1(a1, a2, a3, a4) -- Line: 47; upvalues: u495 (val)
    if a4 and a4 > 1 then
        return nil
    end

    local v1 = (u495.PlayerStatsPurchaseCount(a1, a3) or 0) + 1

    return {
        {Category = "Honey", Amount = 250000 * v1 * v1},
        {Category = "Eggs", Type = "Cog", Amount = 50},
    }
end

local function packageState3(a1, a2, a3, a4) -- Line: 65; upvalues: u495 (val)
    if a4 and a4 > 1 then
        return nil
    end

    local v1 = (u495.PlayerStatsPurchaseCount(a1, a3) or 0) + 1

    return {
        {Category = "Honey", Amount = 1000000 * v1 * v1},
        {Category = "Eggs", Type = "Cog", Amount = 100},
        {Category = "Eggs", Type = "RedDrive", Amount = 5},
        {Category = "Eggs", Type = "WhiteDrive", Amount = 5},
        {Category = "Eggs", Type = "BlueDrive", Amount = 5},
    }
end

local v2 = {Tag = "RBWDrive", DisplayName = "White Drive"}
local Texture = ((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("ItemsAndEconomy")):WaitForChild("EggTypes")):FindFirstChild("WhiteDriveIcon")
    and (((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("ItemsAndEconomy")):WaitForChild("EggTypes").WhiteDriveIcon.Texture
    or ""
v2.Icon = Texture
v2.Desc = "Grants the following boosts during a single round of Robo Bear's Challenge:\n\nx1.25 White Pollen\nx1.25 White Field Capacity\n+1 Colorless Bee Attack\n\n"
v2.ForwardCapacity = true
v2.Packs = {{Category = "Eggs", Type = "WhiteDrive", Amount = 1}}

function v2.Cost(a1, a2) -- Line: 111; upvalues: packageState1 (val)
    return (packageState1(a1, a2, "Robo Bear White Drive"))
end

u445["Robo Bear White Drive"] = v2
v2 = {Tag = "RBRDrive", DisplayName = "Red Drive"}
local Texture_2 = ((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("ItemsAndEconomy")):WaitForChild("EggTypes")):FindFirstChild("WhiteDriveIcon")
    and (((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("ItemsAndEconomy")):WaitForChild("EggTypes").WhiteDriveIcon.Texture
    or ""
v2.Icon = Texture_2
v2.Desc = "Grants the following boosts during a single round of Robo Bear's Challenge:\n\nx1.25 Red Pollen\nx1.25 Red Field Capacity\n+1 Red Bee Attack\n\n"
v2.ForwardCapacity = true
v2.Packs = {{Category = "Eggs", Type = "RedDrive", Amount = 1}}

function v2.Cost(a1, a2) -- Line: 130; upvalues: packageState1 (val)
    return (packageState1(a1, a2, "Robo Bear Red Drive"))
end

u445["Robo Bear Red Drive"] = v2
v2 = {Tag = "RBBDrive", DisplayName = "Blue Drive"}
local Texture_3 = ((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("ItemsAndEconomy")):WaitForChild("EggTypes")):FindFirstChild("WhiteDriveIcon")
    and (((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("ItemsAndEconomy")):WaitForChild("EggTypes").WhiteDriveIcon.Texture
    or ""
v2.Icon = Texture_3
v2.Desc = "Grants the following boosts during a single round of Robo Bear's Challenge:\n\nx1.25 Blue Pollen\nx1.25 Blue Field Capacity\n+1 Blue Bee Attack\n\n"
v2.ForwardCapacity = true
v2.Packs = {{Category = "Eggs", Type = "BlueDrive", Amount = 1}}

function v2.Cost(a1, a2) -- Line: 149; upvalues: packageState1 (val)
    return (packageState1(a1, a2, "Robo Bear Blue Drive"))
end

u445["Robo Bear Blue Drive"] = v2
v2 = {Tag = "RBGDrive", DisplayName = "Glitched Drive", Requirements = {{Type = "Earned Gold Cog Amulet"}}}
local Texture_4 = ((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("ItemsAndEconomy")):WaitForChild("EggTypes")):FindFirstChild("WhiteDriveIcon")
    and (((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("ItemsAndEconomy")):WaitForChild("EggTypes").WhiteDriveIcon.Texture
    or ""
v2.Icon = Texture_4
v2.Desc = "Grants the following boosts during a single round of Robo Bear's Challenge:\n\nx1.25 Pollen\nx1.25 Capacity\n+1 Bee Attack\n\n"
v2.ForwardCapacity = true
v2.Packs = {{Category = "Eggs", Type = "GlitchedDrive", Amount = 1}}

function v2.Cost(a1, a2) -- Line: 173; upvalues: packageState3 (val)
    return (packageState3(a1, a2, "Robo Bear Glitched Drive"))
end

u445["Robo Bear Glitched Drive"] = v2
u445["Robo Bear Digital Bee"] = {
    Tag = "RBDigital",
    Limit = 1,
    Requirements = {{Type = "Earned Diamond Cog Amulet"}},
    DisplayName = function(a1, a2) -- Line: 187
        local v1 = a1
            or require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("ClientStatCache")):Get()

        if require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("StatTools")).HasEventBee(v1, "Digital") then
            return "1000 Tickets"
        end

        return "Digital Bee"
    end,
    Desc = function(a1, a2) -- Line: 191
        local v1 = a1
            or require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("ClientStatCache")):Get()

        if require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("StatTools")).HasEventBee(v1, "Digital") then
            return "Because you already own Digital Bee, purchasing this will grant 1000 Tickets instead."
        end

        return "A virtual bee with malfunctioning AI. Corrupts fields, hacks enemies, and duplicates the abilities of your hive!"
    end,
    Packs = function(a1, a2) -- Line: 195
        if not a1 then
            a1 = if not a2 then
                require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("ClientStatCache")):Get()
            else
                require(game.ServerStorage.PlayerTools).GetStats(a2)
        end

        return require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("StatTools")).HasEventBee(a1, "Digital")
            and {{Category = "Eggs", Type = "Ticket", Amount = 1000}}
            or {{Category = "Eggs", Type = "DigitalBee", Amount = 1}}
    end,
    Cost = {
        {Category = "Honey", Type = "RedDrive", Amount = 7777777},
        {Category = "Eggs", Type = "RedDrive", Amount = 5},
        {Category = "Eggs", Type = "BlueDrive", Amount = 5},
        {Category = "Eggs", Type = "WhiteDrive", Amount = 5},
        {Category = "Eggs", Type = "GlitchedDrive", Amount = 5},
    },
}

for k2, k3 in pairs(u445) do
    if k3.Generator then
        local u485 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("WorldAndToys")):WaitForChild("ShopTools").CyclingShopTools)

        function k3.Icon(a1, a2) -- Line: 249; upvalues: u485 (val), k2 (val)
            local v1 = u485.GetBundleInfo(k2, a2)

            if v1 then
                return v1.Icon
            end

            return nil
        end

        function k3.DisplayName(a1, a2) -- Line: 258; upvalues: u485 (val), k2 (val)
            local v1 = u485.GetBundleInfo(k2, a2)

            if not v1 then
                return "Loading..."
            end

            local DisplayName = v1.DisplayName

            if not DisplayName then
                return "Loading..."
            end

            return DisplayName
        end

        function k3.Packs(a1, a2) -- Line: 263; upvalues: u485 (val), k2 (val)
            local v1 = u485.GetBundleInfo(k2, a2)

            if v1 then
                return v1.Packs
            end

            return nil
        end

        function k3.Cost(a1, a2) -- Line: 272; upvalues: u485 (val), k2 (val)
            local v1 = u485.GetBundleInfo(k2, a2)

            if v1 then
                return v1.Cost
            end

            return nil
        end

        function k3.Desc(a1, a2) -- Line: 281; upvalues: u485 (val), k2 (val)
            local v1 = u485.GetBundleInfo(k2, a2)

            if not v1 then
                return "Error"
            end

            return v1.Desc
        end
    end
end

v1 = {}
v1.__index = v1
local v3 = {}

for k4, n in pairs(u445) do
    setmetatable(n, v1)

    n.Name = k4

    if not n.Tag then
        error("bundle " .. (tostring(k4)) .. " has no tag")
    end

    if v3[n.Tag] then
        error("multiple bundles share tag " .. tostring(n.Tag))
    end

    v3[n.Tag] = n

    if not n.Generator then
        if not n.Icon then
            n.Icon = "rbxassetid://1471846464"
        end

        if not n.DisplayName then
            n.DisplayName = k4
        end

        if not n.Cost then
            error("bundle " .. n.DisplayName .. " has no cost")
        end
    end
end

function v1.GetDescription(a1, a2, a3) -- Line: 315
    local Desc = a1.Desc

    if type(Desc) == "function" then
        Desc = Desc(a2, a3)
    end

    return Desc
end

function v1.MakeCost(a1, a2, a3, a4, a5) -- Line: 322
    local v1, v2, v3, v4
    local Cost = a1.Cost

    if not Cost then
        return nil
    end

    if type(Cost) ~= "function" then
        if not a3 then
            v3 = {}
            v4 = Cost[1] and Cost or {Cost}
            v2 = a5

            for i, v in ipairs(v4) do
                v1 = {}

                for k, i2 in pairs(v) do
                    v1[k] = i2
                end

                v1.Alert = true
                v1.Logged = true
                v1.Mute = nil

                table.insert(v3, v1)
            end

            if v2 and v2 > 1 then
                for i3, j in ipairs(v3) do
                    j.Amount = (j.Amount or 1) * v2
                end
            end
        end

        return Cost
    end

    Cost = Cost(a2, a4, a5)

    if not Cost then
        return nil
    end

    if not a3 then
        v3 = {}
        v4 = Cost[1] and Cost or {Cost}
        v2 = a5

        for i4, k2 in ipairs(v4) do
            v1 = {}

            for k3, n in pairs(k2) do
                v1[k3] = n
            end

            v1.Alert = true
            v1.Logged = true
            v1.Mute = nil

            table.insert(v3, v1)
        end

        if false then
            for i5, m in ipairs(v3) do
                m.Amount = (m.Amount or 1) * v2
            end
        end
    end

    return Cost
end

function v1.MakePacks(a1, a2, a3, a4) -- Line: 359
    local v1
    local Packs = a1.Packs

    if not Packs then
        return nil
    end

    if type(Packs) == "function" then
        Packs = Packs(a2, a4)
    end

    if a3 then
        return Packs
    end

    local DeepCopy = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("DeepCopy"))
    local v2 = {}

    for i, v in ipairs(Packs) do
        v1 = DeepCopy(v)

        if #Packs > 1 then end

        v1.Alert = true
        v1.Logged = true

        table.insert(v2, v1)
    end

    return v2
end

function v1:PlayerStatsToCount(a2) -- Line: 383; upvalues: u495 (val)
    return u495.PlayerStatsPurchaseCount(a2, self.Name)
end

function v1.PlayerStatsLimitExceeded(a1, a2, a3) -- Line: 387
    local v1 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("WorldAndToys")):WaitForChild("ShopTools").CyclingShopTools).GetBundleInfo(a1.Name, a3)

    if v1 and v1.CycleLimit <= v1.CycleCount then
        return true
    end

    if a1.Limit then
        return a1.Limit <= (a1:PlayerStatsToCount(a2))
    end

    return false
end

function v1.CanGiveToPlayerStats(a1, a2, a3) -- Line: 397
    return (require(((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("ItemsAndEconomy")):WaitForChild("ItemPackages")).Bundle)).CanGive(
        {Category = "Bundle", Type = a1.Name, Amount = 1},
        a2,
        a3
    )
end

function v1.PlayerStatsIncrement(a1, a2, a3, a4) -- Line: 404; upvalues: u495 (val)
    return u495.PlayerStatsIncrementPurchaseCount(a2, a3, a1.Name, a4)
end

function v1.GetExpiration(a1, a2) -- Line: 408
    if a1.Expiration then
        return a1.Expiration, "Offer ends in:"
    end

    if not a1.Generator then
        return nil
    end

    local v1 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("WorldAndToys")):WaitForChild("ShopTools").CyclingShopTools).GetBundleInfo(a1.Name, a2)
    local NextUpdate = v1 and v1.NextUpdate

    if NextUpdate then
        return NextUpdate, "Offer ends in:"
    end

    return nil
end

function v1.GetPurchaseRequirements(a1, a2) -- Line: 423
    if not a1.Generator then
        return a1.Requirements
    end

    local v1 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("WorldAndToys")):WaitForChild("ShopTools").CyclingShopTools).GetBundleInfo(a1.Name, a2)

    if v1 then
        return v1.Requirements
    end

    return nil
end

function u495.Get(a1) -- Line: 435; upvalues: u445 (val)
    return u445[a1]
end

function u495.PlayerStatsCounts(a1) -- Line: 439
    if type(a1) ~= "table" then
        return {}
    end

    local Totals = a1.Totals or {}
    a1.Totals = Totals
    local Bundles = a1.Totals.Bundles

    if not Bundles then
        a1.Totals.Bundles = {}
    end

    return Bundles
end

function u495.PlayerStatsPurchaseCount(a1, a2) -- Line: 451; upvalues: u495 (val)
    local v1 = u495.Get(a2)

    if not v1 then
        return 0
    end

    local v2 = (u495.PlayerStatsCounts(a1))[v1.Tag]

    if not v2 then
        return 0
    end

    return v2
end

function u495.PlayerStatsIncrementPurchaseCount(a1, a2, a3, a4) -- Line: 456; upvalues: u495 (val)
    local v1 = u495.Get(a3)

    if not v1 then
        return false
    end

    local v2 = u495.PlayerStatsCounts(a1)
    local v3 = v2[v1.Tag] or 0
    v2[v1.Tag] = v3 + (a4 or 1)

    if a2 then
        require(game.ServerStorage.ServerCyclingShopTools).IncrementPurchaseCount(a3, a2)
    end

    return true
end

return u495