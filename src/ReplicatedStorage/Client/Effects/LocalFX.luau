--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Client.Effects.LocalFX
-- Decompile time: 4.96 ms

local v1
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Events = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Network")):WaitForChild("Events"))
local PerfDebug = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("PerfDebug"))
local u121 = {
    ScorchingStar = 220,
    PopStar = 220,
    LocalFlames = 180,
    RingPulse = 180,
    SpotlightBeam = 180,
    OrbExplode = 180,
    InspireStar = 160,
    Impale = 220,
    Bubble = 160,
    BubbleBloatCollect = 160,
    PulseTrail = 180,
    LocalTargetPracticeBeam = 220,
    PrecisionPopUp = 180,
    FallingStar = 260,
    StarShowerGuide = 260,
    AquaWave = 220,
    SweepArch = 180,
    Gummyball = 220,
    HoneyHammer = 260,
    GumdropFall = 180,
    WaterRipple = 180,
    PartyPopper = 220,
    FieldStar = 260,
    WindyGust = 260,
}
local u122 = {}
local u116 = {}
local u123 = {WaterRipple = "ShowSprinklerRipples", OrbExplode = "ShowBombOrbs"}
local u124 = nil
local u125 = {}
local u126 = false
local u127 = false
local u128 = {}

local function registerModule(a1, a2) -- Line: 47; upvalues: u122 (val), u116 (val)
    u122[a1.Name] = a2

    if typeof(a2) == "function" then
        u116[a1.Name] = a2
        return
    end

    if not a2.Run then
        error("no LocalFX run func assigned to " .. a1.Name)
    end

    u116[a1.Name] = a2.Run
end

for i, v in ipairs(script:GetChildren()) do
    v1 = require(v)
    u122[v.Name] = v1

    if typeof(v1) ~= "function" then
        if not v1.Run then
            error("no LocalFX run func assigned to " .. v.Name)
        end

        u116[v.Name] = v1.Run
    else
        u116[v.Name] = v1
    end
end

local function ensureEffectLoaded(a1) -- Line: 63; upvalues: u122 (val), u116 (val)
    if u122[a1] then
        return true
    end

    local v1 = script:FindFirstChild(a1)

    if not v1 then
        return false
    end

    local v2 = require(v1)
    u122[v1.Name] = v2

    if typeof(v2) ~= "function" then
        if not v2.Run then
            error("no LocalFX run func assigned to " .. v1.Name)
        end

        u116[v1.Name] = v2.Run
    else
        u116[v1.Name] = v2
    end

    return true
end

local function runEffect(a1, a2)
    -- Line: 77
    -- upvalues: u123 (val), RunService (val), u124 (ref), PerfDebug (val), u122 (val), u116 (val)
    local v1
    local v2 = u123[a1]

    if v2 and RunService:IsClient() then
        if not (u124 or require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("PerformanceVisibility"))).GetBoolean(v2, true) then
            PerfDebug.Inc("LocalFX.SettingCulled." .. a1)
            return
        end
    end

    if not u122[a1] then
        v2 = script:FindFirstChild(a1)

        if v2 then
            local v3 = require(v2)
            u122[v2.Name] = v3

            if typeof(v3) ~= "function" then
                if not v3.Run then
                    error("no LocalFX run func assigned to " .. v2.Name)
                end

                u116[v2.Name] = v3.Run
            else
                u116[v2.Name] = v3
            end

            v1 = true
        else
            v1 = false
        end
    else
        v1 = true
    end

    if v1 then
        u116[a1](a2)
    end
end

local function getCharacterPosition(a1) -- Line: 93
    local HumanoidRootPart = a1
        and (a1:FindFirstChild("HumanoidRootPart")
            or a1:FindFirstChild("UpperTorso") or a1:FindFirstChild("Torso"))
    return HumanoidRootPart and HumanoidRootPart.Position or nil
end

