--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Client.Animation.CollectiblesAnimator
-- Decompile time: 13.46 ms

local v1
local u0 = {}
local PerfDebug = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("PerfDebug"))
local C = ((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("ItemsAndEconomy")):WaitForChild("Collectibles")):FindFirstChild("C")

if not C then
    C = script:FindFirstChild("C")
end

if not C then
    C = Instance.new("Part")
    C.Size = Vector3.new(2, 2, 2)
    local v2 = Instance.new("Decal", C)
    v2.Name = "FrontDecal"
    v2 = Instance.new("Decal", C)
    v2.Name = "BackDecal"
    v2 = Instance.new("ParticleEmitter", C)
    v2.Name = "Sparkles"
end

local function getTemplateTokenSize() -- Line: 16; upvalues: C (ref)
    if C:IsA("BasePart") then
        local Size = C.Size

        if 0.05 < Size.X and 0.05 < Size.Y and 0.05 < Size.Z then
            return Size
        end
    end

    return (Vector3.new(2, 2, 2))
end

if not C:IsA("BasePart") then
    v1 = Vector3.new(2, 2, 2)
else
    local Size = C.Size
    v1 = if not (0.05 < Size.X) then
        Vector3.new(2, 2, 2)
    else
        if not (0.05 < Size.Y) then
            Vector3.new(2, 2, 2)
        else
            if not (0.05 < Size.Z) then Vector3.new(2, 2, 2) else Size
end

local v3 = v1 * Vector3.new(1.5, 1.5, 1.5)
C.Anchored = true
local Sparkles = C:FindFirstChild("Sparkles")

if not Sparkles then
    Sparkles = script:WaitForChild("TreasureSparkles")
else
    Sparkles.Parent = nil
end

local Collectibles = game.Workspace:FindFirstChild("Collectibles")

if not Collectibles then
    Collectibles = Instance.new("Folder")
    Collectibles.Name = "Collectibles"
    Collectibles.Parent = game.Workspace
end

local ClientCollectibleTokenPool = (game:GetService("ReplicatedStorage")):FindFirstChild("ClientCollectibleTokenPool")

if not ClientCollectibleTokenPool then
    ClientCollectibleTokenPool = Instance.new("Folder")
    ClientCollectibleTokenPool.Name = "ClientCollectibleTokenPool"
    ClientCollectibleTokenPool.Parent = game:GetService("ReplicatedStorage")
end

v3 = game.Workspace:FindFirstChild("ClientCollectibleTokenPool")

if v3 and v3:IsA("Folder") then
    v3:Destroy()
end

local u150 = CFrame.new(0, -10000, 0)
local u154 = Instance.new("Sound")
u154.Volume = 0.25
u154.SoundId = "rbxassetid://500472891"

if workspace.ServerType == "Release" then
    local IsReleaseGame = require(game.ReplicatedFirst.PlaceInfo).IsReleaseGame
end

local TokenVisualAnimator = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Animation")):WaitForChild("TokenVisualAnimator"))
local u188 = CFrame.fromEulerAnglesXYZ(0, 0, 1.5707963267948966)
local u189 = {}
local u190 = {}
local u191 = {}
local u192 = {}
local u193 = {}
local u194 = 0
local u195 = false
local u196 = nil
local u197 = false
local u198 = {}
local u199 = false

local function getServerTickNow() -- Line: 83
    local success, err = pcall(function() -- Line: 84
        return workspace:GetServerTimeNow()
    end)

    if success and type(err) == "number" then
        return err
    end

    local ServerTick = workspace:FindFirstChild("ServerTick")

    if ServerTick and typeof(ServerTick.Value) == "number" then
        return ServerTick.Value
    end

    return tick()
end

local function rememberTerminalToken(a1) -- Line: 98; upvalues: u192 (val), getServerTickNow (val)
    if a1 == nil then
        return
    end

    u192[a1] = getServerTickNow() + 120
end

local function sweepTerminalTokens(a1) -- Line: 105; upvalues: u192 (val)
    for k, v in pairs(u192) do
        if v <= a1 then
            u192[k] = nil
        end
    end
end

local function debugCollectible(...) -- Line: 113
end

local function debugName(a1) -- Line: 119
    if not a1 then
        return "nil"
    end

    return (tostring(a1.DebugName or a1.DebugType or a1.DebugItemType or a1.DebugItemCategory or "Unknown"))
end

