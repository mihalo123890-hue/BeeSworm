--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Game.Combat.MonsterTypes
-- Decompile time: 9.02 ms

local u0 = {}

local function findMonsterPart(a1, a2) -- Line: 3
    local v1

    if not a1 then
        return nil
    end

    local _ipairs = ipairs
    local v2 = a1

    for i, v in _ipairs(
        a2 or {}
    ) do
        v1 = v2:FindFirstChild(v)

        if v1 and v1:IsA("BasePart") then
            return v1
        end

        v1 = v2:FindFirstChild(v, true)

        if v1 and v1:IsA("BasePart") then
            return v1
        end
    end

    if v2.PrimaryPart and v2.PrimaryPart:IsA("BasePart") then
        return v2.PrimaryPart
    end

    return v2:FindFirstChildWhichIsA("BasePart", true)
end

local function getDisplayPart(a1) -- Line: 23; upvalues: findMonsterPart (val)
    if not a1 then
        return nil
    end

    local Head = a1:FindFirstChild("Head")

    if Head and Head:IsA("BasePart") then
        return Head
    end

    local v1 = a1:FindFirstChild("Head", true)

    if v1 and v1:IsA("BasePart") then
        return v1
    end

    for i, v in ipairs(a1:GetDescendants()) do
        if v:IsA("BasePart") and v.Name ~= "HumanoidRootPart" and v.Transparency < 1 then
            return v
        end
    end

    return findMonsterPart(
        a1,
        {"HumanoidRootPart", "Torso", "UpperTorso"}
    )
end

local function ensureHumanoidRootPart(a1) -- Line: 43; upvalues: getDisplayPart (val)
    local HumanoidRootPart = a1 and a1:FindFirstChild("HumanoidRootPart")

    if HumanoidRootPart and HumanoidRootPart:IsA("BasePart") then
        a1.PrimaryPart = HumanoidRootPart
        return HumanoidRootPart
    end

    local v1 = a1 and a1:FindFirstChild("HumanoidRootPart", true)

    if v1 and v1:IsA("BasePart") then
        a1.PrimaryPart = v1
        return v1
    end

    local v2 = getDisplayPart(a1)

    if not v2 then
        return nil
    end

    v1 = Instance.new("Part")
    v1.Name = "HumanoidRootPart"
    v1.Transparency = 1
    v1.Size = Vector3.new(2, 2, 2)
    v1.CFrame = v2.CFrame
    v1.Anchored = false
    v1.CanCollide = false
    v1.CanTouch = false
    v1.CanQuery = false
    v1.Massless = false
    v1.Parent = a1

    for i, v in ipairs(a1:GetDescendants()) do
        if v:IsA("BasePart") and v ~= v1 then
            v.Anchored = false
            v.CanCollide = false
            v.Massless = true
            v2 = Instance.new("WeldConstraint")
            v2.Part0 = v1
            v2.Part1 = v
            v2.Parent = v1
        end
    end

    a1.PrimaryPart = v1

    return v1
end

