--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Client.Systems.ClientStatCache
-- Decompile time: 6.86 ms

local stateData
local u0 = {}
local Events = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Network")):WaitForChild("Events"))
local StatTools = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("StatTools"))
local EconomyNumber = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Utils")):WaitForChild("Utils").EconomyNumber)
local u59 = nil
local u60 = nil
local u61 = nil
local u62 = false
local u63 = {}
local PerfDebug = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("PerfDebug"))

PerfDebug.StartLoop()

local u88 = setmetatable(
    {},
    {__mode = "k"}
)
local u89 = 0
local u90 = false

local function perfEnabled() -- Line: 17
    return workspace:GetAttribute("PerfDebugEnabled") == true
end

local function sanitizePerfLabel(a1) -- Line: 21
    return string.gsub(tostring(a1 or "Subscriber"), "[^%w_%.%-]", "_")
end

local function runRefreshCallback(a1, a2, a3, a4) -- Line: 26; upvalues: u88 (val), PerfDebug (val)
    task.spawn(function()
        -- Line: 27
        -- upvalues: a1 (val), a2 (val), a3 (val), u88 (upval), a4 (val), PerfDebug (upval)
        local v1 = os.clock()
        a1(a2, a3)

        local v2 = workspace:GetAttribute("PerfDebugEnabled") == true

        if v2 then
            v2 = u88[a1] or "Subscriber" .. tostring(a4 or 0)
            PerfDebug.Time("ClientStatCache.RefreshSubscriber." .. string.gsub(tostring(v2 or "Subscriber"), "[^%w_%.%-]", "_"), v1)
        end
    end)
end

function stateData(a1, a2, a3) -- Line: 37; upvalues: stateData (val)
    local v1

    if a1 == a2 then
        return true
    end

    local v2 = type(a1)

    if v2 ~= type(a2) or v2 ~= "table" then
        return false
    end

    if not a3 then
        v2 = getmetatable(a1)

        if v2 and v2.__eq then
            return a1 == a2
        end
    end

    local v3 = {}

    for k, v in pairs(a1) do
        v1 = a2[k]

        if v1 ~= nil and stateData(v, v1, a3) ~= false then
            v3[k] = true
            continue
        end

        return false
    end

    for k2, i in pairs(a2) do
        if not v3[k2] then
            return false
        end
    end

    return true
end

function u0.Update(a1, a2)
    -- Line: 70
    -- upvalues: u59 (ref), u62 (ref), Events (val), u0 (val), u60 (ref), StatTools (val)
    if u59 ~= nil and a2 ~= nil then
        local v1 = Events.ClientCall("RetrievePlayerStat", a2)
        u0:Set(a2, v1)

        return v1
    end

    if u62 then
        while u62 do
            task.wait()
        end

        return u59
    end

    u62 = true
    u59 = Events.ClientCall("RetrievePlayerStats")

    if u59 then
        u59.ServerSide = nil
        u0:FullReset(u59)
    end

    u62 = false
    u60 = tick()

    if a2 then
        return StatTools.Get(u59, a2)
    end

    return u59
end

function u0.UpdateIfOlderThan(a1, a2) -- Line: 99; upvalues: u60 (ref), u0 (val), u59 (ref)
    if u60 == nil or a2 <= tick() - u60 then
        return u0:Update()
    end

    return u59
end

function u0.SpawnBufferedUpdate(a1, a2) -- Line: 109; upvalues: u60 (ref), u0 (val)
    local u3 = if a2 ~= nil then a2 else 60
    local u5 = u3 - 0.1

    task.spawn(function() -- Line: 113; upvalues: u60 (upval), u0 (upval), u5 (val), u3 (val)
        local dispatch = 0

        while true do
            if dispatch < 2 then
                if dispatch < 1 then
                    dispatch = if u60 ~= nil then 2 else 1
                else
                    u0:Update()

                    dispatch = 2
                end
            elseif dispatch < 3 then
                dispatch = if tick() - u60 < u5 then 4 else 3
            else
                if dispatch < 4 then
                    u0:Update()
                    wait(u3)
                else
                    wait(u3 - upgradeData)
                end

                dispatch = 2
            end
        end
    end)
end

function u0.Get(a1, a2) -- Line: 131; upvalues: u59 (ref), u0 (val), StatTools (val)
    if u59 == nil then
        u0:Update(nil)
    end

    if a2 == nil then
        return u59
    end

    return (StatTools.Get(u59, a2))
end

function u0.Peek(a1, a2) -- Line: 143; upvalues: u59 (ref), StatTools (val)
    if a2 == nil then
        return u59
    end

    if u59 then
        return StatTools.Get(u59, a2)
    end

    return nil
end

