--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Game.ItemsAndEconomy.RobuxDeals
-- Decompile time: 12.27 ms

local HoneyIcon = script:FindFirstChild("HoneyIcon")
local Texture = HoneyIcon and HoneyIcon.Texture or ""
local v1 = {}
local MarketplaceService = game:GetService("MarketplaceService")
local PriceChanged = script:FindFirstChild("PriceChanged")

if not PriceChanged then
    PriceChanged = Instance.new("BindableEvent")
    PriceChanged.Name = "PriceChanged"
    PriceChanged.Parent = script
end

local function liveMarketplaceCost(a1, a2) -- Line: 16; upvalues: MarketplaceService (val), PriceChanged (ref)
    local u2 = nil
    local u3 = false
    local u4 = 0
    local u7 = false

    local function refreshAsync()
        -- Line: 22
        -- upvalues: u7 (ref), MarketplaceService (upval), a1 (val), a2 (val), u4 (ref), u3 (ref), u2 (ref)
        -- upvalues: PriceChanged (upval)
        if u7 then
            return
        end

        u7 = true
        task.spawn(function()
            -- Line: 27
            -- upvalues: MarketplaceService (upval), a1 (upval), a2 (upval), u4 (upval), u3 (upval), u2 (upval)
            -- upvalues: u7 (upval), PriceChanged (upval)
            local v1 = a2
            local success, err = pcall(MarketplaceService.GetProductInfo, MarketplaceService, a1, v1)
            u4 = os.clock()
            u3 = true
            u2 = success and tonumber(err.PriceInRobux) or nil
            u7 = false

            PriceChanged:Fire()
        end)
    end

    if not u7 then
        u7 = true
        task.spawn(function()
            -- Line: 27
            -- upvalues: MarketplaceService (upval), a1 (val), a2 (val), u4 (ref), u3 (ref), u2 (ref), u7 (ref)
            -- upvalues: PriceChanged (upval)
            local v1 = MarketplaceService
            local success, err = pcall(MarketplaceService.GetProductInfo, v1, a1, a2)
            u4 = os.clock()
            u3 = true
            u2 = success and tonumber(err.PriceInRobux) or nil
            u7 = false

            PriceChanged:Fire()
        end)
    end

    return function()
        -- Line: 40
        -- upvalues: u3 (ref), u7 (ref), MarketplaceService (upval), a1 (val), a2 (val), u4 (ref), u2 (ref)
        -- upvalues: PriceChanged (upval)
        if not u3 then
            if not u7 then
                u7 = true
                task.spawn(function()
                    -- Line: 27
                    -- upvalues: MarketplaceService (upval), a1 (upval), a2 (upval), u4 (upval), u3 (upval), u2 (upval)
                    -- upvalues: u7 (upval), PriceChanged (upval)
                    local v1 = a2
                    local success, err = pcall(MarketplaceService.GetProductInfo, MarketplaceService, a1, v1)
                    u4 = os.clock()
                    u3 = true
                    u2 = success and tonumber(err.PriceInRobux) or nil
                    u7 = false

                    PriceChanged:Fire()
                end)
            end

            return "..."
        end

        if 60 <= os.clock() - u4 and not u7 then
            u7 = true
            task.spawn(function()
                -- Line: 27
                -- upvalues: MarketplaceService (upval), a1 (upval), a2 (upval), u4 (upval), u3 (upval), u2 (upval)
                -- upvalues: u7 (upval), PriceChanged (upval)
                local v1 = a2
                local success, err = pcall(MarketplaceService.GetProductInfo, MarketplaceService, a1, v1)
                u4 = os.clock()
                u3 = true
                u2 = success and tonumber(err.PriceInRobux) or nil
                u7 = false

                PriceChanged:Fire()
            end)
        end

        return u2 or "Offsale"
    end
end

local function liveGamePassCost(a1) -- Line: 52; upvalues: MarketplaceService (val), PriceChanged (ref)
    local GamePass = Enum.InfoType.GamePass
    local u2 = nil
    local u3 = false
    local u4 = 0
    local u7 = false

    local function refreshAsync()
        -- Line: 22
        -- upvalues: u7 (ref), MarketplaceService (upval), a1 (val), GamePass (val), u4 (ref), u3 (ref), u2 (ref)
        -- upvalues: PriceChanged (upval)
        if u7 then
            return
        end

        u7 = true
        task.spawn(function()
            -- Line: 27
            -- upvalues: MarketplaceService (upval), a1 (upval), GamePass (upval), u4 (upval), u3 (upval), u2 (upval)
            -- upvalues: u7 (upval), PriceChanged (upval)
            local v1 = GamePass
            local success, err = pcall(MarketplaceService.GetProductInfo, MarketplaceService, a1, v1)
            u4 = os.clock()
            u3 = true
            u2 = success and tonumber(err.PriceInRobux) or nil
            u7 = false

            PriceChanged:Fire()
        end)
    end

    if not u7 then
        u7 = true
        task.spawn(function()
            -- Line: 27
            -- upvalues: MarketplaceService (upval), a1 (val), GamePass (val), u4 (ref), u3 (ref), u2 (ref), u7 (ref)
            -- upvalues: PriceChanged (upval)
            local v1 = MarketplaceService
            local success, err = pcall(MarketplaceService.GetProductInfo, v1, a1, GamePass)
            u4 = os.clock()
            u3 = true
            u2 = success and tonumber(err.PriceInRobux) or nil
            u7 = false

            PriceChanged:Fire()
        end)
    end

    return function()
        -- Line: 40
        -- upvalues: u3 (ref), u7 (ref), MarketplaceService (upval), a1 (val), GamePass (val), u4 (ref), u2 (ref)
        -- upvalues: PriceChanged (upval)
        if not u3 then
            if not u7 then
                u7 = true
                task.spawn(function()
                    -- Line: 27
                    -- upvalues: MarketplaceService (upval), a1 (upval), GamePass (upval), u4 (upval), u3 (upval)
                    -- upvalues: u2 (upval), u7 (upval), PriceChanged (upval)
                    local v1 = GamePass
                    local success, err = pcall(MarketplaceService.GetProductInfo, MarketplaceService, a1, v1)
                    u4 = os.clock()
                    u3 = true
                    u2 = success and tonumber(err.PriceInRobux) or nil
                    u7 = false

                    PriceChanged:Fire()
                end)
            end

            return "..."
        end

        if 60 <= os.clock() - u4 and not u7 then
            u7 = true
            task.spawn(function()
                -- Line: 27
                -- upvalues: MarketplaceService (upval), a1 (upval), GamePass (upval), u4 (upval), u3 (upval)
                -- upvalues: u2 (upval), u7 (upval), PriceChanged (upval)
                local v1 = GamePass
                local success, err = pcall(MarketplaceService.GetProductInfo, MarketplaceService, a1, v1)
                u4 = os.clock()
                u3 = true
                u2 = success and tonumber(err.PriceInRobux) or nil
                u7 = false

                PriceChanged:Fire()
            end)
        end

        return u2 or "Offsale"
    end