local function monsterAmount1(a1) -- Line: 88; upvalues: u0 (val), ensureHumanoidRootPart (val), getDisplayPart (val)
    local AggroDist, AimingPeriod, AttackDelay, AttackPower, AttackRadius, BoolValue, BoolValue_2, BoolValue_3,
        Configuration, Defense, Health, Health_2, Humanoid, Humanoid_2, JumpPower, LungeAttackDuration,
        LungeBackDelay, LungePower, NumberValue, NumberValue_10, NumberValue_11, NumberValue_12, NumberValue_13,
        NumberValue_14, NumberValue_15, NumberValue_16, NumberValue_2, NumberValue_3, NumberValue_4, NumberValue_5,
        NumberValue_6, NumberValue_7, NumberValue_8, NumberValue_9, ObjectValue, ObjectValue_2, ObjectValue_3,
        RespawnCooldown, Stats, StringValue, StringValue_2, StringValue_3, TargetingDistance, Timeout, Vector3Value,
        Vector3Value_2, WalkSpeed, v1, v2, v3, v4, v5, v6
    local v7 = require(a1)
    v7.Name = a1.Name
    u0[a1.Name] = v7
    local Model = a1:FindFirstChildWhichIsA("Model")

    if Model then
        v2 = Model:Clone()
        v2.Name = a1.Name
        v1 = ensureHumanoidRootPart(v2)
        Humanoid = v2:FindFirstChildOfClass("Humanoid")

        if Humanoid then
            Humanoid.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff
            Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
            Humanoid.NameOcclusion = Enum.NameOcclusion.OccludeAll
        end

        v3 = getDisplayPart(v2) or v1

        if v3 and not v3:FindFirstChild("GuiAttachment") then
            v1 = Instance.new("Attachment")
            v1.Name = "GuiAttachment"
            v1.Position = Vector3.new(0, 4, 0)
            v1.Parent = v3
        end

        BoolValue = Instance.new("BoolValue")
        BoolValue.Name = "Immune"
        BoolValue.Value = false
        BoolValue.Parent = v2

        if v7.AggroDist then
            NumberValue = Instance.new("NumberValue")
            NumberValue.Name = "AggroDist"
            NumberValue.Parent = v2
            AggroDist = v7.AggroDist

            if type(AggroDist) == "function" then
                AggroDist = AggroDist(1)
            end

            NumberValue.Value = AggroDist
        end

        if v7.Behavior then
            StringValue = Instance.new("StringValue")
            StringValue.Name = "Behavior"
            StringValue.Value = v7.Behavior
            StringValue.Parent = v2
        end

        StringValue_2 = Instance.new("StringValue")
        StringValue_2.Name = "MonsterType"
        StringValue_2.Value = a1.Name
        StringValue_2.Parent = v2
        v7.Model = v2
        Stats = v7.Stats

        if not Stats.JumpPower then
            if not Stats.LungePower then
                Stats.JumpPower = 30
            else
                Stats.JumpPower = Stats.LungePower
            end
        end

        Configuration = Instance.new("Configuration")
        Configuration.Name = "Config"
        Configuration.Parent = v2
        NumberValue_2 = Instance.new("NumberValue")
        Health = Stats.Health

        if Health == nil then
            Stats.Health = 10
            Health = 10
        end

        if type(Health) == "function" then
            Health = Health(1)
        end

        NumberValue_2.Name = "Health"
        NumberValue_2.Value = Health
        NumberValue_2.Parent = Configuration
        NumberValue_3 = Instance.new("NumberValue")
        Defense = Stats.Defense

        if Defense == nil then
            Stats.Defense = 0
            Defense = 0
        end

        if type(Defense) == "function" then
            Defense = Defense(1)
        end

        NumberValue_3.Name = "Defense"
        NumberValue_3.Value = Defense
        NumberValue_3.Parent = Configuration
        NumberValue_4 = Instance.new("NumberValue")
        WalkSpeed = Stats.WalkSpeed

        if WalkSpeed == nil then
            Stats.WalkSpeed = 16
            WalkSpeed = 16
        end

        if type(WalkSpeed) == "function" then
            WalkSpeed = WalkSpeed(1)
        end

        NumberValue_4.Name = "WalkSpeed"
        NumberValue_4.Value = WalkSpeed
        NumberValue_4.Parent = Configuration
        NumberValue_5 = Instance.new("NumberValue")
        AttackPower = Stats.AttackPower

        if AttackPower == nil then
            Stats.AttackPower = 20
            AttackPower = 20
        end

        if type(AttackPower) == "function" then
            AttackPower = AttackPower(1)
        end

        NumberValue_5.Name = "AttackPower"
        NumberValue_5.Value = AttackPower
        NumberValue_5.Parent = Configuration
        NumberValue_6 = Instance.new("NumberValue")
        LungePower = Stats.LungePower

        if LungePower == nil then
            Stats.LungePower = 30
            LungePower = 30
        end

        if type(LungePower) == "function" then
            LungePower = LungePower(1)
        end

        NumberValue_6.Name = "LungePower"
        NumberValue_6.Value = LungePower
        NumberValue_6.Parent = Configuration
        NumberValue_7 = Instance.new("NumberValue")
        JumpPower = Stats.JumpPower

        if JumpPower == nil then
            Stats.JumpPower = 30
            JumpPower = 30
        end

        if type(JumpPower) == "function" then
            JumpPower = JumpPower(1)
        end

        NumberValue_7.Name = "JumpPower"
        NumberValue_7.Value = JumpPower
        NumberValue_7.Parent = Configuration
        NumberValue_8 = Instance.new("NumberValue")
        TargetingDistance = Stats.TargetingDistance

        if TargetingDistance == nil then
            Stats.TargetingDistance = 14
            TargetingDistance = 14
        end

        if type(TargetingDistance) == "function" then
            TargetingDistance = TargetingDistance(1)
        end

        NumberValue_8.Name = "TargetingDistance"
        NumberValue_8.Value = TargetingDistance
        NumberValue_8.Parent = Configuration
        NumberValue_9 = Instance.new("NumberValue")
        RespawnCooldown = Stats.RespawnCooldown

        if RespawnCooldown == nil then
            Stats.RespawnCooldown = 60
            RespawnCooldown = 60
        end

        if type(RespawnCooldown) == "function" then
            RespawnCooldown = RespawnCooldown(1)
        end

        NumberValue_9.Name = "RespawnCooldown"
        NumberValue_9.Value = RespawnCooldown
        NumberValue_9.Parent = Configuration
        NumberValue_10 = Instance.new("NumberValue")
        AttackRadius = Stats.AttackRadius

        if AttackRadius == nil then
            Stats.AttackRadius = 6
            AttackRadius = 6
        end

        if type(AttackRadius) == "function" then
            AttackRadius = AttackRadius(1)
        end

        NumberValue_10.Name = "AttackRadius"
        NumberValue_10.Value = AttackRadius
        NumberValue_10.Parent = Configuration
        NumberValue_11 = Instance.new("NumberValue")
        AttackDelay = Stats.AttackDelay

        if AttackDelay == nil then
            Stats.AttackDelay = 3
            AttackDelay = 3
        end

        if type(AttackDelay) == "function" then
            AttackDelay = AttackDelay(1)
        end

        NumberValue_11.Name = "AttackDelay"
        NumberValue_11.Value = AttackDelay
        NumberValue_11.Parent = Configuration
        NumberValue_12 = Instance.new("NumberValue")
        AimingPeriod = Stats.AimingPeriod

        if AimingPeriod == nil then
            Stats.AimingPeriod = 2.9
            AimingPeriod = 2.9
        end

        if type(AimingPeriod) == "function" then
            AimingPeriod = AimingPeriod(1)
        end

        NumberValue_12.Name = "AimingPeriod"
        NumberValue_12.Value = AimingPeriod
        NumberValue_12.Parent = Configuration
        NumberValue_13 = Instance.new("NumberValue")
        LungeBackDelay = Stats.LungeBackDelay

        if LungeBackDelay == nil then
            Stats.LungeBackDelay = 0.5
            LungeBackDelay = 0.5
        end

        if type(LungeBackDelay) == "function" then
            LungeBackDelay = LungeBackDelay(1)
        end

        NumberValue_13.Name = "LungeBackDelay"
        NumberValue_13.Value = LungeBackDelay
        NumberValue_13.Parent = Configuration
        NumberValue_14 = Instance.new("NumberValue")
        LungeAttackDuration = Stats.LungeAttackDuration

        if LungeAttackDuration == nil then
            Stats.LungeAttackDuration = 1
            LungeAttackDuration = 1
        end

        if type(LungeAttackDuration) == "function" then
            LungeAttackDuration = LungeAttackDuration(1)
        end

        NumberValue_14.Name = "LungeAttackDuration"
        NumberValue_14.Value = LungeAttackDuration
        NumberValue_14.Parent = Configuration
        Humanoid_2 = v2:FindFirstChildOfClass("Humanoid")

        if Humanoid_2 == nil then
            Humanoid_2 = Instance.new("Humanoid")
            Humanoid_2.Parent = v2
        end

        Humanoid_2.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff
        Humanoid_2.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
        Humanoid_2.NameOcclusion = Enum.NameOcclusion.OccludeAll
        Health_2 = Stats.Health

        if typeof(Health_2) == "function" then
            Health_2 = Health_2(1)
        end

        Humanoid_2.MaxHealth = Health_2
        Humanoid_2.Health = Health_2
        Humanoid_2.WalkSpeed = Stats.WalkSpeed
        BoolValue_2 = Instance.new("BoolValue")
        BoolValue_2.Name = "Paused"
        BoolValue_2.Parent = v2
        NumberValue_15 = Instance.new("NumberValue")
        NumberValue_15.Name = "Level"
        NumberValue_15.Parent = v2
        Vector3Value = Instance.new("Vector3Value")
        Vector3Value.Name = "Destination"
        Vector3Value.Parent = v2
        ObjectValue = Instance.new("ObjectValue")
        ObjectValue.Name = "Target"
        ObjectValue.Parent = v2
        BoolValue_3 = Instance.new("BoolValue")
        BoolValue_3.Name = "Finished"
        BoolValue_3.Parent = v2
        ObjectValue_2 = Instance.new("ObjectValue")
        ObjectValue_2.Name = "Home"
        ObjectValue_2.Parent = v2
        StringValue_3 = Instance.new("StringValue")
        StringValue_3.Name = "Command"
        StringValue_3.Parent = v2
        NumberValue_16 = Instance.new("NumberValue")
        NumberValue_16.Name = "StartTime"
        NumberValue_16.Parent = v2
        ObjectValue_3 = Instance.new("ObjectValue")
        ObjectValue_3.Name = "LookAt"
        ObjectValue_3.Parent = v2
        Vector3Value_2 = Instance.new("Vector3Value")
        Vector3Value_2.Name = "AimingDir"
        Vector3Value_2.Parent = v2

        if v7.Timeout then
            Timeout = v7.Timeout
            v6 = Instance.new("NumberValue")
            v6.Name = "Timeout"
            v6.Parent = v2

            if Timeout then
                v6.Value = Timeout
            end
        end

        if v7.NoTimeout then
            v5 = Instance.new("BoolValue")
            v5.Name = "NoTimeout"
            v5.Parent = v2
            v5.Value = true
        end

        if v7.AttackAllPlayers then
            v4 = Instance.new("BoolValue")
            v4.Name = "AttackAllPlayers"
            v4.Parent = v2
            v4.Value = true
        end

        return
    end

    local BasePart = a1:FindFirstChildWhichIsA("BasePart")

    if not BasePart then
        return
    end

    v2 = Instance.new("Model")
    v2.Name = a1.Name
    BasePart:Clone().Parent = v2
    v1 = ensureHumanoidRootPart(v2)
    Humanoid = v2:FindFirstChildOfClass("Humanoid")

    if Humanoid then
        Humanoid.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff
        Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
        Humanoid.NameOcclusion = Enum.NameOcclusion.OccludeAll
    end

    v3 = getDisplayPart(v2) or v1

    if v3 and not v3:FindFirstChild("GuiAttachment") then
        v1 = Instance.new("Attachment")
        v1.Name = "GuiAttachment"
        v1.Position = Vector3.new(0, 4, 0)
        v1.Parent = v3
    end

    BoolValue = Instance.new("BoolValue")
    BoolValue.Name = "Immune"
    BoolValue.Value = false
    BoolValue.Parent = v2

    if v7.AggroDist then
        NumberValue = Instance.new("NumberValue")
        NumberValue.Name = "AggroDist"
        NumberValue.Parent = v2
        AggroDist = v7.AggroDist

        if type(AggroDist) == "function" then
            AggroDist = AggroDist(1)
        end

        NumberValue.Value = AggroDist
    end

    if v7.Behavior then
        StringValue = Instance.new("StringValue")
        StringValue.Name = "Behavior"
        StringValue.Value = v7.Behavior
        StringValue.Parent = v2
    end

    StringValue_2 = Instance.new("StringValue")
    StringValue_2.Name = "MonsterType"
    StringValue_2.Value = a1.Name
    StringValue_2.Parent = v2
    v7.Model = v2
    Stats = v7.Stats

    if not Stats.JumpPower then
        if not Stats.LungePower then
            Stats.JumpPower = 30
        else
            Stats.JumpPower = Stats.LungePower
        end
    end

    Configuration = Instance.new("Configuration")
    Configuration.Name = "Config"
    Configuration.Parent = v2
    NumberValue_2 = Instance.new("NumberValue")
    Health = Stats.Health

    if Health == nil then
        Stats.Health = 10
        Health = 10
    end

    if type(Health) == "function" then
        Health = Health(1)
    end

    NumberValue_2.Name = "Health"
    NumberValue_2.Value = Health
    NumberValue_2.Parent = Configuration
    NumberValue_3 = Instance.new("NumberValue")
    Defense = Stats.Defense

    if Defense == nil then
        Stats.Defense = 0
        Defense = 0
    end

    if type(Defense) == "function" then
        Defense = Defense(1)
    end

    NumberValue_3.Name = "Defense"
    NumberValue_3.Value = Defense
    NumberValue_3.Parent = Configuration
    NumberValue_4 = Instance.new("NumberValue")
    WalkSpeed = Stats.WalkSpeed

    if WalkSpeed == nil then
        Stats.WalkSpeed = 16
        WalkSpeed = 16
    end

    if type(WalkSpeed) == "function" then
        WalkSpeed = WalkSpeed(1)
    end

    NumberValue_4.Name = "WalkSpeed"
    NumberValue_4.Value = WalkSpeed
    NumberValue_4.Parent = Configuration
    NumberValue_5 = Instance.new("NumberValue")
    AttackPower = Stats.AttackPower

    if AttackPower == nil then
        Stats.AttackPower = 20
        AttackPower = 20
    end

    if type(AttackPower) == "function" then
        AttackPower = AttackPower(1)
    end

    NumberValue_5.Name = "AttackPower"
    NumberValue_5.Value = AttackPower
    NumberValue_5.Parent = Configuration
    NumberValue_6 = Instance.new("NumberValue")
    LungePower = Stats.LungePower

    if LungePower == nil then
        Stats.LungePower = 30
        LungePower = 30
    end

    if type(LungePower) == "function" then
        LungePower = LungePower(1)
    end

    NumberValue_6.Name = "LungePower"
    NumberValue_6.Value = LungePower
    NumberValue_6.Parent = Configuration
    NumberValue_7 = Instance.new("NumberValue")
    JumpPower = Stats.JumpPower

    if JumpPower == nil then
        Stats.JumpPower = 30
        JumpPower = 30
    end

    if type(JumpPower) == "function" then
        JumpPower = JumpPower(1)
    end

    NumberValue_7.Name = "JumpPower"
    NumberValue_7.Value = JumpPower
    NumberValue_7.Parent = Configuration
    NumberValue_8 = Instance.new("NumberValue")
    TargetingDistance = Stats.TargetingDistance

    if TargetingDistance == nil then
        Stats.TargetingDistance = 14
        TargetingDistance = 14
    end

    if type(TargetingDistance) == "function" then
        TargetingDistance = TargetingDistance(1)
    end

    NumberValue_8.Name = "TargetingDistance"
    NumberValue_8.Value = TargetingDistance
    NumberValue_8.Parent = Configuration
    NumberValue_9 = Instance.new("NumberValue")
    RespawnCooldown = Stats.RespawnCooldown

    if RespawnCooldown == nil then
        Stats.RespawnCooldown = 60
        RespawnCooldown = 60
    end

    if type(RespawnCooldown) == "function" then
        RespawnCooldown = RespawnCooldown(1)
    end

    NumberValue_9.Name = "RespawnCooldown"
    NumberValue_9.Value = RespawnCooldown
    NumberValue_9.Parent = Configuration
    NumberValue_10 = Instance.new("NumberValue")
    AttackRadius = Stats.AttackRadius

    if AttackRadius == nil then
        Stats.AttackRadius = 6
        AttackRadius = 6
    end

    if type(AttackRadius) == "function" then
        AttackRadius = AttackRadius(1)
    end

    NumberValue_10.Name = "AttackRadius"
    NumberValue_10.Value = AttackRadius
    NumberValue_10.Parent = Configuration
    NumberValue_11 = Instance.new("NumberValue")
    AttackDelay = Stats.AttackDelay

    if AttackDelay == nil then
        Stats.AttackDelay = 3
        AttackDelay = 3
    end

    if type(AttackDelay) == "function" then
        AttackDelay = AttackDelay(1)
    end

    NumberValue_11.Name = "AttackDelay"
    NumberValue_11.Value = AttackDelay
    NumberValue_11.Parent = Configuration
    NumberValue_12 = Instance.new("NumberValue")
    AimingPeriod = Stats.AimingPeriod

    if AimingPeriod == nil then
        Stats.AimingPeriod = 2.9
        AimingPeriod = 2.9
    end

    if type(AimingPeriod) == "function" then
        AimingPeriod = AimingPeriod(1)
    end

    NumberValue_12.Name = "AimingPeriod"
    NumberValue_12.Value = AimingPeriod
    NumberValue_12.Parent = Configuration
    NumberValue_13 = Instance.new("NumberValue")
    LungeBackDelay = Stats.LungeBackDelay

    if LungeBackDelay == nil then
        Stats.LungeBackDelay = 0.5
        LungeBackDelay = 0.5
    end

    if type(LungeBackDelay) == "function" then
        LungeBackDelay = LungeBackDelay(1)
    end

    NumberValue_13.Name = "LungeBackDelay"
    NumberValue_13.Value = LungeBackDelay
    NumberValue_13.Parent = Configuration
    NumberValue_14 = Instance.new("NumberValue")
    LungeAttackDuration = Stats.LungeAttackDuration

    if LungeAttackDuration == nil then
        Stats.LungeAttackDuration = 1
        LungeAttackDuration = 1
    end

    if type(LungeAttackDuration) == "function" then
        LungeAttackDuration = LungeAttackDuration(1)
    end

    NumberValue_14.Name = "LungeAttackDuration"
    NumberValue_14.Value = LungeAttackDuration
    NumberValue_14.Parent = Configuration
    Humanoid_2 = v2:FindFirstChildOfClass("Humanoid")

    if Humanoid_2 == nil then
        Humanoid_2 = Instance.new("Humanoid")
        Humanoid_2.Parent = v2
    end

    Humanoid_2.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff
    Humanoid_2.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
    Humanoid_2.NameOcclusion = Enum.NameOcclusion.OccludeAll
    Health_2 = Stats.Health

    if typeof(Health_2) == "function" then
        Health_2 = Health_2(1)
    end

    Humanoid_2.MaxHealth = Health_2
    Humanoid_2.Health = Health_2
    Humanoid_2.WalkSpeed = Stats.WalkSpeed
    BoolValue_2 = Instance.new("BoolValue")
    BoolValue_2.Name = "Paused"
    BoolValue_2.Parent = v2
    NumberValue_15 = Instance.new("NumberValue")
    NumberValue_15.Name = "Level"
    NumberValue_15.Parent = v2
    Vector3Value = Instance.new("Vector3Value")
    Vector3Value.Name = "Destination"
    Vector3Value.Parent = v2
    ObjectValue = Instance.new("ObjectValue")
    ObjectValue.Name = "Target"
    ObjectValue.Parent = v2
    BoolValue_3 = Instance.new("BoolValue")
    BoolValue_3.Name = "Finished"
    BoolValue_3.Parent = v2
    ObjectValue_2 = Instance.new("ObjectValue")
    ObjectValue_2.Name = "Home"
    ObjectValue_2.Parent = v2
    StringValue_3 = Instance.new("StringValue")
    StringValue_3.Name = "Command"
    StringValue_3.Parent = v2
    NumberValue_16 = Instance.new("NumberValue")
    NumberValue_16.Name = "StartTime"
    NumberValue_16.Parent = v2
    ObjectValue_3 = Instance.new("ObjectValue")
    ObjectValue_3.Name = "LookAt"
    ObjectValue_3.Parent = v2
    Vector3Value_2 = Instance.new("Vector3Value")
    Vector3Value_2.Name = "AimingDir"
    Vector3Value_2.Parent = v2

    if v7.Timeout then
        Timeout = v7.Timeout
        v6 = Instance.new("NumberValue")
        v6.Name = "Timeout"
        v6.Parent = v2

        if Timeout then
            v6.Value = Timeout
        end
    end

    if v7.NoTimeout then
        v5 = Instance.new("BoolValue")
        v5.Name = "NoTimeout"
        v5.Parent = v2
        v5.Value = true
    end

    if v7.AttackAllPlayers then
        v4 = Instance.new("BoolValue")
        v4.Name = "AttackAllPlayers"
        v4.Parent = v2
        v4.Value = true
    end
