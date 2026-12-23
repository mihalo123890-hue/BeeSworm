--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Client.Animation.LocalFlyingEntity
-- Decompile time: 7.75 ms

local u0 = {}
u0.__index = u0
local u1 = false
local u2 = {}
local u3 = 0
local u4 = 0
local u5 = nil
local u6 = false
local u7 = 0.011111111111111112

Color3.fromRGB(255, 255, 255)

local u13 = {}
local LocalBees = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Animation")):WaitForChild("LocalBees"))

local function shouldSkipClientEntity(a1, a2) -- Line: 14
    return false
end

function u0.ClientInit() -- Line: 20; upvalues: u1 (ref), u6 (ref), u7 (ref), u5 (ref), u2 (val), u0 (val)
    if not u1 then
        u1 = true
        u6 = true
        u7 = 0.011111111111111112
        local ServerTime = workspace:WaitForChild("ServerTime")

        function u5() -- Line: 27; upvalues: ServerTime (val)
            return ServerTime.Value
        end

        local Events = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Network")):WaitForChild("Events"))

        Events.ClientListen(
            "FlyingEntityMove",
            function(a1, a2, a3) -- Line: 32; upvalues: u2 (upval)
                local v1 = u2[a1]

                if v1 then
                    v1:MoveTo(a2, a3)
                end
            end
        )

        Events.ClientListen(
            "FlyingEntityMoveToPart",
            function(a1, a2, a3, a4, a5, a6, a7, a8) -- Line: 39; upvalues: u2 (upval)
                local v1 = u2[a1]

                if v1 then
                    v1:MoveToPart(a2, a3, a5, a4, a6, a7, a8)
                end
            end
        )

        Events.ClientListen(
            "FlyingEntityCreate",
            function(a1, a2, a3, a4) -- Line: 46; upvalues: u0 (upval)
                u0.new(a1, a2, a3, a4)
            end
        )

        Events.ClientListen(
            "FlyingEntityDestroy",
            function(a1) -- Line: 50; upvalues: u2 (upval)
                local v1 = u2[a1]

                if v1 then
                    v1:Destroy()
                end
            end
        )

        Events.ClientListen(
            "FlyingEntitySetFacingDir",
            function(a1, a2) -- Line: 57; upvalues: u2 (upval)
                local v1 = u2[a1]

                if v1 then
                    v1:SetFacingDir(a2)
                end
            end
        )

        Events.ClientListen(
            "FlyingEntitySetFacingPart",
            function(a1, a2) -- Line: 64; upvalues: u2 (upval)
                local v1 = u2[a1]

                if v1 then
                    v1:SetFacingPart(a2)
                end
            end
        )

        Events.ClientListen(
            "FlyingEntitySetMovespeed",
            function(a1, a2, a3) -- Line: 71; upvalues: u2 (upval)
                local v1 = u2[a1]

                if v1 then
                    v1:SetMovespeed(a2, false, a3)
                end
            end
        )

        Events.ClientListen(
            "FlyingEntitySetPos",
            function(a1, a2) -- Line: 78; upvalues: u2 (upval), u5 (upval)
                local v1 = u2[a1]

                if v1 then
                    v1:SetPos(a2, (u5()))
                end
            end
        )

        Events.ClientListen(
            "FlyingEntityPlaySound",
            function(a1, a2, a3, a4) -- Line: 85; upvalues: u2 (upval)
                local v1 = u2[a1]

                if v1 then
                    v1:PlaySound(a2, a3, a4)
                end
            end
        )

        local RunService = game:GetService("RunService")
        RunService.RenderStepped:Connect(function(a1) -- Line: 93; upvalues: u0 (upval)
            u0.UpdateEntities(a1)
        end)

        local u75 = 0
        RunService.Stepped:Connect(function(a1, a2) -- Line: 98; upvalues: u75 (ref), u0 (upval)
            u75 = u75 + a2

            if u75 > 0.03333333333333333 then
                u75 = 0
                u0.ResolveCollisionsOfType("Mechsquito", true)
            end
        end)
    end
end

