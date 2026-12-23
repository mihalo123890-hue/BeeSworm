--[decompiled]
-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.ClientVisualMotionController
-- Decompile time: 24.49 ms

local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")
local TweenService = game:GetService("TweenService")
local PerfDebug = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("PerfDebug"))

PerfDebug.StartLoop()

local function perfEnabled() -- Line: 8
    return workspace:GetAttribute("PerfDebugEnabled") == true
end

local u45 = setmetatable(
    {},
    {__mode = "k"}
)
local u49 = setmetatable(
    {},
    {__mode = "k"}
)
local u53 = setmetatable(
    {},
    {__mode = "k"}
)
local u57 = setmetatable(
    {},
    {__mode = "k"}
)
local u61 = setmetatable(
    {},
    {__mode = "k"}
)
local u65 = setmetatable(
    {},
    {__mode = "k"}
)
local u69 = setmetatable(
    {},
    {__mode = "k"}
)
local u73 = setmetatable(
    {},
    {__mode = "k"}
)
local u74 = {}
local u75 = {
    Clouds = true,
    Frogs = true,
    Balloons = true,
    Particles = true,
    ["Coconut Crab"] = true,
    BeanBugs = true,
    StickBugChallenge = true,
    AntChallengeMowers = true,
}
local u152 = 0

local function refreshServerTimeOffset() -- Line: 35; upvalues: Workspace (val), u152 (ref)
    local success, err = pcall(function() -- Line: 36; upvalues: Workspace (upval)
        return Workspace:GetServerTimeNow()
    end)

    if success and type(err) == "number" then
        u152 = err - os.clock()
    end
end

local function serverNow() -- Line: 44; upvalues: u152 (ref)
    return os.clock() + u152
end

local function getNumber(a1, a2, a3) -- Line: 48
    local Attribute = a1:GetAttribute(a2)

    if type(Attribute) == "number" then
        return Attribute
    end

    return a3
end

local function getVector(a1, a2, a3) -- Line: 56
    local Attribute = a1:GetAttribute(a2)

    if typeof(Attribute) == "Vector3" then
        return Attribute
    end

    return a3
end

local function getCFrame(a1, a2, a3) -- Line: 64
    local Attribute = a1:GetAttribute(a2)

    if typeof(Attribute) == "CFrame" then
        return Attribute
    end

    return a3
end

local function getPivotPosition(a1) -- Line: 72
    if a1:IsA("BasePart") then
        return a1.Position
    end

    if a1:IsA("Model") then
        return a1:GetPivot().Position
    end

    return (Vector3.new(0, 0, 0))
end

local function safeDirection(a1, a2) -- Line: 81
    local v1 = Vector3.new(a2.X - a1.X, 0, a2.Z - a1.Z)

    if v1.Magnitude <= 0.001 then
        return (Vector3.new(0, 0, -1))
    end

    return v1.Unit
end

local function pivotTo(a1, a2) -- Line: 89
    if a1:IsA("BasePart") then
        a1.CFrame = a2
        return
    end

    if a1:IsA("Model") then
        a1:PivotTo(a2)
    end
end

local function isMotionInstance(a1) -- Line: 97
    return if a1:IsA("Model") then
        a1:GetAttribute("ClientMotionEnabled") == true
    else
        a1:IsA("BasePart") and a1:GetAttribute("ClientMotionEnabled") == true
end

local u97 = setmetatable(
    {},
    {__mode = "k"}
)
local u101 = setmetatable(
    {},
    {__mode = "k"}
)

local function clearMotionInstance(a1)
    -- Line: 104
    -- upvalues: u45 (val), u49 (val), u53 (val), u57 (val), u61 (val), u65 (val), u73 (val)
    u45[a1] = nil
    u49[a1] = nil
    u53[a1] = nil
    u57[a1] = nil
    u61[a1] = nil
    u65[a1] = nil
    u73[a1] = nil
end

local function findDormantWindyCloud(a1) -- Line: 114; upvalues: u74 (val), Workspace (val)
    if type(a1) == "string" and a1 ~= "" then
        local v1 = u74[a1]

        if v1 and v1.Parent and v1:GetAttribute("WildWindyBeeFollowId") == a1 then
            return v1
        end

        local Clouds = Workspace:FindFirstChild("Clouds")

        if not Clouds then
            return nil
        end

        for i, v in ipairs(Clouds:GetChildren()) do
            if v:GetAttribute("WildWindyBeeFollowId") == a1 then
                u74[a1] = v
                return v
            end
        end

        return nil
    end

    return nil
end

local function tryTrack(a1)
    -- Line: 135
    -- upvalues: u45 (val), u49 (val), u53 (val), u57 (val), u61 (val), u65 (val), u73 (val)
    if if a1:IsA("Model") then
        a1:GetAttribute("ClientMotionEnabled") == true
    else
        a1:IsA("BasePart") and a1:GetAttribute("ClientMotionEnabled") == true then
        u45[a1] = true
        return
    end

    u45[a1] = nil
    u49[a1] = nil
    u53[a1] = nil
    u57[a1] = nil
    u61[a1] = nil
    u65[a1] = nil
    u73[a1] = nil
end

local function unwatchCandidate(a1)
    -- Line: 143
    -- upvalues: u101 (val), u45 (val), u49 (val), u53 (val), u57 (val), u61 (val), u65 (val), u73 (val)
    local v1 = u101[a1]

    if v1 then
        for i, v in ipairs(v1) do
            v:Disconnect()
        end

        u101[a1] = nil
    end

    u45[a1] = nil
    u49[a1] = nil
    u53[a1] = nil
    u57[a1] = nil
    u61[a1] = nil
    u65[a1] = nil
    u73[a1] = nil
end

local function watchCandidate(a1)
    -- Line: 154
    -- upvalues: u101 (val), u45 (val), u49 (val), u53 (val), u57 (val), u61 (val), u65 (val), u73 (val), tryTrack (val)
    if not a1:IsA("Model") and not a1:IsA("BasePart") then
        return
    end

    if not u101[a1] then
        u101[a1] = {
            (a1:GetAttributeChangedSignal("ClientMotionEnabled")):Connect(function()
                -- Line: 161
                -- upvalues: a1 (val), u45 (upval), u49 (upval), u53 (upval), u57 (upval), u61 (upval), u65 (upval)
                -- upvalues: u73 (upval)
                local v1 = a1

                if if v1:IsA("Model") then
                    v1:GetAttribute("ClientMotionEnabled") == true
                else
                    v1:IsA("BasePart") and v1:GetAttribute("ClientMotionEnabled") == true then
                    u45[v1] = true
                    return
                end

                u45[v1] = nil
                u49[v1] = nil
                u53[v1] = nil
                u57[v1] = nil
                u61[v1] = nil
                u65[v1] = nil
                u73[v1] = nil
            end),
            (a1:GetAttributeChangedSignal("ClientMotionKind")):Connect(function()
                -- Line: 164
                -- upvalues: a1 (val), u45 (upval), u49 (upval), u53 (upval), u57 (upval), u61 (upval), u65 (upval)
                -- upvalues: u73 (upval)
                local v1 = a1

                if if v1:IsA("Model") then
                    v1:GetAttribute("ClientMotionEnabled") == true
                else
                    v1:IsA("BasePart") and v1:GetAttribute("ClientMotionEnabled") == true then
                    u45[v1] = true
                    return
                end

                u45[v1] = nil
                u49[v1] = nil
                u53[v1] = nil
                u57[v1] = nil
                u61[v1] = nil
                u65[v1] = nil
                u73[v1] = nil
            end),
            (a1.AncestryChanged:Connect(function(a1_2, a2)
                -- Line: 167
                -- upvalues: a1 (val), u101 (upval), u45 (upval), u49 (upval), u53 (upval), u57 (upval), u61 (upval)
                -- upvalues: u65 (upval), u73 (upval)
                if not a2 then
                    local v1 = a1
                    local v2 = u101[v1]

                    if v2 then
                        for i, v in ipairs(v2) do
                            v:Disconnect()
                        end

                        u101[v1] = nil
                    end

                    u45[v1] = nil
                    u49[v1] = nil
                    u53[v1] = nil
                    u57[v1] = nil
                    u61[v1] = nil
                    u65[v1] = nil
                    u73[v1] = nil
                end
            end)),
        }
    end

    if not (if a1:IsA("Model") then
        a1:GetAttribute("ClientMotionEnabled") == true
    else
        a1:IsA("BasePart") and a1:GetAttribute("ClientMotionEnabled") == true) then
        u45[a1] = nil
        u49[a1] = nil
        u53[a1] = nil
        u57[a1] = nil
        u61[a1] = nil
        u65[a1] = nil
        u73[a1] = nil
    else
        u45[a1] = true
    end

    task.defer(tryTrack, a1)

    task.delay(
        0.1,
        function()
            -- Line: 177
            -- upvalues: a1 (val), u45 (upval), u49 (upval), u53 (upval), u57 (upval), u61 (upval), u65 (upval)
            -- upvalues: u73 (upval)
            if a1.Parent then
                local v1 = a1

                if if v1:IsA("Model") then
                    v1:GetAttribute("ClientMotionEnabled") == true
                else
                    v1:IsA("BasePart") and v1:GetAttribute("ClientMotionEnabled") == true then
                    u45[v1] = true
                    return
                end

                u45[v1] = nil
                u49[v1] = nil
                u53[v1] = nil
                u57[v1] = nil
                u61[v1] = nil
                u65[v1] = nil
                u73[v1] = nil
            end
        end
    )