local function runQueuedBatches() -- Line: 126; upvalues: u199 (ref), u198 (val), PerfDebug (val)
    if u199 then
        return
    end

    u199 = true
    task.spawn(function() -- Line: 131; upvalues: u198 (upval), PerfDebug (upval), u199 (upval)
        local v1, v2, v3, v4

        while true do
            if not (#u198 > 0) then
                break
            end

            v1 = os.clock()
            v2 = 0

            while true do
                if not (#u198 > 0) or not (v2 < 14) or not (os.clock() - v1 < 0.004) then
                    break
                end

                v3 = u198[1]
                v4 = v3.Items[v3.Index]

                if v4 == nil then
                    table.remove(u198, 1)
                    PerfDebug.Inc("CollectiblesAnimator.BatchFinished." .. v3.Name)
                else
                    v3.Handler(v4)

                    v3.Index = v3.Index + 1
                    v2 = v2 + 1
                end
            end

            PerfDebug.Sample("CollectiblesAnimator.BatchQueue", #u198)
            PerfDebug.Sample("CollectiblesAnimator.BatchStepProcessed", v2)
            task.wait()
        end

        u199 = false
    end)
end

local function processBatch(a1, a2, a3) -- Line: 155; upvalues: u198 (val), PerfDebug (val), u199 (ref)
    if type(a2) ~= "table" then
        return
    end

    if #a2 <= 12 then
        for i, v in ipairs(a2) do
            a3(v)
        end

        return
    end

    table.insert(
        u198,
        {Index = 1, Name = tostring(a1), Items = a2, Handler = a3}
    )

    PerfDebug.Inc("CollectiblesAnimator.BatchQueued." .. tostring(a1))
    PerfDebug.Sample("CollectiblesAnimator.BatchQueuedSize." .. tostring(a1), #a2)

    if u199 then
        return
    end

    u199 = true
    task.spawn(function() -- Line: 131; upvalues: u198 (upval), PerfDebug (upval), u199 (upval)
        local v1, v2, v3, v4

        while true do
            if not (#u198 > 0) then
                break
            end

            v1 = os.clock()
            v2 = 0

            while true do
                if not (#u198 > 0) or not (v2 < 14) or not (os.clock() - v1 < 0.004) then
                    break
                end

                v3 = u198[1]
                v4 = v3.Items[v3.Index]

                if v4 == nil then
                    table.remove(u198, 1)
                    PerfDebug.Inc("CollectiblesAnimator.BatchFinished." .. v3.Name)
                else
                    v3.Handler(v4)

                    v3.Index = v3.Index + 1
                    v2 = v2 + 1
                end
            end

            PerfDebug.Sample("CollectiblesAnimator.BatchQueue", #u198)
            PerfDebug.Sample("CollectiblesAnimator.BatchStepProcessed", v2)
            task.wait()
        end

        u199 = false
    end)
end

local function clearTokenBodyRuntimeChildren(a1) -- Line: 176
    if not a1 then
        return
    end

    for i, v in ipairs(a1:GetChildren()) do
        if v:IsA("Sound") or v:IsA("ParticleEmitter") then
            v:Destroy()
        end
    end
end

local function resetTokenBody(a1) -- Line: 187; upvalues: clearTokenBodyRuntimeChildren (val), C (ref)
    clearTokenBodyRuntimeChildren(a1)

    a1.Size = Vector3.new(0.0010000000474974513, 0.0010000000474974513, 0.0010000000474974513)
    a1.Anchored = true
    a1.CanCollide = false
    a1.CanTouch = false
    a1.CanQuery = false
    a1.CastShadow = false
    a1.Massless = true
    a1.Color = C.Color
    a1.Material = C.Material
    a1.Transparency = 0
    a1.CFrame = CFrame.new()

    a1:SetAttribute("CollectibleID", nil)
    a1:SetAttribute("DebugName", nil)
    a1:SetAttribute("DebugSource", nil)

    local FrontDecal = a1:FindFirstChild("FrontDecal")

    if FrontDecal then
        local FrontDecal_2 = C:FindFirstChild("FrontDecal")
        FrontDecal.Texture = FrontDecal_2 and FrontDecal_2.Texture or ""
        FrontDecal.Color3 = Color3.new(1, 1, 1)
        FrontDecal.Transparency = 0
    end

    local BackDecal = a1:FindFirstChild("BackDecal")

    if BackDecal then
        local BackDecal_2 = C:FindFirstChild("BackDecal")
        BackDecal.Texture = BackDecal_2 and BackDecal_2.Texture or ""
        BackDecal.Color3 = Color3.new(1, 1, 1)
        BackDecal.Transparency = 0
    end
end

local function hidePooledTokenBody(a1) -- Line: 219; upvalues: u150 (val)
    a1.Anchored = true
    a1.CanCollide = false
    a1.CanTouch = false
    a1.CanQuery = false
    a1.CastShadow = false
    a1.Massless = true
    a1.CFrame = u150
    a1.Transparency = 1
    local FrontDecal = a1:FindFirstChild("FrontDecal")

    if FrontDecal then
        FrontDecal.Transparency = 1
    end

    local BackDecal = a1:FindFirstChild("BackDecal")

    if BackDecal then
        BackDecal.Transparency = 1
    end
end

local function acquireTokenBody()
    -- Line: 238
    -- upvalues: u193 (val), ClientCollectibleTokenPool (ref), PerfDebug (val), C (ref), resetTokenBody (val)
    local u24 = table.remove(u193)

    while u24 do
        if pcall(function() -- Line: 241; upvalues: u24 (ref), ClientCollectibleTokenPool (upval)
            u24.Parent = ClientCollectibleTokenPool
        end) then
            break
        end

        PerfDebug.Inc("CollectiblesAnimator.PoolDiscardDestroyed")

        u24 = table.remove(u193)
    end

    if not u24 then
        u24 = C:Clone()
        u24.Parent = ClientCollectibleTokenPool

        PerfDebug.Inc("CollectiblesAnimator.Clone")
        PerfDebug.Inc("CollectiblesAnimator.PoolMiss")
    else
        PerfDebug.Inc("CollectiblesAnimator.PoolReuse")
    end

    resetTokenBody(u24)

    return u24
end

local function releaseTokenBody(a1)
    -- Line: 262
    -- upvalues: TokenVisualAnimator (val), u191 (val), clearTokenBodyRuntimeChildren (val), u193 (val), PerfDebug (val)
    -- upvalues: u150 (val), ClientCollectibleTokenPool (ref)
    TokenVisualAnimator.Unregister(a1)

    local Body = a1

    if Body then
        Body = a1.Body
    end

    if not Body then
        return
    end

    local ID = a1.ID

    if ID ~= nil and u191[ID] == Body then
        u191[ID] = nil
    end

    a1.Body = nil
    clearTokenBodyRuntimeChildren(Body)

    if a1.Rainbow or #u193 >= 180 then
        Body:Destroy()
        PerfDebug.Inc("CollectiblesAnimator.DestroyBody")
    elseif not pcall(function() -- Line: 278; upvalues: Body (val), u150 (upval), ClientCollectibleTokenPool (upval)
        local v1 = Body
        v1.Anchored = true
        v1.CanCollide = false
        v1.CanTouch = false
        v1.CanQuery = false
        v1.CastShadow = false
        v1.Massless = true
        v1.CFrame = u150
        v1.Transparency = 1
        local FrontDecal = v1:FindFirstChild("FrontDecal")

        if FrontDecal then
            FrontDecal.Transparency = 1
        end

        local BackDecal = v1:FindFirstChild("BackDecal")

        if BackDecal then
            BackDecal.Transparency = 1
        end

        Body.Parent = ClientCollectibleTokenPool
    end) then
        Body:Destroy()
        PerfDebug.Inc("CollectiblesAnimator.ReleaseDestroyed")
    else
        table.insert(u193, Body)
        PerfDebug.Inc("CollectiblesAnimator.Release")
    end

    PerfDebug.Sample("CollectiblesAnimator.PoolSize", #u193)
end

local function cleanupVisualRecord(a1) -- Line: 293; upvalues: TokenVisualAnimator (val), releaseTokenBody (val)
    if not a1 then
        return
    end

    TokenVisualAnimator.Unregister(a1)
    releaseTokenBody(a1)
end

local function destroyDuplicateBodies(a1) -- Line: 301; upvalues: Collectibles (ref), u191 (val), PerfDebug (val)
    if a1 ~= nil and Collectibles then
        local v1 = u191[a1]

        if v1 and v1.Parent then
            v1:Destroy()

            u191[a1] = nil
            PerfDebug.Inc("CollectiblesAnimator.IndexedDuplicateDestroy")

            return
        end

        u191[a1] = nil
        v1 = Collectibles:FindFirstChild("Collectible_" .. (tostring(a1)))

        if v1 then
            v1:Destroy()
            PerfDebug.Inc("CollectiblesAnimator.NamedDuplicateDestroy")
        end
    end
end

local function isExpiredPayload(a1) -- Line: 322; upvalues: getServerTickNow (val)
    local v1 = tonumber(a1 and a1.Dur)
    local v2 = tonumber(a1 and a1.SpawnTime)

    if v1 and v2 then
        return v1 <= getServerTickNow() - v2
    end

    return false
end

local function sweepOrphanBodies() -- Line: 331; upvalues: Collectibles (ref), u189 (val), u191 (val)
    local Attribute, v1, v2, v3

    if not Collectibles then
        return
    end

    for i, v in ipairs(Collectibles:GetChildren()) do
        Attribute = v:GetAttribute("CollectibleID")
        v1 = v.Name:match("^Collectible_(.+)$")

        if Attribute ~= nil or v1 ~= nil then
            v2 = Attribute or tonumber(v1) or v1
            v3 = u189[v2]

            if not v3 then
                if u191[v2] == v then
                    u191[v2] = nil
                end

                v:Destroy()
            elseif v3.Body == v then
                u191[v2] = v
            else
                if u191[v2] == v then
                    u191[v2] = nil
                end

                v:Destroy()
            end
        end
    end
end

local function syncActiveTokenIds(a1)
    -- Line: 354
    -- upvalues: u189 (val), debugCollectible (val), u0 (val), TokenVisualAnimator (val), releaseTokenBody (val)
    -- upvalues: u192 (val), getServerTickNow (val)
    if type(a1) ~= "table" then
        return
    end

    local v1 = tick()
    local v2 = {}
    local v3 = {}

    for k, v in pairs(u189) do
        if v.Collecting or a1[tostring(k)] then
            v.SyncMissingSince = nil
        elseif not v.Body or not v.Body.Parent then
            table.insert(v3, k)
        elseif not v.SyncMissingSince then
            v.SyncMissingSince = v1
        elseif 0.75 <= v1 - v.SyncMissingSince then
            debugCollectible("Sync animating stale token", v.DebugName or "Unknown", "id=", k)
            table.insert(v2, k)
        end
    end

    for i, i2 in ipairs(v2) do
        if u189[i2] then
            u0.AnimateCollect({ID = i2})
        end
    end

    for i3, j in ipairs(v3) do
        v2 = u189[j]

        if v2 then
            if v2 then
                TokenVisualAnimator.Unregister(v2)
                releaseTokenBody(v2)
            end

            if j ~= nil then
                u192[j] = getServerTickNow() + 120
            end

            u189[j] = nil
        end
    end
end

local function getClientTreasureList() -- Line: 390
    local v1 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("ClientStatCache")):Get()

    if not v1 then
        return nil
    end

    if type(v1.Treasures) ~= "table" then
        v1.Treasures = {}
    end

    return v1.Treasures
end

local function clientOwnsTreasure(a1) -- Line: 401; upvalues: getClientTreasureList (val)
    local v1 = getClientTreasureList()

    if v1 and a1 then
        for i, v in ipairs(v1) do
            if v == a1 then
                return true
            end
        end

        return false
    end

    return false
end

local function applyCollectedTreasureVisual(a1, a2) -- Line: 414; upvalues: getClientTreasureList (val)
    local Body
    local v1 = getClientTreasureList()

    if v1 and a2 then
        local v2 = getClientTreasureList()

        if v2 then
            if a2 then
                for i, v in ipairs(v2) do
                    if v == a2 then
                        if false then
                            table.insert(v1, a2)
                        end

                        if not a1 then
                            return
                        end

                        a1.Transparency = 0.7
                        a1.TreasureCollected = true
                        Body = a1.Body

                        if Body and Body.Parent then
                            if not a1.Transparent then
                                Body.Transparency = 0.7
                            end

                            if a1.Front then
                                a1.Front.Transparency = 0.7
                            end

                            if a1.Back then
                                a1.Back.Transparency = 0.7
                            end

                            for i2, i3 in ipairs(Body:GetChildren()) do
                                if i3:IsA("ParticleEmitter") then
                                    i3:Destroy()
                                end
                            end

                            return
                        end

                        return
                    end
                end
            end
        end

        if true then
            table.insert(v1, a2)
        end
    end

    if not a1 then
        return
    end

    a1.Transparency = 0.7
    a1.TreasureCollected = true
    Body = a1.Body

    if Body and Body.Parent then
        if not a1.Transparent then
            Body.Transparency = 0.7
        end

        if a1.Front then
            a1.Front.Transparency = 0.7
        end

        if a1.Back then
            a1.Back.Transparency = 0.7
        end

        for i4, j in ipairs(Body:GetChildren()) do
            if j:IsA("ParticleEmitter") then
                j:Destroy()
            end
        end
    end
end

function u0.Spawn(a1)
    -- Line: 446
    -- upvalues: debugCollectible (val), u192 (val), getServerTickNow (val), u189 (val), TokenVisualAnimator (val)
    -- upvalues: releaseTokenBody (val), destroyDuplicateBodies (val), C (ref), acquireTokenBody (val), Sparkles (ref)
    -- upvalues: Collectibles (ref), u154 (val), PerfDebug (val), getClientTreasureList (val)
    -- upvalues: applyCollectedTreasureVisual (val), u191 (val)
    if a1 and a1.ID ~= nil and typeof(a1.Pos) == "Vector3" then
        local u198
        debugCollectible("Spawn", if a1 then tostring(a1.DebugName or a1.DebugType or a1.DebugItemType or a1.DebugItemCategory or "Unknown") else "nil", "id=", a1.ID, "source=", a1.DebugSource or "nil", "fromBee=", tostring(a1.DebugFromBeeAbility == true), "noAbility=", tostring(a1.DebugNoAbilityCollect == true), "pos=", tostring(a1.Pos), "dur=", (tostring(a1.Dur)))

        if u192[a1.ID] then
            debugCollectible("Spawn skipped terminal token", if a1 then tostring(a1.DebugName or a1.DebugType or a1.DebugItemType or a1.DebugItemCategory or "Unknown") else "nil", "id=", a1.ID)
            return
        end

        local v1 = tonumber(a1 and a1.Dur)
        local v2 = tonumber(a1 and a1.SpawnTime)

        if if not v1 then false else if v2 then v1 <= getServerTickNow() - v2 else false then
            debugCollectible("Spawn skipped expired token", if a1 then tostring(a1.DebugName or a1.DebugType or a1.DebugItemType or a1.DebugItemCategory or "Unknown") else "nil", "id=", a1.ID)

            local ID_2 = a1.ID

            if ID_2 == nil then
                return
            end

            u192[ID_2] = getServerTickNow() + 120

            return
        end

        local v3 = u189[a1.ID]

        if v3 then
            debugCollectible("Spawn replacing duplicate local token", if a1 then tostring(a1.DebugName or a1.DebugType or a1.DebugItemType or a1.DebugItemCategory or "Unknown") else "nil", "id=", a1.ID)

            if v3 then
                TokenVisualAnimator.Unregister(v3)
                releaseTokenBody(v3)
            end

            u189[a1.ID] = nil
        end

        destroyDuplicateBodies(a1.ID)

        if not C:IsA("BasePart") then
            u198 = Vector3.new(2, 2, 2)
        else
            local Size = C.Size
            u198 = if not (0.05 < Size.X) then
                Vector3.new(2, 2, 2)
            else
                if not (0.05 < Size.Y) then
                    Vector3.new(2, 2, 2)
                else
                    if not (0.05 < Size.Z) then Vector3.new(2, 2, 2) else Size
        end

        local u200 = acquireTokenBody()

        if u200:IsA("BasePart") then
            u200.Size = Vector3.new(0.0010000000474974513, 0.0010000000474974513, 0.0010000000474974513)
        end

        u200.Anchored = true
        u200.CanCollide = false
        u200.CanTouch = false
        u200.CanQuery = false
        u200.CastShadow = false
        u200.Massless = true
        u200.Name = "Collectible_" .. tostring(a1.ID)

        u200:SetAttribute("CollectibleID", a1.ID)
        u200:SetAttribute("DebugName", if a1 then tostring(a1.DebugName or a1.DebugType or a1.DebugItemType or a1.DebugItemCategory or "Unknown") else "nil")
        u200:SetAttribute("TreasureID", a1.TreasureID)

        if a1.DebugSource ~= nil then
            u200:SetAttribute("DebugSource", (tostring(a1.DebugSource)))
        end

        if a1.Color then
            u200.Color = a1.Color
        end

        if u200:FindFirstChild("FrontDecal") and a1.Icon then
            u200.FrontDecal.Texture = a1.Icon
        end

        if u200:FindFirstChild("BackDecal") and a1.Icon then
            u200.BackDecal.Texture = a1.Icon
        end

        u200.CFrame = CFrame.new(a1.Pos)
        u200.Transparency = 0

        if u200:FindFirstChild("FrontDecal") then
            u200.FrontDecal.Transparency = 0
        end

        if u200:FindFirstChild("BackDecal") then
            u200.BackDecal.Transparency = 0
        end

        if a1.Glow then
            u200.Material = Enum.Material.Neon
        end

        if a1.Sparkles and Sparkles then
            Sparkles:Clone().Parent = u200
        end

        if a1.IconColor then
            u200.FrontDecal.Color3 = a1.IconColor
            u200.BackDecal.Color3 = a1.IconColor
        end

        if a1.Rainbow then
            require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Animation")):WaitForChild("RainbowPartAnimator")).AddPart(u200)
        end

        u200.Parent = Collectibles

        if a1.SilentSpawn then
            if workspace:GetAttribute("PerfDiag_Tokens_NoSpawnSound") == true then
                PerfDebug.Inc("CollectiblesAnimator.Toggle.NoSpawnSound")
            end
        elseif workspace:GetAttribute("PerfDiag_Tokens_NoSpawnSound") ~= true then
            v2 = u154:Clone()
            v2.Parent = u200

            v2:Play()
        elseif workspace:GetAttribute("PerfDiag_Tokens_NoSpawnSound") == true then
            PerfDebug.Inc("CollectiblesAnimator.Toggle.NoSpawnSound")
        end

        local u370 = {Body = u200, Dur = a1.Dur, SpawnTime = a1.SpawnTime}
        u370.Front = u200:FindFirstChild("FrontDecal")
        u370.Back = u200:FindFirstChild("BackDecal")
        u370.ID = a1.ID
        u370.DebugName = if a1 then
            tostring(a1.DebugName or a1.DebugType or a1.DebugItemType or a1.DebugItemCategory or "Unknown")
        else
            "nil"
        u370.DebugSource = a1.DebugSource
        u370.TreasureID = a1.TreasureID
        u370.Rainbow = a1.Rainbow == true

        task.delay(
            0.35,
            function() -- Line: 538; upvalues: u189 (upval), a1 (val), u370 (val), u200 (val), u198 (val)
                if u189[a1.ID] == u370 and u200.Parent and u200:IsA("BasePart") then
                    local Size = u200.Size

                    if Size.X <= 0.05 and Size.Y <= 0.05 and Size.Z <= 0.05 then
                        u200.Size = u198
                    end
                end
            end
        )

        if a1.Transparent then
            u200.Transparency = 1
            u370.Transparent = true
        end

        if a1.TreasureID then
            local TreasureID_2 = a1.TreasureID
            local v4 = getClientTreasureList()

            if v4 then
                if TreasureID_2 then
                    for i, v in ipairs(v4) do
                        if v == TreasureID_2 then
                            if true then
                                applyCollectedTreasureVisual(u370, a1.TreasureID)
                            end

                            u189[a1.ID] = u370
                            u191[a1.ID] = u200

                            TokenVisualAnimator.Register(
                                u370,
                                u200,
                                {
                                    SpinDuration = 1,
                                    SpawnDuration = 1.5,
                                    SpawnStartSize = Vector3.new(0.0010000000474974513, 0.0010000000474974513, 0.0010000000474974513),
                                    Front = u370.Front,
                                    Back = u370.Back,
                                    BaseCFrame = u200.CFrame,
                                    SpawnTargetSize = u198,
                                }
                            )

                            return
                        end
                    end
                end
            end

            if false then
                applyCollectedTreasureVisual(u370, a1.TreasureID)
            end
        end

        u189[a1.ID] = u370
        u191[a1.ID] = u200

        TokenVisualAnimator.Register(
            u370,
            u200,
            {
                SpinDuration = 1,
                SpawnDuration = 1.5,
                SpawnStartSize = Vector3.new(0.0010000000474974513, 0.0010000000474974513, 0.0010000000474974513),
                Front = u370.Front,
                Back = u370.Back,
                BaseCFrame = u200.CFrame,
                SpawnTargetSize = u198,
            }
        )

        return
    end

    debugCollectible("Spawn skipped malformed token", if a1 then tostring(a1.DebugName or a1.DebugType or a1.DebugItemType or a1.DebugItemCategory or "Unknown") else "nil")
end

function u0.Destroy(a1)
    -- Line: 565
    -- upvalues: u189 (val), debugCollectible (val), TokenVisualAnimator (val), releaseTokenBody (val), u192 (val)
    -- upvalues: getServerTickNow (val)
    local v1 = u189[a1]

    if not v1 then
        if a1 ~= nil then
            u192[a1] = getServerTickNow() + 120
        end

        debugCollectible("Destroy missing local token", "id=", a1)

        return
    end

    debugCollectible("Destroy", v1.DebugName or "Unknown", "id=", a1)

    if v1 then
        TokenVisualAnimator.Unregister(v1)
        releaseTokenBody(v1)
    end

    u189[a1] = nil

    if a1 == nil then
        return
    end

    u192[a1] = getServerTickNow() + 120
end

function u0.AnimateCollect(a1)
    -- Line: 578
    -- upvalues: u189 (val), applyCollectedTreasureVisual (val), debugCollectible (val), TokenVisualAnimator (val)
    -- upvalues: releaseTokenBody (val), u192 (val), getServerTickNow (val), PerfDebug (val), u188 (val), C (ref)
    local ID = a1.ID
    local u3 = u189[ID]

    if a1.TreasureCollected then
        applyCollectedTreasureVisual(u3, a1.TreasureID or u3 and u3.TreasureID)
        return
    end

    if not u3 then
        if ID ~= nil then
            u192[ID] = getServerTickNow() + 120
        end

        debugCollectible("Collect missing local token", "id=", ID)

        return
    end

    debugCollectible("Collect", u3.DebugName or "Unknown", "id=", ID, "source=", u3.DebugSource or "nil")

    local Body = u3.Body

    if Body and Body.Parent then
        local v1
        u3.Collecting = true
        u3.SyncMissingSince = nil

        if ID ~= nil then
            u192[ID] = getServerTickNow() + 120
        end

        if workspace:GetAttribute("PerfDiag_Tokens_NoCollectVisual") == true then
            PerfDebug.Inc("CollectiblesAnimator.Toggle.NoCollectVisual")

            if u189[ID] == u3 then
                u189[ID] = nil
            end

            releaseTokenBody(u3)

            return
        end

        if not a1.Sound then
            if a1.Sound then
                PerfDebug.Inc("CollectiblesAnimator.Toggle.NoCollectSound")
            end
        elseif workspace:GetAttribute("PerfDiag_Tokens_NoCollectSound") ~= true then
            local Sound = Instance.new("Sound")
            Sound.SoundId = a1.Sound.ID
            Sound.Volume = a1.Sound.Volume
            Sound.PlaybackSpeed = a1.Sound.Speed

            if not a1.Sound.Long then
                Sound.Parent = Body
                Sound:Play()
            else
                require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Effects")):WaitForChild("SoundTools")).Play(Sound, u3.Body.Position, 2, true)
            end
        elseif a1.Sound then
            PerfDebug.Inc("CollectiblesAnimator.Toggle.NoCollectSound")
        end

        if not u3.Transparent then
            Body.Transparency = 0
        end

        Body.FrontDecal.Transparency = 0
        Body.BackDecal.Transparency = 0
        local v2 = (Body.CFrame + Vector3.new(0, 3.5, 0)) * u188
        local PlayCollect = TokenVisualAnimator.PlayCollect

        if not C:IsA("BasePart") then
            v1 = Vector3.new(2, 2, 2)
        else
            local Size = C.Size
            v1 = if not (0.05 < Size.X) then
                Vector3.new(2, 2, 2)
            else
                if not (0.05 < Size.Y) then
                    Vector3.new(2, 2, 2)
                else
                    if not (0.05 < Size.Z) then Vector3.new(2, 2, 2) else Size
        end

        if PlayCollect(
            u3,
            v2,
            v1 * Vector3.new(1.5, 1.5, 1.5),
            0.8,
            0.2,
            function() -- Line: 632; upvalues: u189 (upval), ID (val), u3 (val), releaseTokenBody (upval)
                if u189[ID] == u3 then
                    u189[ID] = nil
                end

                releaseTokenBody(u3)
            end
        ) then
            return
        end

        if u189[ID] == u3 then
            u189[ID] = nil
        end

        releaseTokenBody(u3)

        return
    end

    if u3 then
        TokenVisualAnimator.Unregister(u3)
        releaseTokenBody(u3)
    end

    u189[ID] = nil

    if ID == nil then
        return
    end

    u192[ID] = getServerTickNow() + 120
end

function u0.Init()
    -- Line: 650
    -- upvalues: u195 (ref), u196 (ref), u0 (val), processBatch (val), syncActiveTokenIds (val), u197 (ref)
    if u195 and u196 then
        return
    end

    local CollectibleEvent = ((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Network")):WaitForChild("Events")):WaitForChild("CollectibleEvent")
    local RemotePayloadCodec = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Network")):WaitForChild("RemotePayloadCodec"))
    u196 = CollectibleEvent.OnClientEvent:Connect(function(a1, a2)
        -- Line: 657
        -- upvalues: RemotePayloadCodec (val), u0 (upval), processBatch (upval), syncActiveTokenIds (upval)
        if RemotePayloadCodec.IsPacket(a1) then
            local v1 = RemotePayloadCodec.UnpackArgs(a1)
            a1 = v1[1]
            a2 = v1[2]
        end

        if a1 == "Spawn" then
            u0.Spawn(a2)
            return
        end

        if a1 == "SpawnMany" then
            processBatch("SpawnMany", a2, u0.Spawn)
            return
        end

        if a1 == "Collect" then
            u0.AnimateCollect(a2)
            return
        end

        if a1 == "CollectMany" then
            processBatch("CollectMany", a2, u0.AnimateCollect)
            return
        end

        if a1 == "Destroy" then
            u0.Destroy(a2)
            return
        end

        if a1 == "DestroyMany" then
            processBatch("DestroyMany", a2, u0.Destroy)
            return
        end

        if a1 == "Sync" then
            syncActiveTokenIds(a2)
        end
    end)
    u195 = true

    require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Network")):WaitForChild("Events")).ClientCall("ClientCollectiblesReady")

    if not u197 then
        u197 = true
        task.spawn(function() -- Line: 684; upvalues: u0 (upval)
            while true do
                task.wait(0.1)
                u0.Update()
            end
        end)
    end
end

function u0.Update()
    -- Line: 693
    -- upvalues: getServerTickNow (val), u194 (ref), sweepOrphanBodies (val), u192 (val), u190 (val), u189 (val)
    -- upvalues: debugCollectible (val), TokenVisualAnimator (val), releaseTokenBody (val)
    local Body, v1, v2, v3, v4, v5, v6
    local v7 = getServerTickNow()

    if 3 <= v7 - u194 then
        u194 = v7
        sweepOrphanBodies()

        for k, v in pairs(u192) do
            if v <= v7 then
                u192[k] = nil
            end
        end
    end

    table.clear(u190)

    for k2, i in pairs(u189) do
        if not i.Collecting then
            Body = i.Body

            if not i.Dur or not Body then
                if not Body or not Body.Parent then
                    debugCollectible("Client culled orphan token record", i.DebugName or "Unknown", "id=", k2)

                    if i then
                        TokenVisualAnimator.Unregister(i)
                        releaseTokenBody(i)
                    end

                    if k2 ~= nil then
                        u192[k2] = getServerTickNow() + 120
                    end

                    u190[k2] = i
                end
            elseif Body.Parent then
                v4 = v7 - i.SpawnTime

                if i.Dur <= v4 then
                    v1 = i.DebugName or "Unknown"
                    v3 = math.floor(v4 * 100) / 100

                    debugCollectible("Client expired visible token", v1, "id=", k2, "age=", v3, "dur=", i.Dur)

                    if i then
                        TokenVisualAnimator.Unregister(i)
                        releaseTokenBody(i)
                    end

                    if k2 ~= nil then
                        u192[k2] = getServerTickNow() + 120
                    end

                    u190[k2] = i
                elseif not (i.Dur - 2 < v4) then
                    v5 = i.Transparency or 0

                    if Body.Transparency ~= v5 then
                        Body.Transparency = v5
                    end
                else
                    v5 = (v4 - (i.Dur - 2)) / 2
                    v6 = i.Transparency or 0
                    v1 = 0.75 * v5 * (1 - v6)
                    v2 = 0.4 * v5 * (1 - v6)

                    if Body.Transparency ~= v1 then
                        Body.Transparency = v1
                    end

                    if i.Front and i.Front.Transparency ~= v2 then
                        i.Front.Transparency = v2
                    end

                    if i.Back and i.Back.Transparency ~= v2 then
                        i.Back.Transparency = v2
                    end
                end
            elseif not Body or not Body.Parent then
                debugCollectible("Client culled orphan token record", i.DebugName or "Unknown", "id=", k2)

                if i then
                    TokenVisualAnimator.Unregister(i)
                    releaseTokenBody(i)
                end

                if k2 ~= nil then
                    u192[k2] = getServerTickNow() + 120
                end

                u190[k2] = i
            end
        end
    end

    for k3, j in pairs(u190) do
        if u189[k3] == j then
            u189[k3] = nil
        end
    end
end

return u0