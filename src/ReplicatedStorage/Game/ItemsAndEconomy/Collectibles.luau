--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Game.ItemsAndEconomy.Collectibles
-- Decompile time: 24.26 ms

local v1, v2
local u279 = {}

game:GetService("TweenService")

local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local Events = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Network")):WaitForChild("Events"))
local PerfDebug = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("PerfDebug"))
local SoundDefs = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Audio")):WaitForChild("SoundDefs"))
local u285 = nil
local u286 = nil
local u75 = nil
local u79 = setmetatable(
    {},
    {__mode = "k"}
)

local function getPlayerTools() -- Line: 13; upvalues: u285 (ref)
    if not u285 then
        u285 = require(game.ServerStorage:WaitForChild("PlayerTools"))
    end

    return u285
end

local function getCollectiblesServer() -- Line: 20; upvalues: u286 (ref)
    if not u286 then
        u286 = require(game.ServerStorage:WaitForChild("CollectiblesServer"))
    end

    return u286
end

local function getStatTools() -- Line: 27; upvalues: u75 (ref)
    if not u75 then
        u75 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("StatTools"))
    end

    return u75
end

local function rememberRoboChallengeTokenOrigins(a1, a2)
    -- Line: 34
    -- upvalues: RunService (val), u285 (ref), u75 (ref), u79 (val)
    if RunService:IsServer() and a1 then
        local v1
        local v2 = nil
        local _ipairs = ipairs

        for i, v in _ipairs(
            a2 or {}
        ) do
            if typeof(v) == "Instance" and v:IsA("Player") then
                if not u285 then
                    u285 = require(game.ServerStorage:WaitForChild("PlayerTools"))
                end

                v1 = u285.GetStats(v)

                if v1 then
                    if not u75 then
                        u75 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("StatTools"))
                    end

                    if u75.CheckIfRoboBearChallengeRoundIsRunning(v1) then
                        v2 = v2 or {}
                        v2[v.UserId] = true
                    end
                end
            end
        end

        if v2 then
            u79[a1] = v2
        end
    end
end

function u279.WasTokenCreatedDuringRoboChallenge(a1, a2) -- Line: 54; upvalues: RunService (val), u79 (val)
    if RunService:IsServer() and a1 and a2 then
        local v1 = u79[a1]
        local v2 = false

        if v1 ~= nil then
            v2 = v1[a2.UserId] == true
        end

        return v2
    end

    return false
end

function u279.WasHoneyTokenCreatedDuringRoboChallenge(a1, a2) -- Line: 63; upvalues: u279 (val)
    return u279.WasTokenCreatedDuringRoboChallenge(a1, a2)
end

local u288 = {}

function u279.GetPlayerCollectiblePositionsByTag(a1) -- Line: 68; upvalues: u288 (val)
    return u288[a1]
end

local Children = script:GetChildren()
local v3 = {"Validate", "Effect", "Description", "Visuals", "Sound"}

local function entryData() -- Line: 80
    return nil
end

local u278 = {}

for i, v in ipairs(Children) do
    if v:IsA("ModuleScript") then
        v2 = require(v)
        v2.Name = v.Name

        for i2, i3 in ipairs(v3) do
            if v2[i3] == nil then
                v2[i3] = entryData
            end
        end

        u278[v.Name] = v2
    end
end

function u279.CategoryOf(a1) -- Line: 96; upvalues: u278 (val)
    if a1.Type then
        return u278[a1.Type]
    end

    for k, v in pairs(u278) do
        if v.Validate(a1) then
            return v
        end
    end

    return nil
end

for i4, j in ipairs(v3) do
    u279[j] = function(a1, a2) -- Line: 109; upvalues: u279 (val), j (val)
        local v1 = u279.CategoryOf(a1)

        if v1 == nil then
            return nil
        end

        return v1[j](a1, a2)
    end
end

local function normalizeRegistrySound(a1) -- Line: 120
    if a1 and a1.Missing ~= true then
        local SoundId = a1.SoundId

        if SoundId ~= nil
            and SoundId ~= ""
            and SoundId ~= 0
            and SoundId ~= "0"
            and SoundId ~= "rbxassetid://0" then
            return {
                SoundId = SoundId,
                PlaybackSpeed = a1.PlaybackSpeed or 1,
                Volume = a1.Volume or 1,
            }
        end

        return nil
    end

    return nil
end

local function copySoundData(a1) -- Line: 135
    return {SoundId = a1.SoundId, PlaybackSpeed = a1.PlaybackSpeed, Volume = a1.Volume}
end

local function abilitySoundFromRegistry(a1) -- Line: 143; upvalues: SoundDefs (val), normalizeRegistrySound (val)
    local v1

    if type(a1) ~= "table" then
        return nil
    end

    if a1._ResolvedAbilitySound then
        local _ResolvedAbilitySound = a1._ResolvedAbilitySound
        return {
            SoundId = _ResolvedAbilitySound.SoundId,
            PlaybackSpeed = _ResolvedAbilitySound.PlaybackSpeed,
            Volume = _ResolvedAbilitySound.Volume,
        }
    end

    local u11 = {}

    local function addKey(a1) -- Line: 151; upvalues: u11 (val)
        if type(a1) == "string" and a1 ~= "" then
            table.insert(u11, a1)
        end
    end

    local AbilityName = a1.AbilityName

    if type(AbilityName) == "string" and AbilityName ~= "" then
        table.insert(u11, AbilityName)
    end

    local Type = a1.Type

    if type(Type) == "string" and Type ~= "" then
        table.insert(u11, Type)
    end

    if type(a1.MarkParams) == "table" then
        local Buff = a1.MarkParams.Buff

        if type(Buff) == "string" and Buff ~= "" then
            table.insert(u11, Buff)
        end
    end

    local Buff_2 = a1.Buff

    if type(Buff_2) == "string" and Buff_2 ~= "" then
        table.insert(u11, Buff_2)
    end

    for i, v in ipairs(u11) do
        if v == "Triangulate" then
            return nil
        end

        v1 = normalizeRegistrySound((SoundDefs.Get("Abilities." .. v)))

        if v1 then
            a1._ResolvedAbilitySound = {
                SoundId = v1.SoundId,
                PlaybackSpeed = v1.PlaybackSpeed,
                Volume = v1.Volume,
            }
            return v1
        end
    end

    return nil
end

local Sound = u279.Sound

function u279.Sound(a1, a2) -- Line: 177; upvalues: Sound (val), abilitySoundFromRegistry (val)
    local v1, v2, v3 = Sound(a1, a2)

    if v1 then
        return v1, v2, v3
    end

    v3 = abilitySoundFromRegistry(a1)

    if v3 then
        return v3
    end

    return nil
end

local u135 = {}
local u136 = 0
local u137 = 0

local function debugCollectible(...) -- Line: 197
end

local function getServerTimeNow() -- Line: 203
    local success, err = pcall(function() -- Line: 204
        return workspace:GetServerTimeNow()
    end)

    if success and type(err) == "number" then
        return err
    end

    return tick()
end

local function getDebugName(a1) -- Line: 213
    if not a1 then
        return "nil"
    end

    if a1.Type then
        return (tostring(a1.Type))
    end

    local Item = a1.Item

    if Item then
        return (tostring(Item.Type or Item.Category or Item.Source or Item.VisibleSource or "Item"))
    end

    return "Unknown"