end

local u5 = {}

for i, v in ipairs(script:GetChildren()) do
    if v:IsA("ModuleScript") then
        monsterAmount1(v)
    end
end

function u5.Get(a1) -- Line: 387; upvalues: u0 (val)
    return u0[a1]
end

local function findAccessoryTargetPart(a1, a2) -- Line: 391
    local v1

    for i, v in ipairs(a2:GetChildren()) do
        if v:IsA("Attachment") then
            v1 = a1:FindFirstChild(v.Name, true)

            if v1
                and v1:IsA("Attachment")
                and v1.Parent ~= a2
                and v1.Parent:IsA("BasePart") then
                return v1.Parent
            end
        end
    end

    return a1:FindFirstChild("Head") or a1.PrimaryPart
end

local function getRotationOnly(a1) -- Line: 403
    local v1, v2, v3 = a1:ToOrientation()
    return CFrame.fromOrientation(v1, v2, v3)
end

local function collectAccessoryLocks(a1) -- Line: 408; upvalues: findAccessoryTargetPart (val)
    local Handle, v1
    local v2 = {}

    for i, v in ipairs(a1:GetChildren()) do
        if v:IsA("Accessory") then
            Handle = v:FindFirstChild("Handle")

            if Handle and Handle:IsA("BasePart") then
                v1 = findAccessoryTargetPart(a1, Handle)

                if v1 and v1:IsA("BasePart") then
                    table.insert(
                        v2,
                        {
                            Handle = Handle,
                            TargetPart = v1,
                            RelativeCFrame = v1.CFrame:ToObjectSpace(Handle.CFrame),
                        }
                    )
                end
            end
        end
    end

    return v2