function u0.WaitUntilLoad() -- Line: 153; upvalues: u0 (val)
    local v1 = u0:Get()

    while v1 == nil do
        task.wait()

        v1 = u0:Get()
    end

    return v1
end

function u0.YieldUntilLoaded(a1) -- Line: 162
end

local function clearExactNumbersForPath(a1) -- Line: 163; upvalues: u59 (ref), EconomyNumber (val)
    local v1 = u59

    if type(v1) == "table" and type(u59.ExactNumbers) == "table" and a1 ~= nil then
        local v2
        local v3 = EconomyNumber.PathKey(a1)
        v1 = v3 .. "."

        for k in pairs(u59.ExactNumbers) do
            if k == v3 then
                u59.ExactNumbers[k] = nil
            else
                v2 = #v1

                if string.sub(k, 1, v2) == v1 then
                    u59.ExactNumbers[k] = nil
                end
            end
        end
    end
end

function u0.Set(a1, a2, a3) -- Line: 176; upvalues: u59 (ref), clearExactNumbersForPath (val)
    local v1

    if a2 == nil then
        u59 = a3
        return
    end

    if type(a2) == "string" then
        if u59 == nil then
            return
        end

        clearExactNumbersForPath(a2)

        u59[a2] = a3

        return
    end

    clearExactNumbersForPath(a2)

    local v2 = u59
    local v3 = #a2
    local v4 = 1
    local v5, v6 = a2, a3

    while v4 < v3 do
        v1 = v2[v5[v4]]

        if type(v1) ~= "table" then
            v2[v5[v4]] = {}
        end

        v4 = v4 + 1
        v2 = v1
    end

    v2[v5[#v5]] = v6
end

function u0.Encode(a1, a2) -- Line: 204; upvalues: u59 (ref)
    local v1 = a2 or u59

    if not v1 then
        return ""
    end

    return ((game:GetService("HttpService")):JSONEncode(v1))
end

function u0.Print(a1) -- Line: 209; upvalues: u0 (val)
    print(u0:Encode())
end

function u0.OnFullReset(a1, a2, a3) -- Line: 213; upvalues: u63 (val), u88 (val)
    table.insert(u63, a2)

    u88[a2] = a3 or "FullReset" .. tostring(#u63)
end

function u0.OnRefresh(a1, a2, a3) -- Line: 218; upvalues: u63 (val), u88 (val)
    table.insert(u63, a2)

    u88[a2] = a3 or "Refresh" .. tostring(#u63)
end

function u0.FullReset(a1, a2) -- Line: 223; upvalues: u59 (ref), u0 (val), u63 (val), u88 (val), PerfDebug (val)
    local spawn

    if not a2 then
        u0:Update(nil)
    else
        u59 = a2
    end

    for i, v in ipairs(u63) do
        local u19 = u59
        spawn = task.spawn
        local u21 = "FullReset"

        spawn(function() -- Line: 27; upvalues: v (val), u19 (val), u21 (val), u88 (upval), i (val), PerfDebug (upval)
            local v1 = os.clock()
            v(u19, u21)

            local v2 = workspace:GetAttribute("PerfDebugEnabled") == true

            if v2 then
                v2 = u88[v] or "Subscriber" .. tostring(i or 0)
                PerfDebug.Time("ClientStatCache.RefreshSubscriber." .. string.gsub(tostring(v2 or "Subscriber"), "[^%w_%.%-]", "_"), v1)
            end
        end)
    end
end

local function runPostRefreshCallbacks(a1) -- Line: 234; upvalues: u59 (ref), PerfDebug (val), u63 (val), u88 (val)
    if u59 then
        if workspace:GetAttribute("PerfDebugEnabled") == true then
            PerfDebug.Inc("ClientStatCache.DoPostRefreshCalls." .. string.gsub(tostring(a1 or "Subscriber"), "[^%w_%.%-]", "_"))
        end

        for i, v in ipairs(u63) do
            local u39 = u59
            task.spawn(function()
                -- Line: 27
                -- upvalues: v (val), u39 (val), a1 (val), u88 (upval), i (val), PerfDebug (upval)
                local v1 = os.clock()
                v(u39, a1)

                local v2 = workspace:GetAttribute("PerfDebugEnabled") == true

                if v2 then
                    v2 = u88[v] or "Subscriber" .. tostring(i or 0)
                    PerfDebug.Time("ClientStatCache.RefreshSubscriber." .. string.gsub(tostring(v2 or "Subscriber"), "[^%w_%.%-]", "_"), v1)
                end
            end)
        end
    end
end

function u0.DoPostRefreshCalls(a1, a2) -- Line: 245; upvalues: u89 (ref), u90 (ref), runPostRefreshCallbacks (val)
    if type(a1) == "string" and a2 == nil then
        a2 = a1
    end

    local u7 = a2 or "PostRefresh"

    if u7 == "PostRefresh" then
        local v1 = os.clock()

        if v1 < u89 then
            if not u90 then
                u90 = true
                task.delay(
                    math.max(0.01, u89 - v1),
                    function()
                        -- Line: 256
                        -- upvalues: u90 (upval), u89 (upval), runPostRefreshCallbacks (upval), u7 (ref)
                        u90 = false
                        u89 = os.clock() + 0.15

                        runPostRefreshCallbacks(u7)
                    end
                )
            end

            return
        end

        u89 = v1 + 0.15
    end

    runPostRefreshCallbacks(u7)
end

function u0.Validate(a1) -- Line: 269
end

local function clientStatCacheModule7(a1, a2) -- Line: 270
    local v1 = not (type(a2) ~= "string") and {a2} or a2
    local v2 = #v1
    local v3 = 1

    while v3 < v2 do
        a1 = a1[v1[v3]]

        if a1 == nil then
            return 0
        end

        v3 = v3 + 1
    end

    return a1[v1[v2]] or 0
end

function u0.GetIntervalBackups() -- Line: 283; upvalues: u61 (ref), Events (val)
    if u61 then
        return u61
    end

    Events.ClientListen(
        "EpochIntervalBackupUpdate",
        function(a1) -- Line: 288; upvalues: u61 (upval)
            u61 = a1
        end
    )

    u61 = Events.ClientCall("RetrievePlayerStatsIntervalBackups")

    if not u61 then
        u61 = {}
    end

    return u61
end

function u0.ReloadIntervalBackups() -- Line: 296; upvalues: u61 (ref), Events (val)
    u61 = Events.ClientCall("RetrievePlayerStatsIntervalBackups")
end

function u0.GetIntervalBackup(a1) -- Line: 300; upvalues: u0 (val)
    local v1 = u0.GetIntervalBackups()

    if not v1 then
        return {Totals = {}}, nil
    end

    local v2 = v1[a1]

    if v2 then
        return v2.Stats, v2.ID
    end

    return {Totals = {}}, nil
end

local function totalPathFromKey(a1) -- Line: 311
    local v1 = {"Totals"}

    if type(a1) == "string" then
        v1[#v1 + 1] = a1
        return v1
    end

    if type(a1) == "table" then
        for i, v in ipairs(a1) do
            v1[#v1 + 1] = v
        end
    end

    return v1
end

function u0.GetDailyTotal(a1, a2)
    -- Line: 323
    -- upvalues: u0 (val), clientStatCacheModule7 (val), totalPathFromKey (val), EconomyNumber (val)
    local v1 = u0:Get()

    if v1 and v1.Totals then
        local Day = u0.GetIntervalBackup("Day")
        local Totals = Day and Day.Totals or {}
        local v2 = clientStatCacheModule7(v1.Totals, a2)
        local v3 = clientStatCacheModule7(Totals, a2)
        local v4 = totalPathFromKey(a2)
        v3 = EconomyNumber.Subtract(EconomyNumber.GetExact(v1, v4, v2), Day and EconomyNumber.GetExact(Day, v4, v3) or v3)

        if (EconomyNumber.Compare(v3, 0)) < 0 then
            return 0
        end

        return v3
    end

    return 0
end

if game:GetService("RunService"):IsClient() then
    local function runTradeRefreshStep(a1, a2) -- Line: 342
        local success, err = pcall(a2)

        if not success then
            warn("[ClientStatCache] Trade inventory refresh " .. a1 .. " failed:", err)
        end
    end

    Events.ClientListen(
        "TradeInventoryRefresh",
        function(a1) -- Line: 349; upvalues: u0 (val)
            if type(a1) ~= "table" then
                return
            end

            local u7 = u0:Get()

            if type(u7) ~= "table" then
                return
            end

            if a1.Stickers ~= nil then
                u0:Set("Stickers", a1.Stickers)
            end

            if a1.Beequips ~= nil then
                u0:Set("Beequips", a1.Beequips)
            end

            if a1.Honeycomb ~= nil then
                u0:Set("Honeycomb", a1.Honeycomb)
            end

            if a1.BeeAuras ~= nil then
                u0:Set("BeeAuras", a1.BeeAuras)
            end

            if a1.TotalsStickers ~= nil then
                if type(u7.Totals) ~= "table" then
                    u7.Totals = {}
                end

                u0:Set(
                    {"Totals", "Stickers"},
                    a1.TotalsStickers
                )
            end

            local success, err = pcall(function() -- Line: 377; upvalues: u7 (val)
                require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Cosmetics")):WaitForChild("Stickers")).InitializePlayerStatClasses(u7)
            end)

            if not success then
                warn("[ClientStatCache] Trade inventory refresh sticker classes failed:", err)
            end

            local success_2, err_2 = pcall(function() -- Line: 380; upvalues: u7 (val)
                require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Equipment")):WaitForChild("Beequips")).InitializePlayerStatClasses(u7)
            end)

            if not success_2 then
                warn("[ClientStatCache] Trade inventory refresh beequip classes failed:", err_2)
            end

            u0.DoPostRefreshCalls("TradeCompleted")

            if a1.UpdateBeequipHiveView then
                local success_3, err_3 = pcall(function() -- Line: 386
                    require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Equipment")):WaitForChild("Beequips").BeequipHiveView).Update(true, false)
                    require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").BeeInspector).UpdateStatBoxToActiveSlot()
                end)

                if not success_3 then
                    warn("[ClientStatCache] Trade inventory refresh hive view failed:", err_3)
                end
            end

            local success_4, err_4 = pcall(function() -- Line: 391
                require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").BeequipMenus.BeequipMenuManager).UpdateAll()
            end)

            if not success_4 then
                warn("[ClientStatCache] Trade inventory refresh beequip menus failed:", err_4)
            end

            local success_5, err_5 = pcall(function() -- Line: 394
                require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").StickerMenus.StickerBookMenu).FullUpdate()
            end)

            if not success_5 then
                warn("[ClientStatCache] Trade inventory refresh sticker book failed:", err_5)
            end

            local success_6, err_6 = pcall(function() -- Line: 397
                require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").BeeAuraMenu).Update()
            end)

            if not success_6 then
                warn("[ClientStatCache] Trade inventory refresh aura menus failed:", err_6)
            end

            local success_7, err_7 = pcall(function() -- Line: 400
                local QuestMenu = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").QuestMenu)

                if QuestMenu.MarkDirty then
                    QuestMenu.MarkDirty()
                end

                if QuestMenu.IsOpen and QuestMenu.IsOpen() then
                    QuestMenu.Update()
                end
            end)

            if not success_7 then
                warn("[ClientStatCache] Trade inventory refresh quest menu failed:", err_7)
            end

            local success_8, err_8 = pcall(function() -- Line: 409
                local TradeGui = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").TradeGui)
                TradeGui.UpdateTradableInventory("Beequip")
                TradeGui.UpdateTradableInventory("Sticker")
                TradeGui.UpdateTradableInventory("Aura")
            end)

            if not success_8 then
                warn("[ClientStatCache] Trade inventory refresh trade inventory failed:", err_8)
            end
        end
    )

    local function syncRoboChallenges(a1) -- Line: 419; upvalues: u0 (val)
        if type(a1) ~= "table" then
            return
        end

        local v1 = u0:Get()

        if not v1 then
            return
        end

        v1.RoboChallenges = a1
        u0.DoPostRefreshCalls()
    end

    Events.ClientListen(
        "RoboBearBeeSelect",
        function(a1, a2) -- Line: 431; upvalues: u0 (val)
            if type(a2) ~= "table" then
                return
            end

            local v1 = u0:Get()

            if not v1 then
                return
            end

            v1.RoboChallenges = a2
            u0.DoPostRefreshCalls()
        end
    )

    Events.ClientListen(
        "RoboBearUpgradeSelect",
        function(a1, a2) -- Line: 434; upvalues: u0 (val)
            if type(a2) ~= "table" then
                return
            end

            local v1 = u0:Get()

            if not v1 then
                return
            end

            v1.RoboChallenges = a2
            u0.DoPostRefreshCalls()
        end
    )

    Events.ClientListen(
        "RoboBearQuestSelect",
        function(a1, a2, a3) -- Line: 437; upvalues: u0 (val)
            if type(a3) ~= "table" then
                return
            end

            local v1 = u0:Get()

            if not v1 then
                return
            end

            v1.RoboChallenges = a3
            u0.DoPostRefreshCalls()
        end
    )

    Events.ClientListen(
        "RoboBearRoundStart",
        function(a1) -- Line: 440; upvalues: u0 (val)
            if type(a1) ~= "table" then
                return
            end

            local v1 = u0:Get()

            if not v1 then
                return
            end

            v1.RoboChallenges = a1
            u0.DoPostRefreshCalls()
        end
    )

    Events.ClientListen(
        "RoboBearRoundEnd",
        function(a1) -- Line: 443; upvalues: u0 (val)
            if type(a1) ~= "table" then
                return
            end

            local v1 = u0:Get()

            if not v1 then
                return
            end

            v1.RoboChallenges = a1
            u0.DoPostRefreshCalls()
        end
    )

    Events.ClientListen(
        "RoboBearChallengeEnd",
        function(a1) -- Line: 446; upvalues: u0 (val)
            if type(a1) ~= "table" then
                return
            end

            local v1 = u0:Get()

            if not v1 then
                return
            end

            v1.RoboChallenges = a1
            u0.DoPostRefreshCalls()
        end
    )
end

return u0