end

local function stats(a1, a2, a3) -- Line: 227; upvalues: RunService (val)
    if RunService:IsServer() and typeof(a1) == "Vector3" then
        local C, err_2, success_2, v1, v2, v3, v4, v5
        local v6 = nil

        if typeof(a3) == "Instance" and a3:IsA("BasePart") and a3.Parent then
            if not a3 then
                return a1
            end

            v2 = math.clamp(a1.X - v6.Position.X, -0.35, 0.35)
            v3 = math.clamp(a1.Z - v6.Position.Z, -0.35, 0.35)
            v4 = a2

            if v4 == nil then
                C = script:FindFirstChild("C")
                v4 = if not C then 2 else if not C:IsA("BasePart") then 2 else C.Size.Y / 2
            end

            v5 = v6.Position.Y + v6.Size.Y / 2
            success_2, err_2 = pcall(require, (game.ServerStorage:WaitForChild("FlowerRegistry")))

            if success_2 and err_2 and err_2._GetFlowerData then
                v1 = err_2._GetFlowerData(v6)

                if v1 and v1.OriginalPos and v1.OriginalY then
                    v5 = v1.OriginalPos.Y + v1.OriginalY / 2
                end
            end

            return (Vector3.new(v6.Position.X + v2, v5 + v4, v6.Position.Z + v3))
        end

        local success, err = pcall(require, (game.ServerStorage:WaitForChild("FlowerRegistry")))

        if success and err then
            local v7, v8, v9
            v2 = err.GetFlowersInXZRadius(a1, 10)

            if #v2 == 0 then
                v2 = err.GetFlowersInRadius(a1, 12)
            end

            v3 = (1 / 0)

            for i, v in ipairs(v2) do
                v7 = v.Position.X - a1.X
                v8 = v.Position.Z - a1.Z
                v9 = v7 * v7 + v8 * v8

                if v9 < v3 then
                    v6 = v
                    v3 = v9
                end
            end

            if not v6 then
                return a1
            end

            v2 = math.clamp(a1.X - v6.Position.X, -0.35, 0.35)
            v3 = math.clamp(a1.Z - v6.Position.Z, -0.35, 0.35)
            v4 = a2

            if v4 == nil then
                C = script:FindFirstChild("C")
                v4 = if not C then 2 else if not C:IsA("BasePart") then 2 else C.Size.Y / 2
            end

            v5 = v6.Position.Y + v6.Size.Y / 2
            success_2, err_2 = pcall(require, (game.ServerStorage:WaitForChild("FlowerRegistry")))

            if success_2 and err_2 and err_2._GetFlowerData then
                v1 = err_2._GetFlowerData(v6)

                if v1 and v1.OriginalPos and v1.OriginalY then
                    v5 = v1.OriginalPos.Y + v1.OriginalY / 2
                end
            end

            return (Vector3.new(v6.Position.X + v2, v5 + v4, v6.Position.Z + v3))
        end

        return a1
    end

    return a1
end

local function isFieldOnlyGummyToken(a1) -- Line: 280
    local v1 = a1

    if v1 then
        v1 = true

        if a1.Type ~= "Glob" then
            v1 = a1.Type == "Gummy Storm"
        end
    end

    return v1
end

local function isInFlowerZone(a1) -- Line: 284; upvalues: RunService (val)
    if RunService:IsServer() and typeof(a1) == "Vector3" then
        local success, err = pcall(function() -- Line: 288
            return require(game.ServerStorage:WaitForChild("FlowerTools"))
        end)

        if success and err and err.PosToZone then
            return err:PosToZone(a1, 0) ~= nil
        end

        return false
    end

    return false
end

local function collectiblesModule8(a1) -- Line: 297
    local Targets = a1.Targets

    if not Targets then
        if a1.Target then
            return {a1.Target}
        end

        Targets = require(game.ServerStorage.PlayerTools).GetPlayers()
    end

    return Targets
end

function u279.GetTargets(a1) -- Line: 307; upvalues: collectiblesModule8 (val)
    return (collectiblesModule8(a1))
end

function u279.GetCollectRadiusXZSq(a1) -- Line: 311
    local v1 = tonumber(a1 and a1.CollectRadiusXZSq)

    if v1 then
        return (math.max(0, v1))
    end

    v1 = tonumber(a1 and (a1.CollectRadiusXZ or a1.CollectRadius or a1.TokenRadius))

    if v1 then
        return (math.max(0, v1)) * math.max(0, v1)
    end

    v1 = if not a1 then
        4
    else
        if a1.AttachToFlowerTop then 4 else if not a1.IgnoreVerticalCollect then 4 else 4

    return v1 * v1
end

local u148 = {}
local u149 = {}
local u150 = {}
local u151 = {}
local u152 = {}
local u153 = false
local u154 = false

local function isPlayerInstance(a1) -- Line: 335
    local v1 = false

    if typeof(a1) == "Instance" then
        v1 = a1:IsA("Player") and a1.Parent ~= nil
    end

    return v1
end

if RunService:IsServer() then
    Players.PlayerRemoving:Connect(function(a1) -- Line: 340; upvalues: u150 (val)
        u150[a1] = nil
    end)
end

local function tokenIsGlobal(a1) -- Line: 345
    if not a1 then
        return false
    end

    if a1.IsGlobalToken ~= nil then
        return a1.IsGlobalToken == true
    end

    local v1 = false

    if a1.Target == nil then
        v1 = false

        if a1.Targets == nil then
            v1 = a1.HasExplicitTargets ~= true
        end
    end

    return v1
end

local function getExplicitTargetsForToken(a1) -- Line: 355
    if a1 then
        local v1

        if not a1 then
            v1 = false
        elseif a1.IsGlobalToken == nil then
            v1 = false

            if a1.Target == nil then
                v1 = false

                if a1.Targets == nil then
                    v1 = a1.HasExplicitTargets ~= true
                end
            end
        else
            v1 = a1.IsGlobalToken == true
        end

        if not v1 then
            if a1.Target then
                return {a1.Target}
            end

            if type(a1.Targets) == "table" then
                return a1.Targets
            end

            if a1.HasExplicitTargets and type(a1.GetTargets) == "function" then
                local success, err = pcall(function() -- Line: 366; upvalues: a1 (val)
                    return a1:GetTargets()
                end)

                if success and type(err) == "table" then
                    return err
                end
            end

            return {}
        end
    end

    return nil
end

local function addIndexedTokenForPlayer(a1, a2, a3) -- Line: 376; upvalues: u149 (val)
    local v1 = false

    if typeof(a1) == "Instance" then
        v1 = a1:IsA("Player") and a1.Parent ~= nil
    end

    if not v1 then
        return
    end

    v1 = u149[a1]

    if not v1 then
        u149[a1] = {}
    end

    v1[a2] = true
    a3[a1] = true
end