end

local function liveDeveloperProductCost(a1) -- Line: 56; upvalues: MarketplaceService (val), PriceChanged (ref)
    local Product = Enum.InfoType.Product
    local u2 = nil
    local u3 = false
    local u4 = 0
    local u7 = false

    local function refreshAsync()
        -- Line: 22
        -- upvalues: u7 (ref), MarketplaceService (upval), a1 (val), Product (val), u4 (ref), u3 (ref), u2 (ref)
        -- upvalues: PriceChanged (upval)
        if u7 then
            return
        end

        u7 = true
        task.spawn(function()
            -- Line: 27
            -- upvalues: MarketplaceService (upval), a1 (upval), Product (upval), u4 (upval), u3 (upval), u2 (upval)
            -- upvalues: u7 (upval), PriceChanged (upval)
            local v1 = Product
            local success, err = pcall(MarketplaceService.GetProductInfo, MarketplaceService, a1, v1)
            u4 = os.clock()
            u3 = true
            u2 = success and tonumber(err.PriceInRobux) or nil
            u7 = false

            PriceChanged:Fire()
        end)
    end

    if not u7 then
        u7 = true
        task.spawn(function()
            -- Line: 27
            -- upvalues: MarketplaceService (upval), a1 (val), Product (val), u4 (ref), u3 (ref), u2 (ref), u7 (ref)
            -- upvalues: PriceChanged (upval)
            local v1 = MarketplaceService
            local success, err = pcall(MarketplaceService.GetProductInfo, v1, a1, Product)
            u4 = os.clock()
            u3 = true
            u2 = success and tonumber(err.PriceInRobux) or nil
            u7 = false

            PriceChanged:Fire()
        end)
    end

    return function()
        -- Line: 40
        -- upvalues: u3 (ref), u7 (ref), MarketplaceService (upval), a1 (val), Product (val), u4 (ref), u2 (ref)
        -- upvalues: PriceChanged (upval)
        if not u3 then
            if not u7 then
                u7 = true
                task.spawn(function()
                    -- Line: 27
                    -- upvalues: MarketplaceService (upval), a1 (upval), Product (upval), u4 (upval), u3 (upval)
                    -- upvalues: u2 (upval), u7 (upval), PriceChanged (upval)
                    local v1 = Product
                    local success, err = pcall(MarketplaceService.GetProductInfo, MarketplaceService, a1, v1)
                    u4 = os.clock()
                    u3 = true
                    u2 = success and tonumber(err.PriceInRobux) or nil
                    u7 = false

                    PriceChanged:Fire()
                end)
            end

            return "..."
        end

        if 60 <= os.clock() - u4 and not u7 then
            u7 = true
            task.spawn(function()
                -- Line: 27
                -- upvalues: MarketplaceService (upval), a1 (upval), Product (upval), u4 (upval), u3 (upval), u2 (upval)
                -- upvalues: u7 (upval), PriceChanged (upval)
                local v1 = Product
                local success, err = pcall(MarketplaceService.GetProductInfo, MarketplaceService, a1, v1)
                u4 = os.clock()
                u3 = true
                u2 = success and tonumber(err.PriceInRobux) or nil
                u7 = false

                PriceChanged:Fire()
            end)
        end

        return u2 or "Offsale"
    end
end

local v2 = {
    Name = "Permanent Wealth Clock",
    DisplayName = "Permanent Wealth Clock",
    PassID = 2092444023,
    PassId = 2092444023,
    Icon = "rbxassetid://107926852712467",
    Description = "Always receive the max Wealth Clock buff and 5 tickets from the Wealth Clock.",
    Subtext = "Max Wealth Clock forever",
    Count = "",
    Order = 2,
}
local GamePass = Enum.InfoType.GamePass
local u35 = nil
local u36 = false
local u37 = 0
local u41 = false
local u39 = 2092444023

local function refreshAsync()
    -- Line: 22
    -- upvalues: u41 (ref), MarketplaceService (val), u39 (val), GamePass (val), u37 (ref), u36 (ref), u35 (ref)
    -- upvalues: PriceChanged (ref)
    if u41 then
        return
    end

    u41 = true
    task.spawn(function()
        -- Line: 27
        -- upvalues: MarketplaceService (upval), u39 (upval), GamePass (upval), u37 (upval), u36 (upval), u35 (upval)
        -- upvalues: u41 (upval), PriceChanged (upval)
        local v1 = GamePass
        local success, err = pcall(MarketplaceService.GetProductInfo, MarketplaceService, u39, v1)
        u37 = os.clock()
        u36 = true
        u35 = success and tonumber(err.PriceInRobux) or nil
        u41 = false

        PriceChanged:Fire()
    end)