end

local function scanRootOnce(a1) -- Line: 184; upvalues: watchCandidate (val)
    if not a1 then
        return
    end

    watchCandidate(a1)

    for i, v in ipairs(a1:GetDescendants()) do
        watchCandidate(v)
    end
end

local function disconnectRoot(a1) -- Line: 195; upvalues: u97 (val)
    local v1 = u97[a1]

    if not v1 then
        return
    end

    for i, v in ipairs(v1) do
        v:Disconnect()
    end

    u97[a1] = nil
end

local function connectRoot(a1)
    -- Line: 207
    -- upvalues: u97 (val), watchCandidate (val), u101 (val), u45 (val), u49 (val), u53 (val), u57 (val), u61 (val)
    -- upvalues: u65 (val), u73 (val), scanRootOnce (val)
    if a1 and not u97[a1] then
        u97[a1] = {
            a1.DescendantAdded:Connect(function(a1) -- Line: 213; upvalues: watchCandidate (upval)
                watchCandidate(a1)
            end),
            a1.DescendantRemoving:Connect(function(a1)
                -- Line: 216
                -- upvalues: u101 (upval), u45 (upval), u49 (upval), u53 (upval), u57 (upval), u61 (upval), u65 (upval)
                -- upvalues: u73 (upval)
                local v1 = u101[a1]

                if v1 then
                    for i, v in ipairs(v1) do
                        v:Disconnect()
                    end

                    u101[a1] = nil
                end

                u45[a1] = nil
                u49[a1] = nil
                u53[a1] = nil
                u57[a1] = nil
                u61[a1] = nil
                u65[a1] = nil
                u73[a1] = nil
            end),
            (a1.AncestryChanged:Connect(function(a1_2, a2) -- Line: 219; upvalues: a1 (val), u97 (upval)
                if not a2 then
                    local v1 = a1
                    local v2 = u97[v1]

                    if not v2 then
                        return
                    end

                    for i, v in ipairs(v2) do
                        v:Disconnect()
                    end

                    u97[v1] = nil
                end
            end)),
        }
        scanRootOnce(a1)
    end
end

local function refreshRoots() -- Line: 229; upvalues: u75 (val), connectRoot (val), Workspace (val)
    for k in pairs(u75) do
        connectRoot(Workspace:FindFirstChild(k))
    end
end

local function smoothStep(a1) -- Line: 235
    local v1 = math.clamp(a1, 0, 1)
    return v1 * v1 * (3 - 2 * v1)
end

local function clampFieldBalloonToZone(a1, a2) -- Line: 240
    local Attribute = a1:GetAttribute("ClientMotionZoneFrame")
    local v1 = if typeof(Attribute) ~= "CFrame" then nil else Attribute
    local Attribute_2 = a1:GetAttribute("ClientMotionZoneHalfSize")
    local v2 = if typeof(Attribute_2) ~= "Vector3" then nil else Attribute_2

    if typeof(a2) == "Vector3" and typeof(v1) == "CFrame" and typeof(v2) == "Vector3" then
        local v3 = v1:PointToObjectSpace(a2)
        local X = v3.X
        local Z = v3.Z

        if a1:GetAttribute("ClientMotionZoneIsCircle") ~= true then
            X = math.clamp(X, -v2.X, v2.X)
            Z = math.clamp(Z, -v2.Z, v2.Z)
        else
            local v4 = math.max(0.1, (math.min(v2.X, v2.Z)))
            local v5 = math.sqrt(X * X + Z * Z)

            if v4 < v5 and v5 > 0.001 then
                local v6 = v4 / v5
                X = X * v6
                Z = Z * v6
            end
        end

        return v1:PointToWorldSpace((Vector3.new(X, v3.Y, Z)))
    end

    return a2
end

local function sampleFieldBalloon(a1, a2) -- Line: 295; upvalues: clampFieldBalloonToZone (val)
    local Position = if not a1:IsA("BasePart") then
        if not a1:IsA("Model") then Vector3.new(0, 0, 0) else a1:GetPivot().Position
    else
        a1.Position
    local Attribute = a1:GetAttribute("ClientMotionHomePosition")
    local v1 = if typeof(Attribute) ~= "Vector3" then Position else Attribute
    local Attribute_2 = a1:GetAttribute("ClientMotionSpawnTime")
    local v2 = math.max(0, a2 - (if type(Attribute_2) ~= "number" then a2 else Attribute_2))
    local Attribute_3 = a1:GetAttribute("ClientMotionWanderRadius")
    local v3 = if type(Attribute_3) ~= "number" then 4 else Attribute_3
    local Attribute_4 = a1:GetAttribute("ClientMotionWanderSpeed")
    local v4 = if type(Attribute_4) ~= "number" then 0.4375 else Attribute_4
    local Attribute_5 = a1:GetAttribute("ClientMotionWanderAngle")
    local v5 = (if type(Attribute_5) ~= "number" then 0 else Attribute_5) + v2 * v4
    local Attribute_6 = a1:GetAttribute("ClientMotionWanderPhase")
    v4 = if type(Attribute_6) ~= "number" then 0 else Attribute_6
    local Attribute_7 = a1:GetAttribute("ClientMotionWanderFreqX")
    local v6 = if type(Attribute_7) ~= "number" then 1 else Attribute_7
    local Attribute_8 = a1:GetAttribute("ClientMotionWanderFreqZ")
    local v7 = if type(Attribute_8) ~= "number" then 1 else Attribute_8
    local Attribute_9 = a1:GetAttribute("ClientMotionWanderAmpX")
    local v8 = if type(Attribute_9) ~= "number" then 1 else Attribute_9
    local Attribute_10 = a1:GetAttribute("ClientMotionWanderAmpZ")
    local v9 = if type(Attribute_10) ~= "number" then 1 else Attribute_10
    local Attribute_11 = a1:GetAttribute("ClientMotionBobHeight")
    local v10 = if type(Attribute_11) ~= "number" then 0 else Attribute_11
    local Attribute_12 = a1:GetAttribute("ClientMotionBobSpeed")
    local v11 = if type(Attribute_12) ~= "number" then 1.2 else Attribute_12
    local Attribute_13 = a1:GetAttribute("ClientMotionBobOffset")
    local v12 = if type(Attribute_13) ~= "number" then 0 else Attribute_13
    local v13 = math.sin(v5 * 0.27 + v4) * 0.18 + 0.35
    local v14 = 1
    local Attribute_14 = a1:GetAttribute("ClientMotionWanderRampTime")
    local v15 = if type(Attribute_14) ~= "number" then 0 else Attribute_14

    if v15 > 0 then
        local v16 = math.clamp(v2 / v15, 0, 1)
        v14 = v16 * v16 * (3 - v16 * 2)
    end

    v15 = (math.sin(v5 * v6 + v4) * v3 * v8
        + math.sin(v5 * 0.43 + v4 * 1.7) * v3 * v13)
        * v14
    v8 = (math.cos(v5 * v7 + v4 * 1.23) * v3 * v9
        + math.sin(v5 * 0.61 + v4 * 0.83) * v3 * (v13 * 0.4 + 0.28))
        * v14
    v14 = math.sin(v12 + v2 * v11) * v10
    v12 = a1:GetAttribute("ClientMotionSpawnRiseDistance")
    v13 = math.max(0, if type(v12) ~= "number" then 0 else v12)
    v10 = a1:GetAttribute("ClientMotionSpawnRiseDuration")

    return clampFieldBalloonToZone(a1, v1 + Vector3.new(math.clamp(v15, -v3, v3), v14 + -v13 * (1 - (math.clamp(v2 / (math.max(0.001, if type(v10) ~= "number" then 0.001 else v10)), 0, 1))) ^ 3, (math.clamp(v8, -v3, v3))))
end

local function getFrogRoot(a1) -- Line: 373
    return a1.PrimaryPart
        or a1:FindFirstChild("HumanoidRootPart") or a1:FindFirstChildWhichIsA("BasePart", true)
end

