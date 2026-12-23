--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Shared.Network.Events
-- Decompile time: 9.06 ms

local estimateValueBytes, itemPackValuesEqual
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local PerfDebug = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("PerfDebug"))
local RemotePayloadCodec = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Network")):WaitForChild("RemotePayloadCodec"))
local EconomyNumber = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Utils")):WaitForChild("Utils").EconomyNumber)
local u68 = {}
local u69 = {}

script.ChildAdded:Connect(function(a1) -- Line: 10; upvalues: u68 (val)
    if a1 and a1.Parent == script then
        u68[a1.Name] = a1
    end

    return a1
end)

script.ChildRemoved:Connect(function(a1) -- Line: 18; upvalues: u68 (val)
    if u68[a1.Name] == a1 then
        u68[a1.Name] = nil
    end
end)

local function getEvent(a1, a2) -- Line: 24; upvalues: u68 (val)
    local v1
    local v2 = u68[a1]

    if v2 and v2.Parent == script then
        return v2
    end

    if a2 then
        v1 = script:WaitForChild(a1, 10)

        if v1 and v1.Parent == script then
            u68[v1.Name] = v1
        end

        return v1
    end

    v1 = script:FindFirstChild(a1)

    if v1 and v1.Parent == script then
        u68[v1.Name] = v1
    end

    return v1
end

local function perfEnabled() -- Line: 36
    return workspace:GetAttribute("PerfDebugEnabled") == true
end

local function estimatePayloadCost(...) -- Line: 40
    local v1, v2
    local v3 = select("#", ...)

    for i = 1, (select("#", ...)) do
        v1 = select(i, ...)

        if typeof(v1) == "buffer" then
            v3 = v3 + math.ceil((buffer.len(v1)) / 16)
        elseif type(v1) == "table" then
            v2 = 0

            for k in pairs(v1) do
                v2 = v2 + 1

                if v2 >= 50 then
                    break
                end
            end

            v3 = v3 + v2
        end
    end

    return v3
end

function estimateValueBytes(a1, a2) -- Line: 60; upvalues: estimateValueBytes (val)
    local v1 = typeof(a1)

    if v1 == "buffer" then
        return buffer.len(a1)
    end

    if v1 == "string" then
        return #a1
    end

    if v1 == "number" then
        return 8
    end

    if v1 == "boolean" then
        return 1
    end

    if v1 == "Vector3" then
        return 12
    end

    if v1 == "Vector2" then
        return 8
    end

    if v1 == "CFrame" then
        return 48
    end

    if v1 == "Color3" then
        return 12
    end

    if type(a1) ~= "table" then
        return 8
    end

    if a2 >= 2 then
        return 16
    end

    local v2 = 8
    local v3 = 0

    for k, v in pairs(a1) do
        v2 = v2 + estimateValueBytes(k, a2 + 1)
        v2 = v2 + estimateValueBytes(v, a2 + 1)
        v3 = v3 + 1

        if v3 >= 100 then
            break
        end
    end

    return v2
end

local function estimatePayloadBytes(...) -- Line: 97; upvalues: estimateValueBytes (val)
    local v1 = 0

    for i = 1, (select("#", ...)) do
        v1 = v1 + estimateValueBytes(select(i, ...), 0)
    end

    return v1
end

local function recordRemote(a1, a2, ...)
    -- Line: 105
    -- upvalues: PerfDebug (val), estimatePayloadCost (val), estimatePayloadBytes (val)
    if not (workspace:GetAttribute("PerfDebugEnabled") == true) then
        return
    end

    local v1 = tostring(a1)
    PerfDebug.Inc("Events.RemoteRate." .. v1, (math.max(1, (tonumber(a2)) or 1)))
    PerfDebug.Sample("Events.RemotePayload." .. v1, estimatePayloadCost(...))
    PerfDebug.Sample("Events.RemotePayloadBytes." .. v1, estimatePayloadBytes(...))
end

local function recordClientRemote(a1, ...)
    -- Line: 116
    -- upvalues: PerfDebug (val), estimatePayloadCost (val), estimatePayloadBytes (val)
    if not (workspace:GetAttribute("PerfDebugEnabled") == true) then
        return
    end

    local v1 = tostring(a1)
    PerfDebug.Inc("Events.ClientRemoteRate." .. v1)
    PerfDebug.Sample("Events.ClientRemotePayload." .. v1, estimatePayloadCost(...))
    PerfDebug.Sample("Events.ClientRemotePayloadBytes." .. v1, estimatePayloadBytes(...))
end

