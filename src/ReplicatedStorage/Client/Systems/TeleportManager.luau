--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Client.Systems.TeleportManager
-- Decompile time: 1.81 ms

local v1
local TeleportService = game:GetService("TeleportService")
local u107 = {
    ["601130232"] = {
        Main = 114529519679270,
        ["Hive Hub"] = 15579077077,
        ["Classic Minigame"] = 17579225831,
        ["Retro Challenge Lobby"] = 134533991363994,
    },
    ["644059407"] = {
        Main = 1711225832,
        ["Hive Hub"] = 15476489646,
        ["Classic Minigame"] = 17506526270,
        ["Retro Challenge Lobby"] = 134533991363994,
    },
    ["1285891599"] = {
        Main = 3700201215,
        ["Hive Hub"] = 15571389450,
        ["Classic Minigame"] = 17582544260,
        ["Retro Challenge Lobby"] = 134533991363994,
    },
    ["1354624888"] = {
        Main = 4079902982,
        ["Hive Hub"] = 15679230881,
        ["Classic Minigame"] = 17584373364,
        ["Retro Challenge Lobby"] = 134533991363994,
    },
    ["1289954547"] = {
        Main = 3719762683,
        ["Hive Hub"] = 15763567572,
        ["Classic Minigame"] = 17584365319,
        ["Retro Challenge Lobby"] = 134533991363994,
    },
    ["1595763241"] = {Main = 4761362334},
    ["10262684221"] = {
        Main = 88741585229206,
        ["Classic Minigame"] = 86676878666920,
        ["Retro Challenge Lobby"] = 134533991363994,
    },
    ["10594027596"] = {
        Main = 80360818830403,
        ["Hive Hub"] = 116187258895983,
        ["Classic Minigame"] = 86676878666920,
        ["Retro Challenge Lobby"] = 134533991363994,
    },
}
local u108 = {}
local u109 = {}
local u110 = {}
local u111 = {}
local u112 = {
    ["601130232"] = "Release",
    ["644059407"] = "Buzz",
    ["1285891599"] = "Buzztest2",
    ["1354624888"] = "Test Group",
    ["1289954547"] = "Public Test Realm",
    ["1595763241"] = "Roblox Test Place",
    ["10262684221"] = "Bss Rewritten Test",
    ["10594027596"] = "Bss Rewritten",
}

for k, v in pairs(u107) do
    for k2, i in pairs(v) do
        v1 = tostring(i)
        u108[v1] = k
        u109[v1] = k2
    end
end

local v2 = tostring(134533991363994)
u108[v2] = "10594027596"
u109[v2] = "Retro Challenge Lobby"

function u110.GetPlaceType() -- Line: 78; upvalues: u109 (val)
    return u109[tostring(game.PlaceId)] or "Main"
end

function u110.CheckExperienceWhitelist(a1) -- Line: 84; upvalues: u111 (val), u110 (val)
    local v1 = u111[u110.GetExperienceName()]

    if not v1 then
        return true
    end

    local v2 = v1[tostring(a1.UserId)]
    print("userId", a1.UserId, "whitelist", u111)

    if not v2 then
        a1:Kick("You do not have permissions to access this experience")
    end

    return v2
end

function u110.GetExperiencePlaceMap() -- Line: 98; upvalues: u107 (val), u108 (val)
    return u107[u108[tostring(game.PlaceId)]]
end

function u110.GetExperienceID() -- Line: 103; upvalues: u108 (val)
    return (tonumber(u108[(tostring(game.PlaceId))]))
end

function u110.GetExperienceName() -- Line: 109; upvalues: u112 (val), u108 (val)
    return u112[u108[tostring(game.PlaceId)]]
end

function u110.GetPlaceTypeID(a1) -- Line: 114; upvalues: u110 (val)
    return u110.GetExperiencePlaceMap()[a1]
end

local u84 = {}

local function sendTeleportTransition(a1, a2, ...) -- Line: 120
    local u4 = table.pack(...)
    pcall(function() -- Line: 122; upvalues: a1 (val), a2 (val), u4 (val)
        (require(((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Network")):WaitForChild("Events")))).ServerCall(a1, a2, table.unpack(u4, 1, u4.n))
    end)
end

local function cancelTeleportTransition(a1) -- Line: 127; upvalues: sendTeleportTransition (val)
    if a1 and a1.Parent then
        sendTeleportTransition("TeleportingToPlaceCancelled", a1)
    end
end

TeleportService.TeleportInitFailed:Connect(function(a1)
    -- Line: 133
    -- upvalues: u84 (val), sendTeleportTransition (val)
    if u84[a1] then
        u84[a1] = nil

        if a1 and a1.Parent then
            sendTeleportTransition("TeleportingToPlaceCancelled", a1)
        end
    end
end)

function u110.TeleportPlayer(a1, a2, a3)
    -- Line: 140
    -- upvalues: u84 (val), u110 (val), sendTeleportTransition (val), TeleportService (val)
    local v1 = require(game.ServerStorage.PlayerDataManager).GetStats(a1)

    if not v1 then
        return false
    end

    if u84[a1] then
        return
    end

    local u17 = a3

    if not u17 then
        u17 = u110.GetExperiencePlaceMap()[a2]
    end

    sendTeleportTransition("TeleportingToPlace", a1, a2, u17)

    local LiveSession = v1.LiveSession
    print("trying to teleport player")

    u84[a1] = true
    task.spawn(function()
        -- Line: 158
        -- upvalues: a1 (val), TeleportService (upval), u17 (val), sendTeleportTransition (upval), u84 (upval)
        local err, success
        wait(3)

        local v1 = 20

        while v1 > 0 do
            if not a1:IsDescendantOf(game) then
                warn("player is no longer descendant of the game")
                break
            end

            success, err = pcall(function() -- Line: 167; upvalues: TeleportService (upval), u17 (upval), a1 (upval)
                TeleportService:Teleport(u17, a1)
            end)

            if success then
                print("successfully teleported player")
                break
            end

            warn(err)
            wait(1)

            v1 = v1 - 1
        end

        if v1 <= 0 then
            local v2 = a1

            if v2 and v2.Parent then
                sendTeleportTransition("TeleportingToPlaceCancelled", v2)
            end
        end

        u84[a1] = nil
    end)
end

return u110