end

local function scaleAttachmentsAndMeshes(a1, a2) -- Line: 428
    local v1 = tonumber(a2) or 1

    if a1 and a1:IsA("BasePart") and v1 ~= 1 then
        a1.Size = a1.Size * v1

        for i, v in ipairs(a1:GetChildren()) do
            if v:IsA("Attachment") then
                v.Position = v.Position * v1
            elseif v:IsA("SpecialMesh") then
                v.Scale = v.Scale * v1
                v.Offset = v.Offset * v1
            end
        end
    end
end

local function findVisualPart(a1, a2) -- Line: 444
    local v1 = a1
    local gmatch = string.gmatch
    local v2, v3 = a2, a1

    for i in gmatch(tostring(a2), "[^%.]+") do
        v1 = v1 and v1:FindFirstChild(i)
    end

    if v1 then
        return v1
    end

    return v3:FindFirstChild(v2, true)
end

local function scaleNamedVisualParts(a1, a2, a3)
    -- Line: 455
    -- upvalues: findVisualPart (val), scaleAttachmentsAndMeshes (val)
    local v1
    local _ipairs = ipairs

    for i, v in _ipairs(
        a2 or {}
    ) do
        v1 = findVisualPart(a1, v)

        if v1 and v1:IsA("BasePart") then
            scaleAttachmentsAndMeshes(v1, a3)
        end
    end