local function recordCodec(a1, a2, a3, a4, a5) -- Line: 127; upvalues: RemotePayloadCodec (val), PerfDebug (val)
    if not (workspace:GetAttribute("PerfDebugEnabled") == true) then
        return
    end

    local v1 = tostring(a1)
    local v2 = "Events.RemoteCodec." .. (tostring(a2)) .. "." .. v1

    if not a4 then
        PerfDebug.Inc(v2 .. ".Fallback")
        PerfDebug.Inc(v2 .. ".FallbackReason." .. tostring(a5 or "unknown"))

        return
    end

    v1 = RemotePayloadCodec.GetPacketBytes(a4)
    PerfDebug.Inc(v2 .. ".Packed")
    PerfDebug.Sample(v2 .. ".RawBytes", a3 or 0)
    PerfDebug.Sample(v2 .. ".PackedBytes", v1)

    if a3 and a3 > 0 then
        PerfDebug.Sample(v2 .. ".RatioPct", (math.floor(v1 / a3 * 100 + 0.5)))
    end
end

local function packRemotePayload(a1, a2, ...)
    -- Line: 148
    -- upvalues: estimatePayloadBytes (val), RemotePayloadCodec (val), recordCodec (val)
    local v1 = estimatePayloadBytes(...)
    local v2, v3 = RemotePayloadCodec.PackArgs(...)

    recordCodec(a1, a2, v1, v2, v3)

    if v2 then
        return true, v2
    end

    return false, ...
end

local function unpackRemotePayload(a1, a2, ...) -- Line: 158; upvalues: RemotePayloadCodec (val), PerfDebug (val)
    local v1 = false

    if select("#", ...) == 1 then
        v1 = RemotePayloadCodec.IsPacket(select(1, ...))
    end

    local v2 = RemotePayloadCodec.UnpackArgs(...)

    if v1 and workspace:GetAttribute("PerfDebugEnabled") == true then
        PerfDebug.Inc("Events.RemoteCodec." .. (tostring(a2)) .. "." .. (tostring(a1)) .. ".Decoded")
    end

    return v2
end

local function invokeClientWithTimeout(a1, a2, ...) -- Line: 167
    local u2 = nil
    local u3 = false
    local u6 = table.pack(...)

    task.spawn(function() -- Line: 172; upvalues: a1 (val), a2 (val), u6 (val), u2 (ref), u3 (ref)
        local success, err = pcall(function() -- Line: 173; upvalues: a1 (upval), a2 (upval), u6 (upval)
            local v1 = a1
            local v2 = a2
            local v3 = u6
            local n = u6.n

            return v1:InvokeClient(v2, (unpack(v3, 1, n)))
        end)

        if success then
            u2 = err
        end

        u3 = true
    end)

    local v1 = os.clock()

    while not u3 do
        if 10 < os.clock() - v1 then
            warn("TIMEOUT: Client " .. a2.Name .. " failed to return data for " .. a1.Name)
            return nil
        end

        task.wait()
    end

    return u2
end

function u69.Create(a1, a2) -- Line: 194; upvalues: u68 (val)
    local v1
    local v2 = u68[a1]

    if not v2 or v2.Parent ~= script then
        v1 = script:FindFirstChild(a1)

        if v1 and v1.Parent == script then
            u68[v1.Name] = v1
        end
    else
        v1 = v2
    end

    if v1 then
        return
    end

    v1 = Instance.new(if not a2 then "RemoteEvent" else "RemoteFunction")
    v1.Name = a1
    v1.Parent = script
    u68[a1] = v1
end

function u69.ClientCall(a1, ...)
    -- Line: 205
    -- upvalues: RunService (val), u68 (val), recordClientRemote (val), packRemotePayload (val)
    -- upvalues: unpackRemotePayload (val)
    local v1, v2

    if not RunService:IsClient() then
        return nil
    end

    local v3 = u68[a1]

    if not v3 or v3.Parent ~= script then
        v1 = script:WaitForChild(a1, 10)

        if v1 and v1.Parent == script then
            u68[v1.Name] = v1
        end
    else
        v1 = v3
    end

    if not v1 then
        error("Events.ClientCall: No event named \"" .. (tostring(a1)) .. "\"")
        return nil
    end

    recordClientRemote(a1, ...)

    v3, v2 = packRemotePayload(a1, "ClientToServer", ...)

    if v1:IsA("RemoteFunction") then
        local v4 = unpackRemotePayload(a1, "ServerToClientReturn", if not v3 then v1:InvokeServer(...) else v1:InvokeServer(v2))
        return unpack(v4, 1, v4.n)
    end

    if not v3 then
        v1:FireServer(...)
    else
        v1:FireServer(v2)
    end

    return nil
