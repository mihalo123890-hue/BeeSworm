--[decompiled]
-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.MarkRenderer
-- Decompile time: 13.34 ms

local ReplicatedStorage = game:GetService("ReplicatedStorage")
game:GetService("RunService")

local TweenService = game:GetService("TweenService")
local Players = game:GetService("Players")
local Events = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Network")):WaitForChild("Events"))

require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("ClientStatCache"))

local PerformanceVisibility = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("PerformanceVisibility"))
local PerfDebug = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("PerfDebug"))

PerfDebug.StartLoop()

local function perfEnabled() -- Line: 15
    return workspace:GetAttribute("PerfDebugEnabled") == true
end

local LocalPlayer = Players.LocalPlayer
local u100 = {
    ["Pollen Mark"] = "rbxassetid://2499540966",
    ["Pollen Mark+"] = "rbxassetid://2499540966",
    ["Honey Mark"] = "rbxassetid://2499514197",
    ["Honey Mark+"] = "rbxassetid://2499514197",
    ["Precise Mark"] = "rbxassetid://8173559749",
    ["Precise Mark+"] = "rbxassetid://8173559749",
    ["Festive Mark"] = "rbxassetid://6077288982",
}
local u108 = {}
u108["Pollen Mark"] = Color3.fromRGB(255, 220, 50)
u108["Pollen Mark+"] = Color3.fromRGB(255, 220, 50)
u108["Honey Mark"] = Color3.fromRGB(255, 140, 0)
u108["Honey Mark+"] = Color3.fromRGB(255, 140, 0)
u108["Precise Mark"] = Color3.fromRGB(100, 200, 255)
u108["Precise Mark+"] = Color3.fromRGB(100, 200, 255)
u108["Festive Mark"] = Color3.fromRGB(220, 60, 60)
local u148 = Color3.fromRGB(255, 50, 50)
local u153 = Color3.fromRGB(120, 255, 120)

Color3.fromRGB(120, 255, 120)

local u163 = Color3.fromRGB(255, 220, 50)
local u168 = TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local u173 = TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local u178 = TweenInfo.new(1, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out)
local u183 = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local u190 = TweenInfo.new(6, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, -1, false)
local u195 = TweenInfo.new(2.5, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out)
local u196 = {}
local u197 = {}
local u198 = 0
local u199 = false
local u200 = {}
local u201 = "ShowAll"
local u202 = {}
local u203 = {}

local function getWorkspaceFolder(a1) -- Line: 78
    local v1 = workspace:FindFirstChild(a1)

    if v1 then
        return v1
    end

    v1 = Instance.new("Folder")
    v1.Name = a1
    v1.Parent = workspace

    return v1
end

local function getLocalStorageFolder(a1) -- Line: 89; upvalues: ReplicatedStorage (val)
    local v1 = ReplicatedStorage:FindFirstChild(a1)

    if v1 then
        return v1
    end

    v1 = Instance.new("Folder")
    v1.Name = a1
    v1.Parent = ReplicatedStorage

    return v1
end

local function getMarksParent() -- Line: 100
    local Marks = workspace:FindFirstChild("Marks")

    if Marks then
        return Marks
    end

    local v1 = Instance.new("Folder")
    v1.Name = "Marks"
    v1.Parent = workspace

    return v1
end

local function getHiddenMarksParent() -- Line: 104; upvalues: ReplicatedStorage (val)
    local ClientHiddenMarks = ReplicatedStorage:FindFirstChild("ClientHiddenMarks")

    if ClientHiddenMarks then
        return ClientHiddenMarks
    end

    local v1 = Instance.new("Folder")
    v1.Name = "ClientHiddenMarks"
    v1.Parent = ReplicatedStorage

    return v1
end

local function getMarkFxPoolParent() -- Line: 108; upvalues: ReplicatedStorage (val)
    local ClientMarkFxPool = ReplicatedStorage:FindFirstChild("ClientMarkFxPool")

    if ClientMarkFxPool then
        return ClientMarkFxPool
    end

    local v1 = Instance.new("Folder")
    v1.Name = "ClientMarkFxPool"
    v1.Parent = ReplicatedStorage

    return v1
end

local function readMarkVisibilityMode() -- Line: 112; upvalues: PerformanceVisibility (val)
    return PerformanceVisibility.GetMode("Marks")
end

local function shouldHideMarkModel(a1) -- Line: 116; upvalues: PerformanceVisibility (val)
    local v1 = false

    if a1 ~= nil then
        v1 = PerformanceVisibility.ShouldHide("Marks", a1.ownerUserId, a1.shared)
    end

    return v1
end