end

if not u41 then
    u41 = true
    local spawn = task.spawn
    local u43 = 2092444023

    spawn(function()
        -- Line: 27
        -- upvalues: MarketplaceService (val), u43 (val), GamePass (val), u37 (ref), u36 (ref), u35 (ref), u41 (ref)
        -- upvalues: PriceChanged (ref)
        local success, err = pcall(MarketplaceService.GetProductInfo, MarketplaceService, u43, GamePass)
        u37 = os.clock()
        u36 = true
        u35 = success and tonumber(err.PriceInRobux) or nil
        u41 = false

        PriceChanged:Fire()
    end)
end

local u46 = 2092444023

function v2.Cost()
    -- Line: 40
    -- upvalues: u36 (ref), u41 (ref), MarketplaceService (val), u46 (val), GamePass (val), u37 (ref), u35 (ref)
    -- upvalues: PriceChanged (ref)
    if not u36 then
        if not u41 then
            u41 = true
            task.spawn(function()
                -- Line: 27
                -- upvalues: MarketplaceService (upval), u46 (upval), GamePass (upval), u37 (upval), u36 (upval)
                -- upvalues: u35 (upval), u41 (upval), PriceChanged (upval)
                local v1 = GamePass
                local success, err = pcall(MarketplaceService.GetProductInfo, MarketplaceService, u46, v1)
                u37 = os.clock()
                u36 = true
                u35 = success and tonumber(err.PriceInRobux) or nil
                u41 = false

                PriceChanged:Fire()
            end)
        end

        return "..."
    end

    if 60 <= os.clock() - u37 and not u41 then
        u41 = true
        task.spawn(function()
            -- Line: 27
            -- upvalues: MarketplaceService (upval), u46 (upval), GamePass (upval), u37 (upval), u36 (upval)
            -- upvalues: u35 (upval), u41 (upval), PriceChanged (upval)
            local v1 = GamePass
            local success, err = pcall(MarketplaceService.GetProductInfo, MarketplaceService, u46, v1)
            u37 = os.clock()
            u36 = true
            u35 = success and tonumber(err.PriceInRobux) or nil
            u41 = false

            PriceChanged:Fire()
        end)
    end

    return u35 or "Offsale"
end

v2.Items = {}
v1["Permanent Wealth Clock"] = v2
v2 = {
    Name = "x1.5 Bee Ability Rate",
    DisplayName = "+50% Bee Ability Rate",
    PassID = 2093092038,
    PassId = 2093092038,
    Icon = "rbxassetid://73689821211968",
    Description = "Bees use their abilities 50% more often.",
    Subtext = "+50% Bee Ability Rate",
    Count = "",
    Order = 3,
}
local GamePass_2 = Enum.InfoType.GamePass
local u61 = nil
local u62 = false
local u63 = 0
local u67 = false
local u65 = 2093092038

local function refreshAsync_2()
    -- Line: 22
    -- upvalues: u67 (ref), MarketplaceService (val), u65 (val), GamePass_2 (val), u63 (ref), u62 (ref), u61 (ref)
    -- upvalues: PriceChanged (ref)
    if u67 then
        return
    end

    u67 = true
    task.spawn(function()
        -- Line: 27
        -- upvalues: MarketplaceService (upval), u65 (upval), GamePass_2 (upval), u63 (upval), u62 (upval), u61 (upval)
        -- upvalues: u67 (upval), PriceChanged (upval)
        local v1 = GamePass_2
        local success, err = pcall(MarketplaceService.GetProductInfo, MarketplaceService, u65, v1)
        u63 = os.clock()
        u62 = true
        u61 = success and tonumber(err.PriceInRobux) or nil
        u67 = false

        PriceChanged:Fire()
    end)
end

if not u67 then
    u67 = true
    local spawn_2 = task.spawn
    local u69 = 2093092038

    spawn_2(function()
        -- Line: 27
        -- upvalues: MarketplaceService (val), u69 (val), GamePass_2 (val), u63 (ref), u62 (ref), u61 (ref), u67 (ref)
        -- upvalues: PriceChanged (ref)
        local success, err = pcall(MarketplaceService.GetProductInfo, MarketplaceService, u69, GamePass_2)
        u63 = os.clock()
        u62 = true
        u61 = success and tonumber(err.PriceInRobux) or nil
        u67 = false

        PriceChanged:Fire()
    end)
end

local u72 = 2093092038

function v2.Cost()
    -- Line: 40
    -- upvalues: u62 (ref), u67 (ref), MarketplaceService (val), u72 (val), GamePass_2 (val), u63 (ref), u61 (ref)
    -- upvalues: PriceChanged (ref)
    if not u62 then
        if not u67 then
            u67 = true
            task.spawn(function()
                -- Line: 27
                -- upvalues: MarketplaceService (upval), u72 (upval), GamePass_2 (upval), u63 (upval), u62 (upval)
                -- upvalues: u61 (upval), u67 (upval), PriceChanged (upval)
                local v1 = GamePass_2
                local success, err = pcall(MarketplaceService.GetProductInfo, MarketplaceService, u72, v1)
                u63 = os.clock()
                u62 = true
                u61 = success and tonumber(err.PriceInRobux) or nil
                u67 = false

                PriceChanged:Fire()
            end)
        end

        return "..."
    end

    if 60 <= os.clock() - u63 and not u67 then
        u67 = true
        task.spawn(function()
            -- Line: 27
            -- upvalues: MarketplaceService (upval), u72 (upval), GamePass_2 (upval), u63 (upval), u62 (upval)
            -- upvalues: u61 (upval), u67 (upval), PriceChanged (upval)
            local v1 = GamePass_2
            local success, err = pcall(MarketplaceService.GetProductInfo, MarketplaceService, u72, v1)
            u63 = os.clock()
            u62 = true
            u61 = success and tonumber(err.PriceInRobux) or nil
            u67 = false

            PriceChanged:Fire()
        end)
    end

    return u61 or "Offsale"