end

function u69.ServerCall(a1, ...)
    -- Line: 237
    -- upvalues: RunService (val), u68 (val), recordRemote (val), packRemotePayload (val), invokeClientWithTimeout (val)
    -- upvalues: unpackRemotePayload (val)
    local v1, v2, v3

    if not RunService:IsServer() then
        return nil
    end

    local v4 = u68[a1]

    if not v4 or v4.Parent ~= script then
        v1 = script:FindFirstChild(a1)

        if v1 and v1.Parent == script then
            u68[v1.Name] = v1
        end
    else
        v1 = v4
    end

    if not v1 then
        error("Events.ServerCall: No event named \"" .. (tostring(a1)) .. "\"")
        return nil
    end

    v4 = table.pack(...)
    local v5 = v4[1]

    if typeof(v5) ~= "Instance" or not v5:IsA("Player") then
        error("Events.ServerCall: First argument must be a Player")
    end

    if v1:IsA("RemoteFunction") then
        local v6
        local n_5 = v4.n
        v2, v3 = packRemotePayload(a1, "ServerToClientInvoke", unpack(v4, 2, n_5))

        if not v2 then
            local n = v4.n
            v6 = invokeClientWithTimeout(v1, v5, unpack(v4, 2, n))
        else
            v6 = invokeClientWithTimeout(v1, v5, v3)
        end

        v3 = unpackRemotePayload(a1, "ClientToServerReturn", v6)

        return unpack(v3, 1, v3.n)
    end

    local n_2 = v4.n
    recordRemote(a1, 1, unpack(v4, 2, n_2))

    local n_3 = v4.n
    v2, v3 = packRemotePayload(a1, "ServerToClient", unpack(v4, 2, n_3))

    if not v2 then
        local n_4 = v4.n
        v1:FireClient(v5, (unpack(v4, 2, n_4)))
    else
        v1:FireClient(v5, v3)
    end

    return nil
end

local u100 = setmetatable(
    {},
    {__mode = "k"}
)
local u101 = {
    A = true,
    R = true,
    G = true,
    c = true,
    q = true,
    Amount = true,
    RawAmount = true,
    Goo = true,
    Converted = true,
    ConvertedAtHive = true,
}
local u102 = {A = true, Amount = true}

local function getItemPackAdditiveKeys(a1) -- Line: 292; upvalues: u101 (val), u102 (val)
    local C = a1.C or a1.Category

    if C == "Pollen" then
        return u101
    end

    if C == "Honey" then
        return u102
    end

    return nil
end

function itemPackValuesEqual(a1, a2) -- Line: 302; upvalues: itemPackValuesEqual (val)
    if (typeof(a1)) ~= typeof(a2) then
        return false
    end

    if type(a1) ~= "table" then
        return a1 == a2
    end

    for k, v in pairs(a1) do
        if not itemPackValuesEqual(v, a2[k]) then
            return false
        end
    end

    for k2 in pairs(a2) do
        if a1[k2] == nil then
            return false
        end
    end

    return true
end

local function sameItemPackMetadata(a1, a2, a3) -- Line: 322; upvalues: itemPackValuesEqual (val)
    for k, v in pairs(a1) do
        if not a3[k] and not itemPackValuesEqual(v, a2[k]) then
            return false
        end
    end

    for k2 in pairs(a2) do
        if not a3[k2] and a1[k2] == nil then
            return false
        end
    end

    return true
end

local function mergeItemPackAmounts(a1, a2, a3) -- Line: 336; upvalues: EconomyNumber (val)
    local v1

    for k in pairs(a3) do
        v1 = a2[k]

        if v1 ~= nil then
            if a1[k] ~= nil then
                a1[k] = (EconomyNumber.Add(a1[k], v1))
            else
                a1[k] = v1
            end
        end
    end
end

