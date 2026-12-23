--[decompiled]
-- Script path: game:GetService("StarterGui").BeeRenderer
-- Decompile time: 52.81 ms

game:GetService("ReplicatedStorage")

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

workspace:WaitForChild("ServerTime", 30)

local LocalFlyingEntity = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Animation")):WaitForChild("LocalFlyingEntity"))
LocalFlyingEntity.ClientInit()

local LocalBees = require(((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Animation")):WaitForChild("LocalAnimation")):WaitForChild("LocalBees"))
LocalBees.Init()
require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Animation")):WaitForChild("LocalBees")).Init()

local Events = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Network")):WaitForChild("Events"))
local PerfDebug = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("PerfDebug"))

PerfDebug.StartLoop()

local function perfEnabled() -- Line: 31
    return workspace:GetAttribute("PerfDebugEnabled") == true
end

local LocalBeeAnimator = require((((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Animation")):WaitForChild("LocalAnimation")):WaitForChild("LocalBees")):WaitForChild("LocalBeeAnimator"))

print("[BeeRenderer] Initialized.")

local u160 = {}
local u161 = {}
local u162 = {}
local u163 = {}

local function isCurrentCharacterRoot(a1, a2, a3) -- Line: 50
    local v1 = a1

    if v1 then
        v1 = a2

        if v1 then
            v1 = a3

            if v1 then
                v1 = false

                if a1.Character == a2 then
                    v1 = a3:IsDescendantOf(a2)
                end
            end
        end
    end

    return v1
end

local function getOwnerPlayer(a1) -- Line: 58; upvalues: Players (val)
    local v1 = tonumber(a1)
    return v1 and Players:GetPlayerByUserId(v1) or nil
end

local function ownerIsGathering(a1) -- Line: 63; upvalues: Players (val)
    local v1 = tonumber(a1)
    local v2 = v1 and Players:GetPlayerByUserId(v1) or nil

    return v2 and v2:GetAttribute("BeeGatheringActive") == true
end

local function getOwnerRoot(a1) -- Line: 68; upvalues: u161 (val), Players (val)
    local v1
    local v2 = u161[a1]

    if v2 then
        local player = v2.player
        local Character = player and player.Character
        local root = v2.root
        local character = v2.character
        local v3 = player

        if v3 then
            v3 = character

            if v3 then
                v3 = root

                if v3 then
                    v3 = false

                    if player.Character == character then
                        v3 = root:IsDescendantOf(character)
                    end
                end
            end
        end

        if v3 then
            return root
        end

        if player and player.Parent then
            v1 = Character and Character:FindFirstChild("HumanoidRootPart")
            v2.character = Character
            v2.root = v1
            v3 = player

            if v3 then
                v3 = Character

                if v3 then
                    v3 = v1

                    if v3 then
                        v3 = false

                        if player.Character == Character then
                            v3 = v1:IsDescendantOf(Character)
                        end
                    end
                end
            end

            if v3 then
                return v1
            end
        end
    end

    local v4 = tonumber(a1)
    v2 = v4 and Players:GetPlayerByUserId(v4) or nil

    if not v2 then
        u161[a1] = nil
        return nil
    end

    local Character_2 = v2.Character
    local HumanoidRootPart_2 = Character_2 and Character_2:FindFirstChild("HumanoidRootPart")
    u161[a1] = {player = v2, character = Character_2, root = HumanoidRootPart_2}
    v1 = v2

    if v1 then
        v1 = Character_2

        if v1 then
            v1 = HumanoidRootPart_2

            if v1 then
                v1 = false

                if v2.Character == Character_2 then
                    v1 = HumanoidRootPart_2:IsDescendantOf(Character_2)
                end
            end
        end
    end

    if v1 then
        return HumanoidRootPart_2
    end

    return nil
end

local function randomBetween(a1, a2) -- Line: 141
    return a1 + math.random() * (a2 - a1)
end

local function randomWanderOffset(a1) -- Line: 145
    local v1, v2, v3, v4

    for i = 1, 10 do
        v2 = math.random() * 3.141592653589793 * 2
        v3 = 9 + math.random() * 8
        v4 = 0.25 + math.random() * 2.75
        v1 = Vector3.new(math.cos(v2) * v3, v4, (math.sin(v2)) * v3)

        if typeof(a1) ~= "Vector3" then
            return v1
        end

        v4 = v1 - a1

        if 5.5 <= Vector2.new(v4.X, v4.Z).Magnitude then
            return v1
        end
    end

    v1 = Vector3.new(a1.X, 0, a1.Z)
    local Unit = 0.001 < v1.Magnitude and v1.Unit or Vector3.new(1, 0, 0)

    return (Vector3.new(-Unit.Z, 0, Unit.X)) * (math.clamp(v1.Magnitude, 9, 17))
        + Vector3.new(0, 0.25 + math.random() * 2.75, 0)
end

local function getHorizontalUnit(a1) -- Line: 172
    if typeof(a1) ~= "Vector3" then
        return nil
    end

    local v1 = Vector3.new(a1.X, 0, a1.Z)

    if v1.Magnitude <= 0.001 then
        return nil
    end

    return v1.Unit
end

local function getOtherOwnerOffsets(a1) -- Line: 183; upvalues: u160 (val)
    local v1 = {}

    if not a1 then
        return v1
    end

    local v2 = tostring(a1.ownerId)

    for k, v in pairs(u160) do
        if v ~= a1 and tostring(v.ownerId) == v2 and typeof(v.offset) == "Vector3" then
            table.insert(v1, v.offset)
        end
    end

    return v1
end

local function getOffsetClearance(a1, a2) -- Line: 201
    if typeof(a2) == "Vector3" and #a1 ~= 0 then
        local v1
        local v2 = (1 / 0)

        for i, v in ipairs(a1) do
            v1 = a2 - v
            v2 = math.min(v2, (Vector2.new(v1.X, v1.Z)).Magnitude)
        end

        return v2
    end

    return (1 / 0)
end

local function distributedWanderOffset(a1, a2)
    -- Line: 215
    -- upvalues: getOtherOwnerOffsets (val), randomWanderOffset (val), getOffsetClearance (val), PerfDebug (val)
    local v1, v2
    local v3 = getOtherOwnerOffsets(a1)
    local v4 = nil
    local v5 = (-1 / 0)

    for i = 1, 12 do
        v1 = randomWanderOffset(a2)
        v2 = getOffsetClearance(v3, v1)

        if v5 < v2 then
            v5 = v2
            v4 = v1
        end
    end

    if not v4 then
        return (randomWanderOffset(a2))
    end

    if v5 < (1 / 0) then
        PerfDebug.Sample("BeeRenderer.FollowOffsetClearance", v5)
    end

    return v4
end

local function directionPreservingFollowOffset(a1, a2, a3)
    -- Line: 237
    -- upvalues: distributedWanderOffset (val), getOtherOwnerOffsets (val), randomWanderOffset (val)
    -- upvalues: getOffsetClearance (val), PerfDebug (val)
    local Unit, Unit_2, v1, v2, v3, v4, v5, v6, v7, v8
    local offset = a3 and a3.offset
    local Pos_2 = not (typeof(a1 and a1.Pos) ~= "Vector3") and a1.Pos or a2.Position
    local v9 = a2.Position + (offset or Vector3.new(0, 0, 0))
    local MoveDir = a1 and a1.MoveDir

    if typeof(MoveDir) == "Vector3" then
        v8 = Vector3.new(MoveDir.X, 0, MoveDir.Z)
        Unit = if not (v8.Magnitude <= 0.001) then v8.Unit else nil
    else
        Unit = nil
    end

    if not Unit then
        v7 = v9 - Pos_2

        if typeof(v7) == "Vector3" then
            v8 = Vector3.new(v7.X, 0, v7.Z)
            Unit = if not (v8.Magnitude <= 0.001) then v8.Unit else nil
        else
            Unit = nil
        end

        if not Unit then
            local AssemblyLinearVelocity = a2.AssemblyLinearVelocity

            if typeof(AssemblyLinearVelocity) == "Vector3" then
                v8 = Vector3.new(AssemblyLinearVelocity.X, 0, AssemblyLinearVelocity.Z)
                Unit = if not (v8.Magnitude <= 0.001) then v8.Unit else nil
            else
                Unit = nil
            end
        end
    end

    if not Unit then
        return (distributedWanderOffset(a3, offset))
    end

    v9 = getOtherOwnerOffsets(a3)
    v7 = nil
    v8 = (-1 / 0)
    local v10 = (-1 / 0)
    local v11 = (-1 / 0)

    for i = 1, 12 do
        v1 = randomWanderOffset(offset)
        v2 = a2.Position + v1 - Pos_2

        if typeof(v2) == "Vector3" then
            v3 = Vector3.new(v2.X, 0, v2.Z)
            Unit_2 = if not (v3.Magnitude <= 0.001) then v3.Unit else nil
        else
            Unit_2 = nil
        end

        if Unit_2 then
            v2 = Unit_2:Dot(Unit)
            v3 = getOffsetClearance(v9, v1)
            v4 = math.min(v3, 7)
            v5 = v2

            if v2 < 0.3 then
                v5 = v5 - (0.3 - v2) * 3
            end

            v6 = v5 * 4 + v4

            if v8 < v6 then
                v8 = v6
                v10 = v2
                v11 = v3
                v7 = v1
            end
        end
    end

    if not v7 then
        local v12
        return (distributedWanderOffset(v12, offset))
    end

    PerfDebug.Sample("BeeRenderer.FollowRerouteForwardDot", v10)
    PerfDebug.Sample("BeeRenderer.FollowOffsetClearance", v11)

    return v7
end

local function setCatchupSpeed(a1, a2, a3) -- Line: 283
    if a1 and a1.Alive and a2 then
        local v1

        if a3 then
            if a2.catchupActive then
                return
            end

            v1 = math.max(0, (tonumber(a1.Movespeed)) or 0)
            a2.baseMovespeed = v1
            a2.catchupActive = true

            a1:SetMovespeed(v1 * 1.5)

            return
        end

        if not a2.catchupActive then
            local baseMovespeed_2 = tonumber(a1.Movespeed) or a2.baseMovespeed
            a2.baseMovespeed = baseMovespeed_2

            return
        end

        v1 = tonumber(a2.baseMovespeed) or (tonumber(a1.Movespeed) or 0) / 1.5
        a2.catchupActive = false
        a2.baseMovespeed = v1

        a1:SetMovespeed(v1)
    end
end

local function startIdleMove(a1, a2, a3, a4) -- Line: 308; upvalues: distributedWanderOffset (val)
    if a1 and a1.Alive and a3 then
        if not a3.catchupActive then
            local baseMovespeed_2 = tonumber(a1.Movespeed) or a3.baseMovespeed
            a3.baseMovespeed = baseMovespeed_2
        else
            local v1 = tonumber(a3.baseMovespeed) or (tonumber(a1.Movespeed) or 0) / 1.5
            a3.catchupActive = false
            a3.baseMovespeed = v1

            a1:SetMovespeed(v1)
        end
    end

    a3.movementMode = "IdleMove"
    a3.nextFollowRerouteAt = nil
    a1.BSSIdlePaused = false

    if not a3.ownerWasMoving or typeof(a3.idleAnchorPosition) ~= "Vector3" then
        a3.idleAnchorPosition = a2.Position
    end

    local idleAnchorPosition_2 = a3.idleAnchorPosition
    a3.offset = distributedWanderOffset(a3, not (typeof(a1.Pos) ~= "Vector3") and a1.Pos - idleAnchorPosition_2 or a3.offset)
    a3.nextOffsetTime = a4 + (2 + math.random() * 1.5)
    a3.pauseUntil = nil
    a3.followSettledAt = nil
    a1.BSSNormalFollowActive = true

    a1:MoveTo(idleAnchorPosition_2 + a3.offset)
end

local function startIdlePause(a1, a2, a3) -- Line: 330
    if a1 and a1.Alive and a2 then
        if not a2.catchupActive then
            local baseMovespeed_2 = tonumber(a1.Movespeed) or a2.baseMovespeed
            a2.baseMovespeed = baseMovespeed_2
        else
            local v1 = tonumber(a2.baseMovespeed) or (tonumber(a1.Movespeed) or 0) / 1.5
            a2.catchupActive = false
            a2.baseMovespeed = v1

            a1:SetMovespeed(v1)
        end
    end

    a2.movementMode = "IdlePause"
    a2.nextFollowRerouteAt = nil
    a1.BSSIdlePaused = true
    a2.followSettledAt = nil
    a2.pauseUntil = math.max(a3 + 0.15, a2.nextOffsetTime or a3)
    a1.BSSNormalFollowActive = true

    a1:MoveTo(a1.Pos)
end

local function detachFollowToIdle(a1, a2, a3) -- Line: 341; upvalues: distributedWanderOffset (val)
    if a1 and a1.Alive and a3 then
        if not a3.catchupActive then
            local baseMovespeed_2 = tonumber(a1.Movespeed) or a3.baseMovespeed
            a3.baseMovespeed = baseMovespeed_2
        else
            local v1 = tonumber(a3.baseMovespeed) or (tonumber(a1.Movespeed) or 0) / 1.5
            a3.catchupActive = false
            a3.baseMovespeed = v1

            a1:SetMovespeed(v1)
        end
    end

    a3.movementMode = "IdleMove"
    a3.nextFollowRerouteAt = nil
    a3.idleAnchorPosition = a2.Position
    a3.pauseUntil = nil
    a3.followSettledAt = nil
    a1.BSSIdlePaused = false
    a1.BSSNormalFollowActive = true
    local offset = a3.offset

    if typeof(offset) ~= "Vector3" then
        a3.offset = not (typeof(a1.Pos) ~= "Vector3") and a1.Pos - a2.Position
            or distributedWanderOffset(a3)
    end

    a1:MoveTo(a2.Position + offset)
end

local function startOwnerFollow(a1, a2, a3)
    -- Line: 363
    -- upvalues: PerfDebug (val), directionPreservingFollowOffset (val)
    a3.movementMode = "Follow"
    a1.BSSIdlePaused = false
    a1.BSSFollowReactionPending = false

    if a3.ownerMoveStartedAt then
        PerfDebug.Sample("BeeRenderer.FollowReactionDelay", os.clock() - a3.ownerMoveStartedAt)

        a3.ownerMoveStartedAt = nil
    end

    a3.offset = directionPreservingFollowOffset(a1, a2, a3)
    a3.followSettledAt = nil
    a3.nextFollowRerouteAt = 0
    a3.ownerPassThroughUntil = nil
    a3.followCoastUntil = nil
    a1.BSSNormalFollowActive = true

    a1:MoveToPart(a2, a3.offset, nil, 0.75)
end

local function getOwnerHorizontalSpeed(a1) -- Line: 386
    local AssemblyLinearVelocity = a1 and a1.AssemblyLinearVelocity

    if typeof(AssemblyLinearVelocity) ~= "Vector3" then
        return 0
    end

    return Vector3.new(AssemblyLinearVelocity.X, 0, AssemblyLinearVelocity.Z).Magnitude
end

local function updateOwnerMotionGate(a1, a2, a3) -- Line: 394
    local AssemblyLinearVelocity = a2 and a2.AssemblyLinearVelocity
    local v1 = (if typeof(AssemblyLinearVelocity) == "Vector3" then
        Vector3.new(AssemblyLinearVelocity.X, 0, AssemblyLinearVelocity.Z).Magnitude
    else
        0)
        >= 2
    local v2 = a1.ownerWasMoving == true

    if v1 then
        a1.ownerStopStartedAt = nil

        if not v2 then
            a1.followEligibleAt = a3 + 1.5
            a1.ownerMoveStartedAt = a3
        end

        a1.ownerWasMoving = true

        return true, false, not v2
    end

    if not v2 then
        a1.ownerStopStartedAt = nil
        return false, false, false
    end

    a1.ownerStopStartedAt = a1.ownerStopStartedAt or a3

    if a3 - a1.ownerStopStartedAt < 0.25 then
        return true, false, false
    end

    a1.ownerWasMoving = false
    a1.ownerStopStartedAt = nil
    a1.ownerMoveStartedAt = nil

    return false, true, false
end

local u182 = {}
local u183 = {}
local u187 = setmetatable(
    {},
    {__mode = "k"}
)
local u188 = {}
local u189 = {}
local u190 = {}

local function clearBeeFollowState(a1, a2, a3) -- Line: 449; upvalues: u189 (val), u188 (val), LocalFlyingEntity (val)
    u189[a1] = nil
    u188[a1] = nil
    a2.inCombat = false
    a2.castingCombatAbility = nil
    a2.combatMobPart = nil
    a2.combatMobParts = nil
    a2.combatOffset = nil
    a2.wanderDisabled = a2.serverWanderEnabled ~= true
    a2.movementMode = "IdlePause"
    a2.nextOffsetTime = 0
    a2.pauseUntil = 0
    a2.followSettledAt = nil
    a2.followEligibleAt = nil
    a2.ownerWasMoving = false
    a2.ownerStopStartedAt = nil
    a2.ownerMoveStartedAt = nil
    a2.idleAnchorPosition = nil
    local v1 = a3 or a2.fe or LocalFlyingEntity.GetByID(a1)
    a2.fe = v1

    if v1 and v1.Alive then
        if v1 and v1.Alive and a2 then
            if not a2.catchupActive then
                local baseMovespeed_2 = tonumber(v1.Movespeed) or a2.baseMovespeed
                a2.baseMovespeed = baseMovespeed_2
            else
                local v2 = tonumber(a2.baseMovespeed) or (tonumber(v1.Movespeed) or 0) / 1.5
                a2.catchupActive = false
                a2.baseMovespeed = v2

                v1:SetMovespeed(v2)
            end
        end

        v1.BSSNormalFollowActive = false
        v1:MoveTo(v1.Pos)
    end
end

local function rebindOwnerBeesToCharacter(a1, a2)
    -- Line: 480
    -- upvalues: u161 (val), u182 (val), u183 (val), u160 (val), clearBeeFollowState (val), randomWanderOffset (val)
    if not a1 then
        return
    end

    u161[a1.UserId] = nil
    local HumanoidRootPart = a2 and a2:FindFirstChild("HumanoidRootPart")

    if not HumanoidRootPart and a2 then
        HumanoidRootPart = a2:WaitForChild("HumanoidRootPart", 10)
    end

    if not HumanoidRootPart then
        return
    end

    u161[a1.UserId] = {player = a1, character = a2, root = HumanoidRootPart}
    u182[a1.UserId] = nil
    u183[a1.UserId] = (u183[a1.UserId] or 0) + 1

    for k, v in pairs(u160) do
        if v.ownerId == a1.UserId then
            clearBeeFollowState(k, v)

            v.offset = randomWanderOffset(v)
        end
    end
end

local function watchPlayerCharacter(a1)
    -- Line: 510
    -- upvalues: u161 (val), u182 (val), u183 (val), u160 (val), clearBeeFollowState (val)
    -- upvalues: rebindOwnerBeesToCharacter (val)
    u161[a1.UserId] = nil
    a1.CharacterRemoving:Connect(function()
        -- Line: 512
        -- upvalues: u161 (upval), a1 (val), u182 (upval), u183 (upval), u160 (upval), clearBeeFollowState (upval)
        u161[a1.UserId] = nil
        u182[a1.UserId] = nil
        u183[a1.UserId] = (u183[a1.UserId] or 0) + 1

        for k, v in pairs(u160) do
            if v.ownerId == a1.UserId then
                clearBeeFollowState(k, v)
            end
        end
    end)

    a1.CharacterAdded:Connect(function(a1_2) -- Line: 522; upvalues: rebindOwnerBeesToCharacter (upval), a1 (val)
        task.defer(rebindOwnerBeesToCharacter, a1, a1_2)
    end)

    if a1.Character then
        task.defer(rebindOwnerBeesToCharacter, a1, a1.Character)
    end
end

for i, v in ipairs(Players:GetPlayers()) do
    watchPlayerCharacter(v)
end

Players.PlayerAdded:Connect(watchPlayerCharacter)

Players.PlayerRemoving:Connect(function(a1) -- Line: 534; upvalues: u161 (val), u182 (val), u183 (val)
    u161[a1.UserId] = nil
    u182[a1.UserId] = nil
    u183[a1.UserId] = nil
end)

local function isForceEndedMobPart(a1) -- Line: 540; upvalues: u187 (val)
    local v1 = a1 and u187[a1]

    if not v1 then
        return false
    end

    if os.clock() <= v1 then
        return true
    end

    u187[a1] = nil

    return false
end

local function markForceEndedMobPart(a1, a2) -- Line: 552; upvalues: u187 (val)
    if a1 then
        u187[a1] = os.clock() + (a2 or 4)
    end
end

local function releaseBeeToOwner(a1, a2, a3)
    -- Line: 558
    -- upvalues: u189 (val), u188 (val), LocalFlyingEntity (val), LocalBees (val), LocalBeeAnimator (val)
    -- upvalues: PerfDebug (val)
    if not a2 then
        return
    end

    local combatMobPart = a2.combatMobPart
    local combatMobParts = a2.combatMobParts
    u189[a1] = nil
    u188[a1] = nil
    a2.inCombat = false
    a2.castingCombatAbility = nil
    a2.combatMobPart = nil
    a2.combatMobParts = nil
    a2.combatOffset = nil
    a2.wanderDisabled = a2.serverWanderEnabled ~= true
    a2.movementMode = if not a2.wanderDisabled then "IdlePause" else "Disabled"
    a2.nextOffsetTime = 0
    a2.pauseUntil = 0
    a2.followSettledAt = nil
    a2.followEligibleAt = nil
    a2.ownerWasMoving = false
    a2.ownerStopStartedAt = nil
    a2.ownerMoveStartedAt = nil
    a2.idleAnchorPosition = nil
    local v1 = a3 or a2.fe or LocalFlyingEntity.GetByID(a1)
    a2.fe = v1
    local v2 = LocalBees.GetByFEID(a1) or LocalBees.GetByFEID((tostring(a1)))

    if v2 and v2.AnimState and v2.AnimState.Anim == "Flip" then
        LocalBeeAnimator.Play(v2, "Default")
    end

    if v1 and v1.Alive then
        if v1 and v1.Alive and a2 then
            if not a2.catchupActive then
                local baseMovespeed_2 = tonumber(v1.Movespeed) or a2.baseMovespeed
                a2.baseMovespeed = baseMovespeed_2
            else
                v2 = tonumber(a2.baseMovespeed) or (tonumber(v1.Movespeed) or 0) / 1.5
                a2.catchupActive = false
                a2.baseMovespeed = v2

                v1:SetMovespeed(v2)
            end
        end

        v1.BSSNormalFollowActive = false
        local DestPart = v1.DestPart
        local v3 = false

        if DestPart ~= nil then
            v3 = DestPart == combatMobPart
        end

        if not v3 and DestPart and type(combatMobParts) == "table" then
            for i, v in ipairs(combatMobParts) do
                if DestPart == v then
                    v3 = true
                    break
                end
            end
        end

        if DestPart ~= nil and not v3 then
            PerfDebug.Inc("BeeRenderer.CombatReleasePreservedNewDestination")
            return
        end

        v1:MoveTo(v1.Pos)
    end
end

local u233 = {}
local u237 = setmetatable(
    {},
    {__mode = "k"}
)

local function getMobBounds(a1) -- Line: 626; upvalues: u237 (val)
    if a1 and a1:IsA("BasePart") then
        local v1 = a1:FindFirstAncestorOfClass("Model")

        if v1 then
            local v2 = u237[a1]

            if v2 and v2.Model == v1 then
                return a1.CFrame * v2.RootToBounds, v2.Size
            end

            local success, err, v3 = pcall(v1.GetBoundingBox, v1)

            if success and err and v3 then
                u237[a1] = {Model = v1, RootToBounds = a1.CFrame:ToObjectSpace(err), Size = v3}
                return err, v3
            end
        end

        return a1.CFrame, a1.Size
    end

    return nil, nil
end

local function randomCombatOffset(a1, a2, a3) -- Line: 652; upvalues: getMobBounds (val)
    local v1
    local v2 = math.random() * 3.141592653589793 * 2
    _, v1 = getMobBounds(a1)
    local v3 = v1 and v1.Y * 0.5 or 0
    local v4 = math.max(2.5, (math.min(v1 and math.max(v1.X, v1.Z) * 0.5 or 0, 5.5)) + 0.75, (tonumber(a2)) or 0)
    local v5 = math.max(4, v4 + 1.25, (tonumber(a3)) or 0)
    v5 = v4 + math.random() * (v5 - v4)
    v1 = math.min(v3, 3)
    v3 = math.max(2, v1 * 0.5)
    local v6 = math.max(v3 + 0.75, (math.min(3.5, v1 + 0.5)))
    v6 = (math.random()) * (v6 - v3)

    return (Vector3.new(math.cos(v2) * v5, v3 + v6, (math.sin(v2)) * v5))
end

local function distanceToMobBody(a1, a2) -- Line: 681; upvalues: getMobBounds (val)
    if typeof(a1) ~= "Vector3" then
        return (1 / 0)
    end

    local v1, v2 = getMobBounds(a2)

    if v1 and v2 then
        local v3 = v1:PointToObjectSpace(a1)
        v1 = v2 * 0.5

        return Vector3.new(math.max(0, (math.abs(v3.X)) - v1.X), math.max(0, (math.abs(v3.Y)) - v1.Y), (math.max(0, (math.abs(v3.Z)) - v1.Z))).Magnitude
    end

    return (1 / 0)
end

local function getCombatMobPart(a1) -- Line: 700; upvalues: u182 (val)
    local combatMobPart = a1.combatMobPart

    if combatMobPart and combatMobPart.Parent then
        return combatMobPart
    end

    local v1 = u182[a1.ownerId]
    local v2 = v1 and v1.mobPart

    if v2 and v2.Parent then
        return v2
    end

    local combatMobParts = a1.combatMobParts or v1 and v1.mobParts

    if type(combatMobParts) == "table" then
        for i, v in ipairs(combatMobParts) do
            if v and v.Parent then
                return v
            end
        end
    end

    return nil
end

local function getOwnerCombatBees(a1) -- Line: 724; upvalues: LocalBees (val), u160 (val)
    local v1
    local v2 = LocalBees.GetOwnerBeeArrays()[a1]

    if v2 and #v2 > 0 then
        return v2
    end

    v2 = {}
    local v3 = tostring(a1)

    for k, v in pairs(u160) do
        if tostring(v.ownerId) == v3 then
            v1 = LocalBees.GetByFEID(k) or LocalBees.GetByFEID((tostring(k)))

            if v1 then
                table.insert(v2, v1)
            end
        end
    end

    return v2
end

local function getLiveCombatMobParts(a1, a2) -- Line: 746; upvalues: u187 (val)
    local v1, v2
    local v3 = {}
    local v4 = {}
    local _ipairs = ipairs

    for i, v in _ipairs(
        not (type(a1) ~= "table") and a1 or {}
    ) do
        if v and v.Parent then
            v1 = v and u187[v]

            if not v1 then
                v2 = false
            elseif not (os.clock() <= v1) then
                u187[v] = nil
                v2 = false
            else
                v2 = true
            end

            if not v2 and not v4[v] then
                v4[v] = true
                table.insert(v3, v)
            end
        end
    end

    if #v3 == 0 and a2 and a2.Parent then
        local v5
        v4 = a2 and u187[a2]

        if not v4 then
            v5 = false
        elseif not (os.clock() <= v4) then
            u187[a2] = nil
            v5 = false
        else
            v5 = true
        end

        if not v5 then
            table.insert(v3, a2)
        end
    end

    return v3
end

Events.ClientListen(
    "FlyingEntityCreate",
    function(a1, a2, a3, a4)
        -- Line: 762
        -- upvalues: u163 (val), Players (val), u162 (val), distributedWanderOffset (val), u160 (val), u188 (val)
        if a4 and a4.TypeName == "Bee" and a4.ClientParams then
            local v1, v2
            local OwnerID = a4.ClientParams.OwnerID
            local v3 = not (u163[a1] == true)

            if v3 then
                local v4 = tonumber(OwnerID)
                v2 = v4 and Players:GetPlayerByUserId(v4) or nil
                v3 = not (v2 and v2:GetAttribute("BeeGatheringActive") == true)
                    and u162[a1] == true
            end

            u162[a1] = nil
            u163[a1] = nil
            local v5 = os.clock()
            v2 = {
                inCombat = false,
                pauseUntil = 0,
                ownerWasMoving = false,
                catchupActive = false,
                ownerId = OwnerID,
                nextOffsetTime = if not v3 then v5 + (2 + math.random() * 1.5) else 0,
                resting = v1,
                serverWanderEnabled = v3,
                wanderDisabled = not v3,
                movementMode = if not v3 then "Disabled" else "IdlePause",
            }
            v2.offset = distributedWanderOffset(v2)
            u160[a1] = v2

            if v1 then
                u188[a1] = true
            end
        end
    end
)

Events.ClientListen(
    "FlyingEntityDestroy",
    function(a1) -- Line: 803; upvalues: u160 (val), u190 (val), u162 (val), u163 (val), u189 (val), u188 (val)
        u160[a1] = nil
        u190[a1] = nil
        u162[a1] = nil
        u163[a1] = nil
        u189[a1] = nil
        u188[a1] = nil
    end
)

Events.ClientListen(
    "BeeRestState",
    function(a1, a2) -- Line: 815; upvalues: u160 (val), u163 (val), u189 (val), u188 (val), LocalFlyingEntity (val)
        local v1 = u160[a1]

        if not v1 then
            u163[a1] = a2 == true
            return
        end

        if a2 ~= true then
            v1.resting = nil
            u188[a1] = nil

            return
        end

        v1.resting = true
        u189[a1] = nil
        u188[a1] = true
        v1.inCombat = false
        v1.castingCombatAbility = nil
        v1.combatMobPart = nil
        v1.combatMobParts = nil
        v1.combatOffset = nil
        v1.serverWanderEnabled = false
        v1.wanderDisabled = true
        v1.movementMode = "Disabled"
        local fe = v1.fe or LocalFlyingEntity.GetByID(a1)
        v1.fe = fe

        if fe and fe.Alive then
            if fe and fe.Alive and v1 then
                if not v1.catchupActive then
                    local baseMovespeed_2 = tonumber(fe.Movespeed) or v1.baseMovespeed
                    v1.baseMovespeed = baseMovespeed_2
                else
                    local v2 = tonumber(v1.baseMovespeed)
                        or (tonumber(fe.Movespeed) or 0) / 1.5
                    v1.catchupActive = false
                    v1.baseMovespeed = v2

                    fe:SetMovespeed(v2)
                end
            end

            fe.BSSNormalFollowActive = false
            fe:MoveTo(fe.Pos)
        end
    end
)

Events.ClientListen(
    "FlyingEntitySetWander",
    function(a1, a2)
        -- Line: 848
        -- upvalues: u160 (val), u162 (val), Players (val), PerfDebug (val), u188 (val), getCombatMobPart (val)
        -- upvalues: u187 (val), releaseBeeToOwner (val), randomCombatOffset (val), LocalFlyingEntity (val)
        -- upvalues: randomWanderOffset (val)
        local v1, v2
        local v3 = u160[a1]

        if not v3 then
            u162[a1] = a2 == true
            return
        end

        if a2 == true then
            local v4 = tonumber(v3.ownerId)
            v2 = v4 and Players:GetPlayerByUserId(v4) or nil

            if v2 and v2:GetAttribute("BeeGatheringActive") == true then
                a2 = false
            end
        end

        v3.serverWanderEnabled = a2 == true

        if v3.inCombat then
            PerfDebug.Inc("BeeRenderer.CombatWanderIgnored")

            if not v3.castingCombatAbility and not u188[a1] then
                v3.wanderDisabled = false

                if not u188[a1] then
                    local v5 = getCombatMobPart(v3)

                    if v5 then
                        v2 = v5 and u187[v5]

                        if not v2 then
                            v1 = false
                        elseif not (os.clock() <= v2) then
                            u187[v5] = nil
                            v1 = false
                        else
                            v1 = true
                        end

                        if v1 then
                            releaseBeeToOwner(a1, v3)
                            return
                        end
                    end

                    if v5 then
                        if not v3.combatOffset then
                            v3.combatOffset = randomCombatOffset(v5)
                        end

                        local fe = v3.fe or LocalFlyingEntity.GetByID(a1)
                        v3.fe = fe

                        if fe and fe.Alive then
                            fe:MoveToPart(v5, v3.combatOffset, nil, nil, true)
                        end
                    end
                end

                return
            end

            v3.wanderDisabled = true

            return
        end

        v3.wanderDisabled = not a2
        local fe_2 = v3.fe or LocalFlyingEntity.GetByID(a1)
        v3.fe = fe_2

        if fe_2 then
            if fe_2 and fe_2.Alive and v3 then
                if not v3.catchupActive then
                    local baseMovespeed_2 = tonumber(fe_2.Movespeed) or v3.baseMovespeed
                    v3.baseMovespeed = baseMovespeed_2
                else
                    v1 = tonumber(v3.baseMovespeed) or (tonumber(fe_2.Movespeed) or 0) / 1.5
                    v3.catchupActive = false
                    v3.baseMovespeed = v1

                    fe_2:SetMovespeed(v1)
                end
            end

            v1 = fe_2.BSSNormalFollowActive == true
            fe_2.BSSNormalFollowActive = a2 and not v3.inCombat and not v3.castingCombatAbility

            if not a2
                and not v3.inCombat
                and fe_2.Alive
                and v1
                and not fe_2.DestPart then
                fe_2:MoveTo(fe_2.Pos)
            end
        end

        v3.followSettledAt = nil
        v3.followEligibleAt = nil
        v3.nextFollowRerouteAt = nil
        v3.ownerWasMoving = false
        v3.ownerStopStartedAt = nil
        v3.ownerMoveStartedAt = nil
        v3.idleAnchorPosition = nil
        v3.pauseUntil = 0

        if not a2 then
            v3.movementMode = "Disabled"
            return
        end

        v3.movementMode = "IdlePause"
        v3.nextOffsetTime = 0
        v3.offset = randomWanderOffset()
    end
)

Events.ClientListen(
    "FlyingEntitySetMovespeed",
    function(a1, a2, a3) -- Line: 932; upvalues: u160 (val), LocalFlyingEntity (val)
        local v1 = u160[a1]
        local v2 = tonumber(a2)

        if v1 and v2 then
            v1.baseMovespeed = v2

            if v1.catchupActive then
                local fe = v1.fe or LocalFlyingEntity.GetByID(a1)
                v1.fe = fe

                if fe and fe.Alive then
                    fe:SetMovespeed(v2 * 1.5, false, a3)
                end
            end
        end
    end
)

Events.ClientListen(
    "BeeMonsterEngage",
    function(a1)
        -- Line: 949
        -- upvalues: u187 (val), PerfDebug (val), u182 (val), getOwnerCombatBees (val), getLiveCombatMobParts (val)
        -- upvalues: u160 (val), u190 (val), u188 (val), randomCombatOffset (val), getCombatMobPart (val)
        local FlyingEntity, FlyingEntity_2, ID, combatMobPart, combatMobPart_2, v1, v2, v3, v4, v5
        local MobPart = a1.MobPart
        local v6 = MobPart and u187[MobPart]

        if not v6 then
            v1 = false
        elseif not (os.clock() <= v6) then
            u187[MobPart] = nil
            v1 = false
        else
            v1 = true
        end

        if v1 then
            PerfDebug.Inc("BeeRenderer.CombatEngageForceEndedIgnored")
            return
        end

        if not u182[a1.PlayerId] then
            u182[a1.PlayerId] = {}
        end

        if a1.MobPart then
            v1 = u182[a1.PlayerId]
            v1.mobPart = a1.MobPart
        end

        v1 = u182[a1.PlayerId]
        v1.mobParts = a1.MobParts
        v1 = getOwnerCombatBees(a1.PlayerId)
        local ActiveBeeIds = a1.ActiveBeeIds
        local u285 = getLiveCombatMobParts(a1.MobParts, a1.MobPart)
        local v7 = {}
        local u272 = {}

        for i, v in ipairs(u285) do
            v7[v] = true
            u272[v] = 0
        end

        local v8 = a1

        for i2, i3 in ipairs(v1) do
            FlyingEntity_2 = i3.FlyingEntity
            v2 = FlyingEntity_2 and u160[FlyingEntity_2.ID]
            combatMobPart_2 = v2 and not v2.resting and v2.combatMobPart

            if combatMobPart_2 and v7[combatMobPart_2] then
                u272[combatMobPart_2] = u272[combatMobPart_2] + 1
            end
        end

        local function leastLoadedMobPart() -- Line: 976; upvalues: u285 (val), u272 (val)
            local v1
            local v2 = nil
            local v3 = (1 / 0)

            for i, v in ipairs(u285) do
                v1 = u272[v] or 0

                if v1 < v3 then
                    v2 = v
                    v3 = v1
                end
            end

            if v2 then
                u272[v2] = v3 + 1
            end

            return v2
        end

        for i4, j in ipairs(v1) do
            FlyingEntity = j.FlyingEntity

            if FlyingEntity and FlyingEntity.Alive then
                ID = FlyingEntity.ID
                v3 = u160[ID]

                if v3 then
                    if not v3.resting
                        and (not ActiveBeeIds or ActiveBeeIds[ID] or ActiveBeeIds[tostring(ID)]) then
                        combatMobPart = v3.combatMobPart

                        if not combatMobPart or not v7[combatMobPart] then
                            combatMobPart = leastLoadedMobPart() or v8.MobPart
                        end

                        v3.inCombat = true
                        u190[ID] = v3
                        v5 = true

                        if v3.castingCombatAbility ~= true then
                            v5 = u188[ID] == true
                        end

                        v3.wanderDisabled = v5

                        if v3.combatMobPart ~= combatMobPart or not v3.combatOffset then
                            v3.combatOffset = randomCombatOffset(combatMobPart)
                        end

                        v3.combatMobPart = combatMobPart
                        v3.combatMobParts = v8.MobParts
                        v4 = getCombatMobPart(v3)

                        if v4 and not u188[ID] then
                            FlyingEntity:MoveToPart(v4, v3.combatOffset, nil, nil, true)
                            PerfDebug.Inc("BeeRenderer.CombatEngageMove")
                        end
                    elseif v3.resting then
                        u188[ID] = true
                        v3.inCombat = false
                        v3.combatMobPart = nil
                        v3.combatMobParts = nil
                        v3.combatOffset = nil
                        v3.wanderDisabled = true
                        v3.movementMode = "Disabled"
                        FlyingEntity.BSSNormalFollowActive = false
                    elseif not v3.castingCombatAbility then
                        u188[ID] = nil
                        v3.inCombat = false
                        v3.combatMobPart = nil
                        v3.combatMobParts = nil

                        if not v8.ReleaseInactiveBees then
                            v3.wanderDisabled = ActiveBeeIds ~= nil
                        else
                            v3.wanderDisabled = false
                            v3.movementMode = "IdlePause"
                            v3.nextOffsetTime = 0
                            v3.pauseUntil = 0
                            FlyingEntity.BSSNormalFollowActive = true
                        end
                    else
                        v3.wanderDisabled = true
                    end
                end
            end
        end
    end
)

Events.ClientListen(
    "BeeMonsterCombatEnd",
    function(a1)
        -- Line: 1058
        -- upvalues: u182 (val), u187 (val), u183 (val), PerfDebug (val), u160 (val), randomCombatOffset (val)
        -- upvalues: u188 (val), LocalFlyingEntity (val), releaseBeeToOwner (val)
        local fe, v1
        local v2 = a1 or {}
        local PlayerId = v2.PlayerId
        local ActiveBeeIds = v2.ActiveBeeIds
        local v3 = u182[PlayerId]
        local EndedMobPart = v2.EndedMobPart

        if EndedMobPart then
            u187[EndedMobPart] = os.clock() + 4
        end

        if v2.ForceEnd then
            u183[PlayerId] = (u183[PlayerId] or 0) + 1

            if v3 then
                local mobPart = v3.mobPart

                if mobPart then
                    u187[mobPart] = os.clock() + 4
                end

                if type(v3.mobParts) == "table" then
                    for i, v in ipairs(v3.mobParts) do
                        if v then
                            u187[v] = os.clock() + 4
                        end
                    end
                end
            end
        end

        if not v2.ForceEnd then
            if not EndedMobPart then
                PerfDebug.Inc("BeeRenderer.CombatEndIgnored")
                return
            end

            local mobPart_2 = v3 and v3.mobPart

            if mobPart_2 and mobPart_2.Parent and mobPart_2 ~= EndedMobPart then
                PerfDebug.Inc("BeeRenderer.CombatEndIgnored")
                return
            end

            local v4 = nil
            local mobParts_2 = v3 and v3.mobParts

            if type(mobParts_2) == "table" then
                for i2, i3 in ipairs(mobParts_2) do
                    if i3 and i3.Parent and i3 ~= EndedMobPart then
                        v4 = i3
                        break
                    end
                end
            end

            if v4 then
                local combatOffset
                v3.mobPart = v4

                for k, j in pairs(u160) do
                    if j.ownerId == PlayerId
                        and not j.resting
                        and (not ActiveBeeIds or ActiveBeeIds[k] or ActiveBeeIds[tostring(k)])
                        and j.inCombat then
                        if j.combatMobPart == EndedMobPart
                            or not j.combatMobPart
                            or not j.combatMobPart.Parent then
                            j.combatMobPart = v4
                            combatOffset = j.combatOffset or randomCombatOffset(v4)
                            j.combatOffset = combatOffset
                            j.wanderDisabled = false
                        end
                    end
                end

                return
            end
        end

        if not v2.ForceEnd then
            u183[PlayerId] = (u183[PlayerId] or 0) + 1
        end

        u182[PlayerId] = nil

        for k2, k3 in pairs(u160) do
            if k3.ownerId == PlayerId then
                if k3.resting then
                    u188[k2] = true
                    k3.inCombat = false
                    k3.castingCombatAbility = nil
                    k3.combatMobPart = nil
                    k3.combatMobParts = nil
                    k3.combatOffset = nil
                    k3.wanderDisabled = true
                    k3.movementMode = "Disabled"
                    fe = k3.fe or LocalFlyingEntity.GetByID(k2)

                    if fe and fe.Alive then
                        fe.BSSNormalFollowActive = false
                    end
                elseif not v2.ForceEnd then
                    v3 = not ActiveBeeIds or ActiveBeeIds[k2] or ActiveBeeIds[tostring(k2)]
                    k3.inCombat = false
                    k3.combatMobPart = nil
                    k3.combatMobParts = nil
                    k3.combatOffset = nil
                    k3.castingCombatAbility = nil

                    if v3 then
                        v1 = k3.serverWanderEnabled ~= true
                        k3.wanderDisabled = v1
                        v1 = if not k3.wanderDisabled then "IdlePause" else "Disabled"
                        k3.movementMode = v1
                        k3.nextOffsetTime = 0
                        k3.pauseUntil = 0
                        k3.followSettledAt = nil
                        k3.followEligibleAt = nil
                        k3.ownerWasMoving = false
                        k3.ownerStopStartedAt = nil
                        k3.ownerMoveStartedAt = nil
                        k3.idleAnchorPosition = nil
                    end

                    u188[k2] = nil
                else
                    releaseBeeToOwner(k2, k3)
                end
            end
        end
    end
)

local u279 = 0
RunService.Heartbeat:Connect(function(a1)
    -- Line: 1174
    -- upvalues: u279 (ref), u190 (val), u160 (val), LocalFlyingEntity (val), Players (val), getCombatMobPart (val)
    -- upvalues: u187 (val), releaseBeeToOwner (val), randomCombatOffset (val), getOwnerRoot (val)
    -- upvalues: updateOwnerMotionGate (val), detachFollowToIdle (val), setCatchupSpeed (val)
    -- upvalues: distributedWanderOffset (val), PerfDebug (val), directionPreservingFollowOffset (val)
    -- upvalues: startOwnerFollow (val), startIdleMove (val)
    local AssemblyLinearVelocity, Inc, Magnitude, Magnitude_2, MoveDir, Unit, Unit_2, Unit_3, baseMovespeed_10,
        baseMovespeed_11, baseMovespeed_13, baseMovespeed_15, baseMovespeed_17, baseMovespeed_2, baseMovespeed_4,
        baseMovespeed_6, baseMovespeed_8, fe, followEligibleAt, offset, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11,
        v12, v13, v14, v15, v16, v17, v18, v19, v20
    local dispatch = 0

    while true do
        if dispatch < 8 then
            if dispatch < 4 then
                if dispatch < 2 then
                    if dispatch < 1 then
                        v1 = os.clock()
                        dispatch = if workspace:GetAttribute("PerfDebugEnabled") == true then 2 else 1
                    else
                        v8 = false
                        dispatch = 3
                    end
                elseif dispatch < 3 then
                    v8 = true
                    dispatch = 3
                else
                    v17 = 0
                    v18 = os.clock()
                    u279 = u279 + a1
                    dispatch = if u279 >= 0.1 then 5 else 4
                end
            elseif dispatch < 6 then
                v19 = not (dispatch < 5)
                dispatch = 6
            elseif dispatch < 7 then
                dispatch = if not v19 then 8 else 7
            else
                u279 = u279 % 0.1
                table.clear(u190)

                dispatch = 8
            end
        elseif dispatch < 287 then
            if dispatch < 10 then
                if dispatch < 9 then
                    dispatch = if not v19 then 10 else 9
                else
                    v20 = u160
                    dispatch = if v20 then 11 else 10
                end
            elseif dispatch < 11 then
                v20 = u190
                dispatch = 11
            else
                local dispatchExit = nil

                for k2, i in pairs(v20) do
                    local dispatch2 = 12

                    while true do
                        if dispatch2 < 149 then
                            if dispatch2 < 80 then
                                if dispatch2 < 46 then
                                    if dispatch2 < 29 then
                                        if dispatch2 < 20 then
                                            if dispatch2 < 16 then
                                                if dispatch2 < 14 then
                                                    dispatch2 = if dispatch2 < 13 then
                                                        if not v8 then 15 else 13
                                                    else
                                                        if not v19 then 15 else 14
                                                elseif dispatch2 < 15 then
                                                    v17 = v17 + 1
                                                    dispatch2 = 15
                                                else
                                                    dispatch2 = if not v19 then 19 else 16
                                                end
                                            elseif dispatch2 < 18 then
                                                dispatch2 = if dispatch2 < 17 then
                                                    if i.inCombat then 18 else 17
                                                else
                                                    if not i.castingCombatAbility then 19 else 18
                                            elseif dispatch2 < 19 then
                                                u190[k2] = i
                                                dispatch2 = 22
                                            else
                                                dispatch2 = if v19 then 22 else 20
                                            end
                                        elseif dispatch2 < 24 then
                                            if dispatch2 < 22 then
                                                if dispatch2 < 21 then
                                                    dispatch2 = if i.inCombat then 22 else 21
                                                elseif not i.castingCombatAbility then
                                                    break
                                                else
                                                    dispatch2 = 22
                                                end
                                            elseif dispatch2 < 23 then
                                                fe = i.fe
                                                dispatch2 = if not fe then 24 else 23
                                            else
                                                dispatch2 = if fe.Alive then 25 else 24
                                            end
                                        elseif dispatch2 < 26 then
                                            if dispatch2 < 25 then
                                                fe = LocalFlyingEntity.GetByID(k2)
                                                i.fe = fe
                                                dispatch2 = 25
                                            else
                                                dispatch2 = if not fe then 27 else 26
                                            end
                                        elseif dispatch2 < 27 then
                                            dispatch2 = if fe.Alive then 30 else 27
                                        elseif dispatch2 < 28 then
                                            if not fe then
                                                break
                                            else
                                                dispatch2 = 28
                                            end
                                        elseif fe.Alive then
                                            break
                                        else
                                            dispatch2 = 29
                                        end
                                    elseif dispatch2 < 37 then
                                        if dispatch2 < 33 then
                                            if dispatch2 < 31 then
                                                if dispatch2 < 30 then
                                                    u160[k2] = nil
                                                    u190[k2] = nil
                                                    break
                                                else
                                                    v5 = tonumber(i.ownerId)
                                                    dispatch2 = if not v5 then 32 else 31
                                                end
                                            elseif dispatch2 < 32 then
                                                v4 = Players:GetPlayerByUserId(v5)
                                                dispatch2 = if v4 then 33 else 32
                                            else
                                                v4 = nil
                                                dispatch2 = 33
                                            end
                                        elseif dispatch2 < 35 then
                                            if dispatch2 < 34 then
                                                v2 = v4
                                                dispatch2 = if not v2 then 37 else 34
                                            else
                                                dispatch2 = if v4:GetAttribute("BeeGatheringActive") == true then
                                                    36
                                                else
                                                    35
                                            end
                                        else
                                            v2 = not (dispatch2 < 36)
                                            dispatch2 = 37
                                        end
                                    elseif dispatch2 < 41 then
                                        if dispatch2 < 39 then
                                            dispatch2 = if dispatch2 < 38 then
                                                if not v2 then 52 else 38
                                            else
                                                if i.resting then 52 else 39
                                        elseif dispatch2 < 40 then
                                            dispatch2 = if i.castingCombatAbility then 52 else 40
                                        else
                                            i.inCombat = false
                                            i.combatMobPart = nil
                                            i.combatMobParts = nil
                                            i.combatOffset = nil
                                            i.serverWanderEnabled = false
                                            i.wanderDisabled = true
                                            i.movementMode = "Disabled"
                                            dispatch2 = if not fe then 51 else 41
                                        end
                                    elseif dispatch2 < 43 then
                                        dispatch2 = if dispatch2 < 42 then
                                            if not fe.Alive then 51 else 42
                                        else
                                            if i then 44 else 43
                                    elseif dispatch2 < 44 then
                                        dispatch2 = 51
                                    elseif dispatch2 < 45 then
                                        dispatch2 = if not i.catchupActive then 48 else 45
                                    else
                                        v3 = tonumber(i.baseMovespeed)
                                        dispatch2 = if v3 then 47 else 46
                                    end
                                elseif dispatch2 < 63 then
                                    if dispatch2 < 54 then
                                        if dispatch2 < 50 then
                                            if dispatch2 < 48 then
                                                if dispatch2 < 47 then
                                                    v3 = (tonumber(fe.Movespeed) or 0) / 1.5
                                                    dispatch2 = 47
                                                else
                                                    i.catchupActive = false
                                                    i.baseMovespeed = v3

                                                    fe:SetMovespeed(v3)

                                                    dispatch2 = 51
                                                end
                                            elseif dispatch2 < 49 then
                                                baseMovespeed_2 = tonumber(fe.Movespeed)
                                                dispatch2 = if baseMovespeed_2 then 50 else 49
                                            else
                                                baseMovespeed_2 = i.baseMovespeed
                                                dispatch2 = 50
                                            end
                                        elseif not (dispatch2 < 52) then
                                            dispatch2 = if dispatch2 < 53 then
                                                if not i.resting then 65 else 53
                                            else
                                                if not fe then 64 else 54
                                        elseif dispatch2 < 51 then
                                            i.baseMovespeed = baseMovespeed_2
                                            dispatch2 = 51
                                        else
                                            fe.BSSNormalFollowActive = false
                                            dispatch2 = 52
                                        end
                                    elseif dispatch2 < 58 then
                                        dispatch2 = if dispatch2 < 56 then
                                            if dispatch2 < 55 then
                                                if not fe.Alive then 64 else 55
                                            else
                                                if i then 57 else 56
                                        else
                                            if dispatch2 < 57 then
                                                64
                                            else
                                                if not i.catchupActive then 61 else 58
                                    elseif dispatch2 < 60 then
                                        if dispatch2 < 59 then
                                            v3 = tonumber(i.baseMovespeed)
                                            dispatch2 = if v3 then 60 else 59
                                        else
                                            v3 = (tonumber(fe.Movespeed) or 0) / 1.5
                                            dispatch2 = 60
                                        end
                                    elseif dispatch2 < 61 then
                                        i.catchupActive = false
                                        i.baseMovespeed = v3

                                        fe:SetMovespeed(v3)

                                        dispatch2 = 64
                                    elseif dispatch2 < 62 then
                                        baseMovespeed_4 = tonumber(fe.Movespeed)
                                        dispatch2 = if baseMovespeed_4 then 63 else 62
                                    else
                                        baseMovespeed_4 = i.baseMovespeed
                                        dispatch2 = 63
                                    end
                                elseif dispatch2 < 71 then
                                    if not (dispatch2 < 67) then
                                        dispatch2 = if dispatch2 < 69 then
                                            if dispatch2 < 68 then
                                                if not fe then 78 else 68
                                            else
                                                if not fe.Alive then 78 else 69
                                        else
                                            if dispatch2 < 70 then if i then 71 else 70 else 78
                                    elseif dispatch2 < 65 then
                                        if not (dispatch2 < 64) then
                                            fe.BSSNormalFollowActive = false
                                            i.wanderDisabled = true
                                            break
                                        end

                                        i.baseMovespeed = baseMovespeed_4
                                        dispatch2 = 64
                                    else
                                        dispatch2 = if dispatch2 < 66 then
                                            if i.inCombat then 67 else 66
                                        else
                                            if not i.castingCombatAbility then 79 else 67
                                    end
                                elseif dispatch2 < 75 then
                                    if dispatch2 < 73 then
                                        if dispatch2 < 72 then
                                            dispatch2 = if not i.catchupActive then 75 else 72
                                        else
                                            v3 = tonumber(i.baseMovespeed)
                                            dispatch2 = if v3 then 74 else 73
                                        end
                                    elseif dispatch2 < 74 then
                                        v3 = (tonumber(fe.Movespeed) or 0) / 1.5
                                        dispatch2 = 74
                                    else
                                        i.catchupActive = false
                                        i.baseMovespeed = v3

                                        fe:SetMovespeed(v3)

                                        dispatch2 = 78
                                    end
                                elseif dispatch2 < 77 then
                                    if dispatch2 < 76 then
                                        baseMovespeed_6 = tonumber(fe.Movespeed)
                                        dispatch2 = if baseMovespeed_6 then 77 else 76
                                    else
                                        baseMovespeed_6 = i.baseMovespeed
                                        dispatch2 = 77
                                    end
                                elseif dispatch2 < 78 then
                                    i.baseMovespeed = baseMovespeed_6
                                    dispatch2 = 78
                                elseif dispatch2 < 79 then
                                    fe.BSSNormalFollowActive = false
                                    dispatch2 = 79
                                else
                                    dispatch2 = if not i.castingCombatAbility then 81 else 80
                                end
                            elseif dispatch2 < 114 then
                                if dispatch2 < 97 then
                                    if dispatch2 < 88 then
                                        if dispatch2 < 84 then
                                            if dispatch2 < 82 then
                                                if dispatch2 < 81 then
                                                    i.wanderDisabled = true
                                                    break
                                                else
                                                    dispatch2 = if not i.inCombat then 108 else 82
                                                end
                                            elseif dispatch2 < 83 then
                                                i.wanderDisabled = false
                                                v2 = getCombatMobPart(i)
                                                dispatch2 = if not v2 then 92 else 83
                                            else
                                                v4 = v2
                                                dispatch2 = if not v4 then 85 else 84
                                            end
                                        elseif dispatch2 < 86 then
                                            if dispatch2 < 85 then
                                                v4 = u187[v2]
                                                dispatch2 = 85
                                            else
                                                dispatch2 = if v4 then 87 else 86
                                            end
                                        elseif dispatch2 < 87 then
                                            v3 = false
                                            dispatch2 = 90
                                        else
                                            dispatch2 = if not (os.clock() <= v4) then 89 else 88
                                        end
                                    elseif dispatch2 < 92 then
                                        if not (dispatch2 < 90) then
                                            if not (dispatch2 < 91) then
                                                releaseBeeToOwner(k2, i, fe)
                                                break
                                            end

                                            dispatch2 = if not v3 then 92 else 91
                                        else
                                            if dispatch2 < 89 then
                                                v3 = true
                                            else
                                                u187[v2] = nil
                                                v3 = false
                                            end

                                            dispatch2 = 90
                                        end
                                    elseif dispatch2 < 94 then
                                        dispatch2 = if dispatch2 < 93 then
                                            if not v2 then 101 else 93
                                        else
                                            if i.combatOffset then 95 else 94
                                    elseif dispatch2 < 95 then
                                        i.combatOffset = randomCombatOffset(v2)
                                        dispatch2 = 95
                                    elseif dispatch2 < 96 then
                                        dispatch2 = if 8
                                            < (fe.Pos - (v2.Position + i.combatOffset)).Magnitude then
                                            97
                                        else
                                            96
                                    else
                                        v4 = false
                                        dispatch2 = 98
                                    end
                                elseif dispatch2 < 105 then
                                    if dispatch2 < 101 then
                                        if not (dispatch2 < 99) then
                                            if not (dispatch2 < 100) then
                                                fe:MoveToPart(v2, i.combatOffset, nil, nil, true)
                                                break
                                            end

                                            if not v4 then
                                                break
                                            else
                                                dispatch2 = 100
                                            end
                                        elseif dispatch2 < 98 then
                                            v4 = true
                                            dispatch2 = 98
                                        else
                                            dispatch2 = if fe.DestPart ~= v2 then 100 else 99
                                        end
                                    elseif dispatch2 < 103 then
                                        if dispatch2 < 102 then
                                            i.inCombat = false
                                            i.combatMobPart = nil
                                            i.combatMobParts = nil
                                            i.combatOffset = nil
                                            dispatch2 = if i.serverWanderEnabled ~= true then 103 else 102
                                        else
                                            v3 = false
                                            dispatch2 = 104
                                        end
                                    elseif dispatch2 < 104 then
                                        v3 = true
                                        dispatch2 = 104
                                    else
                                        i.wanderDisabled = v3
                                        dispatch2 = if not i.wanderDisabled then 106 else 105
                                    end
                                elseif not (dispatch2 < 109) then
                                    dispatch2 = if dispatch2 < 111 then
                                        if dispatch2 < 110 then
                                            if not fe then 120 else 110
                                        else
                                            if not fe.Alive then 120 else 111
                                    else
                                        if dispatch2 < 112 then
                                            if i then 113 else 112
                                        else
                                            if dispatch2 < 113 then
                                                120
                                            else
                                                if not i.catchupActive then 117 else 114
                                elseif dispatch2 < 107 then
                                    v3 = if dispatch2 < 106 then "Disabled" else "IdlePause"
                                    dispatch2 = 107
                                elseif dispatch2 < 108 then
                                    i.movementMode = v3
                                    dispatch2 = 108
                                else
                                    dispatch2 = if not i.wanderDisabled then 121 else 109
                                end
                            elseif dispatch2 < 131 then
                                if dispatch2 < 122 then
                                    if dispatch2 < 118 then
                                        if dispatch2 < 116 then
                                            if dispatch2 < 115 then
                                                v3 = tonumber(i.baseMovespeed)
                                                dispatch2 = if v3 then 116 else 115
                                            else
                                                v3 = (tonumber(fe.Movespeed) or 0) / 1.5
                                                dispatch2 = 116
                                            end
                                        elseif dispatch2 < 117 then
                                            i.catchupActive = false
                                            i.baseMovespeed = v3

                                            fe:SetMovespeed(v3)

                                            dispatch2 = 120
                                        else
                                            baseMovespeed_8 = tonumber(fe.Movespeed)
                                            dispatch2 = if baseMovespeed_8 then 119 else 118
                                        end
                                    elseif dispatch2 < 120 then
                                        if dispatch2 < 119 then
                                            baseMovespeed_8 = i.baseMovespeed
                                            dispatch2 = 119
                                        else
                                            i.baseMovespeed = baseMovespeed_8
                                            dispatch2 = 120
                                        end
                                    elseif dispatch2 < 121 then
                                        fe.BSSNormalFollowActive = false
                                        break
                                    elseif not v19 then
                                        break
                                    else
                                        dispatch2 = 122
                                    end
                                elseif dispatch2 < 126 then
                                    if dispatch2 < 124 then
                                        if dispatch2 < 123 then
                                            fe.BSSNormalFollowActive = true
                                            v2 = getOwnerRoot(i.ownerId)
                                            dispatch2 = if v2 then 134 else 123
                                        elseif not fe then
                                            break
                                        else
                                            dispatch2 = 124
                                        end
                                    elseif not (dispatch2 < 125) then
                                        dispatch2 = if i then 127 else 126
                                    elseif not fe.Alive then
                                        break
                                    else
                                        dispatch2 = 125
                                    end
                                elseif dispatch2 < 128 then
                                    if dispatch2 < 127 then
                                        break
                                    else
                                        dispatch2 = if not i.catchupActive then 131 else 128
                                    end
                                elseif dispatch2 < 129 then
                                    v4 = tonumber(i.baseMovespeed)
                                    dispatch2 = if v4 then 130 else 129
                                else
                                    if not (dispatch2 < 130) then
                                        i.catchupActive = false
                                        i.baseMovespeed = v4

                                        fe:SetMovespeed(v4)
                                        break
                                    end

                                    v4 = (tonumber(fe.Movespeed) or 0) / 1.5
                                    dispatch2 = 130
                                end
                            elseif dispatch2 < 140 then
                                if dispatch2 < 135 then
                                    if dispatch2 < 133 then
                                        if dispatch2 < 132 then
                                            baseMovespeed_10 = tonumber(fe.Movespeed)
                                            dispatch2 = if baseMovespeed_10 then 133 else 132
                                        else
                                            baseMovespeed_10 = i.baseMovespeed
                                            dispatch2 = 133
                                        end
                                    elseif dispatch2 < 134 then
                                        i.baseMovespeed = baseMovespeed_10
                                        break
                                    else
                                        dispatch2 = if i.catchupActive then 138 else 135
                                    end
                                elseif dispatch2 < 137 then
                                    if dispatch2 < 136 then
                                        baseMovespeed_11 = tonumber(fe.Movespeed)
                                        dispatch2 = if baseMovespeed_11 then 137 else 136
                                    else
                                        baseMovespeed_11 = i.baseMovespeed
                                        dispatch2 = 137
                                    end
                                elseif dispatch2 < 138 then
                                    i.baseMovespeed = baseMovespeed_11
                                    dispatch2 = 138
                                elseif dispatch2 < 139 then
                                    v3, v4, v5 = updateOwnerMotionGate(i, v2, v18)
                                    Magnitude = (fe.Pos - v2.Position).Magnitude
                                    v6 = i.movementMode or "IdlePause"
                                    dispatch2 = if not v5 then 141 else 139
                                else
                                    dispatch2 = if v6 ~= "Follow" then 141 else 140
                                end
                            elseif dispatch2 < 144 then
                                if dispatch2 < 142 then
                                    if dispatch2 < 141 then
                                        detachFollowToIdle(fe, v2, i, v18)

                                        v6 = "IdleMove"
                                        dispatch2 = 141
                                    else
                                        dispatch2 = if v3 then 144 else 142
                                    end
                                elseif dispatch2 < 143 then
                                    dispatch2 = if not (Magnitude < 20) then 144 else 143
                                else
                                    i.followEligibleAt = nil
                                    dispatch2 = 144
                                end
                            elseif dispatch2 < 146 then
                                if dispatch2 < 145 then
                                    v5 = false
                                    dispatch2 = if v6 == "Follow" then 149 else 145
                                else
                                    v5 = false
                                    dispatch2 = if i.followEligibleAt == nil then 149 else 146
                                end
                            elseif dispatch2 < 147 then
                                dispatch2 = if v18 < i.followEligibleAt then 148 else 147
                            else
                                v5 = not (dispatch2 < 148)
                                dispatch2 = 149
                            end
                        elseif dispatch2 < 217 then
                            if dispatch2 < 183 then
                                if dispatch2 < 166 then
                                    if dispatch2 < 157 then
                                        if dispatch2 < 153 then
                                            if dispatch2 < 151 then
                                                if dispatch2 < 150 then
                                                    fe.BSSFollowReactionPending = v5
                                                    dispatch2 = if v6 ~= "Follow" then 248 else 150
                                                else
                                                    dispatch2 = if not v4 then 152 else 151
                                                end
                                            elseif dispatch2 < 152 then
                                                i.followEligibleAt = nil
                                                detachFollowToIdle(fe, v2, i, v18)
                                                break
                                            else
                                                dispatch2 = if not i.catchupActive then 157 else 153
                                            end
                                        elseif dispatch2 < 155 then
                                            if dispatch2 < 154 then
                                                dispatch2 = if Magnitude > 20 then 155 else 154
                                            else
                                                v7 = false
                                                dispatch2 = 156
                                            end
                                        elseif dispatch2 < 156 then
                                            v7 = true
                                            dispatch2 = 156
                                        else
                                            dispatch2 = 160
                                        end
                                    elseif dispatch2 < 161 then
                                        if dispatch2 < 159 then
                                            if dispatch2 < 158 then
                                                dispatch2 = if Magnitude >= 26 then 159 else 158
                                            else
                                                v7 = false
                                                dispatch2 = 160
                                            end
                                        elseif dispatch2 < 160 then
                                            v7 = true
                                            dispatch2 = 160
                                        else
                                            setCatchupSpeed(fe, i, v7)

                                            offset = i.offset
                                            dispatch2 = if offset then 162 else 161
                                        end
                                    elseif dispatch2 < 163 then
                                        if dispatch2 < 162 then
                                            offset = distributedWanderOffset(i)
                                            dispatch2 = 162
                                        else
                                            i.offset = offset
                                            v7 = not i.catchupActive
                                            dispatch2 = if not v7 then 166 else 163
                                        end
                                    elseif dispatch2 < 164 then
                                        dispatch2 = if v18 < (i.followCoastUntil or 0) then 165 else 164
                                    else
                                        v7 = not (dispatch2 < 165)
                                        dispatch2 = 166
                                    end
                                elseif dispatch2 < 174 then
                                    if dispatch2 < 170 then
                                        if dispatch2 < 168 then
                                            dispatch2 = if dispatch2 < 167 then
                                                if v7 then 169 else 167
                                            else
                                                if fe.DestPart == v2 then 169 else 168
                                        elseif dispatch2 < 169 then
                                            fe:MoveToPart(v2, i.offset, nil, 0.75)

                                            dispatch2 = 169
                                        else
                                            Magnitude_2 = (fe.Pos - (v2.Position + i.offset)).Magnitude
                                            dispatch2 = if Magnitude_2 <= 2.5 then 171 else 170
                                        end
                                    elseif dispatch2 < 172 then
                                        v5 = not (dispatch2 < 171)
                                        dispatch2 = 172
                                    elseif dispatch2 < 173 then
                                        dispatch2 = if (i.nextFollowRerouteAt or 0) <= v18 then 174 else 173
                                    else
                                        v10 = false
                                        dispatch2 = 175
                                    end
                                elseif dispatch2 < 178 then
                                    if dispatch2 < 176 then
                                        if dispatch2 < 175 then
                                            v10 = true
                                            dispatch2 = 175
                                        else
                                            dispatch2 = if Magnitude_2 <= 4 then 177 else 176
                                        end
                                    else
                                        v11 = not (dispatch2 < 177)
                                        dispatch2 = 178
                                    end
                                elseif dispatch2 < 180 then
                                    if dispatch2 < 179 then
                                        AssemblyLinearVelocity = v2.AssemblyLinearVelocity
                                        dispatch2 = if typeof(AssemblyLinearVelocity) == "Vector3" then
                                            180
                                        else
                                            179
                                    else
                                        Unit = nil
                                        dispatch2 = 183
                                    end
                                elseif dispatch2 < 181 then
                                    v13 = Vector3.new(AssemblyLinearVelocity.X, 0, AssemblyLinearVelocity.Z)
                                    dispatch2 = if not (v13.Magnitude <= 0.001) then 182 else 181
                                else
                                    Unit = if dispatch2 < 182 then nil else v13.Unit
                                    dispatch2 = 183
                                end
                            elseif dispatch2 < 200 then
                                if dispatch2 < 191 then
                                    if dispatch2 < 187 then
                                        if dispatch2 < 185 then
                                            if dispatch2 < 184 then
                                                MoveDir = fe.MoveDir
                                                dispatch2 = if typeof(MoveDir) == "Vector3" then 185 else 184
                                            else
                                                Unit_2 = nil
                                                dispatch2 = 188
                                            end
                                        elseif dispatch2 < 186 then
                                            v14 = Vector3.new(MoveDir.X, 0, MoveDir.Z)
                                            dispatch2 = if not (v14.Magnitude <= 0.001) then 187 else 186
                                        else
                                            Unit_2 = nil
                                            dispatch2 = 188
                                        end
                                    elseif dispatch2 < 189 then
                                        if dispatch2 < 188 then
                                            Unit_2 = v14.Unit
                                            dispatch2 = 188
                                        else
                                            dispatch2 = if not Unit then 191 else 189
                                        end
                                    elseif dispatch2 < 190 then
                                        dispatch2 = if not Unit_2 then 191 else 190
                                    else
                                        v13 = Unit:Dot(Unit_2)
                                        dispatch2 = if v13 then 192 else 191
                                    end
                                elseif dispatch2 < 195 then
                                    if dispatch2 < 193 then
                                        if dispatch2 < 192 then
                                            v13 = nil
                                            dispatch2 = 192
                                        else
                                            dispatch2 = if Magnitude <= 7.5 then 194 else 193
                                        end
                                    else
                                        v12 = not (dispatch2 < 194)
                                        dispatch2 = 195
                                    end
                                elseif dispatch2 < 197 then
                                    if dispatch2 < 196 then
                                        v9 = v12
                                        dispatch2 = if not v9 then 200 else 196
                                    else
                                        v9 = false
                                        dispatch2 = if v13 == nil then 200 else 197
                                    end
                                elseif dispatch2 < 198 then
                                    dispatch2 = if v13 <= -0.15 then 199 else 198
                                else
                                    v9 = not (dispatch2 < 199)
                                    dispatch2 = 200
                                end
                            elseif dispatch2 < 208 then
                                if dispatch2 < 204 then
                                    if dispatch2 < 202 then
                                        if dispatch2 < 201 then
                                            dispatch2 = if v18 < (i.ownerPassThroughUntil or 0) then
                                                202
                                            else
                                                201
                                        else
                                            v14 = false
                                            dispatch2 = 203
                                        end
                                    elseif dispatch2 < 203 then
                                        v14 = true
                                        dispatch2 = 203
                                    else
                                        dispatch2 = if not v9 then 211 else 204
                                    end
                                elseif dispatch2 < 206 then
                                    if dispatch2 < 205 then
                                        dispatch2 = if v14 then 211 else 205
                                    else
                                        i.ownerPassThroughUntil = v18 + 0.45
                                        i.followCoastUntil = i.ownerPassThroughUntil
                                        dispatch2 = if typeof(fe.MoveDir) ~= "Vector3" then 208 else 206
                                    end
                                elseif dispatch2 < 207 then
                                    dispatch2 = if not (0.001 < fe.MoveDir.Magnitude) then 208 else 207
                                else
                                    Unit_3 = fe.MoveDir.Unit
                                    dispatch2 = if Unit_3 then 209 else 208
                                end
                            elseif dispatch2 < 212 then
                                if dispatch2 < 210 then
                                    if dispatch2 < 209 then
                                        Unit_3 = nil
                                        dispatch2 = 209
                                    else
                                        dispatch2 = if not Unit_3 then 211 else 210
                                    end
                                elseif dispatch2 < 211 then
                                    fe:MoveTo(fe.Pos + Unit_3 * (math.clamp((tonumber(fe.Movespeed) or 20) * 0.45, 4, 24)))

                                    dispatch2 = 211
                                else
                                    dispatch2 = if v18 < (i.ownerPassThroughUntil or 0) then 213 else 212
                                end
                            elseif dispatch2 < 214 then
                                v14 = not (dispatch2 < 213)
                                dispatch2 = 214
                            elseif dispatch2 < 215 then
                                v9 = v12
                                dispatch2 = if not v9 then 220 else 215
                            elseif dispatch2 < 216 then
                                v9 = not v14
                                dispatch2 = if not v9 then 220 else 216
                            else
                                v9 = false
                                dispatch2 = if v13 == nil then 220 else 217
                            end
                        elseif dispatch2 < 251 then
                            if dispatch2 < 234 then
                                if dispatch2 < 225 then
                                    if not (dispatch2 < 221) then
                                        dispatch2 = if dispatch2 < 223 then
                                            if dispatch2 < 222 then
                                                if not v10 then 232 else 222
                                            else
                                                if v14 then 232 else 223
                                        else
                                            if dispatch2 < 224 then
                                                if v7 then 232 else 224
                                            else
                                                if v11 then 226 else 225
                                    elseif dispatch2 < 219 then
                                        if dispatch2 < 218 then
                                            dispatch2 = if v13 >= 0.2 then 219 else 218
                                        else
                                            v9 = false
                                            dispatch2 = 220
                                        end
                                    elseif dispatch2 < 220 then
                                        v9 = true
                                        dispatch2 = 220
                                    else
                                        dispatch2 = if not v3 then 232 else 221
                                    end
                                elseif dispatch2 < 229 then
                                    if dispatch2 < 227 then
                                        if dispatch2 < 226 then
                                            dispatch2 = if not v9 then 232 else 226
                                        else
                                            Inc = PerfDebug.Inc
                                            dispatch2 = if not v9 then 228 else 227
                                        end
                                    else
                                        v15 = if dispatch2 < 228 then
                                            "BeeRenderer.FollowRerouteCrowding"
                                        else
                                            "BeeRenderer.FollowRerouteSettled"
                                        dispatch2 = 229
                                    end
                                elseif dispatch2 < 231 then
                                    if not (dispatch2 < 230) then
                                        i.followCoastUntil = v18 + 0.3
                                        fe:MoveTo(v2.Position + i.offset)
                                        break
                                    end

                                    Inc(v15)

                                    i.offset = directionPreservingFollowOffset(fe, v2, i)
                                    i.nextFollowRerouteAt = v18 + 0.2
                                    i.followSettledAt = nil
                                    dispatch2 = if i.catchupActive then 231 else 230
                                elseif dispatch2 < 232 then
                                    i.followCoastUntil = nil
                                    fe:MoveToPart(v2, i.offset, nil, 0.75)
                                    break
                                else
                                    dispatch2 = if dispatch2 < 233 then
                                        if v3 then 247 else 233
                                    else
                                        if not v5 then 247 else 234
                                end
                            elseif dispatch2 < 242 then
                                if dispatch2 < 238 then
                                    if not (dispatch2 < 236) then
                                        dispatch2 = if dispatch2 < 237 then
                                            if not fe.Alive then 246 else 237
                                        else
                                            if i then 239 else 238
                                    elseif dispatch2 < 235 then
                                        i.followSettledAt = i.followSettledAt or v18

                                        if not (0.45 <= v18 - i.followSettledAt) then
                                            break
                                        else
                                            dispatch2 = 235
                                        end
                                    else
                                        i.followEligibleAt = nil
                                        dispatch2 = if not fe then 246 else 236
                                    end
                                elseif dispatch2 < 240 then
                                    dispatch2 = if dispatch2 < 239 then
                                        246
                                    else
                                        if not i.catchupActive then 243 else 240
                                elseif dispatch2 < 241 then
                                    v14 = tonumber(i.baseMovespeed)
                                    dispatch2 = if v14 then 242 else 241
                                else
                                    v14 = (tonumber(fe.Movespeed) or 0) / 1.5
                                    dispatch2 = 242
                                end
                            elseif dispatch2 < 246 then
                                if dispatch2 < 244 then
                                    if dispatch2 < 243 then
                                        i.catchupActive = false
                                        i.baseMovespeed = v14

                                        fe:SetMovespeed(v14)

                                        dispatch2 = 246
                                    else
                                        baseMovespeed_13 = tonumber(fe.Movespeed)
                                        dispatch2 = if baseMovespeed_13 then 245 else 244
                                    end
                                elseif dispatch2 < 245 then
                                    baseMovespeed_13 = i.baseMovespeed
                                    dispatch2 = 245
                                else
                                    i.baseMovespeed = baseMovespeed_13
                                    dispatch2 = 246
                                end
                            elseif dispatch2 < 248 then
                                if not (dispatch2 < 247) then
                                    i.followSettledAt = nil
                                    break
                                end

                                i.movementMode = "IdlePause"
                                i.nextFollowRerouteAt = nil
                                fe.BSSIdlePaused = true
                                i.followSettledAt = nil
                                v16 = v18 + 0.15
                                i.pauseUntil = math.max(v16, i.nextOffsetTime or v18)
                                fe.BSSNormalFollowActive = true

                                fe:MoveTo(fe.Pos)
                                break
                            else
                                dispatch2 = if dispatch2 < 249 then
                                    if not fe then 259 else 249
                                else
                                    if dispatch2 < 250 then
                                        if not fe.Alive then 259 else 250
                                    else
                                        if i then 252 else 251
                            end
                        elseif dispatch2 < 268 then
                            if dispatch2 < 259 then
                                if dispatch2 < 255 then
                                    if dispatch2 < 253 then
                                        dispatch2 = if dispatch2 < 252 then
                                            259
                                        else
                                            if not i.catchupActive then 256 else 253
                                    elseif dispatch2 < 254 then
                                        v4 = tonumber(i.baseMovespeed)
                                        dispatch2 = if v4 then 255 else 254
                                    else
                                        v4 = (tonumber(fe.Movespeed) or 0) / 1.5
                                        dispatch2 = 255
                                    end
                                elseif dispatch2 < 257 then
                                    if dispatch2 < 256 then
                                        i.catchupActive = false
                                        i.baseMovespeed = v4

                                        fe:SetMovespeed(v4)

                                        dispatch2 = 259
                                    else
                                        baseMovespeed_15 = tonumber(fe.Movespeed)
                                        dispatch2 = if baseMovespeed_15 then 258 else 257
                                    end
                                elseif dispatch2 < 258 then
                                    baseMovespeed_15 = i.baseMovespeed
                                    dispatch2 = 258
                                else
                                    i.baseMovespeed = baseMovespeed_15
                                    dispatch2 = 259
                                end
                            elseif dispatch2 < 263 then
                                if dispatch2 < 261 then
                                    if dispatch2 < 260 then
                                        followEligibleAt = i.followEligibleAt
                                        dispatch2 = if not followEligibleAt then 263 else 260
                                    else
                                        dispatch2 = if i.followEligibleAt <= v18 then 262 else 261
                                    end
                                else
                                    followEligibleAt = not (dispatch2 < 262)
                                    dispatch2 = 263
                                end
                            elseif dispatch2 < 265 then
                                if dispatch2 < 264 then
                                    v7 = true
                                    dispatch2 = if Magnitude >= 90 then 265 else 264
                                else
                                    v7 = followEligibleAt
                                    dispatch2 = 265
                                end
                            elseif dispatch2 < 266 then
                                dispatch2 = if not v7 then 270 else 266
                            elseif dispatch2 < 267 then
                                startOwnerFollow(fe, v2, i)

                                v9 = setCatchupSpeed
                                dispatch2 = if Magnitude >= 26 then 268 else 267
                            else
                                v12 = false
                                dispatch2 = 269
                            end
                        elseif dispatch2 < 277 then
                            if not (dispatch2 < 272) then
                                dispatch2 = if dispatch2 < 274 then
                                    if dispatch2 < 273 then
                                        if not fe then 283 else 273
                                    else
                                        if not fe.Alive then 283 else 274
                                else
                                    if dispatch2 < 275 then
                                        if i then 276 else 275
                                    else
                                        if dispatch2 < 276 then
                                            283
                                        else
                                            if not i.catchupActive then 280 else 277
                            elseif dispatch2 < 270 then
                                if not (dispatch2 < 269) then
                                    v9(fe, i, v12)
                                    break
                                end

                                v12 = true
                                dispatch2 = 269
                            elseif dispatch2 < 271 then
                                dispatch2 = if v6 ~= "IdleMove" then 284 else 271
                            elseif fe.Moving then
                                break
                            else
                                dispatch2 = 272
                            end
                        elseif dispatch2 < 281 then
                            if dispatch2 < 279 then
                                if dispatch2 < 278 then
                                    v7 = tonumber(i.baseMovespeed)
                                    dispatch2 = if v7 then 279 else 278
                                else
                                    v7 = (tonumber(fe.Movespeed) or 0) / 1.5
                                    dispatch2 = 279
                                end
                            elseif dispatch2 < 280 then
                                i.catchupActive = false
                                i.baseMovespeed = v7

                                fe:SetMovespeed(v7)

                                dispatch2 = 283
                            else
                                baseMovespeed_17 = tonumber(fe.Movespeed)
                                dispatch2 = if baseMovespeed_17 then 282 else 281
                            end
                        elseif dispatch2 < 283 then
                            if dispatch2 < 282 then
                                baseMovespeed_17 = i.baseMovespeed
                                dispatch2 = 282
                            else
                                i.baseMovespeed = baseMovespeed_17
                                dispatch2 = 283
                            end
                        elseif dispatch2 < 284 then
                            i.movementMode = "IdlePause"
                            i.nextFollowRerouteAt = nil
                            fe.BSSIdlePaused = true
                            i.followSettledAt = nil
                            v11 = v18 + 0.15
                            i.pauseUntil = math.max(v11, i.nextOffsetTime or v18)
                            fe.BSSNormalFollowActive = true

                            fe:MoveTo(fe.Pos)
                            break
                        else
                            if not (dispatch2 < 285) then
                                startIdleMove(fe, v2, i, v18)
                                break
                            end

                            if not ((i.pauseUntil or 0) <= v18) then
                                break
                            else
                                dispatch2 = 285
                            end
                        end
                    end

                    if dispatchExit then
                        break
                    end
                end

                dispatch = 287
            end
        elseif dispatch < 289 then
            dispatch = if dispatch < 288 then
                if not v8 then 290 else 288
            else
                if not v19 then 290 else 289
        else
            if not (dispatch < 290) then
                PerfDebug.Time("BeeRenderer.Heartbeat", v1)
                return
            end

            PerfDebug.Sample("BeeRenderer.TrackedBees", v17)

            dispatch = 290
        end
    end
end)

local function releaseCombatAbilityCast(a1, a2, a3)
    -- Line: 1456
    -- upvalues: u188 (val), getCombatMobPart (val), u187 (val), u190 (val), randomCombatOffset (val)
    -- upvalues: releaseBeeToOwner (val)
    if a2.resting then
        u188[a1] = true
        a2.castingCombatAbility = nil
        a2.inCombat = false
        a2.wanderDisabled = true

        return
    end

    u188[a1] = nil
    a2.castingCombatAbility = nil
    a2.wanderDisabled = false
    local v1 = getCombatMobPart(a2)

    if v1 and v1.Parent then
        local v2
        local v3 = v1 and u187[v1]

        if not v3 then
            v2 = false
        elseif not (os.clock() <= v3) then
            u187[v1] = nil
            v2 = false
        else
            v2 = true
        end

        if not v2 then
            a2.inCombat = true
            u190[a1] = a2

            if not a2.combatOffset then
                a2.combatOffset = randomCombatOffset(v1)
            end

            a2.combatMobPart = v1
            a3:MoveToPart(v1, a2.combatOffset, nil, nil, true)

            return
        end
    end

    releaseBeeToOwner(a1, a2, a3)
end

local function getBeeActionPosition(a1, a2) -- Line: 1483
    local Body = a1 and a1.Body

    if Body and Body:IsDescendantOf(workspace) then
        return Body.Position
    end

    if a2 and typeof(a2.Pos) == "Vector3" then
        return a2.Pos
    end

    return Body and Body.Position or nil
end

local function reportCombatAbilityResult(a1, a2, a3, a4) -- Line: 1494; upvalues: Events (val)
    if type(a1) == "table" and a1.VisualToken then
        local Body = a3 and a3.Body
        Events.ClientCall("BeeSignalArrived", a1.BeeFEID, a1.VisualToken, if not Body then if not a4 then Body and Body.Position or nil else if typeof(a4.Pos) ~= "Vector3" then Body and Body.Position or nil else a4.Pos else if Body:IsDescendantOf(workspace) then Body.Position else if not a4 then Body and Body.Position or nil else if typeof(a4.Pos) ~= "Vector3" then Body and Body.Position or nil else a4.Pos, a2)
    end
end

Events.ClientListen(
    "BeeMonsterAbilityCast",
    function(a1)
        -- Line: 1502
        -- upvalues: u187 (val), PerfDebug (val), Events (val), LocalBees (val), u160 (val), u189 (val), u183 (val)
        -- upvalues: u188 (val), u190 (val), LocalBeeAnimator (val), releaseCombatAbilityCast (val)
        if type(a1) == "table" and a1.BeeFEID then
            local v1
            local TargetPart = a1.TargetPart
            local v2 = TargetPart and u187[TargetPart]

            if not v2 then
                v1 = false
            elseif not (os.clock() <= v2) then
                u187[TargetPart] = nil
                v1 = false
            else
                v1 = true
            end

            if v1 then
                PerfDebug.Inc("BeeRenderer.AbilityCastForceEndedIgnored")

                if type(a1) == "table" then
                    if not a1.VisualToken then
                        return
                    end

                    Events.ClientCall("BeeSignalArrived", a1.BeeFEID, a1.VisualToken, nil, "Cancelled")
                end

                return
            end

            local u47 = LocalBees.GetByFEID(a1.BeeFEID)

            if not u47 then
                u47 = LocalBees.GetByFEID((tostring(a1.BeeFEID)))
            end

            if u47 and u47.FlyingEntity and u47.FlyingEntity.Alive then
                local FlyingEntity = u47.FlyingEntity
                local ID = FlyingEntity.ID
                local u55 = u160[ID]

                if not u55 then
                    PerfDebug.Inc("BeeRenderer.AbilityCast.TrackingUnavailable")

                    if type(a1) == "table" then
                        if not a1.VisualToken then
                            return
                        end

                        local Body = u47 and u47.Body
                        local Position = if not Body then
                            if not FlyingEntity then
                                Body and Body.Position or nil
                            else
                                if typeof(FlyingEntity.Pos) ~= "Vector3" then
                                    Body and Body.Position or nil
                                else
                                    FlyingEntity.Pos
                        else
                            if Body:IsDescendantOf(workspace) then
                                Body.Position
                            else
                                if not FlyingEntity then
                                    Body and Body.Position or nil
                                else
                                    if typeof(FlyingEntity.Pos) ~= "Vector3" then
                                        Body and Body.Position or nil
                                    else
                                        FlyingEntity.Pos

                        Events.ClientCall("BeeSignalArrived", a1.BeeFEID, a1.VisualToken, Position, "VisualUnavailable")
                    end

                    return
                end

                if a1.IsCasting ~= false then
                    u189[ID] = nil
                end

                if a1.Phase ~= "Spin" and a1.Phase ~= "MoveAndSpin" then
                    if a1.IsCasting == false then
                        PerfDebug.Inc("BeeRenderer.AbilityCast.Release")
                        releaseCombatAbilityCast(ID, u55, FlyingEntity)

                        return
                    end

                    PerfDebug.Inc("BeeRenderer.AbilityCast.Start")

                    u188[ID] = true
                    u55.castingCombatAbility = true
                    u55.wanderDisabled = true
                    u55.inCombat = true
                    u190[ID] = u55

                    return
                end

                local u130 = u183[u55.ownerId] or 0
                u188[ID] = true
                u55.castingCombatAbility = true
                u55.wanderDisabled = true
                u55.inCombat = true
                u190[ID] = u55

                task.spawn(function()
                    -- Line: 1541
                    -- upvalues: a1 (val), PerfDebug (upval), u47 (val), FlyingEntity (val), Events (upval)
                    -- upvalues: u183 (upval), u55 (val), u130 (val), LocalBeeAnimator (upval), u187 (upval), ID (val)
                    local v1

                    if a1.Phase == "MoveAndSpin" then
                        local Body_2, Body_3, Position_2, Position_3, v2, v3, v4, v5, v6
                        local TargetPosition = a1.TargetPosition

                        if typeof(TargetPosition) ~= "Vector3" then
                            local TargetPart = a1.TargetPart
                            local ArriveOffset = a1.ArriveOffset
                            TargetPosition = TargetPart
                                and TargetPart.Parent
                                    and TargetPart.Position + (ArriveOffset or Vector3.new(0, 0, 0))
                                or nil
                        end

                        if typeof(TargetPosition) ~= "Vector3" then
                            PerfDebug.Inc("BeeRenderer.AbilityCast.MoveMissingTarget")

                            v2 = a1
                            v3 = FlyingEntity

                            if type(v2) == "table" then
                                if not v2.VisualToken then
                                    return
                                end

                                local Body = u47 and u47.Body
                                local Position = if not Body then
                                    if not v3 then
                                        Body and Body.Position or nil
                                    else
                                        if typeof(v3.Pos) ~= "Vector3" then
                                            Body and Body.Position or nil
                                        else
                                            v3.Pos
                                else
                                    if Body:IsDescendantOf(workspace) then
                                        Body.Position
                                    else
                                        if not v3 then
                                            Body and Body.Position or nil
                                        else
                                            if typeof(v3.Pos) ~= "Vector3" then
                                                Body and Body.Position or nil
                                            else
                                                v3.Pos

                                Events.ClientCall("BeeSignalArrived", v2.BeeFEID, v2.VisualToken, Position, "Cancelled")
                            end

                            return
                        end

                        v2 = tonumber(a1.MoveSpeed)

                        if v2 and v2 > 0 then
                            FlyingEntity:SetMovespeed(v2)
                        end

                        PerfDebug.Inc("BeeRenderer.AbilityCast.MoveStart")

                        v2 = FlyingEntity:MoveTo(TargetPosition)
                        v1 = false
                        v3 = os.clock()

                        while true do
                            if not (os.clock() - v3 < 10) then
                                break
                            end

                            v4 = u183[u55.ownerId] or 0

                            if v4 ~= u130 then
                                v4 = a1
                                v5 = FlyingEntity

                                if type(v4) == "table" then
                                    if not v4.VisualToken then
                                        return
                                    end

                                    Body_2 = u47 and u47.Body
                                    Position_2 = if not Body_2 then
                                        if not v5 then
                                            Body_2 and Body_2.Position or nil
                                        else
                                            if typeof(v5.Pos) ~= "Vector3" then
                                                Body_2 and Body_2.Position or nil
                                            else
                                                v5.Pos
                                    else
                                        if Body_2:IsDescendantOf(workspace) then
                                            Body_2.Position
                                        else
                                            if not v5 then
                                                Body_2 and Body_2.Position or nil
                                            else
                                                if typeof(v5.Pos) ~= "Vector3" then
                                                    Body_2 and Body_2.Position or nil
                                                else
                                                    v5.Pos

                                    Events.ClientCall("BeeSignalArrived", v4.BeeFEID, v4.VisualToken, Position_2, "Cancelled")
                                end

                                return
                            end

                            v4 = false

                            if typeof(FlyingEntity.Pos) == "Vector3" then
                                v4 = (FlyingEntity.Pos - TargetPosition).Magnitude <= 0.15
                            end

                            v6 = FlyingEntity
                            Body_3 = u47 and u47.Body
                            Position_3 = if not Body_3 then
                                if not v6 then
                                    Body_3 and Body_3.Position or nil
                                else
                                    if typeof(v6.Pos) ~= "Vector3" then
                                        Body_3 and Body_3.Position or nil
                                    else
                                        v6.Pos
                            else
                                if Body_3:IsDescendantOf(workspace) then
                                    Body_3.Position
                                else
                                    if not v6 then
                                        Body_3 and Body_3.Position or nil
                                    else
                                        if typeof(v6.Pos) ~= "Vector3" then
                                            Body_3 and Body_3.Position or nil
                                        else
                                            v6.Pos
                            v5 = false

                            if typeof(Position_3) == "Vector3" then
                                v5 = (Position_3 - TargetPosition).Magnitude <= 1.25
                            end

                            if (not FlyingEntity.Moving or v2 and v2.State == "Arrived")
                                and v4
                                and v5 then
                                v1 = true
                                break
                            end

                            task.wait()
                        end

                        if v1 then
                            FlyingEntity:CancelMovement(FlyingEntity.Pos)
                            PerfDebug.Inc("BeeRenderer.AbilityCast.MoveArrived")
                        else
                            PerfDebug.Inc("BeeRenderer.AbilityCast.MoveRecovery")
                            FlyingEntity:CancelMovement(TargetPosition)
                            task.wait()
                        end
                    end

                    PerfDebug.Inc("BeeRenderer.AbilityCast.SpinStart")

                    if u47.AnimState then
                        LocalBeeAnimator.Play(u47, "Spin")
                    end

                    task.wait(tonumber(a1.SpinDuration) or 1.25)

                    local v7 = u183[u55.ownerId] or 0

                    if v7 == u130 then
                        local TargetPart_2 = a1.TargetPart
                        v1 = TargetPart_2 and u187[TargetPart_2]

                        if not v1 then
                            v7 = false
                        elseif not (os.clock() <= v1) then
                            u187[TargetPart_2] = nil
                            v7 = false
                        else
                            v7 = true
                        end

                        if not v7 then
                            if u47.AnimState then
                                LocalBeeAnimator.Play(u47, "Default")
                            end

                            v1 = FlyingEntity
                            local Body_4 = u47 and u47.Body
                            local Position_4 = if not Body_4 then
                                if not v1 then
                                    Body_4 and Body_4.Position or nil
                                else
                                    if typeof(v1.Pos) ~= "Vector3" then
                                        Body_4 and Body_4.Position or nil
                                    else
                                        v1.Pos
                            else
                                if Body_4:IsDescendantOf(workspace) then
                                    Body_4.Position
                                else
                                    if not v1 then
                                        Body_4 and Body_4.Position or nil
                                    else
                                        if typeof(v1.Pos) ~= "Vector3" then
                                            Body_4 and Body_4.Position or nil
                                        else
                                            v1.Pos

                            PerfDebug.Inc("BeeRenderer.AbilityCast.SpinFinished")
                            Events.ClientCall("BeeSignalArrived", ID, a1.VisualToken, Position_4, "Completed")

                            return
                        end
                    end

                    v7 = a1
                    v1 = FlyingEntity

                    if type(v7) == "table" then
                        if not v7.VisualToken then
                            return
                        end

                        local Body_5 = u47 and u47.Body
                        local Position_5 = if not Body_5 then
                            if not v1 then
                                Body_5 and Body_5.Position or nil
                            else
                                if typeof(v1.Pos) ~= "Vector3" then
                                    Body_5 and Body_5.Position or nil
                                else
                                    v1.Pos
                        else
                            if Body_5:IsDescendantOf(workspace) then
                                Body_5.Position
                            else
                                if not v1 then
                                    Body_5 and Body_5.Position or nil
                                else
                                    if typeof(v1.Pos) ~= "Vector3" then
                                        Body_5 and Body_5.Position or nil
                                    else
                                        v1.Pos

                        Events.ClientCall("BeeSignalArrived", v7.BeeFEID, v7.VisualToken, Position_5, "Cancelled")
                    end
                end)

                return
            end

            PerfDebug.Inc("BeeRenderer.AbilityCast.VisualUnavailable")

            if type(a1) == "table" then
                if not a1.VisualToken then
                    return
                end

                Events.ClientCall("BeeSignalArrived", a1.BeeFEID, a1.VisualToken, nil, "VisualUnavailable")
            end
        end
    end
)

Events.ClientListen(
    "BeeMonsterAttack",
    function(a1)
        -- Line: 1637
        -- upvalues: u187 (val), PerfDebug (val), Events (val), u182 (val), LocalBees (val), u188 (val)
        -- upvalues: getOwnerCombatBees (val), u233 (val), u183 (val), u189 (val), u160 (val), u190 (val)
        -- upvalues: randomCombatOffset (val), releaseBeeToOwner (val), distanceToMobBody (val), RunService (val)
        -- upvalues: LocalBeeAnimator (val)
        local FlyingEntity, ID, MobPart, u200, u209, u210, u211, u219, u220, v1, v2, v3, v4
        local MobPart_2 = a1.MobPart
        local v5 = MobPart_2 and u187[MobPart_2]

        if not v5 then
            v1 = false
        elseif not (os.clock() <= v5) then
            u187[MobPart_2] = nil
            v1 = false
        else
            v1 = true
        end

        if v1 then
            PerfDebug.Inc("BeeRenderer.AttackForceEndedIgnored")

            if a1.ArrivalToken and a1.BeeFEID then
                Events.ClientCall("BeeSignalArrived", a1.BeeFEID, "CombatAttackCancel:" .. tostring(a1.ArrivalToken))
            end

            return
        end

        PerfDebug.Inc("BeeRenderer.AttackReceived")

        if not u182[a1.PlayerId] then
            u182[a1.PlayerId] = {}
        end

        if a1.MobPart then
            local v6 = u182[a1.PlayerId]
            v6.mobPart = a1.MobPart
        end

        local ActiveBeeIds = a1.ActiveBeeIds
        local u259 = nil

        if not a1.BeeFEID then
            local ID_3, v7, v8
            v1 = getOwnerCombatBees(a1.PlayerId)

            if #v1 == 0 then
                PerfDebug.Inc("BeeRenderer.AttackNoOwnerBees")
                return
            end

            v3 = (u233[a1.PlayerId] or 0) % #v1
            local v9 = #v1

            for i = 1, v9 do
                v7 = (v3 + i - 1) % #v1 + 1
                v8 = v1[v7]

                if v8
                    and v8.Body
                    and v8.AnimState
                    and v8.FlyingEntity
                    and v8.FlyingEntity.Alive
                    and not u188[v8.FlyingEntity.ID] then
                    ID_3 = v8.FlyingEntity.ID

                    if ActiveBeeIds
                        and not ActiveBeeIds[ID_3]
                        and not ActiveBeeIds[tostring(ID_3)] then
                        continue
                    end

                    u259 = v8
                    u233[a1.PlayerId] = v7
                    break
                end
            end

            if not u259 then
                PerfDebug.Inc("BeeRenderer.AttackNoBee")

                if a1.ArrivalToken and a1.BeeFEID then
                    Events.ClientCall("BeeSignalArrived", a1.BeeFEID, "CombatAttackCancel:" .. tostring(a1.ArrivalToken))
                end

                return
            end

            PerfDebug.Inc("BeeRenderer.AttackSelected")

            FlyingEntity = u259.FlyingEntity
            ID = FlyingEntity.ID
            MobPart = a1.MobPart
            u200 = u183[a1.PlayerId] or 0
            v4 = math.clamp(tonumber(a1.AttackTimeScale) or 1, 0.1, 10)
            u209 = 0.45 / v4
            u210 = 0.18 / v4
            u211 = 0.12 / v4
            u219 = math.max(1, (tonumber(a1.AttackTriggerDistance)) or 10)
            u220 = {}
            u189[ID] = u220
            u188[ID] = true
            v2 = u160[ID]

            if v2 then
                v2.wanderDisabled = false
                v2.inCombat = true
                u190[ID] = v2
                v2.combatMobPart = MobPart
                v2.combatOffset = randomCombatOffset(MobPart, a1.AttackHoverRadiusMin, a1.AttackHoverRadiusMax)

                FlyingEntity:MoveToPart(MobPart, v2.combatOffset, nil, nil, true)
            end

            task.spawn(function()
                -- Line: 1733
                -- upvalues: u189 (upval), ID (val), u220 (val), a1 (val), Events (upval), u183 (upval), u200 (val)
                -- upvalues: MobPart (val), u187 (upval), releaseBeeToOwner (upval), u160 (upval), FlyingEntity (val)
                -- upvalues: u188 (upval), u259 (ref), distanceToMobBody (upval), u219 (val), PerfDebug (upval)
                -- upvalues: RunService (upval), LocalBeeAnimator (upval), u209 (val), u210 (val), u211 (val)
                -- upvalues: u182 (upval), u190 (upval), randomCombatOffset (upval)
                local Body, Position, v1, v2, v3
                local v4 = os.clock() + 8

                while true do
                    if u189[ID] ~= u220 then
                        break
                    end

                    v1 = u183[a1.PlayerId] or 0

                    if v1 == u200 then
                        v2 = MobPart
                        v3 = v2 and u187[v2]

                        if not v3 then
                            v1 = false
                        elseif not (os.clock() <= v3) then
                            u187[v2] = nil
                            v1 = false
                        else
                            v1 = true
                        end

                        if not v1 then
                            if FlyingEntity.Alive and MobPart and MobPart.Parent then
                                v2 = u259
                                v3 = FlyingEntity
                                Body = v2 and v2.Body
                                Position = if not Body then
                                    if not v3 then
                                        Body and Body.Position or nil
                                    else
                                        if typeof(v3.Pos) ~= "Vector3" then
                                            Body and Body.Position or nil
                                        else
                                            v3.Pos
                                else
                                    if Body:IsDescendantOf(workspace) then
                                        Body.Position
                                    else
                                        if not v3 then
                                            Body and Body.Position or nil
                                        else
                                            if typeof(v3.Pos) ~= "Vector3" then
                                                Body and Body.Position or nil
                                            else
                                                v3.Pos

                                if Position and (distanceToMobBody(Position, MobPart)) <= u219 then
                                    PerfDebug.Inc("BeeRenderer.AttackInRange")

                                    u259.AnimState.Anim = "Default"
                                    u259.AnimState.Time = 0

                                    LocalBeeAnimator.Play(u259, "Flip")

                                    task.delay(
                                        u209,
                                        function()
                                            -- Line: 1781
                                            -- upvalues: u189 (upval), ID (upval), u220 (upval), u259 (upval)
                                            -- upvalues: LocalBeeAnimator (upval), a1 (upval), Events (upval)
                                            -- upvalues: u183 (upval), u200 (upval), MobPart (upval), u187 (upval)
                                            -- upvalues: releaseBeeToOwner (upval), u160 (upval), FlyingEntity (upval)
                                            -- upvalues: u188 (upval), u210 (upval), RunService (upval), u211 (upval)
                                            -- upvalues: u182 (upval), u190 (upval), randomCombatOffset (upval)
                                            if u189[ID] ~= u220 then
                                                if u259.AnimState and u259.AnimState.Anim == "Flip" then
                                                    LocalBeeAnimator.Play(u259, "Default")
                                                end

                                                if a1.ArrivalToken then
                                                    Events.ClientCall("BeeSignalArrived", ID, "CombatAttackCancel:" .. tostring(a1.ArrivalToken))
                                                end

                                                return
                                            end

                                            local v1 = u183[a1.PlayerId] or 0

                                            if v1 == u200 then
                                                local v2 = MobPart
                                                local v3 = v2 and u187[v2]

                                                if not v3 then
                                                    v1 = false
                                                elseif not (os.clock() <= v3) then
                                                    u187[v2] = nil
                                                    v1 = false
                                                else
                                                    v1 = true
                                                end

                                                if not v1 then
                                                    if not FlyingEntity.Alive then
                                                        if u189[ID] == u220 then
                                                            u189[ID] = nil
                                                            u188[ID] = nil
                                                        end

                                                        return
                                                    end

                                                    local Part = Instance.new("Part")
                                                    Part.Size = if not a1.IsSuperCrit then
                                                        if not a1.IsCrit then
                                                            Vector3.new(0.25, 0.25, 0.5)
                                                        else
                                                            Vector3.new(0.3799999952316284, 0.3799999952316284, 0.75)
                                                    else
                                                        Vector3.new(0.44999998807907104, 0.44999998807907104, 0.8999999761581421)
                                                    Part.Material = Enum.Material.Neon
                                                    v2 = a1.IsSuperCrit
                                                        and Color3.fromRGB(170, 80, 255)
                                                        or a1.IsCrit and Color3.fromRGB(255, 245, 90)
                                                            or Color3.fromRGB(255, 45, 45)
                                                    Part.Color = v2
                                                    Part.Anchored = true
                                                    Part.CanCollide = false
                                                    Part.CastShadow = false
                                                    v3 = u259
                                                    local v4 = FlyingEntity
                                                    local Body = v3 and v3.Body
                                                    Part.Position = (if not Body then
                                                        if not v4 then
                                                            Body and Body.Position or nil
                                                        else
                                                            if typeof(v4.Pos) ~= "Vector3" then
                                                                Body and Body.Position or nil
                                                            else
                                                                v4.Pos
                                                    else
                                                        if Body:IsDescendantOf(workspace) then
                                                            Body.Position
                                                        else
                                                            if not v4 then
                                                                Body and Body.Position or nil
                                                            else
                                                                if typeof(v4.Pos) ~= "Vector3" then
                                                                    Body and Body.Position or nil
                                                                else
                                                                    v4.Pos)
                                                        or MobPart.Position
                                                    Part.Parent = workspace

                                                    task.spawn(function()
                                                        -- Line: 1816
                                                        -- upvalues: Part (val), u210 (upval), RunService (upval)
                                                        -- upvalues: u189 (upval), ID (upval), u220 (upval), a1 (upval)
                                                        -- upvalues: Events (upval), MobPart (upval), u187 (upval)
                                                        -- upvalues: u183 (upval), u200 (upval)
                                                        local Position_2, v1, v2, v3, v4
                                                        local v5 = 0
                                                        local Position = Part.Position

                                                        while v5 < u210 do
                                                            v1 = RunService.Heartbeat:Wait()

                                                            if u189[ID] ~= u220 then
                                                                if Part.Parent then
                                                                    Part:Destroy()
                                                                end

                                                                if a1.ArrivalToken then
                                                                    Events.ClientCall("BeeSignalArrived", ID, "CombatAttackCancel:" .. tostring(a1.ArrivalToken))
                                                                end

                                                                return
                                                            end

                                                            if not Part.Parent then
                                                                return
                                                            end

                                                            if MobPart and MobPart.Parent then
                                                                v3 = MobPart
                                                                v4 = v3 and u187[v3]

                                                                if not v4 then
                                                                    v2 = false
                                                                elseif not (os.clock() <= v4) then
                                                                    u187[v3] = nil
                                                                    v2 = false
                                                                else
                                                                    v2 = true
                                                                end

                                                                if not v2 then
                                                                    v2 = math.max(u210 - v5, v1)
                                                                    v5 = v5 + v1
                                                                    Position_2 = MobPart.Position
                                                                    Position = Position:Lerp(Position_2, (math.clamp(v1 / v2, 0, 1)))

                                                                    if not (0.001
                                                                        < (Position_2 - Position).Magnitude) then
                                                                        Part.Position = Position
                                                                    else
                                                                        Part.CFrame = CFrame.lookAt(Position, Position_2)
                                                                    end

                                                                    continue
                                                                end
                                                            end

                                                            Part:Destroy()

                                                            if a1.ArrivalToken then
                                                                Events.ClientCall("BeeSignalArrived", ID, "CombatAttackCancel:" .. tostring(a1.ArrivalToken))
                                                            end

                                                            return
                                                        end

                                                        if Part.Parent then
                                                            Part.Position = MobPart.Position
                                                            Part:Destroy()
                                                        end

                                                        if a1.ArrivalToken then
                                                            v1 = u189[ID]

                                                            if v1 == u220 then
                                                                v1 = u183[a1.PlayerId] or 0

                                                                if v1 == u200 then
                                                                    v2 = MobPart
                                                                    local v6 = v2 and u187[v2]

                                                                    if not v6 then
                                                                        v1 = false
                                                                    elseif not (os.clock() <= v6) then
                                                                        u187[v2] = nil
                                                                        v1 = false
                                                                    else
                                                                        v1 = true
                                                                    end

                                                                    if not v1 then
                                                                        Events.ClientCall("BeeSignalArrived", ID, "CombatAttack:" .. tostring(a1.ArrivalToken))
                                                                    end
                                                                end
                                                            end
                                                        end
                                                    end)

                                                    task.delay(
                                                        u210 + u211,
                                                        function()
                                                            -- Line: 1868
                                                            -- upvalues: u259 (upval), LocalBeeAnimator (upval)
                                                            -- upvalues: u189 (upval), ID (upval), u220 (upval)
                                                            -- upvalues: u188 (upval), u160 (upval), u182 (upval)
                                                            -- upvalues: a1 (upval), MobPart (upval), u183 (upval)
                                                            -- upvalues: u200 (upval), u187 (upval)
                                                            -- upvalues: releaseBeeToOwner (upval), FlyingEntity (upval)
                                                            -- upvalues: u190 (upval), randomCombatOffset (upval)
                                                            if u259.AnimState
                                                                and u259.AnimState.Anim == "Flip" then
                                                                LocalBeeAnimator.Play(u259, "Default")
                                                            end

                                                            if u189[ID] ~= u220 then
                                                                return
                                                            end

                                                            u189[ID] = nil
                                                            u188[ID] = nil
                                                            local v1 = u160[ID]

                                                            if not v1 then
                                                                return
                                                            end

                                                            local v2 = u182[a1.PlayerId]
                                                            local mobPart = MobPart
                                                                and MobPart.Parent and MobPart
                                                                or v2 and v2.mobPart
                                                            local v3 = u183[a1.PlayerId] or 0

                                                            if v3 == u200 then
                                                                v2 = mobPart and u187[mobPart]

                                                                if not v2 then
                                                                    v3 = false
                                                                elseif not (os.clock() <= v2) then
                                                                    u187[mobPart] = nil
                                                                    v3 = false
                                                                else
                                                                    v3 = true
                                                                end

                                                                if not v3 then
                                                                    if mobPart and mobPart.Parent then
                                                                        v1.inCombat = true
                                                                        u190[ID] = v1

                                                                        if v1.combatMobPart ~= mobPart
                                                                            or not v1.combatOffset then
                                                                            v1.combatOffset = randomCombatOffset(mobPart)
                                                                        end

                                                                        v1.combatMobPart = mobPart
                                                                        v1.wanderDisabled = false

                                                                        return
                                                                    end

                                                                    releaseBeeToOwner(ID, v1, FlyingEntity)

                                                                    return
                                                                end
                                                            end

                                                            releaseBeeToOwner(ID, v1, FlyingEntity)
                                                        end
                                                    )

                                                    return
                                                end
                                            end

                                            releaseBeeToOwner(ID, u160[ID], FlyingEntity)
                                        end
                                    )

                                    return
                                end

                                if not (v4 <= os.clock()) then
                                    RunService.Heartbeat:Wait()
                                    continue
                                end

                                PerfDebug.Inc("BeeRenderer.AttackFollowTimeout")

                                if u189[ID] == u220 then
                                    u189[ID] = nil
                                    u188[ID] = nil
                                end

                                if a1.ArrivalToken then
                                    Events.ClientCall("BeeSignalArrived", ID, "CombatAttackCancel:" .. tostring(a1.ArrivalToken))
                                end

                                return
                            end

                            if u189[ID] == u220 then
                                u189[ID] = nil
                                u188[ID] = nil
                            end

                            if a1.ArrivalToken then
                                Events.ClientCall("BeeSignalArrived", ID, "CombatAttackCancel:" .. tostring(a1.ArrivalToken))
                            end

                            return
                        end
                    end

                    releaseBeeToOwner(ID, u160[ID], FlyingEntity)

                    return
                end

                if a1.ArrivalToken then
                    Events.ClientCall("BeeSignalArrived", ID, "CombatAttackCancel:" .. tostring(a1.ArrivalToken))
                end
            end)

            return
        end

        v3 = LocalBees.GetByFEID(a1.BeeFEID)
            or LocalBees.GetByFEID((tostring(a1.BeeFEID)))

        if v3
            and v3.Body
            and v3.AnimState
            and v3.FlyingEntity
            and v3.FlyingEntity.Alive then
            local ID_2 = v3.FlyingEntity.ID

            if not u188[ID_2] then
                if not ActiveBeeIds
                    or ActiveBeeIds[ID_2]
                    or ActiveBeeIds[tostring(ID_2)]
                    or ActiveBeeIds[a1.BeeFEID]
                    or ActiveBeeIds[tostring(a1.BeeFEID)] then
                    u259 = v3
                end
            end
        end

        if not u259 then
            PerfDebug.Inc("BeeRenderer.AttackCancelBusy")

            if a1.ArrivalToken then
                Events.ClientCall("BeeSignalArrived", a1.BeeFEID, "CombatAttackCancel:" .. tostring(a1.ArrivalToken))
            end

            return
        end

        if not u259 then
            PerfDebug.Inc("BeeRenderer.AttackNoBee")

            if a1.ArrivalToken and a1.BeeFEID then
                Events.ClientCall("BeeSignalArrived", a1.BeeFEID, "CombatAttackCancel:" .. tostring(a1.ArrivalToken))
            end

            return
        end

        PerfDebug.Inc("BeeRenderer.AttackSelected")

        FlyingEntity = u259.FlyingEntity
        ID = FlyingEntity.ID
        MobPart = a1.MobPart
        u200 = u183[a1.PlayerId] or 0
        v4 = math.clamp(tonumber(a1.AttackTimeScale) or 1, 0.1, 10)
        u209 = 0.45 / v4
        u210 = 0.18 / v4
        u211 = 0.12 / v4
        u219 = math.max(1, (tonumber(a1.AttackTriggerDistance)) or 10)
        u220 = {}
        u189[ID] = u220
        u188[ID] = true
        v2 = u160[ID]

        if v2 then
            v2.wanderDisabled = false
            v2.inCombat = true
            u190[ID] = v2
            v2.combatMobPart = MobPart
            v2.combatOffset = randomCombatOffset(MobPart, a1.AttackHoverRadiusMin, a1.AttackHoverRadiusMax)

            FlyingEntity:MoveToPart(MobPart, v2.combatOffset, nil, nil, true)
        end

        task.spawn(function()
            -- Line: 1733
            -- upvalues: u189 (upval), ID (val), u220 (val), a1 (val), Events (upval), u183 (upval), u200 (val)
            -- upvalues: MobPart (val), u187 (upval), releaseBeeToOwner (upval), u160 (upval), FlyingEntity (val)
            -- upvalues: u188 (upval), u259 (ref), distanceToMobBody (upval), u219 (val), PerfDebug (upval)
            -- upvalues: RunService (upval), LocalBeeAnimator (upval), u209 (val), u210 (val), u211 (val), u182 (upval)
            -- upvalues: u190 (upval), randomCombatOffset (upval)
            local Body, Position, v1, v2, v3
            local v4 = os.clock() + 8

            while true do
                if u189[ID] ~= u220 then
                    break
                end

                v1 = u183[a1.PlayerId] or 0

                if v1 == u200 then
                    v2 = MobPart
                    v3 = v2 and u187[v2]

                    if not v3 then
                        v1 = false
                    elseif not (os.clock() <= v3) then
                        u187[v2] = nil
                        v1 = false
                    else
                        v1 = true
                    end

                    if not v1 then
                        if FlyingEntity.Alive and MobPart and MobPart.Parent then
                            v2 = u259
                            v3 = FlyingEntity
                            Body = v2 and v2.Body
                            Position = if not Body then
                                if not v3 then
                                    Body and Body.Position or nil
                                else
                                    if typeof(v3.Pos) ~= "Vector3" then
                                        Body and Body.Position or nil
                                    else
                                        v3.Pos
                            else
                                if Body:IsDescendantOf(workspace) then
                                    Body.Position
                                else
                                    if not v3 then
                                        Body and Body.Position or nil
                                    else
                                        if typeof(v3.Pos) ~= "Vector3" then
                                            Body and Body.Position or nil
                                        else
                                            v3.Pos

                            if Position and (distanceToMobBody(Position, MobPart)) <= u219 then
                                PerfDebug.Inc("BeeRenderer.AttackInRange")

                                u259.AnimState.Anim = "Default"
                                u259.AnimState.Time = 0

                                LocalBeeAnimator.Play(u259, "Flip")

                                task.delay(
                                    u209,
                                    function()
                                        -- Line: 1781
                                        -- upvalues: u189 (upval), ID (upval), u220 (upval), u259 (upval)
                                        -- upvalues: LocalBeeAnimator (upval), a1 (upval), Events (upval), u183 (upval)
                                        -- upvalues: u200 (upval), MobPart (upval), u187 (upval)
                                        -- upvalues: releaseBeeToOwner (upval), u160 (upval), FlyingEntity (upval)
                                        -- upvalues: u188 (upval), u210 (upval), RunService (upval), u211 (upval)
                                        -- upvalues: u182 (upval), u190 (upval), randomCombatOffset (upval)
                                        if u189[ID] ~= u220 then
                                            if u259.AnimState and u259.AnimState.Anim == "Flip" then
                                                LocalBeeAnimator.Play(u259, "Default")
                                            end

                                            if a1.ArrivalToken then
                                                Events.ClientCall("BeeSignalArrived", ID, "CombatAttackCancel:" .. tostring(a1.ArrivalToken))
                                            end

                                            return
                                        end

                                        local v1 = u183[a1.PlayerId] or 0

                                        if v1 == u200 then
                                            local v2 = MobPart
                                            local v3 = v2 and u187[v2]

                                            if not v3 then
                                                v1 = false
                                            elseif not (os.clock() <= v3) then
                                                u187[v2] = nil
                                                v1 = false
                                            else
                                                v1 = true
                                            end

                                            if not v1 then
                                                if not FlyingEntity.Alive then
                                                    if u189[ID] == u220 then
                                                        u189[ID] = nil
                                                        u188[ID] = nil
                                                    end

                                                    return
                                                end

                                                local Part = Instance.new("Part")
                                                Part.Size = if not a1.IsSuperCrit then
                                                    if not a1.IsCrit then
                                                        Vector3.new(0.25, 0.25, 0.5)
                                                    else
                                                        Vector3.new(0.3799999952316284, 0.3799999952316284, 0.75)
                                                else
                                                    Vector3.new(0.44999998807907104, 0.44999998807907104, 0.8999999761581421)
                                                Part.Material = Enum.Material.Neon
                                                v2 = a1.IsSuperCrit and Color3.fromRGB(170, 80, 255)
                                                    or a1.IsCrit and Color3.fromRGB(255, 245, 90)
                                                        or Color3.fromRGB(255, 45, 45)
                                                Part.Color = v2
                                                Part.Anchored = true
                                                Part.CanCollide = false
                                                Part.CastShadow = false
                                                v3 = u259
                                                local v4 = FlyingEntity
                                                local Body = v3 and v3.Body
                                                Part.Position = (if not Body then
                                                    if not v4 then
                                                        Body and Body.Position or nil
                                                    else
                                                        if typeof(v4.Pos) ~= "Vector3" then
                                                            Body and Body.Position or nil
                                                        else
                                                            v4.Pos
                                                else
                                                    if Body:IsDescendantOf(workspace) then
                                                        Body.Position
                                                    else
                                                        if not v4 then
                                                            Body and Body.Position or nil
                                                        else
                                                            if typeof(v4.Pos) ~= "Vector3" then
                                                                Body and Body.Position or nil
                                                            else
                                                                v4.Pos)
                                                    or MobPart.Position
                                                Part.Parent = workspace

                                                task.spawn(function()
                                                    -- Line: 1816
                                                    -- upvalues: Part (val), u210 (upval), RunService (upval)
                                                    -- upvalues: u189 (upval), ID (upval), u220 (upval), a1 (upval)
                                                    -- upvalues: Events (upval), MobPart (upval), u187 (upval)
                                                    -- upvalues: u183 (upval), u200 (upval)
                                                    local Position_2, v1, v2, v3, v4
                                                    local v5 = 0
                                                    local Position = Part.Position

                                                    while v5 < u210 do
                                                        v1 = RunService.Heartbeat:Wait()

                                                        if u189[ID] ~= u220 then
                                                            if Part.Parent then
                                                                Part:Destroy()
                                                            end

                                                            if a1.ArrivalToken then
                                                                Events.ClientCall("BeeSignalArrived", ID, "CombatAttackCancel:" .. tostring(a1.ArrivalToken))
                                                            end

                                                            return
                                                        end

                                                        if not Part.Parent then
                                                            return
                                                        end

                                                        if MobPart and MobPart.Parent then
                                                            v3 = MobPart
                                                            v4 = v3 and u187[v3]

                                                            if not v4 then
                                                                v2 = false
                                                            elseif not (os.clock() <= v4) then
                                                                u187[v3] = nil
                                                                v2 = false
                                                            else
                                                                v2 = true
                                                            end

                                                            if not v2 then
                                                                v2 = math.max(u210 - v5, v1)
                                                                v5 = v5 + v1
                                                                Position_2 = MobPart.Position
                                                                Position = Position:Lerp(Position_2, (math.clamp(v1 / v2, 0, 1)))

                                                                if not (0.001
                                                                    < (Position_2 - Position).Magnitude) then
                                                                    Part.Position = Position
                                                                else
                                                                    Part.CFrame = CFrame.lookAt(Position, Position_2)
                                                                end

                                                                continue
                                                            end
                                                        end

                                                        Part:Destroy()

                                                        if a1.ArrivalToken then
                                                            Events.ClientCall("BeeSignalArrived", ID, "CombatAttackCancel:" .. tostring(a1.ArrivalToken))
                                                        end

                                                        return
                                                    end

                                                    if Part.Parent then
                                                        Part.Position = MobPart.Position
                                                        Part:Destroy()
                                                    end

                                                    if a1.ArrivalToken then
                                                        v1 = u189[ID]

                                                        if v1 == u220 then
                                                            v1 = u183[a1.PlayerId] or 0

                                                            if v1 == u200 then
                                                                v2 = MobPart
                                                                local v6 = v2 and u187[v2]

                                                                if not v6 then
                                                                    v1 = false
                                                                elseif not (os.clock() <= v6) then
                                                                    u187[v2] = nil
                                                                    v1 = false
                                                                else
                                                                    v1 = true
                                                                end

                                                                if not v1 then
                                                                    Events.ClientCall("BeeSignalArrived", ID, "CombatAttack:" .. tostring(a1.ArrivalToken))
                                                                end
                                                            end
                                                        end
                                                    end
                                                end)

                                                task.delay(
                                                    u210 + u211,
                                                    function()
                                                        -- Line: 1868
                                                        -- upvalues: u259 (upval), LocalBeeAnimator (upval)
                                                        -- upvalues: u189 (upval), ID (upval), u220 (upval)
                                                        -- upvalues: u188 (upval), u160 (upval), u182 (upval)
                                                        -- upvalues: a1 (upval), MobPart (upval), u183 (upval)
                                                        -- upvalues: u200 (upval), u187 (upval)
                                                        -- upvalues: releaseBeeToOwner (upval), FlyingEntity (upval)
                                                        -- upvalues: u190 (upval), randomCombatOffset (upval)
                                                        if u259.AnimState
                                                            and u259.AnimState.Anim == "Flip" then
                                                            LocalBeeAnimator.Play(u259, "Default")
                                                        end

                                                        if u189[ID] ~= u220 then
                                                            return
                                                        end

                                                        u189[ID] = nil
                                                        u188[ID] = nil
                                                        local v1 = u160[ID]

                                                        if not v1 then
                                                            return
                                                        end

                                                        local v2 = u182[a1.PlayerId]
                                                        local mobPart = MobPart
                                                            and MobPart.Parent and MobPart
                                                            or v2 and v2.mobPart
                                                        local v3 = u183[a1.PlayerId] or 0

                                                        if v3 == u200 then
                                                            v2 = mobPart and u187[mobPart]

                                                            if not v2 then
                                                                v3 = false
                                                            elseif not (os.clock() <= v2) then
                                                                u187[mobPart] = nil
                                                                v3 = false
                                                            else
                                                                v3 = true
                                                            end

                                                            if not v3 then
                                                                if mobPart and mobPart.Parent then
                                                                    v1.inCombat = true
                                                                    u190[ID] = v1

                                                                    if v1.combatMobPart ~= mobPart
                                                                        or not v1.combatOffset then
                                                                        v1.combatOffset = randomCombatOffset(mobPart)
                                                                    end

                                                                    v1.combatMobPart = mobPart
                                                                    v1.wanderDisabled = false

                                                                    return
                                                                end

                                                                releaseBeeToOwner(ID, v1, FlyingEntity)

                                                                return
                                                            end
                                                        end

                                                        releaseBeeToOwner(ID, v1, FlyingEntity)
                                                    end
                                                )

                                                return
                                            end
                                        end

                                        releaseBeeToOwner(ID, u160[ID], FlyingEntity)
                                    end
                                )

                                return
                            end

                            if not (v4 <= os.clock()) then
                                RunService.Heartbeat:Wait()
                                continue
                            end

                            PerfDebug.Inc("BeeRenderer.AttackFollowTimeout")

                            if u189[ID] == u220 then
                                u189[ID] = nil
                                u188[ID] = nil
                            end

                            if a1.ArrivalToken then
                                Events.ClientCall("BeeSignalArrived", ID, "CombatAttackCancel:" .. tostring(a1.ArrivalToken))
                            end

                            return
                        end

                        if u189[ID] == u220 then
                            u189[ID] = nil
                            u188[ID] = nil
                        end

                        if a1.ArrivalToken then
                            Events.ClientCall("BeeSignalArrived", ID, "CombatAttackCancel:" .. tostring(a1.ArrivalToken))
                        end

                        return
                    end
                end

                releaseBeeToOwner(ID, u160[ID], FlyingEntity)

                return
            end

            if a1.ArrivalToken then
                Events.ClientCall("BeeSignalArrived", ID, "CombatAttackCancel:" .. tostring(a1.ArrivalToken))
            end
        end)
    end
)

Events.ClientCall("ClientBeeVisualsReady")