end

v2.Items = {}
v1["x1.5 Bee Ability Rate"] = v2
v2 = {
    Name = "Petal Magnet",
    DisplayName = "Petal Magnet",
    PassID = 2093368080,
    PassId = 2093368080,
    Icon = "rbxassetid://136972327154961",
    Description = "Collect bloom petals from anywhere in the same field.",
    Subtext = "Huge bloom petal pickup range",
    Count = "",
    Order = 4,
}
local GamePass_3 = Enum.InfoType.GamePass
local u86 = nil
local u87 = false
local u88 = 0
local u92 = false
local u90 = 2093368080

local function refreshAsync_3()
    -- Line: 22
    -- upvalues: u92 (ref), MarketplaceService (val), u90 (val), GamePass_3 (val), u88 (ref), u87 (ref), u86 (ref)
    -- upvalues: PriceChanged (ref)
    if u92 then
        return
    end

    u92 = true
    task.spawn(function()
        -- Line: 27
        -- upvalues: MarketplaceService (upval), u90 (upval), GamePass_3 (upval), u88 (upval), u87 (upval), u86 (upval)
        -- upvalues: u92 (upval), PriceChanged (upval)
        local v1 = GamePass_3
        local success, err = pcall(MarketplaceService.GetProductInfo, MarketplaceService, u90, v1)
        u88 = os.clock()
        u87 = true
        u86 = success and tonumber(err.PriceInRobux) or nil
        u92 = false

        PriceChanged:Fire()
    end)
end

if not u92 then
    u92 = true
    local spawn_3 = task.spawn
    local u94 = 2093368080

    spawn_3(function()
        -- Line: 27
        -- upvalues: MarketplaceService (val), u94 (val), GamePass_3 (val), u88 (ref), u87 (ref), u86 (ref), u92 (ref)
        -- upvalues: PriceChanged (ref)
        local success, err = pcall(MarketplaceService.GetProductInfo, MarketplaceService, u94, GamePass_3)
        u88 = os.clock()
        u87 = true
        u86 = success and tonumber(err.PriceInRobux) or nil
        u92 = false

        PriceChanged:Fire()
    end)
end

local u97 = 2093368080

function v2.Cost()
    -- Line: 40
    -- upvalues: u87 (ref), u92 (ref), MarketplaceService (val), u97 (val), GamePass_3 (val), u88 (ref), u86 (ref)
    -- upvalues: PriceChanged (ref)
    if not u87 then
        if not u92 then
            u92 = true
            task.spawn(function()
                -- Line: 27
                -- upvalues: MarketplaceService (upval), u97 (upval), GamePass_3 (upval), u88 (upval), u87 (upval)
                -- upvalues: u86 (upval), u92 (upval), PriceChanged (upval)
                local v1 = GamePass_3
                local success, err = pcall(MarketplaceService.GetProductInfo, MarketplaceService, u97, v1)
                u88 = os.clock()
                u87 = true
                u86 = success and tonumber(err.PriceInRobux) or nil
                u92 = false

                PriceChanged:Fire()
            end)
        end

        return "..."
    end

    if 60 <= os.clock() - u88 and not u92 then
        u92 = true
        task.spawn(function()
            -- Line: 27
            -- upvalues: MarketplaceService (upval), u97 (upval), GamePass_3 (upval), u88 (upval), u87 (upval)
            -- upvalues: u86 (upval), u92 (upval), PriceChanged (upval)
            local v1 = GamePass_3
            local success, err = pcall(MarketplaceService.GetProductInfo, MarketplaceService, u97, v1)
            u88 = os.clock()
            u87 = true
            u86 = success and tonumber(err.PriceInRobux) or nil
            u92 = false

            PriceChanged:Fire()
        end)
    end

    return u86 or "Offsale"
end

v2.Items = {}
v1["Petal Magnet"] = v2
v2 = {
    Name = "Half Item Cooldown",
    DisplayName = "Half Item Cooldown",
    PassID = 2092959932,
    PassId = 2092959932,
    Icon = "rbxassetid://84568463110613",
    Description = "Reduces usable item cooldowns by half.",
    Subtext = "-50% Item Cooldowns",
    Count = "",
    Order = 5,
}
local GamePass_4 = Enum.InfoType.GamePass
local u111 = nil
local u112 = false
local u113 = 0
local u117 = false
local u115 = 2092959932

local function refreshAsync_4()
    -- Line: 22
    -- upvalues: u117 (ref), MarketplaceService (val), u115 (val), GamePass_4 (val), u113 (ref), u112 (ref), u111 (ref)
    -- upvalues: PriceChanged (ref)
    if u117 then
        return
    end

    u117 = true
    task.spawn(function()
        -- Line: 27
        -- upvalues: MarketplaceService (upval), u115 (upval), GamePass_4 (upval), u113 (upval), u112 (upval)
        -- upvalues: u111 (upval), u117 (upval), PriceChanged (upval)
        local v1 = GamePass_4
        local success, err = pcall(MarketplaceService.GetProductInfo, MarketplaceService, u115, v1)
        u113 = os.clock()
        u112 = true
        u111 = success and tonumber(err.PriceInRobux) or nil
        u117 = false

        PriceChanged:Fire()
    end)
end