local function removeTokenFromIndexes(a1) -- Line: 389; upvalues: u148 (val), u149 (val)
    if a1 and a1._Indexed then
        if a1._IndexedGlobal then
            u148[a1] = nil
        end

        local _IndexedTargets = a1._IndexedTargets

        if _IndexedTargets then
            local v1

            for k in pairs(_IndexedTargets) do
                v1 = u149[k]

                if v1 then
                    v1[a1] = nil

                    if next(v1) == nil then
                        u149[k] = nil
                    end
                end
            end
        end

        a1._Indexed = nil
        a1._IndexedGlobal = nil
        a1._IndexedTargets = nil
    end
end

local function addTokenToIndexes(a1)
    -- Line: 413
    -- upvalues: removeTokenFromIndexes (val), u148 (val), getExplicitTargetsForToken (val), u149 (val)
    local v1, v2
    removeTokenFromIndexes(a1)

    if not a1 then
        return
    end

    a1._Indexed = true

    if not a1 then
        v1 = false
    elseif a1.IsGlobalToken == nil then
        v1 = false

        if a1.Target == nil then
            v1 = false

            if a1.Targets == nil then
                v1 = a1.HasExplicitTargets ~= true
            end
        end
    else
        v1 = a1.IsGlobalToken == true
    end

    if v1 then
        a1._IndexedGlobal = true
        u148[a1] = true

        return
    end

    v1 = {}
    local _ipairs = ipairs

    for i, v in _ipairs(
        getExplicitTargetsForToken(a1) or {}
    ) do
        v2 = false

        if typeof(v) == "Instance" then
            v2 = v:IsA("Player") and v.Parent ~= nil
        end

        if v2 then
            v2 = u149[v]

            if not v2 then
                u149[v] = {}
            end

            v2[a1] = true
            v1[v] = true
        end
    end

    a1._IndexedTargets = v1
end