end

local function lockScaledAccessories(a1, a2, a3) -- Line: 464
    local Handle, RelativeCFrame, TargetPart, WeldConstraint, v1, v2, v3, v4
    local v5 = tonumber(a3) or 1
    local _ipairs = ipairs

    for i, v in _ipairs(
        a2 or {}
    ) do
        Handle = v.Handle
        TargetPart = v.TargetPart

        if Handle and Handle.Parent and TargetPart and TargetPart.Parent then
            for i2, i3 in ipairs(Handle:GetChildren()) do
                if i3:IsA("Weld") or i3:IsA("WeldConstraint") or i3:IsA("Motor6D") then
                    i3:Destroy()
                end
            end

            Handle.Anchored = false
            Handle.CanCollide = false
            Handle.Massless = true
            RelativeCFrame = v.RelativeCFrame
            v1 = CFrame.new(RelativeCFrame.Position * v5)
            v2, v3, v4 = RelativeCFrame:ToOrientation()
            Handle.CFrame = TargetPart.CFrame * (v1 * CFrame.fromOrientation(v2, v3, v4))
            WeldConstraint = Instance.new("WeldConstraint")
            WeldConstraint.Name = "ScaledAccessoryLock"
            WeldConstraint.Part0 = TargetPart
            WeldConstraint.Part1 = Handle
            WeldConstraint.Parent = Handle
        end
    end