if not u117 then
    u117 = true
    local spawn_4 = task.spawn
    local u119 = 2092959932

    spawn_4(function()
        -- Line: 27
        -- upvalues: MarketplaceService (val), u119 (val), GamePass_4 (val), u113 (ref), u112 (ref), u111 (ref)
        -- upvalues: u117 (ref), PriceChanged (ref)
        local success, err = pcall(MarketplaceService.GetProductInfo, MarketplaceService, u119, GamePass_4)
        u113 = os.clock()
        u112 = true
        u111 = success and tonumber(err.PriceInRobux) or nil
        u117 = false

        PriceChanged:Fire()
    end)
end

local u122 = 2092959932

function v2.Cost()
    -- Line: 40
    -- upvalues: u112 (ref), u117 (ref), MarketplaceService (val), u122 (val), GamePass_4 (val), u113 (ref), u111 (ref)
    -- upvalues: PriceChanged (ref)
    if not u112 then
        if not u117 then
            u117 = true
            task.spawn(function()
                -- Line: 27
                -- upvalues: MarketplaceService (upval), u122 (upval), GamePass_4 (upval), u113 (upval), u112 (upval)
                -- upvalues: u111 (upval), u117 (upval), PriceChanged (upval)
                local v1 = GamePass_4
                local success, err = pcall(MarketplaceService.GetProductInfo, MarketplaceService, u122, v1)
                u113 = os.clock()
                u112 = true
                u111 = success and tonumber(err.PriceInRobux) or nil
                u117 = false

                PriceChanged:Fire()
            end)
        end

        return "..."
    end

    if 60 <= os.clock() - u113 and not u117 then
        u117 = true
        task.spawn(function()
            -- Line: 27
            -- upvalues: MarketplaceService (upval), u122 (upval), GamePass_4 (upval), u113 (upval), u112 (upval)
            -- upvalues: u111 (upval), u117 (upval), PriceChanged (upval)
            local v1 = GamePass_4
            local success, err = pcall(MarketplaceService.GetProductInfo, MarketplaceService, u122, v1)
            u113 = os.clock()
            u112 = true
            u111 = success and tonumber(err.PriceInRobux) or nil
            u117 = false

            PriceChanged:Fire()
        end)
    end

    return u111 or "Offsale"
end

v2.Items = {}
v1["Half Item Cooldown"] = v2
v2 = {
    Name = "x1.5 Digital Bee Dupe Chance",
    DisplayName = "x1.5 Digital Bee Dupe Chance",
    PassID = 2092378038,
    PassId = 2092378038,
    Icon = "rbxassetid://120640826209672",
    Description = "Multiplies Digital Bee's Ability Duplication Chance by 1.5x. If your chance is 0%, it becomes 1%. For example, 20% becomes 30%. This can get crazy when stacking buffs.",
    Subtext = "20% Dupe Chance becomes 30%",
    Count = "",
    Order = 1,
}
local GamePass_5 = Enum.InfoType.GamePass
local u136 = nil
local u137 = false
local u138 = 0
local u142 = false
local u140 = 2092378038

local function refreshAsync_5()
    -- Line: 22
    -- upvalues: u142 (ref), MarketplaceService (val), u140 (val), GamePass_5 (val), u138 (ref), u137 (ref), u136 (ref)
    -- upvalues: PriceChanged (ref)
    if u142 then
        return
    end

    u142 = true
    task.spawn(function()
        -- Line: 27
        -- upvalues: MarketplaceService (upval), u140 (upval), GamePass_5 (upval), u138 (upval), u137 (upval)
        -- upvalues: u136 (upval), u142 (upval), PriceChanged (upval)
        local v1 = GamePass_5
        local success, err = pcall(MarketplaceService.GetProductInfo, MarketplaceService, u140, v1)
        u138 = os.clock()
        u137 = true
        u136 = success and tonumber(err.PriceInRobux) or nil
        u142 = false

        PriceChanged:Fire()
    end)
end

if not u142 then
    u142 = true
    local spawn_5 = task.spawn
    local u144 = 2092378038

    spawn_5(function()
        -- Line: 27
        -- upvalues: MarketplaceService (val), u144 (val), GamePass_5 (val), u138 (ref), u137 (ref), u136 (ref)
        -- upvalues: u142 (ref), PriceChanged (ref)
        local success, err = pcall(MarketplaceService.GetProductInfo, MarketplaceService, u144, GamePass_5)
        u138 = os.clock()
        u137 = true
        u136 = success and tonumber(err.PriceInRobux) or nil
        u142 = false

        PriceChanged:Fire()
    end)
end

local u147 = 2092378038

function v2.Cost()
    -- Line: 40
    -- upvalues: u137 (ref), u142 (ref), MarketplaceService (val), u147 (val), GamePass_5 (val), u138 (ref), u136 (ref)
    -- upvalues: PriceChanged (ref)
    if not u137 then
        if not u142 then
            u142 = true
            task.spawn(function()
                -- Line: 27
                -- upvalues: MarketplaceService (upval), u147 (upval), GamePass_5 (upval), u138 (upval), u137 (upval)
                -- upvalues: u136 (upval), u142 (upval), PriceChanged (upval)
                local v1 = GamePass_5
                local success, err = pcall(MarketplaceService.GetProductInfo, MarketplaceService, u147, v1)
                u138 = os.clock()
                u137 = true
                u136 = success and tonumber(err.PriceInRobux) or nil
                u142 = false

                PriceChanged:Fire()
            end)
        end

        return "..."
    end

    if 60 <= os.clock() - u138 and not u142 then
        u142 = true
        task.spawn(function()
            -- Line: 27
            -- upvalues: MarketplaceService (upval), u147 (upval), GamePass_5 (upval), u138 (upval), u137 (upval)
            -- upvalues: u136 (upval), u142 (upval), PriceChanged (upval)
            local v1 = GamePass_5
            local success, err = pcall(MarketplaceService.GetProductInfo, MarketplaceService, u147, v1)
            u138 = os.clock()
            u137 = true
            u136 = success and tonumber(err.PriceInRobux) or nil
            u142 = false

            PriceChanged:Fire()
        end)
    end

    return u136 or "Offsale"