local function appendActiveToken(a1, a2, a3) -- Line: 431
    if a3 and a3.IsActive and not a3.Collected and not a2[a3] then
        a2[a3] = true
        a1[#a1 + 1] = a3
    end
end

local function getActiveTokensForTarget(a1) -- Line: 438; upvalues: u148 (val), u149 (val)
    local v1 = {}
    local v2 = {}

    for k in pairs(u148) do
        if k and k.IsActive and not k.Collected and not v2[k] then
            v2[k] = true
            v1[#v1 + 1] = k
        end
    end

    local v3 = u149[a1]

    if v3 then
        for k2 in pairs(v3) do
            if k2 and k2.IsActive and not k2.Collected and not v2[k2] then
                v2[k2] = true
                v1[#v1 + 1] = k2
            end
        end
    end

    return v1
end

local function getSnapshotFrameStamp(a1) -- Line: 453
    if type(a1) == "table" and tonumber(a1.FrameStamp) then
        return (tonumber(a1.FrameStamp))
    end

    return (math.floor((os.clock()) * 60))
end

function u279.GetValidTokenSnapshotForTarget(a1, a2)
    -- Line: 460
    -- upvalues: RunService (val), u136 (ref), PerfDebug (val), u150 (val), getActiveTokensForTarget (val)
    if RunService:IsServer() then
        local v1 = false

        if typeof(a1) == "Instance" then
            v1 = a1:IsA("Player") and a1.Parent ~= nil
        end

        if v1 then
            local v2 = not (type(a2) ~= "table") and a2 or nil

            if v2 and type(v2.Snapshot) == "table" and v2.SnapshotVersion == u136 then
                local SnapshotFrameStamp = v2.SnapshotFrameStamp

                if SnapshotFrameStamp
                    == (if type(v2) ~= "table" or not tonumber(v2.FrameStamp) then
                        math.floor((os.clock()) * 60)
                    else
                        tonumber(v2.FrameStamp)) then
                    PerfDebug.Inc("Collectibles.ValidSnapshot.CacheHit")
                    PerfDebug.Sample("Collectibles.ValidSnapshot.TokenCount", #v2.Snapshot)

                    return v2.Snapshot
                end
            end

            v1 = if type(v2) ~= "table" or not tonumber(v2.FrameStamp) then
                math.floor((os.clock()) * 60)
            else
                tonumber(v2.FrameStamp)
            local v3 = u150[a1]

            if v3 and v3.Version == u136 and v3.FrameStamp == v1 then
                PerfDebug.Inc("Collectibles.ValidSnapshot.CacheHit")
                PerfDebug.Sample("Collectibles.ValidSnapshot.TokenCount", #v3.Tokens)

                if v2 then
                    v2.Snapshot = v3.Tokens
                    v2.SnapshotVersion = v3.Version
                    v2.SnapshotFrameStamp = v3.FrameStamp
                end

                return v3.Tokens
            end

            v3 = os.clock()
            local v4 = getActiveTokensForTarget(a1)
            u150[a1] = {Version = u136, FrameStamp = v1, Tokens = v4}

            if v2 then
                v2.Snapshot = v4
                v2.SnapshotVersion = u136
                v2.SnapshotFrameStamp = v1
            end

            PerfDebug.Inc("Collectibles.ValidSnapshot.Build")
            PerfDebug.Sample("Collectibles.ValidSnapshot.TokenCount", #v4)
            PerfDebug.Time("Collectibles.ValidSnapshot.Build", v3)

            return v4
        end
    end

    return {}
end

function u279.ForEachValidTokenInRadius(a1, a2, a3, a4, a5)
    -- Line: 505
    -- upvalues: RunService (val), u279 (val), PerfDebug (val)
    if RunService:IsServer() and typeof(a2) == "Vector3" and type(a4) == "function" then
        local v1, v2
        local v3 = math.max(0, (tonumber(a3)) or 0)
        local v4 = not (type(a5) ~= "table") and a5 or {}
        local v5 = tostring(v4.Caller or "Unknown")
        local v6 = os.clock()
        local v7 = tonumber(v4.RadiusSq) or v3 * v3
        local v8 = tonumber(v4.VerticalTolerance)
        local Predicate_2 = not (type(v4.Predicate) ~= "function") and v4.Predicate or nil
        local v9 = tonumber(v4.MaxCount)
        local v10 = 0

        for i, v in ipairs(u279.GetValidTokenSnapshotForTarget(a1, v4)) do
            if v
                and v.IsActive
                and not v.Collected
                and typeof(v.Pos) == "Vector3"
                and v ~= v4.ExcludeToken then
                v1 = v.Pos - a2
                v2 = v1.X * v1.X + v1.Z * v1.Z

                if v2 <= v7 then
                    if v8 and not (math.abs(v1.Y) <= v8) then
                        continue
                    end

                    if Predicate_2 and not Predicate_2(v, v1, v2) then
                        continue
                    end

                    v10 = v10 + 1

                    if a4(v, v1, v2, v10) == false then
                        break
                    end

                    if v9 and v9 <= v10 then
                        break
                    end
                end
            end
        end

        PerfDebug.Inc("Collectibles.RadiusQuery." .. v5)
        PerfDebug.Sample("Collectibles.RadiusQuery." .. v5 .. ".Matched", v10)
        PerfDebug.Time("Collectibles.RadiusQuery." .. v5, v6)

        return v10
    end

    return 0
end

local function getExplicitActiveTokensForTarget(a1) -- Line: 544; upvalues: u149 (val)
    local v1 = {}
    local v2 = {}
    local v3 = u149[a1]

    if v3 then
        for k in pairs(v3) do
            if k and k.IsActive and not k.Collected and not v2[k] then
                v2[k] = true
                v1[#v1 + 1] = k
            end
        end
    end

    return v1
end

local function getVisiblePlayersForToken(a1) -- Line: 556; upvalues: u285 (ref), getExplicitTargetsForToken (val)
    local v1

    if not a1 then
        v1 = false
    elseif a1.IsGlobalToken == nil then
        v1 = false

        if a1.Target == nil then
            v1 = false

            if a1.Targets == nil then
                v1 = a1.HasExplicitTargets ~= true
            end
        end
    else
        v1 = a1.IsGlobalToken == true
    end

    if not v1 then
        return getExplicitTargetsForToken(a1) or {}
    end

    if not u285 then
        u285 = require(game.ServerStorage:WaitForChild("PlayerTools"))
    end

    return u285.GetPlayers()
end

local function flushSpawnQueue() -- Line: 563; upvalues: u153 (ref), u151 (ref), Events (val)
    local v1
    u153 = false
    local v2 = u151
    u151 = {}

    for k, v in pairs(v2) do
        v1 = false

        if typeof(k) == "Instance" then
            v1 = k:IsA("Player") and k.Parent ~= nil
        end

        if v1 and #v > 0 then
            if #v ~= 1 then
                Events.ServerCall("CollectibleEvent", k, "SpawnMany", v)
            else
                Events.ServerCall("CollectibleEvent", k, "Spawn", v[1])
            end
        end
    end
end

local function queueSpawn(a1, a2) -- Line: 578; upvalues: u151 (ref), u153 (ref), flushSpawnQueue (val)
    local v1 = false

    if typeof(a1) == "Instance" then
        v1 = a1:IsA("Player") and a1.Parent ~= nil
    end

    if not v1 then
        return
    end

    v1 = u151[a1]

    if not v1 then
        u151[a1] = {}
    end

    v1[#v1 + 1] = a2

    if not u153 then
        u153 = true
        task.delay(0.03, flushSpawnQueue)
    end
end

local function flushDestroyQueue() -- Line: 594; upvalues: u154 (ref), u152 (ref), Events (val)
    local v1
    u154 = false
    local v2 = u152
    u152 = {}

    for k, v in pairs(v2) do
        v1 = false

        if typeof(k) == "Instance" then
            v1 = k:IsA("Player") and k.Parent ~= nil
        end

        if v1 and #v > 0 then
            if #v ~= 1 then
                Events.ServerCall("CollectibleEvent", k, "DestroyMany", v)
            else
                Events.ServerCall("CollectibleEvent", k, "Destroy", v[1])
            end
        end
    end
end

local function queueDestroy(a1, a2) -- Line: 609; upvalues: u152 (ref), u154 (ref), flushDestroyQueue (val)
    local v1 = false

    if typeof(a1) == "Instance" then
        v1 = a1:IsA("Player") and a1.Parent ~= nil
    end

    if v1 and a2 ~= nil then
        v1 = u152[a1]

        if not v1 then
            u152[a1] = {}
        end

        v1[#v1 + 1] = a2

        if not u154 then
            u154 = true
            task.delay(0.03, flushDestroyQueue)
        end
    end
end

local function cellCoord(a1) -- Line: 625
    return (math.floor(a1 / 16))
end

local function cellKey(a1, a2) -- Line: 629
    return (tostring(a1)) .. ":" .. tostring(a2)
end

local function buildPlayerBuckets(a1, a2) -- Line: 633
    local v1, v2, v3, v4
    local v5 = {}
    local v6 = false
    local _ipairs = ipairs

    for i, v in _ipairs(
        a2 or {}
    ) do
        v4 = a1[v]

        if v4 then
            v6 = true
            v1 = math.floor(v4.X / 16)
            v2 = math.floor(v4.Z / 16)
            v3 = (tostring(v1)) .. ":" .. tostring(v2)
            v2 = v5[v3]

            if not v2 then
                v5[v3] = {}
            end

            v2[#v2 + 1] = v
        end
    end

    return v5, v6
end

local function considerPlayerForToken(a1, a2, a3, a4, a5, a6) -- Line: 654
    local v1

    if a6[a3] then
        return a5, false
    end

    a6[a3] = true
    local v2 = a2[a3]

    if not v2 then
        return a5, false
    end

    local v3 = v2 - a1.Pos
    v2 = v3.X * v3.X + v3.Z * v3.Z
    local IgnoreVerticalCollect = a1.IgnoreVerticalCollect or (math.abs(v3.Y)) <= 6

    if not (v2 <= a4) or not IgnoreVerticalCollect then
        v1 = a5
    elseif not a5 then
        v1 = {a3}
    else
        a5[#a5 + 1] = a3
        v1 = a5
    end

    return v1, true
end

local function getNearbyExplicitPlayers(a1, a2)
    -- Line: 676
    -- upvalues: getExplicitTargetsForToken (val), u279 (val), considerPlayerForToken (val)
    local v1, v2, v3
    local v4 = getExplicitTargetsForToken(a1) or {}

    if typeof(a1.Pos) ~= "Vector3" then
        return nil, false
    end

    local v5 = u279.GetCollectRadiusXZSq(a1)
    local v6 = nil
    local v7 = false
    local v8 = {}

    for i, v in ipairs(v4) do
        v1 = false

        if typeof(v) == "Instance" then
            v1 = v:IsA("Player") and v.Parent ~= nil
        end

        if v1 then
            v2, v3 = considerPlayerForToken(v9, v10, v, v5, v6, v8)
            v6 = v2
            v7 = v7 or v3
        end
    end

    return v6, v7
end

local function getNearbyGlobalPlayers(a1, a2, a3) -- Line: 695; upvalues: u279 (val), considerPlayerForToken (val)
    local v1, v2, v3

    if typeof(a1.Pos) ~= "Vector3" then
        return nil
    end

    local v4 = u279.GetCollectRadiusXZSq(a1)
    local v5 = math.max(1, (math.ceil((math.sqrt(v4)) / 16)))
    local v6 = math.floor(a1.Pos.X / 16)
    local v7 = math.floor(a1.Pos.Z / 16)
    local v8 = nil
    local v9 = {}
    local v10 = v6 - v5
    local v11 = v6 + v5
    local v12, v13, v14 = a1, a2, a3

    for i = v10, v11 do
        v2 = v7 - v5
        v1 = v7 + v5

        for j = v2, v1 do
            v3 = v14[(tostring(i)) .. ":" .. tostring(j)]

            if v3 then
                for i2, v in ipairs(v3) do
                    v8 = considerPlayerForToken(v12, v13, v, v4, v8, v9)
                end
            end
        end
    end

    return v8
end

local function queueAutoCollect(a1, a2, a3, a4) -- Line: 719
    local v1 = false

    if typeof(a4) == "Instance" then
        v1 = a4:IsA("Player") and a4.Parent ~= nil
    end

    if not v1 then
        return
    end

    a3._PendingAutoCollect = true
    v1 = a1[a4]

    if not v1 then
        a1[a4] = {}
    end

    v1[#v1 + 1] = a3
    a2[#a2 + 1] = a3
end

local function flushAutoCollects(a1, a2) -- Line: 733; upvalues: u286 (ref)
    local v1

    for k, v in pairs(a1) do
        v1 = false

        if typeof(k) == "Instance" then
            v1 = k:IsA("Player") and k.Parent ~= nil
        end

        if v1 and #v > 0 then
            if not u286 then
                u286 = require(game.ServerStorage:WaitForChild("CollectiblesServer"))
            end

            u286.CollectMany(
                v,
                k,
                {AsyncEffects = true, Caller = "AutoCollect"}
            )
        end
    end

    for i, i2 in ipairs(a2) do
        i2._PendingAutoCollect = nil
    end
end

function u279.GetVisuals(a1) -- Line: 747; upvalues: u279 (val)
    local v1 = u279.CategoryOf(a1)

    if v1 == nil then
        return nil
    end

    return v1.Visuals(a1)
end

function u279.Make(a1)
    -- Line: 756
    -- upvalues: u279 (val), u136 (ref), collectiblesModule8 (val), stats (val), isInFlowerZone (val)
    -- upvalues: debugCollectible (val), u285 (ref), getExplicitTargetsForToken (val)
    -- upvalues: rememberRoboChallengeTokenOrigins (val), addTokenToIndexes (val), queueSpawn (val), u135 (ref)
    -- upvalues: u137 (ref)
    local Color, Icon, IconColor, Item, Item_2, Item_3, Item_4, Source, err, success, v1, v2, v3, v4, v5, v6, v7, v8,
        v9, v10
    local v11 = u279.CategoryOf(a1)

    if v11 == nil then
        return nil
    end

    local v12 = true

    if a1.Target == nil then
        v12 = true

        if a1.Targets == nil then
            v12 = type(a1.GetTargets) == "function"
        end
    end

    local v13 = {
        IsActive = true,
        ID = u136,
        Def = a1,
        Target = a1.Target,
        Targets = a1.Targets,
        Collected = false,
        OnCollect = a1.OnCollect,
        Start = tick(),
        GetTargets = collectiblesModule8,
        HasExplicitTargets = v12,
        IsGlobalToken = not v12,
    }
    u136 = u136 + 1

    for k, v in pairs(a1) do
        v13[k] = v
    end

    local AttachToFlowerTop = v13.AttachToFlowerTop

    if AttachToFlowerTop == nil then
        local FromBeeAbility = true

        if v13.Item == nil then
            FromBeeAbility = v13.FromBeeAbility or v13.AbilityName ~= nil
        end

        AttachToFlowerTop = FromBeeAbility
    end

    v13.AttachToFlowerTop = if not AttachToFlowerTop then v13.AttachToFlowerTop else true

    if AttachToFlowerTop then
        if v13.IgnoreVerticalCollect == nil then
            v13.IgnoreVerticalCollect = true
        end

        if v13.Pos then
            v13.Pos = stats(v13.Pos, v13.TokenHalfHeight, v13.AttachPart)
        end
    end

    local v14 = v13

    if v14 then
        v14 = true

        if v13.Type ~= "Glob" then
            v14 = v13.Type == "Gummy Storm"
        end
    end

    if v14 and not isInFlowerZone(v13.Pos) then
        return nil
    end

    if not v13.Permanent then
        if not v13.Dur then
            v13.Dur = 10
        end

        v13.DespawnTime = tick() + v13.Dur
    end

    if v13.Item then
        if v13.Item.Category == "Eggs" then
            v12 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("ItemsAndEconomy")):WaitForChild("EggTypes")).Get(v13.Item.Type)

            if v12 then
                if not v13.Tags then
                    v13.Tags = {}
                else
                    for i3, j in ipairs(v13.Tags) do
                        if j == v12.DisplayName then
                            if false then
                                table.insert(v13.Tags, v12.DisplayName)
                            end

                            if v13.Item.TreasureID ~= nil then
                                v13.TreasureID = v13.Item.TreasureID
                            end

                            if v13.Item.Tags then
                                if not v13.Tags then
                                    v13.Tags = {}
                                end

                                for i4, k2 in ipairs(v13.Item.Tags) do
                                    table.insert(v13.Tags, k2)
                                end
                            end

                            if v13.Item.AlwaysCollect then
                                v13.AlwaysCollect = true
                            end

                            Color = a1.Color
                            Icon = a1.Icon
                            IconColor = a1.IconColor

                            if Color == nil or Icon == nil then
                                v2, v3, v4, v5, v6 = v11.Visuals(a1)
                                v8 = v2
                                v9 = v3
                                v10 = v4

                                if Color ~= nil then
                                    v8 = Color
                                end

                                if Icon ~= nil then
                                    v9 = Icon
                                end

                                if IconColor ~= nil then
                                    v10 = IconColor
                                end

                                if v5 then
                                    v13.Glow = true
                                end

                                if v6 then
                                    v13.Sparkles = true
                                end
                            elseif IconColor ~= nil then
                                v10 = IconColor
                                v9 = Icon
                                v8 = Color
                            else
                                v2, v3, v4, v5, v6 = v11.Visuals(a1)
                                v8 = v2
                                v9 = v3
                                v10 = v4

                                if Color ~= nil then
                                    v8 = Color
                                end

                                if Icon ~= nil then
                                    v9 = Icon
                                end

                                if IconColor ~= nil then
                                    v10 = IconColor
                                end

                                if v5 then
                                    v13.Glow = true
                                end

                                if v6 then
                                    v13.Sparkles = true
                                end
                            end

                            if v8 == nil then
                                v8 = Color3.new(0, 0, 0)
                            end

                            v7 = if v9 ~= nil then v9 else "rbxassetid://107187190"
                            v9 = {}
                            v9.ID = v13.ID
                            v9.Pos = v13.Pos
                            success, err = pcall(function() -- Line: 204
                                return workspace:GetServerTimeNow()
                            end)
                            v9.SpawnTime = if not success then
                                tick()
                            else
                                if type(err) ~= "number" then tick() else err
                            v9.Dur = v13.Dur
                            v9.Color = v8
                            v9.Icon = v7
                            v9.IconColor = v10
                            v9.Glow = v13.Glow or nil
                            v9.Sparkles = v13.Sparkles or nil
                            v9.SilentSpawn = v13.SilentSpawn or nil

                            if not v13 then
                                v1 = "nil"
                            elseif not v13.Type then
                                Item = v13.Item
                                v1 = if not Item then
                                    "Unknown"
                                else
                                    tostring(Item.Type or Item.Category or Item.Source or Item.VisibleSource or "Item")
                            else
                                v1 = tostring(v13.Type)
                            end

                            v9.DebugName = v1
                            v9.DebugType = v13.Type
                            Source = v13.Source
                                or v13.Item
                                    and (v13.Item.VisibleSource or v13.Item.Source)
                            v9.DebugSource = Source
                            Item_2 = v13.Item and v13.Item.Category
                            v9.DebugItemCategory = Item_2
                            Item_3 = v13.Item and v13.Item.Type
                            v9.DebugItemType = Item_3
                            v9.DebugFromBeeAbility = v13.FromBeeAbility or nil
                            v9.DebugNoAbilityCollect = v13.NoAbilityCollect or nil

                            if v13.Rainbow or v13.Item and v13.Item.Category == "Sticker" then
                                v9.Rainbow = true
                            end

                            if v13.Item and v13.Item.Type == "GamesEventShine" then
                                v9.Transparent = true
                            end

                            if v13.TreasureID then
                                v9.TreasureID = v13.TreasureID
                            end

                            v1 = debugCollectible

                            if not v13 then
                                v2 = "nil"
                            elseif not v13.Type then
                                Item_4 = v13.Item
                                v2 = if not Item_4 then
                                    "Unknown"
                                else
                                    tostring(Item_4.Type or Item_4.Category or Item_4.Source or Item_4.VisibleSource or "Item")
                            else
                                v2 = tostring(v13.Type)
                            end

                            v1("Spawn", v2, "id=", v13.ID, "target=", v13.Target and v13.Target.Name or (if not v13.Targets then "global" else "targets"), "source=", v9.DebugSource or "nil", "fromBee=", tostring(v13.FromBeeAbility == true), "noAbility=", tostring(v13.NoAbilityCollect == true), "pos=", tostring(v13.Pos), "dur=", (tostring(v13.Dur)))

                            if v13.LocalFX then
                                v9.LocalFX = v13.LocalFX
                            end

                            v13.SpawnParams = v9

                            if not v13 then
                                v1 = false
                            elseif v13.IsGlobalToken == nil then
                                v1 = false

                                if v13.Target == nil then
                                    v1 = false

                                    if v13.Targets == nil then
                                        v1 = v13.HasExplicitTargets ~= true
                                    end
                                end
                            else
                                v1 = v13.IsGlobalToken == true
                            end

                            if not v1 then
                                v8 = getExplicitTargetsForToken(v13) or {}
                            else
                                if not u285 then
                                    u285 = require(game.ServerStorage:WaitForChild("PlayerTools"))
                                end

                                v8 = u285.GetPlayers()
                            end

                            if game:GetService("RunService"):IsServer()
                                and v13.Item
                                and v13.Item.Category == "Sticker"
                                and not v13.StickerBeamShown
                                and v13.Pos then
                                (require(((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Effects")):WaitForChild("LocalFX")))).ServerRun(
                                    "StickerTokenBeam",
                                    {
                                        Pos = {
                                            v13.Pos + Vector3.new(0, 42, 0),
                                            v13.Pos,
                                        },
                                        EventId = v13.ID,
                                    },
                                    v8
                                )

                                v13.StickerBeamShown = true
                            end

                            rememberRoboChallengeTokenOrigins(v13, v8)
                            addTokenToIndexes(v13)

                            for i5, n in ipairs(v8) do
                                queueSpawn(n, v9)
                            end

                            table.insert(u135, v13)

                            u137 = u137 + 1

                            return v13
                        end
                    end
                end

                if true then
                    table.insert(v13.Tags, v12.DisplayName)
                end
            end
        elseif v13.Item.Category == "Sticker" then
            if not v13.Tags then
                v13.Tags = {}
            end

            v14 = true

            for i, i2 in ipairs(v13.Tags) do
                if i2 == "Sticker" then
                    v14 = false
                    break
                end
            end

            if v14 then
                table.insert(v13.Tags, "Sticker")
            end
        end

        if v13.Item.TreasureID ~= nil then
            v13.TreasureID = v13.Item.TreasureID
        end

        if v13.Item.Tags then
            if not v13.Tags then
                v13.Tags = {}
            end

            for i6, m in ipairs(v13.Item.Tags) do
                table.insert(v13.Tags, m)
            end
        end

        if v13.Item.AlwaysCollect then
            v13.AlwaysCollect = true
        end
    end

    Color = a1.Color
    Icon = a1.Icon
    IconColor = a1.IconColor

    if Color == nil or Icon == nil then
        v2, v3, v4, v5, v6 = v11.Visuals(a1)
        v8 = v2
        v9 = v3
        v10 = v4

        if Color ~= nil then
            v8 = Color
        end

        if Icon ~= nil then
            v9 = Icon
        end

        if IconColor ~= nil then
            v10 = IconColor
        end

        if v5 then
            v13.Glow = true
        end

        if v6 then
            v13.Sparkles = true
        end
    elseif IconColor ~= nil then
        v10 = IconColor
        v9 = Icon
        v8 = Color
    else
        v2, v3, v4, v5, v6 = v11.Visuals(a1)
        v8 = v2
        v9 = v3
        v10 = v4

        if Color ~= nil then
            v8 = Color
        end

        if Icon ~= nil then
            v9 = Icon
        end

        if IconColor ~= nil then
            v10 = IconColor
        end

        if v5 then
            v13.Glow = true
        end

        if v6 then
            v13.Sparkles = true
        end
    end

    if v8 == nil then
        v8 = Color3.new(0, 0, 0)
    end

    v7 = if v9 ~= nil then v9 else "rbxassetid://107187190"
    v9 = {}
    v9.ID = v13.ID
    v9.Pos = v13.Pos
    success, err = pcall(function() -- Line: 204
        return workspace:GetServerTimeNow()
    end)
    v9.SpawnTime = if not success then tick() else if type(err) ~= "number" then tick() else err
    v9.Dur = v13.Dur
    v9.Color = v8
    v9.Icon = v7
    v9.IconColor = v10
    v9.Glow = v13.Glow or nil
    v9.Sparkles = v13.Sparkles or nil
    v9.SilentSpawn = v13.SilentSpawn or nil

    if not v13 then
        v1 = "nil"
    elseif not v13.Type then
        Item = v13.Item
        v1 = if not Item then
            "Unknown"
        else
            tostring(Item.Type or Item.Category or Item.Source or Item.VisibleSource or "Item")
    else
        v1 = tostring(v13.Type)
    end

    v9.DebugName = v1
    v9.DebugType = v13.Type
    Source = v13.Source
        or v13.Item and (v13.Item.VisibleSource or v13.Item.Source)
    v9.DebugSource = Source
    Item_2 = v13.Item and v13.Item.Category
    v9.DebugItemCategory = Item_2
    Item_3 = v13.Item and v13.Item.Type
    v9.DebugItemType = Item_3
    v9.DebugFromBeeAbility = v13.FromBeeAbility or nil
    v9.DebugNoAbilityCollect = v13.NoAbilityCollect or nil

    if v13.Rainbow or v13.Item and v13.Item.Category == "Sticker" then
        v9.Rainbow = true
    end

    if v13.Item and v13.Item.Type == "GamesEventShine" then
        v9.Transparent = true
    end

    if v13.TreasureID then
        v9.TreasureID = v13.TreasureID
    end

    v1 = debugCollectible

    if not v13 then
        v2 = "nil"
    elseif not v13.Type then
        Item_4 = v13.Item
        v2 = if not Item_4 then
            "Unknown"
        else
            tostring(Item_4.Type or Item_4.Category or Item_4.Source or Item_4.VisibleSource or "Item")
    else
        v2 = tostring(v13.Type)
    end

    v1("Spawn", v2, "id=", v13.ID, "target=", v13.Target and v13.Target.Name or (if not v13.Targets then "global" else "targets"), "source=", v9.DebugSource or "nil", "fromBee=", tostring(v13.FromBeeAbility == true), "noAbility=", tostring(v13.NoAbilityCollect == true), "pos=", tostring(v13.Pos), "dur=", (tostring(v13.Dur)))

    if v13.LocalFX then
        v9.LocalFX = v13.LocalFX
    end

    v13.SpawnParams = v9

    if not v13 then
        v1 = false
    elseif v13.IsGlobalToken == nil then
        v1 = false

        if v13.Target == nil then
            v1 = false

            if v13.Targets == nil then
                v1 = v13.HasExplicitTargets ~= true
            end
        end
    else
        v1 = v13.IsGlobalToken == true
    end

    if not v1 then
        v8 = getExplicitTargetsForToken(v13) or {}
    else
        if not u285 then
            u285 = require(game.ServerStorage:WaitForChild("PlayerTools"))
        end

        v8 = u285.GetPlayers()
    end

    if game:GetService("RunService"):IsServer()
        and v13.Item
        and v13.Item.Category == "Sticker"
        and not v13.StickerBeamShown
        and v13.Pos then
        (require(((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Effects")):WaitForChild("LocalFX")))).ServerRun(
            "StickerTokenBeam",
            {
                Pos = {v13.Pos + Vector3.new(0, 42, 0), v13.Pos},
                EventId = v13.ID,
            },
            v8
        )

        v13.StickerBeamShown = true
    end

    rememberRoboChallengeTokenOrigins(v13, v8)
    addTokenToIndexes(v13)

    for i7, i52 in ipairs(v8) do
        queueSpawn(i52, v9)
    end

    table.insert(u135, v13)

    u137 = u137 + 1

    return v13
end

function u279.Destroy(a1, a2)
    -- Line: 946
    -- upvalues: u279 (val), collectiblesModule8 (val), u285 (ref), getExplicitTargetsForToken (val)
    -- upvalues: removeTokenFromIndexes (val), u137 (ref), debugCollectible (val), queueDestroy (val)
    local Def, Item, v1, v2, v3

    if not a1.IsActive then
        return
    end

    if a1.AlwaysCollect then
        print("DESTROYING an ALWAYS COLLECT collectible", a1)
    end

    if a1.AlwaysCollect and not a1.Collected then
        if a1.Target then
            print("forcing player to collect ", a1)
            u279.Collect(a1, collectiblesModule8(a1)[1])

            return
        end

        if a1.Targets and #a1.Targets >= 1 then
            print("forcing player to collect ", a1)
            u279.Collect(a1, collectiblesModule8(a1)[1])

            return
        end

        if not a1 then
            v2 = false
        elseif a1.IsGlobalToken == nil then
            v2 = false

            if a1.Target == nil then
                v2 = false

                if a1.Targets == nil then
                    v2 = a1.HasExplicitTargets ~= true
                end
            end
        else
            v2 = a1.IsGlobalToken == true
        end

        if not v2 then
            v1 = getExplicitTargetsForToken(a1) or {}
        else
            if not u285 then
                u285 = require(game.ServerStorage:WaitForChild("PlayerTools"))
            end

            v1 = u285.GetPlayers()
        end

        a1.IsActive = false
        removeTokenFromIndexes(a1)

        u137 = u137 + 1

        if not a2 then
            if not a1 then
                v3 = "nil"
            elseif not a1.Type then
                Item = a1.Item
                v3 = if not Item then
                    "Unknown"
                else
                    tostring(Item.Type or Item.Category or Item.Source or Item.VisibleSource or "Item")
            else
                v3 = tostring(a1.Type)
            end

            debugCollectible("Destroy", v3, "id=", a1.ID, "collected=", tostring(a1.Collected), "source=", a1.Source or (if not a1.Item then "nil" else a1.Item.VisibleSource or a1.Item.Source or "nil"))

            for i, v in ipairs(v1) do
                queueDestroy(v, a1.ID)
            end
        end

        if not a1.RespawnDelay then
            return
        end

        Def = a1.Def
        task.spawn(function() -- Line: 968; upvalues: Def (val), u279 (upval)
            wait(Def.RespawnDelay)
            u279.Make(Def)
        end)

        return
    end

    if not a1 then
        v2 = false
    elseif a1.IsGlobalToken == nil then
        v2 = false

        if a1.Target == nil then
            v2 = false

            if a1.Targets == nil then
                v2 = a1.HasExplicitTargets ~= true
            end
        end
    else
        v2 = a1.IsGlobalToken == true
    end

    if not v2 then
        v1 = getExplicitTargetsForToken(a1) or {}
    else
        if not u285 then
            u285 = require(game.ServerStorage:WaitForChild("PlayerTools"))
        end

        v1 = u285.GetPlayers()
    end

    a1.IsActive = false
    removeTokenFromIndexes(a1)

    u137 = u137 + 1

    if not a2 then
        if not a1 then
            v3 = "nil"
        elseif not a1.Type then
            Item = a1.Item
            v3 = if not Item then
                "Unknown"
            else
                tostring(Item.Type or Item.Category or Item.Source or Item.VisibleSource or "Item")
        else
            v3 = tostring(a1.Type)
        end

        debugCollectible("Destroy", v3, "id=", a1.ID, "collected=", tostring(a1.Collected), "source=", a1.Source or (if not a1.Item then "nil" else a1.Item.VisibleSource or a1.Item.Source or "nil"))

        for i2, i3 in ipairs(v1) do
            queueDestroy(i3, a1.ID)
        end
    end

    if not a1.RespawnDelay then
        return
    end

    Def = a1.Def
    task.spawn(function() -- Line: 968; upvalues: Def (val), u279 (upval)
        wait(Def.RespawnDelay)
        u279.Make(Def)
    end)
end

function u279.GetLastCollectedPositionByTag(a1, a2) -- Line: 979; upvalues: u288 (val)
    local v1 = u288[a1]

    if v1 then
        return v1[a2]
    end

    return nil
end

function u279.Collect(a1, a2) -- Line: 988; upvalues: RunService (val), u286 (ref)
    if not RunService:IsServer() then
        return false
    end

    if not u286 then
        u286 = require(game.ServerStorage:WaitForChild("CollectiblesServer"))
    end

    return u286.Collect(a1, a2)
end

function u279.FetchForTarget(a1) -- Line: 994; upvalues: getExplicitActiveTokensForTarget (val)
    return (getExplicitActiveTokensForTarget(a1))
end

function u279.GetActiveCollectibles() -- Line: 997; upvalues: u135 (ref)
    return u135
end

function u279.MarkActiveTokenSetDirty(a1) -- Line: 1001; upvalues: removeTokenFromIndexes (val), u137 (ref)
    if a1 and not a1.IsActive then
        removeTokenFromIndexes(a1)
    end

    u137 = u137 + 1

    return u137
end

function u279.GetActiveTokenRevision() -- Line: 1008; upvalues: u137 (ref)
    return u137
end

function u279.FetchValidForTarget(a1) -- Line: 1011; upvalues: PerfDebug (val), getActiveTokensForTarget (val)
    PerfDebug.Inc("Collectibles.FetchValidForTarget")
    return (getActiveTokensForTarget(a1))
end

function u279.GetActiveTokenIdsForTarget(a1) -- Line: 1015; upvalues: RunService (val), getActiveTokensForTarget (val)
    local v1 = {}

    if RunService:IsServer() and a1 then
        for i, v in ipairs((getActiveTokensForTarget(a1))) do
            if v.ID ~= nil then
                v1[(tostring(v.ID))] = true
            end
        end

        return v1
    end

    return v1
end

local function partData()
    -- Line: 1027
    -- upvalues: u135 (ref), u285 (ref), Players (val), buildPlayerBuckets (val), getNearbyGlobalPlayers (val)
    -- upvalues: getNearbyExplicitPlayers (val), debugCollectible (val), u279 (val), removeTokenFromIndexes (val)
    -- upvalues: u137 (ref), flushAutoCollects (val)
    local Item, Item_2, v1, v2, v3, v4, v5, v6, v7, v8

    if #u135 == 0 then
        return
    end

    if not u285 then
        u285 = require(game.ServerStorage:WaitForChild("PlayerTools"))
    end

    local v9, v10 = u285.GetPositions()
    v9 = v9 or {}

    if type(v10) ~= "table" then
        v10 = Players:GetPlayers()
    end

    local v11, v12 = buildPlayerBuckets(v9, v10)
    v10 = tick()
    local v13 = u135
    local v14 = nil
    local v15 = 0
    local v16 = nil
    local v17 = nil
    local v18 = 1

    while v18 <= #v13 do
        v1 = v13[v18]
        v2 = false

        if not v1.IsActive then
            v3 = v1._Indexed == true
            removeTokenFromIndexes(v1)

            if v3 then
                u137 = u137 + 1
            end
        else
            if not v1 then
                v5 = false
            elseif v1.IsGlobalToken == nil then
                v5 = false

                if v1.Target == nil then
                    v5 = false

                    if v1.Targets == nil then
                        v5 = v1.HasExplicitTargets ~= true
                    end
                end
            else
                v5 = v1.IsGlobalToken == true
            end

            if not v5 then
                v5, v6 = getNearbyExplicitPlayers(v1, v9)
                v3 = v5
                v4 = v6
            else
                v3 = getNearbyGlobalPlayers(v1, v9, v11)
                v4 = v12
            end

            if v3 then
                v5 = if not (#v3 > 1) then v3[1] else v3[math.random(#v3)]
                v16 = v16 or {}
                v17 = v17 or {}
                v8 = false

                if typeof(v5) == "Instance" then
                    v8 = v5:IsA("Player") and v5.Parent ~= nil
                end

                if v8 then
                    v1._PendingAutoCollect = true
                    v8 = v16[v5]

                    if not v8 then
                        v16[v5] = {}
                    end

                    v8[#v8 + 1] = v1
                    v17[#v17 + 1] = v1
                end
            end

            if v1._PendingAutoCollect then
                v2 = true
            elseif not v1.Collected then
                if v4 then
                    if v1.Permanent then
                        v2 = true
                    elseif not (v10 - v1.Start < v1.Dur) then
                        if not v1 then
                            v7 = "nil"
                        elseif not v1.Type then
                            Item_2 = v1.Item
                            v7 = if not Item_2 then
                                "Unknown"
                            else
                                tostring(Item_2.Type or Item_2.Category or Item_2.Source or Item_2.VisibleSource or "Item")
                        else
                            v7 = tostring(v1.Type)
                        end

                        debugCollectible("Expire", v7, "id=", v1.ID, "collected=", tostring(v1.Collected), "source=", v1.Source or (if not v1.Item then "nil" else v1.Item.VisibleSource or v1.Item.Source or "nil"))
                        u279.Destroy(v1)
                    else
                        v2 = true
                    end
                elseif not v1.Permanent then
                    if not v1 then
                        v7 = "nil"
                    elseif not v1.Type then
                        Item = v1.Item
                        v7 = if not Item then
                            "Unknown"
                        else
                            tostring(Item.Type or Item.Category or Item.Source or Item.VisibleSource or "Item")
                    else
                        v7 = tostring(v1.Type)
                    end

                    debugCollectible("Destroy no active target", v7, "id=", v1.ID, "collected=", tostring(v1.Collected), "source=", v1.Source or (if not v1.Item then "nil" else v1.Item.VisibleSource or v1.Item.Source or "nil"))
                    u279.Destroy(v1)
                elseif v1.Permanent then
                    v2 = true
                elseif not (v10 - v1.Start < v1.Dur) then
                    if not v1 then
                        v7 = "nil"
                    elseif not v1.Type then
                        Item_2 = v1.Item
                        v7 = if not Item_2 then
                            "Unknown"
                        else
                            tostring(Item_2.Type or Item_2.Category or Item_2.Source or Item_2.VisibleSource or "Item")
                    else
                        v7 = tostring(v1.Type)
                    end

                    debugCollectible("Expire", v7, "id=", v1.ID, "collected=", tostring(v1.Collected), "source=", v1.Source or (if not v1.Item then "nil" else v1.Item.VisibleSource or v1.Item.Source or "nil"))
                    u279.Destroy(v1)
                else
                    v2 = true
                end
            end
        end

        if v2 then
            v15 = v15 + 1

            if v14 then
                v14[v15] = v1
            end
        elseif not v14 then
            v14 = table.create((math.max(0, #v13 - 1)))

            for i = 1, v15 do
                v14[i] = v13[i]
            end
        end

        v18 = v18 + 1
    end

    if v14 then
        u135 = v14
    end

    if v16 then
        flushAutoCollects(v16, v17)
    end
end

function u279.Update() -- Line: 1118; upvalues: partData (val)
    local success, err = pcall(partData)

    if not success then
        warn(err)
    end
end

function u279.InitPlayer(a1) -- Line: 1125; upvalues: u288 (val)
    u288[a1] = {}
end

function u279.InitModelsForPlayer(a1)
    -- Line: 1129
    -- upvalues: u285 (ref), getActiveTokensForTarget (val), queueSpawn (val)
    task.spawn(function()
        -- Line: 1130
        -- upvalues: u285 (upval), a1 (val), getActiveTokensForTarget (upval), queueSpawn (upval)
        if not u285 then
            u285 = require(game.ServerStorage:WaitForChild("PlayerTools"))
        end

        if u285.IsActive(a1) then
            for i, v in ipairs((getActiveTokensForTarget(a1))) do
                queueSpawn(a1, v.SpawnParams)
            end
        end
    end)
end

function u279.RemovePlayer(a1) -- Line: 1138; upvalues: u279 (val), u288 (val), u149 (val)
    local v1 = u279.FetchForTarget(a1)

    if #v1 > 0 then
        for i, v in ipairs(v1) do
            if v.AlwaysCollect then
                u279.Collect(v, a1)
            end
        end
    end

    u288[a1] = nil
    u149[a1] = nil
end

function u279.DestroyBeeAbilitiesForPlayer(a1) -- Line: 1151; upvalues: u279 (val)
    local v1 = u279.FetchForTarget(a1)

    if #v1 > 0 then
        for i, v in ipairs(v1) do
            if v.FromBeeAbility then
                u279.Destroy(v)
            end
        end
    end
end

if RunService:IsServer() then
    local u238 = 0
    RunService.Heartbeat:Connect(function(a1) -- Line: 1170; upvalues: u238 (ref), u279 (val)
        u238 = u238 + a1

        if u238 < 0.03333333333333333 then
            return
        end

        u238 = u238 % 0.03333333333333333
        u279.Update()
    end)
end

return u279