local function flushItemPackGives(a1, a2) -- Line: 349; upvalues: u100 (val), PerfDebug (val), u69 (val)
    if u100[a1] ~= a2 then
        return
    end

    u100[a1] = nil
    local Packets = a2.Packets

    if a1.Parent and #Packets ~= 0 then
        PerfDebug.Sample("Events.ServerItemPackGiveBatch.OriginalSize", a2.OriginalCount)

        if #Packets == 1 then
            u69.ServerCall("ServerItemPackEvent", a1, "Give", Packets[1])
            return
        end

        PerfDebug.Inc("Events.ServerItemPackGiveBatch")
        PerfDebug.Sample("Events.ServerItemPackGiveBatch.Size", #Packets)
        u69.ServerCall("ServerItemPackEvent", a1, "GiveBatch", Packets)
    end
end

function u69.ServerQueueItemPackGive(a1, a2)
    -- Line: 369
    -- upvalues: RunService (val), u100 (val), flushItemPackGives (val), u101 (val), u102 (val)
    -- upvalues: sameItemPackMetadata (val), mergeItemPackAmounts (val), PerfDebug (val)
    if not RunService:IsServer() then
        return nil
    end

    if typeof(a1) ~= "Instance" or not a1:IsA("Player") then
        error("Events.ServerQueueItemPackGive: First argument must be a Player")
    end

    if type(a2) ~= "table" then
        error("Events.ServerQueueItemPackGive: Package must be a table")
    end

    local u32 = u100[a1]

    if not u32 then
        u32 = {OriginalCount = 0, Packets = {}}
        u100[a1] = u32

        task.defer(function() -- Line: 387; upvalues: flushItemPackGives (upval), a1 (val), u32 (ref)
            flushItemPackGives(a1, u32)
        end)
    end

    u32.OriginalCount = u32.OriginalCount + 1
    local Packets = u32.Packets
    local C = a2.C or a2.Category
    local v1 = if C ~= "Pollen" then if C ~= "Honey" then nil else u102 else u101
    local v2 = false

    if v1 then
        for i, v in ipairs(Packets) do
            if sameItemPackMetadata(v, a2, v1) then
                mergeItemPackAmounts(v, a2, v1)
                PerfDebug.Inc("Events.ServerItemPackGiveBatch.Merged")

                v2 = true
                break
            end
        end
    end

    if not v2 then
        Packets[#Packets + 1] = a2
    end

    if #Packets >= 64 then
        flushItemPackGives(a1, u32)
    end

    return nil
end

function u69.ServerCallToAll(a1, ...)
    -- Line: 416
    -- upvalues: RunService (val), u68 (val), Players (val), PerfDebug (val), recordRemote (val)
    -- upvalues: packRemotePayload (val), invokeClientWithTimeout (val), unpackRemotePayload (val)
    local v1, v2, v3

    if not RunService:IsServer() then
        return nil
    end

    local v4 = u68[a1]

    if not v4 or v4.Parent ~= script then
        v1 = script:FindFirstChild(a1)

        if v1 and v1.Parent == script then
            u68[v1.Name] = v1
        end
    else
        v1 = v4
    end

    if not v1 then
        error("Events.ServerCallToAll: No event named \"" .. (tostring(a1)) .. "\"")
        return nil
    end

    if v1:IsA("RemoteFunction") then
        warn("Events.ServerCallToAll used on RemoteFunction '" .. a1 .. "'. This is bad practice.")

        v4 = {}
        v2, v3 = packRemotePayload(a1, "ServerToClientInvoke", ...)

        for i, v in ipairs(Players:GetPlayers()) do
            table.insert(v4, (unpackRemotePayload(a1, "ClientToServerReturn", if not v2 then invokeClientWithTimeout(v1, v, ...) else invokeClientWithTimeout(v1, v, v3)))[1])
        end

        return v4
    end

    local Players_2 = Players:GetPlayers()
    PerfDebug.Inc("Effects.ServerCallToAll." .. tostring(a1))
    PerfDebug.Sample("Effects.ServerCallToAll." .. (tostring(a1)) .. ".Players", #Players_2)
    recordRemote(a1, #Players_2, ...)

    v2, v3 = packRemotePayload(a1, "ServerToAllClients", ...)

    if not v2 then
        v1:FireAllClients(...)
    else
        v1:FireAllClients(v3)
    end

    return nil
end

function u69.ServerCallToPlayers(a1, a2, ...)
    -- Line: 457
    -- upvalues: u69 (val), RunService (val), u68 (val), PerfDebug (val), recordRemote (val), packRemotePayload (val)
    -- upvalues: invokeClientWithTimeout (val), unpackRemotePayload (val)
    local v1, v2

    if not a2 then
        return u69.ServerCallToAll(a1, ...)
    end

    if not RunService:IsServer() then
        return nil
    end

    local v3 = u68[a1]

    if not v3 or v3.Parent ~= script then
        v1 = script:FindFirstChild(a1)

        if v1 and v1.Parent == script then
            u68[v1.Name] = v1
        end
    else
        v1 = v3
    end

    if not v1 then
        error("Events.ServerCallToPlayers: No event named \"" .. (tostring(a1)) .. "\"")
        return nil
    end

    if v1:IsA("RemoteFunction") then
        local v4
        v3 = {}
        v2, v4 = packRemotePayload(a1, "ServerToClientInvoke", ...)

        for k, v in pairs(a2) do
            table.insert(v3, (unpackRemotePayload(a1, "ClientToServerReturn", if not v2 then invokeClientWithTimeout(v1, v, ...) else invokeClientWithTimeout(v1, v, v4)))[1])
        end

        return v3
    end

    PerfDebug.Inc("Effects.ServerCallToPlayers." .. tostring(a1), #a2)
    PerfDebug.Sample("Effects.ServerCallToPlayers." .. (tostring(a1)) .. ".Players", #a2)
    recordRemote(a1, #a2, ...)

    v3, v2 = packRemotePayload(a1, "ServerToPlayers", ...)

    for k2, i in pairs(a2) do
        if not v3 then
            v1:FireClient(i, ...)
        else
            v1:FireClient(i, v2)
        end
    end

    return nil
end

local function bindClientListener(a1, a2, a3)
    -- Line: 501
    -- upvalues: unpackRemotePayload (val), packRemotePayload (val)
    if a1:IsA("RemoteFunction") then
        function a1.OnClientInvoke(...)
            -- Line: 503
            -- upvalues: unpackRemotePayload (upval), a2 (val), a3 (val), packRemotePayload (upval)
            local v1
            local v2 = unpackRemotePayload(a2, "ServerToClientInvoke", ...)
            local pack = table.pack
            local n_2 = v2.n
            local v3 = pack(a3(unpack(v2, 1, n_2)))
            local v4 = packRemotePayload
            local n = v3.n
            v4, v1 = v4(a2, "ClientToServerReturn", unpack(v3, 1, n))

            if v4 then
                return v1
            end

            return unpack(v3, 1, v3.n)
        end

        return
    end

    a1.OnClientEvent:Connect(function(...) -- Line: 513; upvalues: unpackRemotePayload (upval), a2 (val), a3 (val)
        local v1 = unpackRemotePayload(a2, "ServerToClient", ...)
        local n = v1.n

        a3(unpack(v1, 1, n))
    end)
end

function u69.ClientListen(a1, ...) -- Line: 520; upvalues: RunService (val), u68 (val), bindClientListener (val)
    local v1

    if not RunService:IsClient() then
        return nil
    end

    local u6 = ...

    if type(u6) ~= "function" then
        error("Events.ClientListen: Expected function for event '" .. (tostring(a1)) .. "', got " .. type(u6))
    end

    local v2 = u68[a1]

    if not v2 or v2.Parent ~= script then
        v1 = script:FindFirstChild(a1)

        if v1 and v1.Parent == script then
            u68[v1.Name] = v1
        end
    else
        v1 = v2
    end

    if v1 then
        bindClientListener(v1, a1, u6)
        return v1
    end

    local u48 = false
    task.delay(
        10,
        function() -- Line: 537; upvalues: u48 (ref), a1 (val)
            if not u48 then
                warn("Events.ClientListen: Waiting for event \"" .. (tostring(a1)) .. "\" to be created")
            end
        end
    )

    task.spawn(function()
        -- Line: 542
        -- upvalues: a1 (val), u68 (upval), u48 (ref), bindClientListener (upval), u6 (val)
        local v1 = script:WaitForChild(a1)

        if v1 and v1.Parent == script then
            u68[v1.Name] = v1
        end

        u48 = true
        bindClientListener(v1, a1, u6)
    end)

    return nil
end

function u69.ServerListen(a1, a2, a3) -- Line: 550; upvalues: RunService (val), u68 (val)
    local v1

    if not RunService:IsServer() then
        return nil
    end

    local v2 = u68[a1]

    if not v2 or v2.Parent ~= script then
        v1 = script:FindFirstChild(a1)

        if v1 and v1.Parent == script then
            u68[v1.Name] = v1
        end
    else
        v1 = v2
    end

    if not v1 then
        error("Events.ServerListen: No event named \"" .. (tostring(a1)) .. "\"")
        return nil
    end

    if type(a2) ~= "number" then
        v2 = 0
        a3 = a2
    else
        v2 = a2
    end

    if type(a3) ~= "function" then
        error("Events.ServerListen: Expected function for event '" .. (tostring(a1)) .. "', got " .. type(a3))
    end

    return require(game.ServerStorage.ServerSideEvents).ServerListen(v1, a1, v2, a3)
end

return u69