end

v2.Items = {}
v1["x1.5 Digital Bee Dupe Chance"] = v2
v2 = {
    Name = "-50% Monster Respawn Time",
    DisplayName = "-50% Monster Respawn Time",
    PassID = 2094159975,
    PassId = 2094159975,
    Icon = "rbxassetid://86364097200674",
    Description = "Reduces monster respawn times by 50%. Stacks with your other monster respawn bonuses.",
    Subtext = "Monsters respawn twice as fast",
    Count = "",
    Order = 6,
}
local GamePass_6 = Enum.InfoType.GamePass
local u161 = nil
local u162 = false
local u163 = 0
local u167 = false
local u165 = 2094159975

local function refreshAsync_6()
    -- Line: 22
    -- upvalues: u167 (ref), MarketplaceService (val), u165 (val), GamePass_6 (val), u163 (ref), u162 (ref), u161 (ref)
    -- upvalues: PriceChanged (ref)
    if u167 then
        return
    end

    u167 = true
    task.spawn(function()
        -- Line: 27
        -- upvalues: MarketplaceService (upval), u165 (upval), GamePass_6 (upval), u163 (upval), u162 (upval)
        -- upvalues: u161 (upval), u167 (upval), PriceChanged (upval)
        local v1 = GamePass_6
        local success, err = pcall(MarketplaceService.GetProductInfo, MarketplaceService, u165, v1)
        u163 = os.clock()
        u162 = true
        u161 = success and tonumber(err.PriceInRobux) or nil
        u167 = false

        PriceChanged:Fire()
    end)
end

if not u167 then
    u167 = true
    local spawn_6 = task.spawn
    local u169 = 2094159975

    spawn_6(function()
        -- Line: 27
        -- upvalues: MarketplaceService (val), u169 (val), GamePass_6 (val), u163 (ref), u162 (ref), u161 (ref)
        -- upvalues: u167 (ref), PriceChanged (ref)
        local success, err = pcall(MarketplaceService.GetProductInfo, MarketplaceService, u169, GamePass_6)
        u163 = os.clock()
        u162 = true
        u161 = success and tonumber(err.PriceInRobux) or nil
        u167 = false

        PriceChanged:Fire()
    end)
end

local u172 = 2094159975

function v2.Cost()
    -- Line: 40
    -- upvalues: u162 (ref), u167 (ref), MarketplaceService (val), u172 (val), GamePass_6 (val), u163 (ref), u161 (ref)
    -- upvalues: PriceChanged (ref)
    if not u162 then
        if not u167 then
            u167 = true
            task.spawn(function()
                -- Line: 27
                -- upvalues: MarketplaceService (upval), u172 (upval), GamePass_6 (upval), u163 (upval), u162 (upval)
                -- upvalues: u161 (upval), u167 (upval), PriceChanged (upval)
                local v1 = GamePass_6
                local success, err = pcall(MarketplaceService.GetProductInfo, MarketplaceService, u172, v1)
                u163 = os.clock()
                u162 = true
                u161 = success and tonumber(err.PriceInRobux) or nil
                u167 = false

                PriceChanged:Fire()
            end)
        end

        return "..."
    end

    if 60 <= os.clock() - u163 and not u167 then
        u167 = true
        task.spawn(function()
            -- Line: 27
            -- upvalues: MarketplaceService (upval), u172 (upval), GamePass_6 (upval), u163 (upval), u162 (upval)
            -- upvalues: u161 (upval), u167 (upval), PriceChanged (upval)
            local v1 = GamePass_6
            local success, err = pcall(MarketplaceService.GetProductInfo, MarketplaceService, u172, v1)
            u163 = os.clock()
            u162 = true
            u161 = success and tonumber(err.PriceInRobux) or nil
            u167 = false

            PriceChanged:Fire()
        end)
    end

    return u161 or "Offsale"
end

v2.Items = {}
v1["-50% Monster Respawn Time"] = v2
v2 = {
    Name = "x2 Item Loot",
    DisplayName = "x2 Item Loot",
    PassID = 2094159976,
    PassId = 2094159976,
    Icon = "rbxassetid://137742170586843",
    Description = "Doubles eligible item loot. Does not affect Gifted Eggs, Mythic Eggs, Mythic Jelly, Choose-A-Mythic Eggs, Star Eggs, Star Treats, or Festive Beans.",
    Subtext = "x2 eligible item drops",
    Count = "",
    Order = 7,
}
local GamePass_7 = Enum.InfoType.GamePass
local u186 = nil
local u187 = false
local u188 = 0
local u192 = false
local u190 = 2094159976

local function refreshAsync_7()
    -- Line: 22
    -- upvalues: u192 (ref), MarketplaceService (val), u190 (val), GamePass_7 (val), u188 (ref), u187 (ref), u186 (ref)
    -- upvalues: PriceChanged (ref)
    if u192 then
        return
    end

    u192 = true
    task.spawn(function()
        -- Line: 27
        -- upvalues: MarketplaceService (upval), u190 (upval), GamePass_7 (upval), u188 (upval), u187 (upval)
        -- upvalues: u186 (upval), u192 (upval), PriceChanged (upval)
        local v1 = GamePass_7
        local success, err = pcall(MarketplaceService.GetProductInfo, MarketplaceService, u190, v1)
        u188 = os.clock()
        u187 = true
        u186 = success and tonumber(err.PriceInRobux) or nil
        u192 = false

        PriceChanged:Fire()
    end)