local function applyMarkVisibility(a1) -- Line: 121; upvalues: PerformanceVisibility (val), ReplicatedStorage (val)
    if a1 and a1.model then
        local v1 = false

        if a1 ~= nil then
            v1 = PerformanceVisibility.ShouldHide("Marks", a1.ownerUserId, a1.shared)
        end

        a1.hidden = v1

        if not v1 then
            local model_2 = a1.model
            local Marks = workspace:FindFirstChild("Marks")

            if not Marks then
                Marks = Instance.new("Folder")
                Marks.Name = "Marks"
                Marks.Parent = workspace
            end

            model_2.Parent = Marks

            if a1.pivotValue and a1.rotationValue then
                a1.model:PivotTo(a1.pivotValue.Value * (CFrame.Angles(0, math.rad(a1.rotationValue.Value), 0)))
            end
        else
            local model = a1.model
            local ClientHiddenMarks = ReplicatedStorage:FindFirstChild("ClientHiddenMarks")

            if not ClientHiddenMarks then
                ClientHiddenMarks = Instance.new("Folder")
                ClientHiddenMarks.Name = "ClientHiddenMarks"
                ClientHiddenMarks.Parent = ReplicatedStorage
            end

            model.Parent = ClientHiddenMarks
        end

        local v2 = nil

        if not v1 then
            v2 = a1.ringFx and a1.ringFx.parent or workspace:FindFirstChild("Particles")
        end

        local _ipairs = ipairs
        local ring = a1.ring or {}

        for i, v in _ipairs(ring) do
            if v then
                v.Parent = v2
            end
        end
    end
end

local Marks = ((game:GetService("ReplicatedStorage")):WaitForChild("Assets")):WaitForChild("Marks")
local MarkTemplate = Marks:WaitForChild("MarkTemplate")
local FestiveMark = Marks:WaitForChild("FestiveMark")
local AreaRing = Marks:WaitForChild("AreaRing")
local LinkBeam = Marks:WaitForChild("LinkBeam")

local function computePivotLift(a1) -- Line: 155
    local BoundingBox, BoundingBox_2 = a1:GetBoundingBox()
    return a1:GetPivot().Position.Y
        - (BoundingBox.Position.Y - BoundingBox_2.Y / 2)
end

local u242 = {}
local BoundingBox, BoundingBox_2 = MarkTemplate:GetBoundingBox()
u242.MarkTemplate = MarkTemplate:GetPivot().Position.Y
    - (BoundingBox.Position.Y - BoundingBox_2.Y / 2)
local BoundingBox_3, BoundingBox_4 = FestiveMark:GetBoundingBox()
u242.FestiveMark = FestiveMark:GetPivot().Position.Y
    - (BoundingBox_3.Position.Y - BoundingBox_4.Y / 2)

local function getTemplateForMark(a1) -- Line: 166; upvalues: FestiveMark (val), u242 (val), MarkTemplate (val)
    if a1 == "Festive Mark" then
        return FestiveMark, u242.FestiveMark
    end

    return MarkTemplate, u242.MarkTemplate
end

local function getParticlesParent() -- Line: 177
    local Particles = workspace:FindFirstChild("Particles")

    if Particles then
        return Particles
    end

    local Folder = Instance.new("Folder")
    Folder.Name = "Particles"
    Folder.Parent = workspace

    return Folder
end

local function acquireAreaRing() -- Line: 188; upvalues: u202 (val), PerfDebug (val), AreaRing (val)
    local v1 = table.remove(u202)

    if v1 then
        PerfDebug.Inc("MarkRenderer.RingPoolReuse")
        return v1
    end

    PerfDebug.Inc("MarkRenderer.RingPoolMiss")

    return AreaRing:Clone()
end

local function setRingDecalTransparency(a1, a2) -- Line: 198
    if not a1 then
        return
    end

    for i, v in ipairs(a1:GetDescendants()) do
        if v:IsA("Decal") or v:IsA("Texture") then
            v.Transparency = a2
        end
    end
end