local function getPayloadPosition(a1) -- Line: 98
    if type(a1) ~= "table" then
        return nil
    end

    local Pos = a1.Pos or a1.Position or a1.P

    if typeof(Pos) == "Vector3" then
        return Pos
    end

    if typeof(Pos) == "CFrame" then
        return Pos.Position
    end

    local CFrame = a1.CFrame or a1.CF

    if typeof(CFrame) == "CFrame" then
        return CFrame.Position
    end

    local Char = a1.Char or a1.Character

    if typeof(Char) == "Instance" then
        local HumanoidRootPart = Char
            and (Char:FindFirstChild("HumanoidRootPart")
                or Char:FindFirstChild("UpperTorso") or Char:FindFirstChild("Torso"))
        local Position = HumanoidRootPart and HumanoidRootPart.Position or nil

        if Position then
            return Position
        end
    end

    local Player = a1.Player

    if typeof(Player) == "Instance" and Player:IsA("Player") then
        local Character = Player.Character
        local HumanoidRootPart_2 = Character
            and (Character:FindFirstChild("HumanoidRootPart")
                or Character:FindFirstChild("UpperTorso") or Character:FindFirstChild("Torso"))

        return HumanoidRootPart_2 and HumanoidRootPart_2.Position or nil
    end

    return nil
end

local function getPlayersNearPosition(a1, a2) -- Line: 132; upvalues: Players (val)
    local Character, HumanoidRootPart, Position, v1, v2, v3, v4
    local v5 = {}
    local v6 = a2 * a2

    for i, v in ipairs(Players:GetPlayers()) do
        Character = v.Character
        HumanoidRootPart = Character
            and (Character:FindFirstChild("HumanoidRootPart")
                or Character:FindFirstChild("UpperTorso") or Character:FindFirstChild("Torso"))
        Position = HumanoidRootPart and HumanoidRootPart.Position or nil

        if Position then
            v2 = Position.X - v1.X
            v3 = Position.Y - v1.Y
            v4 = Position.Z - v1.Z

            if v2 * v2 + v3 * v3 + v4 * v4 <= v6 then
                table.insert(v5, v)
            end
        end
    end

    return v5
end