end

if not u192 then
    u192 = true
    local spawn_7 = task.spawn
    local u194 = 2094159976

    spawn_7(function()
        -- Line: 27
        -- upvalues: MarketplaceService (val), u194 (val), GamePass_7 (val), u188 (ref), u187 (ref), u186 (ref)
        -- upvalues: u192 (ref), PriceChanged (ref)
        local success, err = pcall(MarketplaceService.GetProductInfo, MarketplaceService, u194, GamePass_7)
        u188 = os.clock()
        u187 = true
        u186 = success and tonumber(err.PriceInRobux) or nil
        u192 = false

        PriceChanged:Fire()
    end)
end

local u197 = 2094159976

function v2.Cost()
    -- Line: 40
    -- upvalues: u187 (ref), u192 (ref), MarketplaceService (val), u197 (val), GamePass_7 (val), u188 (ref), u186 (ref)
    -- upvalues: PriceChanged (ref)
    if not u187 then
        if not u192 then
            u192 = true
            task.spawn(function()
                -- Line: 27
                -- upvalues: MarketplaceService (upval), u197 (upval), GamePass_7 (upval), u188 (upval), u187 (upval)
                -- upvalues: u186 (upval), u192 (upval), PriceChanged (upval)
                local v1 = GamePass_7
                local success, err = pcall(MarketplaceService.GetProductInfo, MarketplaceService, u197, v1)
                u188 = os.clock()
                u187 = true
                u186 = success and tonumber(err.PriceInRobux) or nil
                u192 = false

                PriceChanged:Fire()
            end)
        end

        return "..."
    end

    if 60 <= os.clock() - u188 and not u192 then
        u192 = true
        task.spawn(function()
            -- Line: 27
            -- upvalues: MarketplaceService (upval), u197 (upval), GamePass_7 (upval), u188 (upval), u187 (upval)
            -- upvalues: u186 (upval), u192 (upval), PriceChanged (upval)
            local v1 = GamePass_7
            local success, err = pcall(MarketplaceService.GetProductInfo, MarketplaceService, u197, v1)
            u188 = os.clock()
            u187 = true
            u186 = success and tonumber(err.PriceInRobux) or nil
            u192 = false

            PriceChanged:Fire()
        end)
    end

    return u186 or "Offsale"
end

v2.Items = {}
v1["x2 Item Loot"] = v2
v2 = {
    Name = "50% Instant Conversion",
    DisplayName = "50% Instant Conversion",
    PassID = 2093700488,
    PassId = 2093700488,
    Icon = "rbxassetid://126694455217915",
    Description = "50% of the pollen you collect is instantly converted to honey. Stacks with your other instant conversion bonuses.",
    Subtext = "+50% Instant Conversion",
    Count = "",
    Order = 7.5,
}
local GamePass_8 = Enum.InfoType.GamePass
local u211 = nil
local u212 = false
local u213 = 0
local u217 = false
local u215 = 2093700488

local function refreshAsync_8()
    -- Line: 22
    -- upvalues: u217 (ref), MarketplaceService (val), u215 (val), GamePass_8 (val), u213 (ref), u212 (ref), u211 (ref)
    -- upvalues: PriceChanged (ref)
    if u217 then
        return
    end

    u217 = true
    task.spawn(function()
        -- Line: 27
        -- upvalues: MarketplaceService (upval), u215 (upval), GamePass_8 (upval), u213 (upval), u212 (upval)
        -- upvalues: u211 (upval), u217 (upval), PriceChanged (upval)
        local v1 = GamePass_8
        local success, err = pcall(MarketplaceService.GetProductInfo, MarketplaceService, u215, v1)
        u213 = os.clock()
        u212 = true
        u211 = success and tonumber(err.PriceInRobux) or nil
        u217 = false

        PriceChanged:Fire()
    end)
end

if not u217 then
    u217 = true
    local spawn_8 = task.spawn
    local u219 = 2093700488

    spawn_8(function()
        -- Line: 27
        -- upvalues: MarketplaceService (val), u219 (val), GamePass_8 (val), u213 (ref), u212 (ref), u211 (ref)
        -- upvalues: u217 (ref), PriceChanged (ref)
        local success, err = pcall(MarketplaceService.GetProductInfo, MarketplaceService, u219, GamePass_8)
        u213 = os.clock()
        u212 = true
        u211 = success and tonumber(err.PriceInRobux) or nil
        u217 = false

        PriceChanged:Fire()
    end)
end

local u222 = 2093700488

function v2.Cost()
    -- Line: 40
    -- upvalues: u212 (ref), u217 (ref), MarketplaceService (val), u222 (val), GamePass_8 (val), u213 (ref), u211 (ref)
    -- upvalues: PriceChanged (ref)
    if not u212 then
        if not u217 then
            u217 = true
            task.spawn(function()
                -- Line: 27
                -- upvalues: MarketplaceService (upval), u222 (upval), GamePass_8 (upval), u213 (upval), u212 (upval)
                -- upvalues: u211 (upval), u217 (upval), PriceChanged (upval)
                local v1 = GamePass_8
                local success, err = pcall(MarketplaceService.GetProductInfo, MarketplaceService, u222, v1)
                u213 = os.clock()
                u212 = true
                u211 = success and tonumber(err.PriceInRobux) or nil
                u217 = false

                PriceChanged:Fire()
            end)
        end

        return "..."
    end

    if 60 <= os.clock() - u213 and not u217 then
        u217 = true
        task.spawn(function()
            -- Line: 27
            -- upvalues: MarketplaceService (upval), u222 (upval), GamePass_8 (upval), u213 (upval), u212 (upval)
            -- upvalues: u211 (upval), u217 (upval), PriceChanged (upval)
            local v1 = GamePass_8
            local success, err = pcall(MarketplaceService.GetProductInfo, MarketplaceService, u222, v1)
            u213 = os.clock()
            u212 = true
            u211 = success and tonumber(err.PriceInRobux) or nil
            u217 = false

            PriceChanged:Fire()
        end)
    end

    return u211 or "Offsale"