local function releaseAreaRing(a1)
    -- Line: 209
    -- upvalues: ReplicatedStorage (val), AreaRing (val), setRingDecalTransparency (val), u202 (val), PerfDebug (val)
    if not a1 then
        return
    end

    local ClientMarkFxPool = ReplicatedStorage:FindFirstChild("ClientMarkFxPool")

    if not ClientMarkFxPool then
        ClientMarkFxPool = Instance.new("Folder")
        ClientMarkFxPool.Name = "ClientMarkFxPool"
        ClientMarkFxPool.Parent = ReplicatedStorage
    end

    a1.Parent = ClientMarkFxPool
    a1.Name = "MarkAreaRing"
    a1.Size = AreaRing.Size
    a1.CFrame = AreaRing.CFrame
    a1.Transparency = 1

    setRingDecalTransparency(a1, 0.75)

    if #u202 >= 80 then
        a1:Destroy()
        PerfDebug.Inc("MarkRenderer.RingPoolOverflow")

        return
    end

    table.insert(u202, a1)
    PerfDebug.Inc("MarkRenderer.RingPoolRelease")
    PerfDebug.Sample("MarkRenderer.RingPoolSize", #u202)
end

local function acquireLinkBeam() -- Line: 229; upvalues: u203 (val), PerfDebug (val), LinkBeam (val)
    local v1 = table.remove(u203)

    if v1 then
        PerfDebug.Inc("MarkRenderer.BeamPoolReuse")
        return v1
    end

    PerfDebug.Inc("MarkRenderer.BeamPoolMiss")

    return LinkBeam:Clone()
end

local function releaseLinkBeam(a1) -- Line: 239; upvalues: ReplicatedStorage (val), u203 (val), PerfDebug (val)
    if not a1 then
        return
    end

    a1.Attachment0 = nil
    a1.Attachment1 = nil
    local ClientMarkFxPool = ReplicatedStorage:FindFirstChild("ClientMarkFxPool")

    if not ClientMarkFxPool then
        ClientMarkFxPool = Instance.new("Folder")
        ClientMarkFxPool.Name = "ClientMarkFxPool"
        ClientMarkFxPool.Parent = ReplicatedStorage
    end

    a1.Parent = ClientMarkFxPool
    a1.Name = "MarkBeam"

    if #u203 >= 80 then
        a1:Destroy()
        PerfDebug.Inc("MarkRenderer.BeamPoolOverflow")

        return
    end

    table.insert(u203, a1)
    PerfDebug.Inc("MarkRenderer.BeamPoolRelease")
    PerfDebug.Sample("MarkRenderer.BeamPoolSize", #u203)
end

local function updateAreaRing(a1, a2, a3, a4) -- Line: 257; upvalues: AreaRing (val)
    if not a1 then
        return
    end

    local v1 = math.max(0.1, (tonumber(a3)) or 0.1)
    local Size = AreaRing.Size
    local v2 = math.max(Size.X, Size.Z, 0.1)
    local v3 = v1 * 2 / v2
    a1.Size = Vector3.new(Size.X * v3, Size.Y, Size.Z * v3)
    a1.CFrame = CFrame.new(a2.X, a2.Y + 2.5 + 0.05, a2.Z)
    a1.Anchored = true
    a1.CanCollide = false
    a1.CanTouch = false
    a1.CanQuery = false
    a1.CastShadow = false
    a1.Transparency = 1
end

local function createRing(a1, a2, a3)
    -- Line: 276
    -- upvalues: u202 (val), PerfDebug (val), AreaRing (val), updateAreaRing (val), setRingDecalTransparency (val)
    -- upvalues: TweenService (val), u195 (val)
    local u31, v1
    local Particles = workspace:FindFirstChild("Particles")

    if not Particles then
        local Folder = Instance.new("Folder")
        Folder.Name = "Particles"
        Folder.Parent = workspace
        v1 = Folder
    else
        v1 = Particles
    end

    local v2 = table.remove(u202)

    if not v2 then
        PerfDebug.Inc("MarkRenderer.RingPoolMiss")

        u31 = AreaRing:Clone()
    else
        PerfDebug.Inc("MarkRenderer.RingPoolReuse")

        u31 = v2
    end

    u31.Name = "MarkAreaRing"
    u31.Parent = v1
    local NumberValue = Instance.new("NumberValue")
    NumberValue.Value = 1.5

    updateAreaRing(u31, a1, NumberValue.Value, a3)
    setRingDecalTransparency(u31, 0.75)

    local v3 = (NumberValue:GetPropertyChangedSignal("Value")):Connect(function()
        -- Line: 287
        -- upvalues: updateAreaRing (upval), u31 (val), a1 (val), NumberValue (val), a3 (val)
        updateAreaRing(u31, a1, NumberValue.Value, a3)
    end)
    local v4 = TweenService:Create(
        NumberValue,
        u195,
        {Value = math.max(1.5, a2)}
    )

    v4:Play()

    return {
        segments = {u31},
        radiusValue = NumberValue,
        connection = v3,
        tween = v4,
        parent = v1,
    }
end

local u283 = nil

local function getLightAttachment(a1) -- Line: 307
    local light = a1 and a1.light

    if light and light.Parent then
        local Attachment = light:FindFirstChild("Attachment")

        if Attachment and Attachment:IsA("Attachment") then
            return Attachment
        end

        return nil
    end

    return nil
end

local function getPoleDrop(a1, a2) -- Line: 319
    local Pole = a1 and a1:FindFirstChild("Pole")
    return (Pole and Pole:IsA("BasePart") and Pole.Size.Y or 12) * (a2 or 1)
end

local function stopTweensAndConnections(a1) -- Line: 325; upvalues: PerfDebug (val)
    local tweens = a1.tweens or {}
    local v1 = #tweens
    local _ipairs = ipairs
    local tweens_2 = a1.tweens or {}

    for i, v in _ipairs(tweens_2) do
        pcall(function() -- Line: 328; upvalues: v (val)
            v:Cancel()
            v:Destroy()
        end)
    end

    if v1 > 0 then
        PerfDebug.Inc("MarkRenderer.TweenDestroyed", v1)
    end

    a1.tweens = {}
    local fxConnections = a1.fxConnections or {}
    v1 = #fxConnections
    local _ipairs_2 = ipairs
    local fxConnections_2 = a1.fxConnections or {}

    for i2, i3 in _ipairs_2(fxConnections_2) do
        if i3 then
            i3:Disconnect()
        end
    end

    if v1 > 0 then
        PerfDebug.Inc("MarkRenderer.ConnectionDisconnected", v1)
    end

    a1.fxConnections = {}

    if a1.pivotValue then
        a1.pivotValue:Destroy()

        a1.pivotValue = nil
    end

    if a1.rotationValue then
        a1.rotationValue:Destroy()

        a1.rotationValue = nil
    end
end

local function cleanupRing(a1) -- Line: 359; upvalues: PerfDebug (val), releaseAreaRing (val)
    local ringFx = a1.ringFx

    if ringFx then
        if ringFx.connection then
            ringFx.connection:Disconnect()
            PerfDebug.Inc("MarkRenderer.RingConnectionDisconnected")
        end

        if ringFx.tween then
            pcall(function() -- Line: 367; upvalues: ringFx (val)
                ringFx.tween:Cancel()
                ringFx.tween:Destroy()
            end)

            PerfDebug.Inc("MarkRenderer.RingTweenDestroyed")
        end

        if ringFx.radiusValue then
            ringFx.radiusValue:Destroy()
        end
    end

    local _ipairs = ipairs
    local ring = a1.ring or {}

    for i, v in _ipairs(ring) do
        releaseAreaRing(v)
    end

    a1.ring = {}
    a1.ringFx = nil
end

local function cleanupMarkFx(a1) -- Line: 385; upvalues: stopTweensAndConnections (val), cleanupRing (val)
    stopTweensAndConnections(a1)
    cleanupRing(a1)
end

local function playMarkCreateFx(a1, a2)
    -- Line: 390
    -- upvalues: PerfDebug (val), TweenService (val), u178 (val), u190 (val)
    local model = a1.model

    if model and model.PrimaryPart then
        local tweens = a1.tweens or {}
        a1.tweens = tweens
        local fxConnections = a1.fxConnections or {}
        a1.fxConnections = fxConnections
        local Pole = model and model:FindFirstChild("Pole")
        local v1 = a2
            - Vector3.new(0, (Pole and Pole:IsA("BasePart") and Pole.Size.Y or 12) * 1, 0)
        local CFrameValue = Instance.new("CFrameValue")
        CFrameValue.Value = v1
        local u48 = Instance.new("NumberValue")
        u48.Value = 0
        a1.pivotValue = CFrameValue
        a1.rotationValue = u48

        local function applyPivot() -- Line: 408; upvalues: model (val), CFrameValue (val), u48 (val)
            if model then
                model:PivotTo(CFrameValue.Value * (CFrame.Angles(0, math.rad(u48.Value), 0)))
            end
        end

        table.insert(a1.fxConnections, ((CFrameValue:GetPropertyChangedSignal("Value")):Connect(applyPivot)))
        table.insert(a1.fxConnections, ((u48:GetPropertyChangedSignal("Value")):Connect(applyPivot)))
        PerfDebug.Inc("MarkRenderer.ConnectionCreated", 2)

        if model then
            model:PivotTo(CFrameValue.Value * (CFrame.Angles(0, math.rad(u48.Value), 0)))
        end

        local v2 = TweenService:Create(
            CFrameValue,
            u178,
            {Value = a2}
        )
        local v3 = TweenService:Create(
            u48,
            u190,
            {Value = 360}
        )

        table.insert(a1.tweens, v2)
        table.insert(a1.tweens, v3)
        PerfDebug.Inc("MarkRenderer.TweenCreated", 2)
        v2:Play()
        v3:Play()

        local Sign = model:FindFirstChild("Sign")
        v2 = Sign and Sign:FindFirstChild("SpringSound")

        if v2 and v2:IsA("Sound") then
            v2:Play()
        end
    end
end

local function destroyMark(a1, a2)
    -- Line: 439
    -- upvalues: u200 (val), u196 (val), PerfDebug (val), u283 (ref), stopTweensAndConnections (val), cleanupRing (val)
    -- upvalues: TweenService (val), u183 (val)
    u200[a1] = nil
    local u5 = u196[a1]

    if u5 and not u5.destroying then
        u5.destroying = true
        u196[a1] = nil

        PerfDebug.Inc("MarkRenderer.Destroy")
        u283()

        local model = u5.model

        if not model then
            stopTweensAndConnections(u5)
            cleanupRing(u5)

            return
        end

        if a2 and model.Parent then
            local Value = u5.pivotValue and u5.pivotValue.Value or model:GetPivot()
            stopTweensAndConnections(u5)

            local CFrameValue = Instance.new("CFrameValue")
            CFrameValue.Value = Value
            local u50 = (CFrameValue:GetPropertyChangedSignal("Value")):Connect(function()
                -- Line: 469
                -- upvalues: model (val), CFrameValue (val)
                if model and model.Parent then
                    model:PivotTo(CFrameValue.Value)
                end
            end)

            PerfDebug.Inc("MarkRenderer.ConnectionCreated")

            local v1 = {}
            local Pole = model and model:FindFirstChild("Pole")
            v1.Value = Value
                - Vector3.new(0, (Pole and Pole:IsA("BasePart") and Pole.Size.Y or 12) * 1.25, 0)
            local u99 = TweenService:Create(CFrameValue, u183, v1)

            PerfDebug.Inc("MarkRenderer.TweenCreated")

            u99.Completed:Connect(function()
                -- Line: 480
                -- upvalues: u50 (ref), cleanupRing (upval), u5 (val), model (val), CFrameValue (val), u99 (val)
                if u50 then
                    u50:Disconnect()
                end

                cleanupRing(u5)

                if model and model.Parent then
                    model:Destroy()
                end

                CFrameValue:Destroy()
                u99:Destroy()
            end)

            u99:Play()

            return
        end

        stopTweensAndConnections(u5)
        cleanupRing(u5)
        model:Destroy()
    end
end

local function makeBeamKey(a1, a2) -- Line: 494
    local v1 = tonumber(a1 and a1.id) or 0
    local v2 = tonumber(a2 and a2.id) or 0

    if v1 < v2 then
        return (tostring(v1)) .. ":" .. tostring(v2)
    end

    return (tostring(v2)) .. ":" .. tostring(v1)
end

local function u292()
    -- Line: 505
    -- upvalues: u196 (val), u197 (val), u203 (val), PerfDebug (val), LinkBeam (val), u198 (ref), releaseLinkBeam (val)
    local Attachment, Attachment_2, find, light, light_2, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14,
        v15, v16
    local v17 = os.clock()
    local v18 = {}

    for k, v in pairs(u196) do
        if v.mine
            and not v.hidden
            and v.model
            and v.model.Parent
            and v.light
            and v.light.Parent then
            table.insert(v18, v)
        end
    end

    local Particles = workspace:FindFirstChild("Particles")

    if not Particles then
        local Folder = Instance.new("Folder")
        Folder.Name = "Particles"
        Folder.Parent = workspace
        v8 = Folder
    else
        v8 = Particles
    end

    local v19 = {}
    local v20 = {}
    local v21 = 0
    local v22 = 0
    local v23 = 0
    local v24 = 0
    local v25 = 0
    local v26 = #v18

    for i = 1, v26 do
        v3 = i + 1
        v2 = #v18

        for j = v3, v2 do
            v21 = v21 + 1
            v4 = v18[i]
            v5 = v18[j]
            v6 = v4.pos.X - v5.pos.X
            v7 = v4.pos.Z - v5.pos.Z
            v9 = v6 * v6 + v7 * v7
            v7 = v4.radius + v5.radius

            if v9 <= v7 * v7 then
                light = v4 and v4.light

                if not light then
                    v6 = nil
                elseif light.Parent then
                    Attachment = light:FindFirstChild("Attachment")
                    v6 = if not Attachment then
                        nil
                    else
                        if not Attachment:IsA("Attachment") then nil else Attachment
                else
                    v6 = nil
                end

                light_2 = v5 and v5.light

                if not light_2 then
                    v10 = nil
                elseif light_2.Parent then
                    Attachment_2 = light_2:FindFirstChild("Attachment")
                    v10 = if not Attachment_2 then
                        nil
                    else
                        if not Attachment_2:IsA("Attachment") then nil else Attachment_2
                else
                    v10 = nil
                end

                if v6 and v10 then
                    v22 = v22 + 1
                    v13 = {a = v4, b = v5, attachmentA = v6, attachmentB = v10}
                    v15 = tonumber(v4 and v4.id) or 0
                    v16 = tonumber(v5 and v5.id) or 0
                    v14 = if not (v15 < v16) then
                        (tostring(v16)) .. ":" .. tostring(v15)
                    else
                        (tostring(v15)) .. ":" .. tostring(v16)
                    v13.key = v14
                    v13.distSq = v9

                    table.insert(v20, v13)
                end
            end
        end
    end

    table.sort(
        v20,
        function(a1, a2) -- Line: 549
            if a1.distSq == a2.distSq then
                return a1.key < a2.key
            end

            return a1.distSq < a2.distSq
        end
    )

    local u686 = {}

    function find(a1) -- Line: 557; upvalues: u686 (val), find (val)
        local v1 = u686[a1]

        if v1 == nil then
            u686[a1] = a1
            return a1
        end

        if v1 ~= a1 then
            u686[a1] = (find(v1))
        end

        return u686[a1]
    end

    local function union(a1, a2) -- Line: 568; upvalues: u686 (val), find (val)
        local v1
        local v2 = u686[a1]

        if v2 ~= nil then
            if v2 ~= a1 then
                u686[a1] = (find(v2))
            end

            v1 = u686[a1]
        else
            u686[a1] = a1
            v1 = a1
        end

        local v3 = u686[a2]

        if v3 ~= nil then
            if v3 ~= a2 then
                u686[a2] = (find(v3))
            end

            v2 = u686[a2]
        else
            u686[a2] = a2
            v2 = a2
        end

        if v1 == v2 then
            return false
        end

        u686[v2] = v1

        return true
    end

    for i2, k2 in ipairs(v20) do
        v6 = tonumber(k2.a.id) or 0
        v7 = tonumber(k2.b.id) or 0
        v11 = u686[v6]

        if v11 ~= nil then
            if v11 ~= v6 then
                u686[v6] = (find(v11))
            end

            v10 = u686[v6]
        else
            u686[v6] = v6
            v10 = v6
        end

        v12 = u686[v7]

        if v12 ~= nil then
            if v12 ~= v7 then
                u686[v7] = (find(v12))
            end

            v11 = u686[v7]
        else
            u686[v7] = v7
            v11 = v7
        end

        if v10 ~= v11 then
            u686[v11] = v10
            v9 = true
        else
            v9 = false
        end

        if v9 then
            v19[k2.key] = k2
        end
    end

    for k3, n in pairs(v19) do
        v1 = u197[k3]

        if not v1 then
            v20 = table.remove(u203)

            if not v20 then
                PerfDebug.Inc("MarkRenderer.BeamPoolMiss")

                v1 = LinkBeam:Clone()
            else
                PerfDebug.Inc("MarkRenderer.BeamPoolReuse")

                v1 = v20
            end

            v1.Name = "MarkBeam"
            v1.Attachment0 = n.attachmentA
            v1.Attachment1 = n.attachmentB
            v1.Parent = v8
            u197[k3] = v1
            u198 = u198 + 1
            v23 = v23 + 1
        else
            v1.Attachment0 = n.attachmentA
            v1.Attachment1 = n.attachmentB
            v1.Parent = v8
            v24 = v24 + 1
        end
    end

    for k4, m in pairs(u197) do
        if not v19[k4] then
            releaseLinkBeam(m)

            u197[k4] = nil
            u198 = math.max(0, u198 - 1)
            v25 = v25 + 1
        end
    end

    PerfDebug.Inc("MarkRenderer.RebuildBeams")
    PerfDebug.Inc("MarkRenderer.BeamCreated", v23)
    PerfDebug.Inc("MarkRenderer.BeamReused", v24)

    if v25 > 0 then
        PerfDebug.Inc("MarkRenderer.BeamDestroyed", v25)
    end

    PerfDebug.Sample("MarkRenderer.BeamCount", u198)
    PerfDebug.Sample("MarkRenderer.BeamCandidateEdges", v22)
    PerfDebug.Sample("MarkRenderer.BeamGroupSize", #v18)
    PerfDebug.Sample("MarkRenderer.BeamPairChecks", v21)
    PerfDebug.Time("MarkRenderer.RebuildBeams", v17)
end

function u283() -- Line: 627; upvalues: u199 (ref), u292 (ref)
    if u199 then
        return
    end

    u199 = true
    task.defer(function() -- Line: 632; upvalues: u199 (upval), u292 (upval)
        u199 = false
        u292()
    end)
end

local function createMarkModel(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 638
    -- upvalues: u108 (val), u163 (val), u100 (val), LocalPlayer (val), FestiveMark (val), u242 (val)
    -- upvalues: MarkTemplate (val), PerfDebug (val), createRing (val), playMarkCreateFx (val)
    local FestiveMark_2, v1
    local v2 = u108[a5] or u163
    local v3 = u100[a5] or "rbxassetid://0"
    local v4 = tonumber(a6)
    local v5 = true

    if a7 ~= true then
        v5 = LocalPlayer and v4 and LocalPlayer.UserId == v4
    end

    if a5 ~= "Festive Mark" then
        v1 = MarkTemplate
        FestiveMark_2 = u242.MarkTemplate
    else
        v1 = FestiveMark
        FestiveMark_2 = u242.FestiveMark
    end

    local v6 = v1:Clone()
    PerfDebug.Inc("MarkRenderer.ModelClone")

    v6.Name = "Mark_" .. a1
    v1 = CFrame.new(a2.X, a2.Y + FestiveMark_2, a2.Z)

    v6:PivotTo(v1)

    local Marks = workspace:FindFirstChild("Marks")

    if not Marks then
        Marks = Instance.new("Folder")
        Marks.Name = "Marks"
        Marks.Parent = workspace
    end

    v6.Parent = Marks
    local Sign = v6:FindFirstChild("Sign") or v6:FindFirstChild("Token")

    if Sign then
        local FrontDecal = Sign:FindFirstChild("FrontDecal")
        local BackDecal = Sign:FindFirstChild("BackDecal")

        if FrontDecal then
            FrontDecal.Texture = v3
            FrontDecal.Transparency = 0
        end

        if BackDecal then
            BackDecal.Texture = v3
            BackDecal.Transparency = 0
        end

        if Sign:IsA("BasePart") then
            Sign.Transparency = if not v5 then 0.55 else 0.3
        end
    end

    v3 = v6:FindFirstChild("Light")
    local Bulb = v3 and v3:FindFirstChild("Bulb") or v6:FindFirstChild("Light")

    if Bulb and Bulb:IsA("BasePart") then
        local Transparency = v5 and Bulb.Transparency or math.max(Bulb.Transparency, 0.35)
        Bulb.Transparency = Transparency
    end

    v3 = v5 and createRing(a2, a3, v2) or nil

    if v3 then
        PerfDebug.Inc("MarkRenderer.RingCreated")
    end

    v2 = {active = false, hidden = false, model = v6, token = Sign}
    v2.ring = v3 and v3.segments or {}
    v2.ringFx = v3
    v2.light = Bulb
    v2.pos = a2
    v2.radius = a3
    v2.id = a1
    v2.buffName = a5
    v2.mine = not not v5
    v2.ownerUserId = v4
    v2.shared = a7 == true
    v2.finalPivot = v1
    v2.expiresAt = (os.clock()) + math.max(0, (tonumber(a4)) or 0)
    v2.tweens = {}
    v2.fxConnections = {}

    playMarkCreateFx(v2, v1)

    return v2
end

local function setMarkActive(a1, a2)
    -- Line: 705
    -- upvalues: TweenService (val), u168 (val), u173 (val), PerfDebug (val), u153 (val), u148 (val)
    -- upvalues: setRingDecalTransparency (val)
    if a1.active == a2 then
        return
    end

    a1.active = a2

    if a1.token and a1.token:IsA("BasePart") then
        local v1 = if not a2 then
            if not a1.mine then 0.55 else 0.3
        else
            if not a1.mine then 0.45 else 0
        local token = a1.token

        TweenService:Create(
            token,
            a2 and u168 or u173,
            {Transparency = v1}
        ):Play()

        PerfDebug.Inc("MarkRenderer.TweenCreated")
    end

    if a1.light and a1.light:IsA("BasePart") and a1.mine then
        local MarkActiveGlow = a1.light:FindFirstChild("MarkActiveGlow")

        if not MarkActiveGlow then
            MarkActiveGlow = Instance.new("PointLight")
            MarkActiveGlow.Name = "MarkActiveGlow"
            MarkActiveGlow.Shadows = false
            MarkActiveGlow.Range = math.max(7, a1.light.Size.Magnitude * 3)
            MarkActiveGlow.Brightness = 1.35
            MarkActiveGlow.Parent = a1.light
        end

        local v2 = a2 and u153 or u148
        a1.light.Color = v2
        a1.light.Material = a2 and Enum.Material.Neon or Enum.Material.Plastic
        v2 = if not a2 then 0.5 else 0
        a1.light.Transparency = v2
        MarkActiveGlow.Color = u153
        MarkActiveGlow.Enabled = a2 == true
    end

    local _ipairs = ipairs
    local ring = a1.ring or {}

    for i, v in _ipairs(ring) do
        if v and v.Parent then
            setRingDecalTransparency(v, if not a2 then 0.75 else 0)
        end
    end
end

local function runMarkMaintenance()
    -- Line: 747
    -- upvalues: PerformanceVisibility (val), u201 (ref), u196 (val), applyMarkVisibility (val), u283 (ref)
    -- upvalues: destroyMark (val), PerfDebug (val), u198 (ref)
    local fxConnections, ring, tweens
    local v1 = os.clock()
    local v2 = workspace:GetAttribute("PerfDebugEnabled") == true
    local v3 = 0
    local v4 = 0
    local v5 = 0
    local v6 = 0
    local v7 = 0
    local v8 = 0
    local v9 = os.clock()
    local Marks = PerformanceVisibility.GetMode("Marks")

    if Marks ~= u201 then
        u201 = Marks

        for k, v in pairs(u196) do
            applyMarkVisibility(v)
        end

        u283()
    end

    local v10 = {}

    for k2, i in pairs(u196) do
        if v2 then
            v3 = v3 + 1

            if i.mine then
                v4 = v4 + 1
            end

            if i.hidden then
                v5 = v5 + 1
            end

            ring = i.ring or {}
            v6 = v6 + #ring
            tweens = i.tweens or {}
            v7 = v7 + #tweens
            fxConnections = i.fxConnections or {}
            v8 = v8 + #fxConnections
        end

        if i.expiresAt and i.expiresAt + 1 < v9 then
            table.insert(v10, k2)
        end
    end

    for i2, j in ipairs(v10) do
        destroyMark(j, true)
    end

    if v2 then
        PerfDebug.Sample("MarkRenderer.ActiveMarks", v3)
        PerfDebug.Sample("MarkRenderer.OwnedMarks", v4)
        PerfDebug.Sample("MarkRenderer.HiddenMarks", v5)
        PerfDebug.Sample("MarkRenderer.RingParts", v6)
        PerfDebug.Sample("MarkRenderer.LiveTweens", v7)
        PerfDebug.Sample("MarkRenderer.LiveConnections", v8)
        PerfDebug.Sample("MarkRenderer.BeamCount", u198)
    end

    PerfDebug.Time("MarkRenderer.Update", v1)
end

task.spawn(function() -- Line: 800; upvalues: runMarkMaintenance (val)
    while true do
        task.wait(0.25)
        runMarkMaintenance()
    end
end)

Events.ClientListen(
    "MarkSpawn",
    function(a1, a2, a3, a4, a5, a6, a7)
        -- Line: 811
        -- upvalues: PerfDebug (val), u196 (val), u200 (val), u283 (ref), stopTweensAndConnections (val)
        -- upvalues: cleanupRing (val), createMarkModel (val), u201 (ref), PerformanceVisibility (val)
        -- upvalues: applyMarkVisibility (val), setMarkActive (val)
        local v1
        PerfDebug.Inc("MarkRenderer.Event.Spawn")

        if u196[a1] then
            u200[a1] = nil
            v1 = u196[a1]

            if v1 and not v1.destroying then
                v1.destroying = true
                u196[a1] = nil

                PerfDebug.Inc("MarkRenderer.Destroy")
                u283()

                local model = v1.model

                if model then
                    stopTweensAndConnections(v1)
                    cleanupRing(v1)
                    model:Destroy()
                else
                    stopTweensAndConnections(v1)
                    cleanupRing(v1)
                end
            end
        end

        v1 = createMarkModel(a1, a2, a3, a4, a5, a6, a7)
        u196[a1] = v1
        u201 = PerformanceVisibility.GetMode("Marks")

        applyMarkVisibility(v1)

        if u200[a1] ~= nil then
            local v2 = u200[a1]
            u200[a1] = nil

            setMarkActive(v1, v2)
        end

        u283()
    end
)

Events.ClientListen(
    "MarkActivate",
    function(a1) -- Line: 828; upvalues: PerfDebug (val), u196 (val), setMarkActive (val), u200 (val)
        PerfDebug.Inc("MarkRenderer.Event.Activate")

        local v1 = u196[a1]

        if v1 then
            setMarkActive(v1, true)
            return
        end

        u200[a1] = true
    end
)

Events.ClientListen(
    "MarkDeactivate",
    function(a1) -- Line: 838; upvalues: PerfDebug (val), u196 (val), setMarkActive (val), u200 (val)
        PerfDebug.Inc("MarkRenderer.Event.Deactivate")

        local v1 = u196[a1]

        if v1 then
            setMarkActive(v1, false)
            return
        end

        u200[a1] = false
    end
)

Events.ClientListen(
    "MarkExtend",
    function(a1, a2) -- Line: 848; upvalues: PerfDebug (val), u196 (val)
        PerfDebug.Inc("MarkRenderer.Event.Extend")

        local v1 = u196[a1]

        if v1 then
            v1.expiresAt = (os.clock()) + math.max(0, (tonumber(a2)) or 0)
        end
    end
)

Events.ClientListen(
    "MarkDestroy",
    function(a1) -- Line: 856; upvalues: PerfDebug (val), destroyMark (val)
        PerfDebug.Inc("MarkRenderer.Event.Destroy")
        destroyMark(a1, true)
    end
)