function u0.ServerInit() -- Line: 108; upvalues: u1 (ref), u6 (ref), u7 (ref), u5 (ref), u0 (val)
    if not u1 then
        u1 = true
        u6 = false
        u7 = 0.008333333333333333

        function u5() -- Line: 114
            return time()
        end

        ;(game:GetService("RunService")).Stepped:Connect(function(a1, a2) -- Line: 117; upvalues: u0 (upval)
            u0.UpdateEntities(a2)
        end)
    end
end

if not script:FindFirstChild("FlyingEntity") then
    local Part = Instance.new("Part")
    Part.Name = "FlyingEntity"
    Part.Size = Vector3.new(0.5, 0.5, 0.5)
    Part.Anchored = true
    Part.CanCollide = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Parent = script
end

local u51 = {}
u51.Mechsquito = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Animation")):WaitForChild("LocalAnimation").LocalMechsquitos).Add
u51.Cogmower = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Animation")):WaitForChild("LocalAnimation").LocalCogmowers).Add
u51.Cogturret = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Animation")):WaitForChild("LocalAnimation").LocalCogturrets).Add
u51.MegaMechsquito = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Animation")):WaitForChild("LocalAnimation").LocalMegaMechsquitos).Add
u51.KickedCoconut = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Animation")):WaitForChild("LocalAnimation").KickedCoconut).Add
u51.Bee = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Animation")):WaitForChild("LocalAnimation").LocalBees).Add