local function resolveTargetPlayers(a1, a2, a3)
    -- Line: 149
    -- upvalues: u121 (val), getPayloadPosition (val), getPlayersNearPosition (val), PerfDebug (val)
    local v1, v2, v3

    if a3 ~= nil then
        return a3
    end

    if a1 ~= "ScorchingStar" and a1 ~= "PopStar" then
        v1 = u121[a1]

        if not v1 then
            return nil
        end

        v2 = getPayloadPosition(a2)

        if not v2 then
            return nil
        end

        v3 = getPlayersNearPosition(v2, v1 or 220)

        if #v3 <= 0 then
            PerfDebug.Inc("LocalFX.CulledDrop." .. tostring(a1))
            return v3
        end

        PerfDebug.Inc("LocalFX.Culled." .. tostring(a1))
        PerfDebug.Sample("LocalFX.CulledTargets." .. tostring(a1), #v3)

        return v3
    end

    if type(a2) == "table" and a2.Action == "Grow" then
        v1 = u121[a1]

        if not v1 then
            return nil
        end

        v2 = getPayloadPosition(a2)

        if not v2 then
            return nil
        end

        v3 = getPlayersNearPosition(v2, v1 or 220)

        if #v3 <= 0 then
            PerfDebug.Inc("LocalFX.CulledDrop." .. tostring(a1))
            return v3
        end

        PerfDebug.Inc("LocalFX.Culled." .. tostring(a1))
        PerfDebug.Sample("LocalFX.CulledTargets." .. tostring(a1), #v3)

        return v3
    end

    return nil
end

local function addEntry(a1, a2, a3, a4) -- Line: 179
    if a2 and a2.Parent then
        local v1 = a1[a2]

        if not v1 then
            a1[a2] = {}
        end

        table.insert(
            v1,
            {a3, a4}
        )
    end
end

local function flushLocalFXBatch()
    -- Line: 192
    -- upvalues: u126 (ref), u125 (ref), PerfDebug (val), Events (val), addEntry (val), Players (val)
    local v1
    u126 = false

    if #u125 == 0 then
        return
    end

    local v2 = u125
    u125 = {}
    local v3 = false

    for i, v in ipairs(v2) do
        if v.TargetPlayers ~= nil then
            v3 = true
            break
        end
    end

    if not v3 then
        v1 = {}

        for i6, m in ipairs(v2) do
            table.insert(
                v1,
                {m.EffectName, m.Payload}
            )
        end

        PerfDebug.Inc("LocalFX.BatchFlush.All")
        PerfDebug.Sample("LocalFX.BatchSize.All", #v1)
        Events.ServerCallToAll("LocalFX", "__Batch", v1)

        return
    end

    v3 = {}

    for i2, i3 in ipairs(v2) do
        if not i3.TargetPlayers then
            for i4, j in ipairs(Players:GetPlayers()) do
                addEntry(v3, j, i3.EffectName, i3.Payload)
            end
        else
            for i5, k in ipairs(i3.TargetPlayers) do
                addEntry(v3, k, i3.EffectName, i3.Payload)
            end
        end
    end

    v2 = 0
    v1 = 0

    for k2, n in pairs(v3) do
        v2 = v2 + 1
        v1 = math.max(v1, #n)

        Events.ServerCall("LocalFX", k2, "__Batch", n)
    end

    PerfDebug.Inc("LocalFX.BatchFlush.Targeted")
    PerfDebug.Sample("LocalFX.BatchTargets", v2)
    PerfDebug.Sample("LocalFX.BatchSize.TargetedMax", v1)
end

local function scheduleLocalFXFlush() -- Line: 246; upvalues: u126 (ref), flushLocalFXBatch (val)
    if u126 then
        return
    end

    u126 = true
    task.defer(flushLocalFXBatch)
end

function u128.ServerRun(a1, a2, a3)
    -- Line: 254
    -- upvalues: u122 (val), u116 (val), resolveTargetPlayers (val), PerfDebug (val), u125 (ref), u126 (ref)
    -- upvalues: flushLocalFXBatch (val)
    local v1

    if not u122[a1] then
        local v2 = script:FindFirstChild(a1)

        if v2 then
            local v3 = require(v2)
            u122[v2.Name] = v3

            if typeof(v3) ~= "function" then
                if not v3.Run then
                    error("no LocalFX run func assigned to " .. v2.Name)
                end

                u116[v2.Name] = v3.Run
            else
                u116[v2.Name] = v3
            end

            v1 = true
        else
            v1 = false
        end
    else
        v1 = true
    end

    if not v1 then
        return
    end

    local v4 = resolveTargetPlayers(a1, a2, a3)
    PerfDebug.Inc("Effects.LocalFX." .. tostring(a1))

    if v4 then
        PerfDebug.Sample("Effects.LocalFX." .. (tostring(a1)) .. ".TargetPlayers", #v4)
    end

    table.insert(
        u125,
        {EffectName = a1, Payload = a2, TargetPlayers = v4}
    )

    if u126 then
        return
    end

    u126 = true
    task.defer(flushLocalFXBatch)
end

function u128.ClientRun(a1, a2) -- Line: 274; upvalues: PerfDebug (val), runEffect (val)
    if a1 == "__Batch" and type(a2) == "table" then
        local v1
        PerfDebug.Inc("LocalFX.BatchReceive")
        PerfDebug.Sample("LocalFX.BatchReceive.Size", #a2)

        for i, v in ipairs(a2) do
            v1 = v[1]

            if v1 == "FallingStar" then
                task.spawn(runEffect, v1, v[2])
            elseif v1 ~= "BeesmasLightsFallingStar" then
                runEffect(v1, v[2])
            else
                task.spawn(runEffect, v1, v[2])
            end
        end

        return
    end

    runEffect(a1, a2)
end

function u128.ClientInit() -- Line: 296; upvalues: u127 (ref), u128 (val), Events (val)
    if u127 then
        return
    end

    u127 = true
    local LocalFX = ((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Network")):WaitForChild("Events")):WaitForChild("LocalFX", 10)

    if not LocalFX then
        Events.ClientListen("LocalFX", u128.ClientRun)
        return
    end

    local RemotePayloadCodec = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Network")):WaitForChild("RemotePayloadCodec"))

    if LocalFX:IsA("RemoteFunction") then
        function LocalFX.OnClientInvoke(...) -- Line: 306; upvalues: RemotePayloadCodec (val), u128 (upval)
            local v1 = RemotePayloadCodec.UnpackArgs(...)
            local pack = table.pack
            local ClientRun = u128.ClientRun
            local n = v1.n
            local v2 = pack(ClientRun(unpack(v1, 1, n)))
            local PackArgs = RemotePayloadCodec.PackArgs
            local n_2 = v2.n
            v1 = PackArgs(unpack(v2, 1, n_2))

            if v1 then
                return v1
            end

            return unpack(v2, 1, v2.n)
        end

        return
    end

    LocalFX.OnClientEvent:Connect(function(...) -- Line: 316; upvalues: RemotePayloadCodec (val), u128 (upval)
        local v1 = RemotePayloadCodec.UnpackArgs(...)
        local ClientRun = u128.ClientRun
        local n = v1.n

        ClientRun(unpack(v1, 1, n))
    end)
end

return u128