end

function u5.Make(a1, a2)
    -- Line: 490
    -- upvalues: u0 (val), findMonsterPart (val), collectAccessoryLocks (val), scaleNamedVisualParts (val)
    -- upvalues: lockScaledAccessories (val)
    local v1 = u0[a1]

    if v1 == nil then
        return nil
    end

    local u114 = v1.Model:Clone()
    u114.PrimaryPart = findMonsterPart(
        u114,
        {"HumanoidRootPart", "Torso", "UpperTorso", "Head"}
    )
    local v2 = v1.LockScaledAccessories and collectAccessoryLocks(u114) or nil

    if u114:FindFirstChild("BugLegs") then
        require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Utils")):WaitForChild("Utils").BugLegAnimate)(u114.BugLegs)
    end

    if a2 and a2 > 1 then
        local LevelBonuses = v1.Stats.LevelBonuses

        if LevelBonuses then
            local Humanoid, v3, v4, v5

            for k, v in pairs(LevelBonuses) do
                v3 = v1.Stats[k] or 0
                v4 = if type(v) ~= "number" then v(a2) else v3 + v * (a2 - 1)

                if k == "Health" then
                    Humanoid = u114.Humanoid
                    Humanoid.MaxHealth = v4
                    Humanoid.Health = v4
                elseif k ~= "WalkSpeed" then
                    v5 = u114.Config:FindFirstChild(k)

                    if not v5 then
                        warn("Monster type " .. monsterParamRef1 .. " has no stat config for " .. tostring(k))
                    end

                    v5.Value = v4
                else
                    u114.Humanoid.WalkSpeed = v4
                end
            end
        end
    end

    local ModelScale = v1.ModelScale

    if ModelScale then
        if type(ModelScale) == "function" then
            ModelScale = ModelScale(a2 or 1)
        end

        local u135 = tonumber(ModelScale)

        if u135 and u135 > 0 and u135 ~= 1 then
            local success, err = pcall(function() -- Line: 536; upvalues: u114 (val), u135 (ref)
                u114:ScaleTo(u135)
            end)

            if not success then
                warn("Monster type " .. (tostring(a1)) .. " failed to scale: " .. tostring(err))
            else
                local v6 = u135
                local HeadVisualScale = v1.HeadVisualScale

                if type(HeadVisualScale) == "function" then
                    HeadVisualScale = HeadVisualScale(a2 or 1, u135)
                end

                local v7 = tonumber(HeadVisualScale)

                if v7 and v7 > 0 and v7 ~= 1 then
                    scaleNamedVisualParts(
                        u114,
                        v1.HeadVisualParts or {"Head"},
                        v7
                    )

                    v6 = v6 * v7
                    u114:SetAttribute("HeadVisualScale", v7)
                end

                if v1.LockScaledAccessories then
                    lockScaledAccessories(u114, v2, v6)
                end

                u114:SetAttribute("MonsterScale", u135)
            end
        end
    end

    if v1.AggroDist and type(v1.AggroDist) == "function" then
        u114.AggroDist.Value = v1.AggroDist(a2 or 1)
    end

    return u114