end

v2.Items = {}
v1["50% Instant Conversion"] = v2
v2 = {
    Name = "Auto Coconut Combo",
    DisplayName = "Auto Coconut Combo",
    PassID = 2099767451,
    PassId = 2099767451,
    Icon = "rbxassetid://121860399592435",
    Description = "Your Combo Coconuts are always caught while you stay in a field.",
    Subtext = "Combo Coconuts never miss",
    Count = "",
    Order = 9,
}
local GamePass_9 = Enum.InfoType.GamePass
local u236 = nil
local u237 = false
local u238 = 0
local u242 = false
local u240 = 2099767451

local function refreshAsync_9()
    -- Line: 22
    -- upvalues: u242 (ref), MarketplaceService (val), u240 (val), GamePass_9 (val), u238 (ref), u237 (ref), u236 (ref)
    -- upvalues: PriceChanged (ref)
    if u242 then
        return
    end

    u242 = true
    task.spawn(function()
        -- Line: 27
        -- upvalues: MarketplaceService (upval), u240 (upval), GamePass_9 (upval), u238 (upval), u237 (upval)
        -- upvalues: u236 (upval), u242 (upval), PriceChanged (upval)
        local v1 = GamePass_9
        local success, err = pcall(MarketplaceService.GetProductInfo, MarketplaceService, u240, v1)
        u238 = os.clock()
        u237 = true
        u236 = success and tonumber(err.PriceInRobux) or nil
        u242 = false

        PriceChanged:Fire()
    end)
end

if not u242 then
    u242 = true
    local spawn_9 = task.spawn
    local u244 = 2099767451

    spawn_9(function()
        -- Line: 27
        -- upvalues: MarketplaceService (val), u244 (val), GamePass_9 (val), u238 (ref), u237 (ref), u236 (ref)
        -- upvalues: u242 (ref), PriceChanged (ref)
        local success, err = pcall(MarketplaceService.GetProductInfo, MarketplaceService, u244, GamePass_9)
        u238 = os.clock()
        u237 = true
        u236 = success and tonumber(err.PriceInRobux) or nil
        u242 = false

        PriceChanged:Fire()
    end)
end

local u247 = 2099767451

function v2.Cost()
    -- Line: 40
    -- upvalues: u237 (ref), u242 (ref), MarketplaceService (val), u247 (val), GamePass_9 (val), u238 (ref), u236 (ref)
    -- upvalues: PriceChanged (ref)
    if not u237 then
        if not u242 then
            u242 = true
            task.spawn(function()
                -- Line: 27
                -- upvalues: MarketplaceService (upval), u247 (upval), GamePass_9 (upval), u238 (upval), u237 (upval)
                -- upvalues: u236 (upval), u242 (upval), PriceChanged (upval)
                local v1 = GamePass_9
                local success, err = pcall(MarketplaceService.GetProductInfo, MarketplaceService, u247, v1)
                u238 = os.clock()
                u237 = true
                u236 = success and tonumber(err.PriceInRobux) or nil
                u242 = false

                PriceChanged:Fire()
            end)
        end

        return "..."
    end

    if 60 <= os.clock() - u238 and not u242 then
        u242 = true
        task.spawn(function()
            -- Line: 27
            -- upvalues: MarketplaceService (upval), u247 (upval), GamePass_9 (upval), u238 (upval), u237 (upval)
            -- upvalues: u236 (upval), u242 (upval), PriceChanged (upval)
            local v1 = GamePass_9
            local success, err = pcall(MarketplaceService.GetProductInfo, MarketplaceService, u247, v1)
            u238 = os.clock()
            u237 = true
            u236 = success and tonumber(err.PriceInRobux) or nil
            u242 = false

            PriceChanged:Fire()
        end)
    end

    return u236 or "Offsale"
end

v2.Items = {}
v1["Auto Coconut Combo"] = v2
v1["Max Puffshroom Blessing"] = {
    Name = "Max Puffshroom Blessing",
    DisplayName = "Max Puffshroom Blessing",
    Cost = 5,
    MainProductID = 2093956060,
    VanillaProductID = 2093956060,
    RebirthProductID = 2093956060,
    Icon = "rbxassetid://15460474729",
    Description = "Grants max Puffshroom Blessing stacks for the full 3 hour time limit.",
    Subtext = "Max stacks for 3 hours",
    Count = "",
    Order = 8,
    Items = {},
}
v1["Max Festive Nymph Blessing"] = {
    Name = "Max Festive Nymph Blessing",
    DisplayName = "Max Festive Nymph Blessing",
    Cost = 7,
    MainProductID = 2093434027,
    VanillaProductID = 2093434027,
    RebirthProductID = 2093434027,
    Icon = "rbxassetid://6299503651",
    Description = "Grants max Festive Nymph Blessing stacks for the full 8 hour time limit.",
    Subtext = "Max stacks for 8 hours",
    Count = "",
    Order = 9,
    Items = {},
}
v1["Max Robo Party Blessing"] = {
    Name = "Max Robo Party Blessing",
    DisplayName = "Max Robo Party Blessing",
    Cost = 9,
    MainProductID = 2093968059,
    VanillaProductID = 2093968059,
    RebirthProductID = 2093968059,
    Icon = "rbxassetid://12922462485",
    Description = "Grants max Robo Party Blessing stacks for the full 1 hour time limit.",
    Subtext = "Max stacks for 1 hour",
    Count = "",
    Order = 10,
    Items = {},
}

return v1