local function getFrogTongueHomeCFrame(a1, a2) -- Line: 377; upvalues: u53 (val)
    local PrimaryPart = a1.PrimaryPart
        or a1:FindFirstChild("HumanoidRootPart") or a1:FindFirstChildWhichIsA("BasePart", true)

    if not PrimaryPart then
        return a2.CFrame
    end

    local Attribute = a1:GetAttribute("ClientTongueHomeCFrame")
    local v1 = if typeof(Attribute) ~= "CFrame" then nil else Attribute

    if not v1 then
        v1 = u53[a1]

        if not v1 then
            u53[a1] = (PrimaryPart.CFrame:ToObjectSpace(a2.CFrame))
        end
    end

    return PrimaryPart.CFrame * v1
end

local function updateFrogTongue(a1, a2) -- Line: 395; upvalues: u53 (val)
    local TongueTip = a1:FindFirstChild("TongueTip", true)

    if TongueTip and TongueTip:IsA("BasePart") then
        local CFrame_2, v1
        local PrimaryPart = a1.PrimaryPart
            or a1:FindFirstChild("HumanoidRootPart") or a1:FindFirstChildWhichIsA("BasePart", true)

        if PrimaryPart then
            local Attribute = a1:GetAttribute("ClientTongueHomeCFrame")
            v1 = if typeof(Attribute) ~= "CFrame" then nil else Attribute

            if not v1 then
                v1 = u53[a1]

                if not v1 then
                    u53[a1] = (PrimaryPart.CFrame:ToObjectSpace(TongueTip.CFrame))
                end
            end

            CFrame_2 = PrimaryPart.CFrame * v1
        else
            CFrame_2 = TongueTip.CFrame
        end

        local Attribute_2 = a1:GetAttribute("ClientTongueTargetPosition")
        local v2 = if typeof(Attribute_2) ~= "Vector3" then nil else Attribute_2
        local Attribute_3 = a1:GetAttribute("ClientTongueStartTime")
        v1 = if type(Attribute_3) ~= "number" then nil else Attribute_3
        local Attribute_4 = a1:GetAttribute("ClientTongueDuration")
        local v3 = math.max(0.001, if type(Attribute_4) ~= "number" then 0.14 else Attribute_4)
        local v4 = v1 and a2 - v1 or (1 / 0)

        if v2 and not (v4 < 0) and not (v3 <= v4) then
            local v5
            v1 = math.clamp(v4 / v3, 0, 1)

            if v1 < 0.45 then
                local v6 = math.clamp(v1 / 0.45, 0, 1)
                v5 = v6 * v6 * (3 - 2 * v6)
            elseif not (v1 < 0.75) then
                local v7 = math.clamp((v1 - 0.75) / 0.25, 0, 1)
                v5 = 1 - v7 * v7 * (3 - 2 * v7)
            else
                v5 = 1
            end

            v4 = CFrame_2 - CFrame_2.Position
            TongueTip.CFrame = CFrame.new(CFrame_2.Position:Lerp(v2, v5)) * v4

            return
        end

        TongueTip.CFrame = CFrame_2
    end
end

local function getFrogLegMotors(a1) -- Line: 426; upvalues: u57 (val)
    local v1 = u57[a1]

    if v1
        and v1.RightHip
        and v1.RightHip.Parent
        and v1.LeftHip
        and v1.LeftHip.Parent
        and v1.RightKnee
        and v1.RightKnee.Parent
        and v1.LeftKnee
        and v1.LeftKnee.Parent
        and v1.RightAnkle
        and v1.RightAnkle.Parent
        and v1.LeftAnkle
        and v1.LeftAnkle.Parent then
        return v1
    end

    local PrimaryPart = a1.PrimaryPart
        or a1:FindFirstChild("HumanoidRootPart") or a1:FindFirstChildWhichIsA("BasePart", true)
    local Thigh1 = a1:FindFirstChild("Thigh1")
    local Thigh2 = a1:FindFirstChild("Thigh2")
    local Foot1 = a1:FindFirstChild("Foot1")
    local Foot2 = a1:FindFirstChild("Foot2")
    v1 = {
        RightHip = PrimaryPart and PrimaryPart:FindFirstChild("Right Hip"),
        LeftHip = PrimaryPart and PrimaryPart:FindFirstChild("Left Hip"),
        RightKnee = Thigh1 and Thigh1:FindFirstChildWhichIsA("Motor6D"),
        LeftKnee = Thigh2 and Thigh2:FindFirstChildWhichIsA("Motor6D"),
        RightAnkle = Foot1 and Foot1:FindFirstChildWhichIsA("Motor6D"),
        LeftAnkle = Foot2 and Foot2:FindFirstChildWhichIsA("Motor6D"),
    }

    if v1.RightHip
        and v1.LeftHip
        and v1.RightKnee
        and v1.LeftKnee
        and v1.RightAnkle
        and v1.LeftAnkle then
        u57[a1] = v1
    end

    return v1
end

local function sampleFrogLegPose(a1) -- Line: 460
    local v1, v2, v3, v4, v5
    local v6 = {
        {0, 0, 0, 0},
        {0.1, 34, -82, 30},
        {0.23, -52, 46, -38},
        {0.56, -14, 22, -10},
        {0.84, 30, -62, 26},
        {1, 0, 0, 0},
    }
    local v7 = #v6 - 1

    for i = 1, v7 do
        v1 = v6[i]
        v2 = v6[i + 1]

        if a1 <= v2[1] then
            v3 = math.max(0.001, v2[1] - v1[1])
            v5 = math.clamp(math.clamp((a1 - v1[1]) / v3, 0, 1), 0, 1)
            v4 = v5 * v5 * (3 - 2 * v5)

            return (math.rad(v1[2] + (v2[2] - v1[2]) * v4)),
                (math.rad(v1[3] + (v2[3] - v1[3]) * v4)),
                (math.rad(v1[4] + (v2[4] - v1[4]) * v4))
        end
    end

    return 0, 0, 0
end

local function applyFrogLegChain(a1, a2, a3, a4, a5, a6, a7) -- Line: 486
    if a1
        and a2
        and a3
        and a4
        and a2:IsA("Motor6D")
        and a3:IsA("Motor6D")
        and a4:IsA("Motor6D") then
        local Part1 = a2.Part1
        local Part0 = a3.Part0
        local Part0_2 = a4.Part0

        if Part1 and Part0 and Part0_2 and a3.Part1 == Part1 and a4.Part1 == Part0 then
            a2.Enabled = false
            a3.Enabled = false
            a4.Enabled = false
            local v1 = CFrame.Angles(a5, 0, 0)
            local v2 = CFrame.Angles(a6, 0, 0)
            local v3 = CFrame.Angles(a7, 0, 0)
            Part1.CFrame = a1.CFrame * a2.C0 * v1 * a2.C1:Inverse()
            Part0.CFrame = Part1.CFrame * a3.C1 * v2:Inverse() * a3.C0:Inverse()
            Part0_2.CFrame = Part0.CFrame * a4.C1 * v3:Inverse() * a4.C0:Inverse()
            a2.Transform = CFrame.identity
            a3.Transform = CFrame.identity
            a4.Transform = CFrame.identity
        end
    end
end

local function updateFrogLegs(a1, a2)
    -- Line: 518
    -- upvalues: getFrogLegMotors (val), sampleFrogLegPose (val), applyFrogLegChain (val)
    local v1 = getFrogLegMotors(a1)
    local PrimaryPart = a1.PrimaryPart
        or a1:FindFirstChild("HumanoidRootPart") or a1:FindFirstChildWhichIsA("BasePart", true)
    local v2, v3, v4 = sampleFrogLegPose(a2)

    applyFrogLegChain(PrimaryPart, v1.RightHip, v1.RightKnee, v1.RightAnkle, v2, v3, v4)
    applyFrogLegChain(PrimaryPart, v1.LeftHip, v1.LeftKnee, v1.LeftAnkle, v2, v3, v4)
end