end

function u5.MakeLoot(a1, a2, a3, a4) -- Line: 568; upvalues: u5 (val)
    local v1
    local v2 = u5.Get(a1)

    if not v2 then
        return {}
    end

    local FirstLoot = if not a2 then
        v2.Loot
    else
        if not v2.FirstLoot then v2.Loot else v2.FirstLoot

    if type(FirstLoot) == "function" then
        FirstLoot = FirstLoot(a3, a4)
    end

    if not FirstLoot then
        return {}
    end

    v2 = {}

    for i, v in ipairs(FirstLoot) do
        v1 = {}

        for k, i2 in pairs(v) do
            v1[k] = i2
        end

        v1.Alert = true

        if v1.Category == "Honey" then
            v1.Logged = true
        end

        v1.Source = a1
        table.insert(v2, v1)
    end

    return v2
end

function u5.GetTypes() -- Line: 601; upvalues: u0 (val)
    return u0
end

function u5.CalculateBattlePoints(a1) -- Line: 605; upvalues: u0 (val)
    local Kills = a1.Totals.Kills
    local v1 = 0

    if Kills then
        local v2

        for k, v in pairs(Kills) do
            v2 = u0[k]

            if v2 then
                v1 = v1 + v * v2.BattlePoints
            end
        end
    end

    return v1
end

return u5