function u0.new(a1, a2, a3, a4)
    -- Line: 143
    -- upvalues: u2 (val), u6 (ref), LocalBees (val), u4 (ref), u0 (val), u5 (ref), u3 (ref), u13 (val), u51 (val)
    local v1
    local v2 = u2[a1]

    if v2 then
        if u6 and a4 and a4.TypeName == "Bee" then
            local LocalBees_2 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Animation")):WaitForChild("LocalAnimation").LocalBees)
            v1 = LocalBees_2.GetByFEID(a1)
            local ClientParams = a4.ClientParams and a4.ClientParams.OwnerID
            local v3 = not LocalBees.ShouldHideBeeOwner(ClientParams)

            if not v1 or not v1.Body or v3 and not v1.Body.Parent then
                local success, err = pcall(LocalBees_2.Add, v2, a4)

                if not success then
                    warn("[LocalFlyingEntity] Failed to repair bee visual", a1, err)
                end
            end
        end

        return v2
    end

    local TypeName = a4 and a4.TypeName or nil

    if false then
        return nil
    end

    u4 = u4 + 1
    local v4 = a1 or u4
    v1 = {
        ID = v4,
        Alive = true,
        Facing = a3 or Vector3.new(1, 0, 0),
        Part = script.FlyingEntity:Clone(),
        Moving = false,
    }
    v1.Pos = a2 or Vector3.new()
    v1.PosLast = nil
    v1.PosNext = nil
    v1.LookDir = Vector3.new(1, 0, 0)
    v1.MoveDir = Vector3.new(1, 0, 0)
    v1.MovementMessenger = nil
    v1.PosTimeLast = 0
    v1.PosTimeNext = 0
    v1.MoveDur = 0
    v1.MoveDurGoal = 0
    v1.InvMoveDur = 0
    v1.Movespeed = 40
    v1.UsingMovespeed = nil
    v1.DestPart = nil
    v1.DestOffset = nil
    v1.DestDist = nil
    v1.DestPosLast = Vector3.new((1 / 0), (1 / 0), (1 / 0))
    v1.MatchGroundY = nil
    v1.UseDamping = nil
    v1.SyncPartPosition = true

    if a4 then
        local Movespeed = a4.Movespeed or v1.Movespeed
        v1.Movespeed = Movespeed
        TypeName = a4.TypeName

        if TypeName == "Bee" or TypeName == "Mechsquito" or TypeName == "MegaMechsquito" then
            v1.UseDamping = true
        end
    end

    if not (1e-06 < v1.Movespeed) then
        v1.InvMovespeed = 99999999999
    else
        v1.InvMovespeed = 1 / v1.Movespeed
    end

    setmetatable(v1, u0)

    v1.PosTimeLast = u5()
    v1.PosTimeNext = v1.PosTimeLast
    v1.PosLast = v1.Pos
    v1.PosNext = v1.Pos
    v1.Part.Position = v1.Pos
    local v5 = v4 * 234234239891

    if not u6 then
        v1.Part.Transparency = 1
        v1.Part.Parent = game.ServerStorage.FlyingEntityParts
    else
        v1.Part.Transparency = 1

        if TypeName ~= "Bee" then
            v1.Part.Parent = workspace.FlyingEntities
        else
            v1.Part.Parent = (((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Animation")):WaitForChild("FlyingEntityParts")
        end
    end

    u2[v4] = v1
    u3 = u3 + 1

    if TypeName then
        v1.TypeName = TypeName

        if u6 and TypeName == "Bee" and not v1.Part:IsDescendantOf(workspace) then
            v1.SyncPartPosition = false
        end

        v5 = u13[TypeName]

        if not v5 then
            u13[TypeName] = {}
        end

        v5[v1] = true
    end

    v4 = u6 and TypeName and u51[TypeName]

    if v4 then
        v4(v1, a4)
    end

    return v1
end

function u0.GetPos(a1) -- Line: 251
    return a1.Pos
end

function u0:ClearMoveToPartRefs() -- Line: 254
    if self.DestPart then
        self.DestPart = nil
        self.DestOffset = nil
        self.DestDist = nil
        self.DestPosLast = Vector3.new((1 / 0), (1 / 0), (1 / 0))
        self.PlayerMatchGroundY = nil
        self.ServerPosLast = nil
        self.ServerDir = nil
        self.IgnoreDamping = nil
        self.MatchGroundY = nil

        if self.IsDamping then
            self.IsDamping = nil
            self.PosDampingStart = nil
            self.UndampedTravelPercent = nil
            self.InvUndampedTravelPercent = nil
            self.InvDampedTravelPercent = nil
        end
    end
end

function u0:SetPos(a2, a3) -- Line: 274
    self.Moving = false
    self.Pos = a2 or self.Pos
    self.PosLast = a2
    self.PosNext = a2
    self.PosTimeNext = a3
    self.PosTimeLast = a3
    self.MoveDur = 0
    self.MoveDurGoal = 0
    self.InvMoveDurGoal = 0

    if self.Part and self.SyncPartPosition ~= false then
        self.Part.Position = self.Pos
    end

    self.UsingMovespeed = nil
    self:ClearMoveToPartRefs()
end

function u0:AdjustPos(a2, a3) -- Line: 290; upvalues: u5 (ref)
    local PosNext = self.PosNext
    local Moving = self.Moving
    local MovementMessenger = self.MovementMessenger

    self:SetPos(a2, (u5()))

    if Moving then
        self:MoveTo(PosNext, nil, MovementMessenger, nil, a3)
    end
end

function u0:MoveTo(a2, a3, a4, a5) -- Line: 300; upvalues: u5 (ref)
    local v1
    self:ClearMoveToPartRefs()

    if a2 == nil then
        return
    end

    if a3 then
        self.UsingMovespeed = nil
        v1 = a3
    elseif self.Movespeed then
        local Magnitude = (a2 - self.Pos).Magnitude
        local v2 = if Magnitude == Magnitude then Magnitude else 0
        local Movespeed = self.Movespeed

        if a4 and a4.MovespeedMultiplier then
            Movespeed = Movespeed * a4.MovespeedMultiplier
        end

        local v3 = v2 / Movespeed
        v1 = u5() + v3
        self.UsingMovespeed = true
    else
        self.UsingMovespeed = nil
        v1 = a3
    end

    if self.MovementMessenger and self.MovementMessenger ~= a4 then
        self.MovementMessenger.State = "Canceled"
    end

    self.MovementMessenger = nil
    local v4 = u5()

    if v1 <= v4 then
        self:SetPos(a2, v4)
        return {State = "Arrived"}
    end

    self.Moving = true
    self.PosLast = self.Pos
    self.PosTimeLast = v4
    self.PosNext = a2
    self.PosTimeNext = v1

    if not a2:FuzzyEq(self.PosLast) then
        local Unit = (a2 - self.PosLast).Unit
        self.LookDir = Unit
        self.MoveDir = Unit
    end

    self.MoveDur = 0
    self.MoveDurGoal = self.PosTimeNext - self.PosTimeLast

    if self.MoveDurGoal <= 1e-05 then
        self.MoveDurGoal = 1e-05
    end

    self.InvMoveDurGoal = 1 / self.MoveDurGoal
    self.MovementMessenger = a4 or {State = "Moving"}

    return self.MovementMessenger
end

function u0:MoveToPart(a2, a3, a4, a5, a6, a7, a8, a9, a10) -- Line: 350; upvalues: u5 (ref)
    if self.MovementMessenger and self.MovementMessenger ~= a9 then
        self.MovementMessenger.State = "Canceled"
    end

    if self.IsDamping then
        self.IsDamping = nil
        self.PosDampingStart = nil
        self.UndampedTravelPercent = nil
        self.InvUndampedTravelPercent = nil
        self.InvDampedTravelPercent = nil
    end

    self.IgnoreDamping = a6
    local v1 = u5()
    self.PosLast = self.Pos
    self.PosNext = nil
    self.PosTimeLast = v1
    self.DestPart = a2
    self.DestOffset = a3

    if not a5 then
        self.DestDist = 1
        self.DestDist2 = 1
    else
        self.DestDist = a5
        self.DestDist2 = a5 * a5
    end

    self.MatchGroundY = a4
    self.ServerPosLast = a8 or self.Pos
    self.DestPosLast = Vector3.new((1 / 0), (1 / 0), (1 / 0))
    self.MoveDur = 0
    self.Moving = true
    self.MovementMessenger = a9 or {State = "Moving"}

    return self.MovementMessenger
end

function u0:Destroy() -- Line: 386; upvalues: u2 (val), u3 (ref), u13 (val)
    if self.Alive then
        u2[self.ID] = nil
        u3 = u3 - 1
        self.Alive = nil
        self.Pos = nil
        self.Facing = nil

        if self.Part then
            self.Part:Destroy()

            self.Part = nil
        end

        if self.TypeName then
            local v1 = u13[self.TypeName]
            v1[self] = nil
        end
    end
end

function u0.IsActive(a1) -- Line: 403
    return a1.Alive
end

function u0:CancelMovement(a2) -- Line: 406
    self:SetPos(a2 or self.Pos)

    if self.MovementMessenger then
        self.MovementMessenger.State = "Canceled"
        self.MovementMessenger = nil
    end
end

function u0.GetCFrame(a1) -- Line: 413
    if a1.Facing then
        return CFrame.new(a1.Pos)
    end

    return CFrame.new(a1.Pos)
end

function u0:SetFacingDir(a2) -- Line: 420
    self.Facing = a2
end

function u0:SetFacingPart(a2) -- Line: 423
    self.FacingPart = a2
end

function u0:UpdateMovementInterpolation(a2, a3) -- Line: 426
    if not self.Moving then
        return
    end

    if self.MovementMessenger and self.MovementMessenger.State == "Canceled" then
        self:CancelMovement()
        return
    end

    if self.DestPart and self:UpdateMoveToPartDest(a2) then
        if self.SyncPartPosition ~= false then
            self.Part.Position = self.Pos
        end

        return
    end

    self.MoveDur = self.MoveDur + a2

    if self.MoveDurGoal <= self.MoveDur then
        if self.MovementMessenger then
            self.MovementMessenger.State = "Arrived"
        end

        self:SetPos(self.PosNext, self.PosTimeNext)

        return
    end

    local v1 = math.clamp(self.MoveDur * self.InvMoveDurGoal, 0, 1)

    if not self.IsDamping then
        self.Pos = self.PosLast:Lerp(self.PosNext or self.PosLast, v1)
    else
        local v2
        local PosLast = self.PosLast

        if not (v1 < self.UndampedTravelPercent) then
            local v3 = 1 - (v1 - self.UndampedTravelPercent) * self.InvDampedTravelPercent
            v3 = math.clamp(1 - v3 * v3, 0, 1)
            v2 = self.PosDampingStart:Lerp(self.PosNext, v3)
        else
            v2 = PosLast:Lerp(self.PosDampingStart, v1 * self.InvUndampedTravelPercent)
        end

        self.Pos = v2
    end

    if self.SyncPartPosition == false then
        return
    end

    self.Part.Position = self.Pos
end

function u0:SetMovespeed(a2, a3, a4) -- Line: 470
    if a2 == self.Movespeed then
        return false
    end

    self.Movespeed = a2

    if not (a2 > 1e-06) then
        self.InvMovespeed = 99999999999
    else
        self.InvMovespeed = 1 / a2
    end

    if self.UsingMovespeed then
        self:MoveTo(self.PosNext or self.Pos, nil, self.MovementMessenger, a3)
    end

    if self.DestPart then
        self.DestPosLast = Vector3.new((1 / 0), (1 / 0), (1 / 0))
        self.ServerPosLast = a4
        self.PosNext = nil
    end

    return true
end

function u0:UpdateMoveToPartDest() -- Line: 490; upvalues: u5 (ref)
    local Position = self.DestPart.Position

    if self.DestOffset then
        Position = Position + self.DestOffset
    end

    if self.MatchGroundY then
        local GroundY = self.DestPart:FindFirstChild("GroundY")

        if GroundY then
            Position = Vector3.new(Position.X, GroundY.Value + (if self.DestOffset then self.DestOffset.Y else 0), Position.Z)
        end
    end

    local v1 = Position - self.DestPosLast
    local v2 = v1:Dot(v1)

    if v2 > 0.0625 then
        local v3, v4, v5

        if not self.PosNext then
            v2 = self.ServerPosLast or self.Pos
        else
            v4 = math.clamp(self.MoveDur * self.InvMoveDurGoal, 0, 1)

            if not self.IsDamping then
                v2 = self.ServerPosLast:Lerp(self.PosNext, v4)
            elseif not (v4 < self.UndampedTravelPercent) then
                v3 = 1 - (v4 - self.UndampedTravelPercent) * self.InvDampedTravelPercent
                v3 = math.clamp(1 - v3 * v3, 0, 1)
                v2 = self.PosDampingStart:Lerp(self.PosNext, v3)
            else
                v2 = self.ServerPosLast:Lerp(self.PosDampingStart, v4 * self.InvUndampedTravelPercent)
            end
        end

        local Pos = self.Pos

        if typeof(Pos) == "Vector3" then
            v2 = Pos
        end

        self.DestPosLast = Position
        v3 = Position - v2
        v4 = v3:Dot(v3)

        if v4 <= self.DestDist2 then
            if self.MovementMessenger then
                self.MovementMessenger.State = "Arrived"
            end

            self:SetPos(self.Pos or v2, (u5()))

            return true
        end

        local v6 = math.sqrt(v4)
        self.ServerDir = v3 * (1 / v6)
        v4 = Position - self.ServerDir * self.DestDist
        self.ServerPosLast = v2
        v3 = v6 - self.DestDist
        local UseDamping = self.UseDamping and not self.IgnoreDamping
            and (if not (8.5 < self.Movespeed) then false else self.DestDist <= 10)

        if not UseDamping then
            v5 = v3 * self.InvMovespeed
        else
            local v7 = 10 - self.DestDist
            local v8 = v7 * 0.1
            local v9 = (self.Movespeed - (self.Movespeed - 8.5) * v8 + self.Movespeed)
                * 0.5
            local v10 = (v3 - v7) * self.InvMovespeed
            v5 = v10 + v7 / v9
            self.IsDamping = true
            self.PosDampingStart = v4 - self.ServerDir * v7
            self.UndampedTravelPercent = v10 / v5

            if not (1e-06 < self.UndampedTravelPercent) then
                self.InvUndampedTravelPercent = 1000000
            else
                self.InvUndampedTravelPercent = 1 / self.UndampedTravelPercent
            end

            v9 = 1 - self.UndampedTravelPercent

            if not (v9 > 1e-06) then
                self.InvDampedTravelPercent = 1000000
            else
                self.InvDampedTravelPercent = 1 / v9
            end
        end

        self.PosTimeLast = u5()
        self.PosTimeNext = self.PosTimeLast + v5
        self.MoveDurGoal = v5

        if not (self.MoveDurGoal < 1e-05) then
            self.InvMoveDurGoal = 1 / self.MoveDurGoal
            v5 = v4 - v2
            v6 = v5:Dot(v5)

            if not (v6 <= 1e-05) then
                self.MoveDir = v5 / math.sqrt(v6)
                self.Facing = self.MoveDir
            else
                self.MoveDir = self.ServerDir
                self.Facing = self.ServerDir
            end

            self.PosLast = v2
            self.MoveDur = 0
            self.PosNext = v4
        else
            self.PosLast = self.Pos
            self.PosNext = self.Pos
            self.MoveDur = 1
            self.InvMoveDurGoal = 1
        end
    end

    return false
end

function u0:PlaySound(a2, a3, a4) -- Line: 613
    local SoundTools = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Effects")):WaitForChild("SoundTools"))
    local Sound = Instance.new("Sound")
    Sound.SoundId = a2
    Sound.Volume = a3 or 0.5
    Sound.PlaybackSpeed = a4 or 1

    SoundTools.Play(Sound, nil, nil, true, self.Part)
end

function u0.GetEntities() -- Line: 621; upvalues: u2 (val)
    return u2
end

function u0.GetEntity(a1) -- Line: 625; upvalues: u2 (val)
    return u2[a1]
end

local u205 = 0

function u0.UpdateEntities(a1) -- Line: 630; upvalues: u205 (ref), u7 (ref), u3 (ref), u5 (ref), u2 (val)
    u205 = u205 + a1

    if u205 < u7 then
        return
    end

    local v1 = u205
    u205 = 0

    if u3 > 0 then
        local v2 = u5()

        for k, v in pairs(u2) do
            v:UpdateMovementInterpolation(v1, v2)
        end
    end
end

local u208 = {}

function u0.ResolveCollisionsOfType(a1, a2) -- Line: 647; upvalues: u13 (val), u208 (val)
    local v1 = u13[a1]

    if v1 then
        local ID, v2, v3
        local v4 = (u208[a1] or 0) + 1
        u208[a1] = v4
        local v5 = {}
        local u102 = {}
        local u11 = {}
        local u12 = 0

        local function resultData3(a1, a2) -- Line: 657; upvalues: u12 (ref), u102 (val), u11 (val)
            u12 = u12 + 1
            local v1 = a1.Pos - a2.Pos
            local v2 = v1:Dot(v1)
            local v3 = if v2 == v2 then v2 else 0

            if v3 < 16 then
                local v4
                v2 = math.sqrt(v3)
                v2 = 1 / (if not (v2 <= 1e-05) then v2 else 1e-05)
                v2 = Vector3.new(v1.X * v2, v1.Y * v2, v1.Z * v2)
                local v5 = (4 - v4 + 0.05) * 0.5
                local v6 = u102[a1]

                if not v6 then
                    u102[a1] = (Vector3.new(0, 0, 0))
                end

                u102[a1] = v6 + v5 * v2
                u11[a1] = (u11[a1] or 0) + 1
                v6 = u102[a2]

                if not v6 then
                    u102[a2] = (Vector3.new(0, 0, 0))
                end

                u102[a2] = v6 - v5 * v2
                u11[a2] = (u11[a2] or 0) + 1
            end
        end

        local v6 = v4 % 5

        for k, v in pairs(v1) do
            if k.ID % 5 == v6 then
                for k2, i in pairs(v1) do
                    if k ~= k2 then
                        ID = k.ID
                        v3 = if not (k2.ID < ID) then k else k2
                        v4 = v5[k2]

                        if not v4 then
                            v5[k2] = {}
                        end

                        if not v4[v3] then
                            v4[v3] = true
                            resultData3(k2, v3)
                        end
                    end
                end
            end
        end

        for k3, j in pairs(u102) do
            v2 = k3.Pos + j
            k3:AdjustPos(v2, a2)
        end
    end
end

function u0.GetByID(a1) -- Line: 718; upvalues: u2 (val)
    return u2[a1]
end

return u0