local function getTornadoPath(a1) -- Line: 547; upvalues: u49 (val), HttpService (val)
    local Attribute = a1:GetAttribute("ClientMotionPathJson")

    if type(Attribute) == "string" and Attribute ~= "" then
        local v1 = u49[a1]

        if v1 and v1.Json == Attribute then
            return v1
        end

        local success, err = pcall(function() -- Line: 558; upvalues: HttpService (upval), Attribute (val)
            return HttpService:JSONDecode(Attribute)
        end)

        if success and type(err) == "table" then
            local v2, v3, v4, v5
            local v6 = {}
            local v7 = {}

            for i, v in ipairs(err) do
                if type(v) == "table" then
                    v2 = tonumber(v[1])
                    v3 = tonumber(v[2])
                    v4 = tonumber(v[3])
                    v5 = tonumber(v[4])

                    if v2 and v3 and v4 and v5 then
                        v6[#v6 + 1] = (Vector3.new(v2, v3, v4))
                        v7[#v7 + 1] = v5
                    end
                end
            end

            v1 = {
                Json = Attribute,
                Points = v6,
                Distances = v7,
                TotalDistance = tonumber(v7[#v7]) or 0,
            }
            u49[a1] = v1

            return v1
        end

        u49[a1] = nil

        return nil
    end

    return nil
end

local function sampleTornadoPosition(a1, a2) -- Line: 591; upvalues: getTornadoPath (val)
    local Position = if not a1:IsA("BasePart") then
        if not a1:IsA("Model") then Vector3.new(0, 0, 0) else a1:GetPivot().Position
    else
        a1.Position
    local Attribute = a1:GetAttribute("ClientMotionOrigin")
    local v1 = if typeof(Attribute) ~= "Vector3" then Position else Attribute
    local Attribute_2 = a1:GetAttribute("ClientMotionSpeed")
    local v2 = if type(Attribute_2) ~= "number" then 12 else Attribute_2
    local Attribute_3 = a1:GetAttribute("ClientMotionPathPhase")
    local v3 = if type(Attribute_3) ~= "number" then 0 else Attribute_3
    local v4 = getTornadoPath(a1)

    if v4 then
        local v5 = #v4.Points

        if v5 > 1 then
            local TotalDistance = v4.TotalDistance
            local Attribute_4 = a1:GetAttribute("ClientMotionPathDistance")
            v5 = math.max(0, if type(Attribute_4) ~= "number" then TotalDistance else Attribute_4)
            local v6 = math.clamp(a2 * v2, 0, (math.max(0, v5 - 0.001)))
            v5 = 1
            local v7 = #v4.Distances - 1

            for i = 1, v7 do
                if v6 <= v4.Distances[i + 1] then
                    v5 = i
                    break
                end
            end

            v7 = v4.Distances[v5] or 0
            local v8 = v4.Distances[v5 + 1] or v7 + 0.001
            local v9 = math.clamp((v6 - v7) / math.max(0.001, v8 - v7), 0, 1)
            v8 = v4.Points[v5]:Lerp(v4.Points[v5 + 1], v9)
            v7 = a1:GetAttribute("ClientMotionWeaveAmp")
            v9 = if type(v7) ~= "number" then 2 else v7

            return v8
                + Vector3.new(math.sin(a2 * 0.35 + v3) * v9, 0, (math.cos(a2 * 0.28 + v3 * 0.73)) * v9)
        end
    end

    v4 = v3 + a2 * math.max(0.12, v2 / 75)
    v2 = math.sin(a2 * 0.24 + v3) * 3 + 12

    return v1 + Vector3.new(math.cos(v4) * v2, 0, (math.sin(v4)) * v2)
end

local function getCoconutCrabRigCache(a1, a2) -- Line: 635; upvalues: u61 (val)
    local v1
    local v2 = u61[a1]

    if v2 then
        return v2
    end

    local u4 = {}
    local v3 = {}
    local Legs = a1:FindFirstChild("Legs")

    local function addLegGroup(a1, a2_2) -- Line: 644; upvalues: Legs (val), u4 (val), a2 (val)
        local v1, v2, v3, v4
        local v5 = Legs and Legs:FindFirstChild(a1)

        if not v5 then
            return
        end

        local v6 = a2_2

        for i, v in ipairs(v5:GetChildren()) do
            if v:IsA("Model") and v.PrimaryPart then
                v4 = tonumber((v.Name:match("%d+"))) or #u4 + 1
                v1 = #u4 + 1
                v2 = {
                    Model = v,
                    LocalCFrame = a2:ToObjectSpace((v:GetPivot())),
                    SideSign = v6,
                    Index = v4,
                }
                v3 = (v4 - 1) * 0.78
                v2.Phase = v3 + (if not (v6 < 0) then 0 else 3.141592653589793)
                u4[v1] = v2
            end
        end
    end

    addLegGroup("LeftLegs", -1)
    addLegGroup("RightLegs", 1)

    for i, v in ipairs({"LeftEye", "RightEye", "Whisker"}) do
        v1 = a1:FindFirstChild(v)

        if v1 then
            if v1:IsA("Model") then
                v3[#v3 + 1] = {IsModel = true, Inst = v1, LocalCFrame = a2:ToObjectSpace((v1:GetPivot()))}
            elseif v1:IsA("BasePart") then
                v3[#v3 + 1] = {IsModel = false, Inst = v1, LocalCFrame = a2:ToObjectSpace(v1.CFrame)}
            end
        end
    end

    v2 = {Legs = u4, RestParts = v3}
    u61[a1] = v2

    return v2
end

local function restoreCoconutCrabRestParts(a1, a2) -- Line: 687; upvalues: getCoconutCrabRigCache (val)
    local v1

    for i, v in ipairs((getCoconutCrabRigCache(a1, a2)).RestParts) do
        if v.Inst and v.Inst.Parent then
            v1 = a2 * v.LocalCFrame

            if not v.IsModel then
                v.Inst.CFrame = v1
            else
                v.Inst:PivotTo(v1)
            end
        end
    end
end

local function updateCoconutCrabLegs(a1, a2, a3, a4) -- Line: 701; upvalues: getCoconutCrabRigCache (val)
    local v1, v2, v3, v4, v5
    local Legs = (getCoconutCrabRigCache(a1, a2)).Legs
    local v6 = math.clamp(a4 or 0, 0, 1)

    for i, v in ipairs(Legs) do
        v1 = a3 * 8.5 + v.Phase
        v2 = math.sin(v1) * 0.85 * v6
        v3 = math.max(0, (math.cos(v1))) * 0.42 * v6
        v4 = math.sin(v1) * 0.12217304763960307 * v6
        v5 = math.cos(v1) * 0.06981317007977318 * v6 * v.SideSign
        v1 = (CFrame.new(v2 * v.SideSign, v3, 0))
            * CFrame.Angles(0, v4 * v.SideSign, v5)

        v.Model:PivotTo(a2 * v.LocalCFrame * v1)
    end
end

local function getBeanBugMotorState(a1) -- Line: 899; upvalues: u73 (val)
    local v1 = u73[a1]

    if v1 then
        return v1
    end

    local Torso = a1:FindFirstChild("Torso")
    local BeanBody = a1:FindFirstChild("BeanBody")
    local BeanFootLeft = a1:FindFirstChild("BeanFootLeft")
    local BeanFootRight = a1:FindFirstChild("BeanFootRight")
    v1 = {
        LastMode = 0,
        Motors = {
            LeftHip = Torso and Torso:FindFirstChild("Left Hip"),
            RightHip = Torso and Torso:FindFirstChild("Right Hip"),
            Neck = Torso and Torso:FindFirstChild("Neck"),
            Body = BeanBody and BeanBody:FindFirstChildOfClass("Motor6D"),
            LeftFoot = BeanFootLeft and BeanFootLeft:FindFirstChildOfClass("Motor6D"),
            RightFoot = BeanFootRight and BeanFootRight:FindFirstChildOfClass("Motor6D"),
        },
    }
    u73[a1] = v1

    return v1
end

local function setBeanBugPose(a1, a2, a3, a4) -- Line: 924
    local v1 = math.sin(a2) * 0.42 * (1 - a4)
    local v2 = a3 * 0.38

    if a1.LeftHip then
        a1.LeftHip.Transform = CFrame.Angles(v1 + v2, 0, 0)
    end

    if a1.RightHip then
        a1.RightHip.Transform = CFrame.Angles(-v1 + v2, 0, 0)
    end

    if a1.LeftFoot then
        a1.LeftFoot.Transform = CFrame.Angles(-v1 * 0.55 - v2 * 0.5, 0, 0)
    end

    if a1.RightFoot then
        a1.RightFoot.Transform = CFrame.Angles(v1 * 0.55 - v2 * 0.5, 0, 0)
    end

    if a1.Body then
        a1.Body.Transform = (CFrame.new(0, math.sin(a2 * 2) * 0.08 - v2 * 0.2, -a4 * 0.25))
            * CFrame.Angles(-a4 * 0.3, 0, math.sin(a2) * 0.04)
    end

    if a1.Neck then
        a1.Neck.Transform = CFrame.Angles(a4 * 0.28, 0, 0)
    end
end

local function resetBeanBugPose(a1) -- Line: 948
    for k, v in pairs(a1) do
        if v and v.Parent then
            v.Transform = CFrame.identity
        end
    end
end

local u142 = {}

function u142.BeanBug(a1, a2) -- Line: 956; upvalues: getBeanBugMotorState (val), setBeanBugPose (val)
    local Attribute_7, Attribute_8, Attribute_9, v1, v2, v3

    if not a1:IsA("Model") then
        return
    end

    local v4 = getBeanBugMotorState(a1)
    local Attribute = a1:GetAttribute("Mode")
    local v5 = if type(Attribute) ~= "number" then 0 else Attribute
    local v6 = a1:GetAttribute("Moving") == true
    local Attribute_2 = a1:GetAttribute("MoveStartCFrame")
    local v7 = if typeof(Attribute_2) ~= "CFrame" then nil else Attribute_2
    local Attribute_3 = a1:GetAttribute("MoveTargetCFrame")
    local v8 = if typeof(Attribute_3) ~= "CFrame" then nil else Attribute_3
    local Attribute_4 = a1:GetAttribute("MoveStartTime")
    local v9 = if type(Attribute_4) ~= "number" then nil else Attribute_4
    local Attribute_5 = a1:GetAttribute("MoveDuration")
    local v10 = math.max(0.001, if type(Attribute_5) ~= "number" then 0.5 else Attribute_5)

    if not v6 then
        if v5 ~= 2 then
            Attribute_9 = a1:GetAttribute("RestCFrame")
            v3 = if typeof(Attribute_9) ~= "CFrame" then nil else Attribute_9

            if v3 then
                if a1:IsA("BasePart") then
                    a1.CFrame = v3
                elseif a1:IsA("Model") then
                    a1:PivotTo(v3)
                end
            end

            if v4.LastMode ~= 0 then
                for k, v in pairs(v4.Motors) do
                    if v and v.Parent then
                        v.Transform = CFrame.identity
                    end
                end
            end
        else
            Attribute_7 = a1:GetAttribute("ModeStartTime")
            Attribute_8 = a1:GetAttribute("ModeDuration")
            v1 = math.max(0.001, if type(Attribute_8) ~= "number" then 0.55 else Attribute_8)
            v2 = math.clamp((a2 - (if type(Attribute_7) ~= "number" then a2 else Attribute_7)) / v1, 0, 1)

            setBeanBugPose(v4.Motors, v2 * 3.141592653589793 * 2, 0, (math.sin(v2 * 3.141592653589793)))

            v1 = a1:GetAttribute("RestCFrame")
            v2 = if typeof(v1) ~= "CFrame" then nil else v1

            if v2 then
                if a1:IsA("BasePart") then
                    a1.CFrame = v2
                elseif a1:IsA("Model") then
                    a1:PivotTo(v2)
                end
            end
        end
    elseif not v7 then
        if v5 ~= 2 then
            Attribute_9 = a1:GetAttribute("RestCFrame")
            v3 = if typeof(Attribute_9) ~= "CFrame" then nil else Attribute_9

            if v3 then
                if a1:IsA("BasePart") then
                    a1.CFrame = v3
                elseif a1:IsA("Model") then
                    a1:PivotTo(v3)
                end
            end

            if v4.LastMode ~= 0 then
                for k2, i in pairs(v4.Motors) do
                    if i and i.Parent then
                        i.Transform = CFrame.identity
                    end
                end
            end
        else
            Attribute_7 = a1:GetAttribute("ModeStartTime")
            Attribute_8 = a1:GetAttribute("ModeDuration")
            v1 = math.max(0.001, if type(Attribute_8) ~= "number" then 0.55 else Attribute_8)
            v2 = math.clamp((a2 - (if type(Attribute_7) ~= "number" then a2 else Attribute_7)) / v1, 0, 1)

            setBeanBugPose(v4.Motors, v2 * 3.141592653589793 * 2, 0, (math.sin(v2 * 3.141592653589793)))

            v1 = a1:GetAttribute("RestCFrame")
            v2 = if typeof(v1) ~= "CFrame" then nil else v1

            if v2 then
                if a1:IsA("BasePart") then
                    a1.CFrame = v2
                elseif a1:IsA("Model") then
                    a1:PivotTo(v2)
                end
            end
        end
    elseif not v8 then
        if v5 ~= 2 then
            Attribute_9 = a1:GetAttribute("RestCFrame")
            v3 = if typeof(Attribute_9) ~= "CFrame" then nil else Attribute_9

            if v3 then
                if a1:IsA("BasePart") then
                    a1.CFrame = v3
                elseif a1:IsA("Model") then
                    a1:PivotTo(v3)
                end
            end

            if v4.LastMode ~= 0 then
                for k3, j in pairs(v4.Motors) do
                    if j and j.Parent then
                        j.Transform = CFrame.identity
                    end
                end
            end
        else
            Attribute_7 = a1:GetAttribute("ModeStartTime")
            Attribute_8 = a1:GetAttribute("ModeDuration")
            v1 = math.max(0.001, if type(Attribute_8) ~= "number" then 0.55 else Attribute_8)
            v2 = math.clamp((a2 - (if type(Attribute_7) ~= "number" then a2 else Attribute_7)) / v1, 0, 1)

            setBeanBugPose(v4.Motors, v2 * 3.141592653589793 * 2, 0, (math.sin(v2 * 3.141592653589793)))

            v1 = a1:GetAttribute("RestCFrame")
            v2 = if typeof(v1) ~= "CFrame" then nil else v1

            if v2 then
                if a1:IsA("BasePart") then
                    a1.CFrame = v2
                elseif a1:IsA("Model") then
                    a1:PivotTo(v2)
                end
            end
        end
    elseif v9 then
        local v11
        v1 = math.clamp((a2 - v9) / v10, 0, 1)

        if not (a2 < v9) then
            v11 = math.clamp(v1, 0, 1)
            v3 = v7:Lerp(v8, v11 * v11 * (3 - 2 * v11))

            if a1:GetAttribute("TurningOnly") ~= true then
                local Attribute_6 = a1:GetAttribute("MoveArcHeight")
                v2 = math.max(0, if type(Attribute_6) ~= "number" then 0 else Attribute_6)
                v3 = v3 + Vector3.new(0, math.sin(v1 * 3.141592653589793) * v2, 0)
            end
        else
            v11 = math.clamp(1 - (math.clamp((v9 - a2) / 0.16, 0, 1)), 0, 1)
            v11 = v7:Lerp(v8, v11 * v11 * (3 - 2 * v11))
            v3 = (CFrame.new(v7.Position)) * v11.Rotation
        end

        if a1:IsA("BasePart") then
            a1.CFrame = v3
        elseif a1:IsA("Model") then
            a1:PivotTo(v3)
        end

        setBeanBugPose(v4.Motors, v1 * 3.141592653589793 * 2, math.sin(v1 * 3.141592653589793), 0)
    elseif v5 ~= 2 then
        Attribute_9 = a1:GetAttribute("RestCFrame")
        v3 = if typeof(Attribute_9) ~= "CFrame" then nil else Attribute_9

        if v3 then
            if a1:IsA("BasePart") then
                a1.CFrame = v3
            elseif a1:IsA("Model") then
                a1:PivotTo(v3)
            end
        end

        if v4.LastMode ~= 0 then
            for k4, k5 in pairs(v4.Motors) do
                if k5 and k5.Parent then
                    k5.Transform = CFrame.identity
                end
            end
        end
    else
        Attribute_7 = a1:GetAttribute("ModeStartTime")
        Attribute_8 = a1:GetAttribute("ModeDuration")
        v1 = math.max(0.001, if type(Attribute_8) ~= "number" then 0.55 else Attribute_8)
        v2 = math.clamp((a2 - (if type(Attribute_7) ~= "number" then a2 else Attribute_7)) / v1, 0, 1)

        setBeanBugPose(v4.Motors, v2 * 3.141592653589793 * 2, 0, (math.sin(v2 * 3.141592653589793)))

        v1 = a1:GetAttribute("RestCFrame")
        v2 = if typeof(v1) ~= "CFrame" then nil else v1

        if v2 then
            if a1:IsA("BasePart") then
                a1.CFrame = v2
            elseif a1:IsA("Model") then
                a1:PivotTo(v2)
            end
        end
    end

    v4.LastMode = if not v6 then v5 else 1
end

function u142.Cloud(a1, a2) -- Line: 266
    local Position = if not a1:IsA("BasePart") then
        if not a1:IsA("Model") then Vector3.new(0, 0, 0) else a1:GetPivot().Position
    else
        a1.Position
    local Attribute = a1:GetAttribute("ClientMotionStartPosition")
    local v1 = if typeof(Attribute) ~= "Vector3" then Position else Attribute
    local Attribute_2 = a1:GetAttribute("ClientMotionTargetPosition")
    local Attribute_3 = a1:GetAttribute("ClientMotionStartTime")
    local Attribute_4 = a1:GetAttribute("ClientMotionDuration")
    local v2 = math.max(0.001, if type(Attribute_4) ~= "number" then 0.001 else Attribute_4)
    local v3 = math.clamp(math.clamp((a2 - (if type(Attribute_3) ~= "number" then a2 else Attribute_3)) / v2, 0, 1), 0, 1)
    local v4 = v3 * v3 * (3 - 2 * v3)
    local v5 = CFrame.new((v1:Lerp(if typeof(Attribute_2) ~= "Vector3" then v1 else Attribute_2, v4)))

    if a1:IsA("BasePart") then
        a1.CFrame = v5
        return
    end

    if a1:IsA("Model") then
        a1:PivotTo(v5)
    end
end

function u142.FetchBall(a1, a2) -- Line: 276
    local v1
    local Position = if not a1:IsA("BasePart") then
        if not a1:IsA("Model") then Vector3.new(0, 0, 0) else a1:GetPivot().Position
    else
        a1.Position
    local Attribute = a1:GetAttribute("ClientMotionStartPosition")
    local v2 = if typeof(Attribute) ~= "Vector3" then Position else Attribute
    local Attribute_2 = a1:GetAttribute("ClientMotionTargetPosition")
    local Attribute_3 = a1:GetAttribute("ClientMotionStartTime")
    local Attribute_4 = a1:GetAttribute("ClientMotionDuration")
    local v3 = math.max(0.001, if type(Attribute_4) ~= "number" then 0.001 else Attribute_4)
    local v4 = math.clamp((a2 - (if type(Attribute_3) ~= "number" then a2 else Attribute_3)) / v3, 0, 1)
    v3 = 1 - (1 - v4) * (1 - v4)
    v4 = v2:Lerp(if typeof(Attribute_2) ~= "Vector3" then v2 else Attribute_2, v3)
    local Attribute_5 = a1:GetAttribute("ClientMotionBallRadius")
    local v5 = math.max(0.1, if type(Attribute_5) ~= "number" then 1 else Attribute_5)
    local Magnitude = (v1 - v2).Magnitude
    local Attribute_6 = a1:GetAttribute("ClientMotionDistance")
    local v6 = if type(Attribute_6) ~= "number" then Magnitude else Attribute_6
    v2 = a1:GetAttribute("ClientMotionRollAxis")
    v1 = if typeof(v2) ~= "Vector3" then Vector3.new(1, 0, 0) else v2
    local Unit = if not (v1.Magnitude <= 0.001) then v1.Unit else Vector3.new(1, 0, 0)
    local v7 = (CFrame.new(v4)) * CFrame.fromAxisAngle(Unit, v6 * v3 / v5)

    if a1:IsA("BasePart") then
        a1.CFrame = v7
        return
    end

    if a1:IsA("Model") then
        a1:PivotTo(v7)
    end
end

function u142.FieldBalloon(a1, a2) -- Line: 341; upvalues: sampleFieldBalloon (val)
    local v1 = CFrame.new(sampleFieldBalloon(a1, a2))

    if a1:IsA("BasePart") then
        a1.CFrame = v1
        return
    end

    if a1:IsA("Model") then
        a1:PivotTo(v1)
    end
end

function u142.FieldBalloonReturn(a1, a2) -- Line: 361
    local Position = if not a1:IsA("BasePart") then
        if not a1:IsA("Model") then Vector3.new(0, 0, 0) else a1:GetPivot().Position
    else
        a1.Position
    local Attribute = a1:GetAttribute("ClientMotionReturnStartPosition")
    local v1 = if typeof(Attribute) ~= "Vector3" then Position else Attribute
    local Attribute_2 = a1:GetAttribute("ClientMotionReturnTargetPosition")
    local Attribute_3 = a1:GetAttribute("ClientMotionReturnStartTime")
    local Attribute_4 = a1:GetAttribute("ClientMotionReturnDuration")
    local v2 = math.max(0.001, if type(Attribute_4) ~= "number" then 0.001 else Attribute_4)
    local Attribute_5 = a1:GetAttribute("ClientMotionReturnArcHeight")
    local v3 = if type(Attribute_5) ~= "number" then 10 else Attribute_5
    local v4 = math.clamp((a2 - (if type(Attribute_3) ~= "number" then a2 else Attribute_3)) / v2, 0, 1)
    local v5 = math.clamp(v4, 0, 1)
    v2 = v5 * v5 * (3 - 2 * v5)
    v5 = CFrame.new((v1:Lerp(if typeof(Attribute_2) ~= "Vector3" then v1 else Attribute_2, v2)) + Vector3.new(0, math.sin(v4 * 3.141592653589793) * v3, 0))

    if a1:IsA("BasePart") then
        a1.CFrame = v5
        return
    end

    if a1:IsA("Model") then
        a1:PivotTo(v5)
    end
end

function u142.Frog(a1, a2) -- Line: 526; upvalues: updateFrogLegs (val), updateFrogTongue (val)
    local Position = if not a1:IsA("BasePart") then
        if not a1:IsA("Model") then Vector3.new(0, 0, 0) else a1:GetPivot().Position
    else
        a1.Position
    local Attribute = a1:GetAttribute("ClientMotionStartPosition")
    local v1 = if typeof(Attribute) ~= "Vector3" then Position else Attribute
    local Attribute_2 = a1:GetAttribute("ClientMotionTargetPosition")
    local v2 = if typeof(Attribute_2) ~= "Vector3" then v1 else Attribute_2
    local Attribute_3 = a1:GetAttribute("ClientMotionStartTime")
    local Attribute_4 = a1:GetAttribute("ClientMotionDuration")
    local v3 = math.max(0.001, if type(Attribute_4) ~= "number" then 0.001 else Attribute_4)
    local v4 = math.clamp((a2 - (if type(Attribute_3) ~= "number" then a2 else Attribute_3)) / v3, 0, 1)
    local v5 = math.clamp(v4, 0, 1)
    v3 = v5 * v5 * (3 - 2 * v5)
    v5 = math.clamp(5.6 + Vector3.new(v2.X - v1.X, 0, v2.Z - v1.Z).Magnitude * 0.22, 5.6, 10)
    local v6 = (v1:Lerp(v2, v3))
        + Vector3.new(0, math.sin(v4 * 3.141592653589793) * v5, 0)
    v3 = Vector3.new(v2.X - v1.X, 0, v2.Z - v1.Z)
    local v7 = CFrame.new(v6, v6 + (if not (v3.Magnitude <= 0.001) then v3.Unit else Vector3.new(0, 0, -1)))

    if a1:IsA("BasePart") then
        a1.CFrame = v7
    elseif a1:IsA("Model") then
        a1:PivotTo(v7)
    end

    updateFrogLegs(a1, v4)
    updateFrogTongue(a1, a2)
end

function u142.Tornado(a1, a2) -- Line: 624; upvalues: sampleTornadoPosition (val)
    local Attribute = a1:GetAttribute("ClientMotionStartTime")
    local v1 = math.max(0, a2 - (if type(Attribute) ~= "number" then a2 else Attribute))
    local v2 = sampleTornadoPosition(a1, v1)
    local Attribute_2 = a1:GetAttribute("ClientMotionVisualHeight")
    local v3 = if type(Attribute_2) ~= "number" then 18 else Attribute_2
    local Attribute_3 = a1:GetAttribute("ClientMotionPathPhase")
    local v4 = if type(Attribute_3) ~= "number" then 0 else Attribute_3
    local Attribute_4 = a1:GetAttribute("ClientMotionSpinSpeed")
    local v5 = if type(Attribute_4) ~= "number" then 6 else Attribute_4
    local v6 = (CFrame.new(v2 + Vector3.new(0, v3 * 0.5 - 1, 0)))
        * CFrame.Angles(0, v4 + v1 * v5, 0)

    if a1:IsA("BasePart") then
        a1.CFrame = v6
        return
    end

    if a1:IsA("Model") then
        a1:PivotTo(v6)
    end
end

function u142.CoconutCrab(a1, a2)
    -- Line: 717
    -- upvalues: u65 (val), restoreCoconutCrabRestParts (val), updateCoconutCrabLegs (val)
    local v1
    local Position = if not a1:IsA("BasePart") then
        if not a1:IsA("Model") then Vector3.new(0, 0, 0) else a1:GetPivot().Position
    else
        a1.Position
    local Attribute = a1:GetAttribute("ClientMotionTargetPosition")
    local v2 = if typeof(Attribute) ~= "Vector3" then Position else Attribute
    local v3 = u65[a1]

    if not v3 then
        u65[a1] = {Position = Position, LastTime = a2, LastPosition = Position}
    end

    local v4 = math.clamp(a2 - (v3.LastTime or a2), 0.008333333333333333, 0.1)
    v3.LastTime = a2
    local Position_2 = v3.Position

    if not (35 < (v2 - Position_2).Magnitude) then
        local Attribute_2 = a1:GetAttribute("ClientCrabMotionResponsiveness")
        v3.Position = Position_2:Lerp(v2, (math.clamp(1 - (math.exp(-(if type(Attribute_2) ~= "number" then 16 else Attribute_2) * v4)), 0, 1)))
    else
        v3.Position = v2
    end

    local Position_3 = v3.Position
    local v5 = (Position_3 - (v3.LastPosition or Position_3)).Magnitude
        / (math.max(v4, 0.001))
    v3.LastPosition = Position_3
    v3 = math.clamp(v5 / 16, 0, 1)
    v2 = a1:GetAttribute("ClientCrabBounceStartTime")
    v5 = if type(v2) ~= "number" then nil else v2
    local Attribute_3 = a1:GetAttribute("ClientCrabBounceDuration")
    v4 = math.max(0.001, if type(Attribute_3) ~= "number" then 0.001 else Attribute_3)

    if v5 then
        v1 = a2 - v5

        if v1 >= 0 and v1 <= v4 then
            local Attribute_4 = a1:GetAttribute("ClientCrabBounceCount")
            local v6 = math.max(1, if type(Attribute_4) ~= "number" then 1 else Attribute_4)
            local v7 = v1 / v4 * v6
            v6 = v7 - math.floor(v7)
            local Attribute_5 = a1:GetAttribute("ClientCrabBounceHeight")
            v7 = if type(Attribute_5) ~= "number" then 15 else Attribute_5
            Position_3 = Position_3
                + Vector3.new(0, math.sin(v6 * 3.141592653589793) * v7, 0)
        end
    end

    v1 = (a1:GetPivot()) - a1:GetPivot().Position
    v4 = a1:GetAttribute("ClientMotionBaseRotation")
    v5 = if typeof(v4) ~= "CFrame" then v1 else v4
    v1 = CFrame.new(Position_3) * v5

    if a1:IsA("BasePart") then
        a1.CFrame = v1
    elseif a1:IsA("Model") then
        a1:PivotTo(v1)
    end

    restoreCoconutCrabRestParts(a1, v1)
    updateCoconutCrabLegs(a1, v1, a2, v3)
end

function u142.HiveBalloon(a1, a2) -- Line: 762; upvalues: u69 (val)
    local BalloonBody = a1:FindFirstChild("BalloonBody", true) or a1.PrimaryPart

    if BalloonBody and BalloonBody:IsA("BasePart") then
        local v1, v2, v3, v4, v5, v6, v7, v8
        local CFrame_2 = BalloonBody.CFrame
        local Attribute = a1:GetAttribute("ClientHiveBodyBaseCFrame")
        local v9 = if typeof(Attribute) ~= "CFrame" then CFrame_2 else Attribute
        local Attribute_2 = a1:GetAttribute("ClientHiveStringWorldPosition")
        local v10 = if typeof(Attribute_2) ~= "Vector3" then nil else Attribute_2
        local Attribute_3 = a1:GetAttribute("ClientHiveScaleMultiplier")
        local v11 = math.max(0.001, if type(Attribute_3) ~= "number" then 1 else Attribute_3)
        local Attribute_4 = BalloonBody:GetAttribute("BaseSize")
        local SpecialMesh = BalloonBody:FindFirstChildWhichIsA("SpecialMesh")
        BalloonBody.CFrame = v9

        if typeof(Attribute_4) == "Vector3" then
            BalloonBody.Size = SpecialMesh and Attribute_4 or Attribute_4 * v11
        end

        if SpecialMesh then
            local Attribute_5 = SpecialMesh:GetAttribute("BaseScale")

            if typeof(Attribute_5) ~= "Vector3" then
                SpecialMesh:SetAttribute("BaseScale", SpecialMesh.Scale)
            end

            local Attribute_6 = SpecialMesh:GetAttribute("BaseOffset")

            if typeof(Attribute_6) ~= "Vector3" then
                SpecialMesh:SetAttribute("BaseOffset", SpecialMesh.Offset)
            end

            local Attribute_7 = a1:GetAttribute("ClientHiveMeshScale")
            v1 = if typeof(Attribute_7) ~= "Vector3" then nil else Attribute_7
            v2 = not (typeof(v1) ~= "Vector3") and v1 or Attribute_5 * v11
            SpecialMesh.Scale = v2
            SpecialMesh.Offset = Attribute_6
                * math.max(0.001, not (typeof(Attribute_5) ~= "Vector3") and 0 < Attribute_5.Y and v2.Y / Attribute_5.Y or v11)
        end

        local Attribute_8 = a1:GetAttribute("ClientHiveImpactToken")
        local v12 = math.floor(if type(Attribute_8) ~= "number" then 0 else Attribute_8)

        if v12 <= 0 then
            return
        end

        local Attribute_9 = a1:GetAttribute("ClientHiveImpactDirection")
        v8 = Vector3.new((if typeof(Attribute_9) ~= "Vector3" then Vector3.new(0, 0, -1) else Attribute_9).X, 0, v8.Z)
        local Unit = if not (v8.Magnitude <= 0.001) then v8.Unit else Vector3.new(0, 0, -1)
        v1 = u69[a1]

        if not v1 then
            u69[a1] = {
                Bend = 0,
                Velocity = 0,
                Token = v12 - 1,
                Direction = Unit,
                LastUpdate = a2,
            }
        end

        v2 = v12 - v1.Token

        if v2 < 0 then
            v2 = 1
        end

        if v2 > 0 then
            v3 = math.clamp(v2, 1, 8)
            local Attribute_10 = a1:GetAttribute("ClientHiveImpactInstantPush")
            v4 = math.max(0, if type(Attribute_10) ~= "number" then 0.38 else Attribute_10)
            local Attribute_11 = a1:GetAttribute("ClientHiveImpactImpulse")
            v5 = math.max(0, if type(Attribute_11) ~= "number" then 2.8 else Attribute_11)
            local Attribute_12 = a1:GetAttribute("ClientHiveImpactMaxResponse")
            v6 = math.max(1, if type(Attribute_12) ~= "number" then 2.4 else Attribute_12)
            v7 = v1.Direction
                * (math.max(0.25, (math.abs(v1.Bend)) + (math.abs(v1.Velocity)) / (math.max(v5, 0.001))))
                + Unit * v3
            v1.Direction = 0.001 < v7.Magnitude and v7.Unit or Unit
            v1.Bend = math.min(v6, v1.Bend + v4 * v3)
            v1.Velocity = math.min(v6 * v5, v1.Velocity + v5 * v3)
            v1.Token = v12
        end

        v2 = math.clamp(a2 - (v1.LastUpdate or a2), 0, 0.06666666666666667)
        v1.LastUpdate = a2
        v12 = a1:GetAttribute("ClientHiveImpactSpring")
        v8 = math.max(0.1, if type(v12) ~= "number" then 2.8 else v12)
        local Attribute_13 = a1:GetAttribute("ClientHiveImpactDamping")
        v3 = math.max(0.1, if type(Attribute_13) ~= "number" then 2.4 else Attribute_13)
        local Attribute_14 = a1:GetAttribute("ClientHiveImpactMaxResponse")
        v4 = math.max(1, if type(Attribute_14) ~= "number" then 2.4 else Attribute_14)
        v1.Velocity = v1.Velocity + (-v8 * v1.Bend - v3 * v1.Velocity) * v2
        v1.Bend = math.clamp(v1.Bend + v1.Velocity * v2, -0.22, v4)

        if (math.abs(v1.Bend)) < 0.0005 and (math.abs(v1.Velocity)) < 0.001 then
            v1.Bend = 0
            v1.Velocity = 0
        end

        local Bend_4 = v1.Bend
        v6 = math.abs(Bend_4)

        if not (v6 <= 0.001) and typeof(v10) == "Vector3" then
            local Direction = v1.Direction
            v3 = Direction:Cross((Vector3.new(0, 1, 0)))
            local Unit_3 = if not (v3.Magnitude <= 0.001) then
                v3.Unit
            else
                Vector3.new(1, 0, 0)
            v1 = a1:GetAttribute("ClientHiveImpactMaxBendAngle")
            v2 = if type(v1) ~= "number" then 0.3141592653589793 else v1
            local Attribute_15 = a1:GetAttribute("ClientHiveImpactDownDistance")
            v8 = if type(Attribute_15) ~= "number" then 1.4 else Attribute_15
            local Attribute_16 = a1:GetAttribute("ClientHiveImpactSquash")
            v6 = if type(Attribute_16) ~= "number" then 0.14 else Attribute_16
            local v13 = math.clamp(v11 ^ 0.35, 1, 2.4)
            BalloonBody.CFrame = CFrame.new(v10)
                * CFrame.fromAxisAngle(Unit_3, v2 * Bend_4)
                * CFrame.new(-v10)
                * v9
            BalloonBody.CFrame = BalloonBody.CFrame
                + (Direction * (v13 * 0.18 * Bend_4)
                    + Vector3.new(0, -v8 * v13 * math.max(0, Bend_4), 0))
            v7 = v6 * math.clamp(math.abs(Bend_4), 0, 1)

            if not SpecialMesh then
                if typeof(Attribute_4) == "Vector3" then
                    v2 = Attribute_4 * v11
                    BalloonBody.Size = Vector3.new(v2.X * (1 + v7), v2.Y * (1 - v7 * 0.45), v2.Z * (1 + v7))
                end

                return
            end

            v13 = SpecialMesh:GetAttribute("BaseScale")
            v6 = SpecialMesh:GetAttribute("BaseOffset")
            v4 = a1:GetAttribute("ClientHiveMeshScale")
            v5 = if typeof(v4) ~= "Vector3" then nil else v4

            if typeof(v5) == "Vector3" then
                SpecialMesh.Scale = Vector3.new(v5.X * (1 + v7), v5.Y * (1 - v7 * 0.45), v5.Z * (1 + v7))
            end

            if typeof(v6) ~= "Vector3" then
                return
            end

            SpecialMesh.Offset = v6
                * math.max(0.001, not (typeof(v13) ~= "Vector3") and not (typeof(v5) ~= "Vector3") and 0 < v13.Y and v5.Y / v13.Y or v11)
        end
    end
end

function u142.DormantWindyCloudFollower(a1, a2) -- Line: 345; upvalues: findDormantWindyCloud (val)
    local v1
    local v2 = findDormantWindyCloud(a1:GetAttribute("DormantCloudFollowId"))

    if not v2 then
        return
    end

    local Position = if not v2:IsA("BasePart") then
        if not v2:IsA("Model") then Vector3.new(0, 0, 0) else v2:GetPivot().Position
    else
        v2.Position
    local Attribute = v2:GetAttribute("ClientMotionStartPosition")
    local v3 = if typeof(Attribute) ~= "Vector3" then Position else Attribute
    local Attribute_2 = v2:GetAttribute("ClientMotionTargetPosition")
    local Attribute_3 = v2:GetAttribute("ClientMotionStartTime")
    local Attribute_4 = v2:GetAttribute("ClientMotionDuration")
    local v4 = math.max(0.001, if type(Attribute_4) ~= "number" then 0.001 else Attribute_4)
    local v5 = math.clamp(math.clamp((a2 - (if type(Attribute_3) ~= "number" then a2 else Attribute_3)) / v4, 0, 1), 0, 1)
    local v6 = v5 * v5 * (3 - 2 * v5)
    v4 = v3:Lerp(if typeof(Attribute_2) ~= "Vector3" then v3 else Attribute_2, v6)
    v2 = Vector3.new(v1.X - v3.X, 0, v1.Z - v3.Z)
    local v7 = CFrame.new(v4, v4 + (if not (v2.Magnitude <= 0.001) then v2.Unit else Vector3.new(0, 0, -1)))

    if a1:IsA("BasePart") then
        a1.CFrame = v7
        return
    end

    if a1:IsA("Model") then
        a1:PivotTo(v7)
    end
end

function u142.StickBugSpinner(a1, a2) -- Line: 1008
    local Position = if not a1:IsA("BasePart") then
        if not a1:IsA("Model") then Vector3.new(0, 0, 0) else a1:GetPivot().Position
    else
        a1.Position
    local Attribute = a1:GetAttribute("ClientMotionStartPosition")
    local Attribute_2 = a1:GetAttribute("ClientMotionStartTime")
    local v1 = if type(Attribute_2) ~= "number" then a2 else Attribute_2
    local Attribute_3 = a1:GetAttribute("ClientMotionAngularSpeed")
    local v2 = if type(Attribute_3) ~= "number" then 5.5 else Attribute_3
    local v3 = (math.max(0, a2 - v1)) * v2
    local v4 = (CFrame.new(if typeof(Attribute) ~= "Vector3" then Position else Attribute))
        * CFrame.Angles(0, v3, 0)

    if a1:IsA("BasePart") then
        a1.CFrame = v4
        return
    end

    if a1:IsA("Model") then
        a1:PivotTo(v4)
    end
end

function u142.StickBugJump(a1, a2) -- Line: 1016; upvalues: TweenService (val)
    local v1
    local Position = if not a1:IsA("BasePart") then
        if not a1:IsA("Model") then Vector3.new(0, 0, 0) else a1:GetPivot().Position
    else
        a1.Position
    local Attribute = a1:GetAttribute("ClientMotionStartPosition")
    local v2 = if typeof(Attribute) ~= "Vector3" then Position else Attribute
    local Attribute_2 = a1:GetAttribute("ClientMotionTargetPosition")
    local Attribute_3 = a1:GetAttribute("ClientMotionStartTime")
    local Attribute_4 = a1:GetAttribute("ClientMotionDuration")
    local v3 = math.max(0.001, if type(Attribute_4) ~= "number" then 0.001 else Attribute_4)
    local Attribute_5 = a1:GetAttribute("ClientMotionArcHeight")
    local v4 = if type(Attribute_5) ~= "number" then 18 else Attribute_5
    local v5 = math.clamp((a2 - (if type(Attribute_3) ~= "number" then a2 else Attribute_3)) / v3, 0, 1)
    local Value = TweenService:GetValue(v5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
    local v6 = (v2:Lerp(if typeof(Attribute_2) ~= "Vector3" then v2 else Attribute_2, Value))
        + Vector3.new(0, math.sin(v5 * 3.141592653589793) * v4, 0)
    v4 = Vector3.new(v1.X - v2.X, 0, v1.Z - v2.Z)
    local v7 = CFrame.lookAt(v6, v6 + (if not (v4.Magnitude <= 0.001) then v4.Unit else Vector3.new(0, 0, -1)))

    if a1:IsA("BasePart") then
        a1.CFrame = v7
        return
    end

    if a1:IsA("Model") then
        a1:PivotTo(v7)
    end
end

function u142.AntChallengeMower(a1, a2) -- Line: 1029
    local Pivot = a1:GetPivot()
    local Attribute = a1:GetAttribute("ClientMotionStartCFrame")
    local v1 = if typeof(Attribute) ~= "CFrame" then Pivot else Attribute
    local Attribute_2 = a1:GetAttribute("ClientMotionTargetCFrame")
    local Attribute_3 = a1:GetAttribute("ClientMotionStartTime")
    local Attribute_4 = a1:GetAttribute("ClientMotionDuration")
    local v2 = math.max(0.001, if type(Attribute_4) ~= "number" then 0.001 else Attribute_4)
    local v3 = math.clamp((a2 - (if type(Attribute_3) ~= "number" then a2 else Attribute_3)) / v2, 0, 1)
    local v4 = v1:Lerp(if typeof(Attribute_2) ~= "CFrame" then v1 else Attribute_2, v3)

    if a1:IsA("BasePart") then
        a1.CFrame = v4
        return
    end

    if a1:IsA("Model") then
        a1:PivotTo(v4)
    end
end

local success, err = pcall(function() -- Line: 36; upvalues: Workspace (val)
    return Workspace:GetServerTimeNow()
end)

if success and type(err) == "number" then
    u152 = err - os.clock()
end

refreshRoots()

Workspace.ChildAdded:Connect(function(a1) -- Line: 1057; upvalues: u75 (val), connectRoot (val)
    if u75[a1.Name] then
        connectRoot(a1)
    end
end)

task.spawn(function() -- Line: 1063; upvalues: Workspace (val), u152 (ref), refreshRoots (val)
    local err, success

    while true do
        task.wait(5)

        success, err = pcall(function() -- Line: 36; upvalues: Workspace (upval)
            return Workspace:GetServerTimeNow()
        end)

        if success and type(err) == "number" then
            u152 = err - os.clock()
        end

        refreshRoots()
    end
end)

RunService.RenderStepped:Connect(function()
    -- Line: 1071
    -- upvalues: u152 (ref), u45 (val), u49 (val), u69 (val), u142 (val), PerfDebug (val)
    local v1
    local v2 = os.clock()
    local v3 = workspace:GetAttribute("PerfDebugEnabled") == true
    local v4 = 0
    local v5 = os.clock() + u152

    for k in pairs(u45) do
        if v3 then
            v4 = v4 + 1
        end

        if not k.Parent then
            u45[k] = nil
            u49[k] = nil
            u69[k] = nil
        elseif k:GetAttribute("ClientMotionEnabled") == true then
            v1 = u142[(k:GetAttribute("ClientMotionKind"))]

            if v1 then
                v1(k, v5)
            end
        else
            u45[k] = nil
            u49[k] = nil
            u69[k] = nil
        end
    end

    if v3 then
        PerfDebug.Sample("ClientVisualMotionController.TrackedEntities", v4)
    end

    PerfDebug.Time("ClientVisualMotionController.Update", v2)
end)