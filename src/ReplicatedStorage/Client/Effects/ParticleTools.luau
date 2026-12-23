--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Client.Effects.ParticleTools
-- Decompile time: 21.91 ms

local u305
local u0 = {}
local Debris = game:GetService("Debris")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local WeldBetween = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Utils")):WaitForChild("WeldBetween"))
local MoneyLib = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Utils")):WaitForChild("Utils").MoneyLib)
local EconomyNumber = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Utils")):WaitForChild("Utils").EconomyNumber)
local PerfDebug = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("PerfDebug"))

PerfDebug.StartLoop()

local u96 = 0
local u97 = 0
local u104 = tonumber((workspace:GetAttribute("MaxFloatingTexts")))
local u111 = workspace:GetAttribute("PerfDiag_Text_NoAllFloatingText") == true
local u118 = workspace:GetAttribute("PerfDiag_Text_NoTextEffects") == true
local u125 = workspace:GetAttribute("PerfDiag_Text_NoPollenText") == true

;(workspace:GetAttributeChangedSignal("MaxFloatingTexts")):Connect(function() -- Line: 18; upvalues: u104 (ref)
    u104 = tonumber((workspace:GetAttribute("MaxFloatingTexts")))
end)

;(workspace:GetAttributeChangedSignal("PerfDiag_Text_NoAllFloatingText")):Connect(function()
    -- Line: 21
    -- upvalues: u111 (ref)
    u111 = workspace:GetAttribute("PerfDiag_Text_NoAllFloatingText") == true
end)

;(workspace:GetAttributeChangedSignal("PerfDiag_Text_NoTextEffects")):Connect(function()
    -- Line: 24
    -- upvalues: u118 (ref)
    u118 = workspace:GetAttribute("PerfDiag_Text_NoTextEffects") == true
end)

;(workspace:GetAttributeChangedSignal("PerfDiag_Text_NoPollenText")):Connect(function()
    -- Line: 27
    -- upvalues: u125 (ref)
    u125 = workspace:GetAttribute("PerfDiag_Text_NoPollenText") == true
end)

local function getMaxFloatingTexts() -- Line: 31; upvalues: u104 (ref)
    if u104 and u104 > 0 then
        return u104
    end

    return 90
end

local Part = Instance.new("Part")
Part.BrickColor = BrickColor.new("Bright red")
Part.FormFactor = "Custom"
Part.Material = "Neon"
Part.Transparency = 0.35
Part.Anchored = true
Part.CanCollide = false

local function getParticle(a1) -- Line: 44
    local Particles = (((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Effects")):WaitForChild("Particles")
    return Particles and Particles:FindFirstChild(a1)
end

local Particles_2 = (((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Effects")):WaitForChild("Particles")
local u235 = Particles_2

if u235 then
    u235 = Particles_2:FindFirstChild("HoneyBeam")
end

local Particles_3 = (((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Effects")):WaitForChild("Particles")
local u278 = Particles_3

if u278 then
    u278 = Particles_3:FindFirstChild("HoneyBeamShiny")
end

if not u235 then
    u235 = Instance.new("Beam")
    local new = ColorSequence.new
    local v1 = {
        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 210, 60)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 180, 30)),
        (ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 210, 60))),
    }
    u235.Color = new(v1)
    u235.Transparency = NumberSequence.new(0.25)
    u235.Width0 = 0.25
    u235.Width1 = 0.12
    u235.LightEmission = 0.8
    u235.LightInfluence = 0.2
    u235.Segments = 12
    u235.FaceCamera = true
end

if not u278 then
    u278 = u235:Clone()
    u278.LightEmission = 1
    u278.Width0 = 0.3
    u278.Width1 = 0.15
end

local function createFallbackTextBubble() -- Line: 75
    local BillboardGui = Instance.new("BillboardGui")
    BillboardGui.Name = "TextBubble"
    BillboardGui.Size = UDim2.new(16, 0, 8, 0)
    BillboardGui.LightInfluence = 0
    BillboardGui.MaxDistance = 250
    local TextLabel = Instance.new("TextLabel")
    TextLabel.Name = "TextLabel"
    TextLabel.BackgroundTransparency = 1
    TextLabel.Size = UDim2.new(1, 0, 1, 0)
    TextLabel.Font = Enum.Font.SourceSansBold
    TextLabel.Text = ""
    TextLabel.TextColor3 = Color3.new(1, 1, 1)
    TextLabel.TextScaled = true
    TextLabel.TextStrokeTransparency = 0.25
    TextLabel.Parent = BillboardGui

    return BillboardGui
end

local u285 = (function() -- Line: 96; upvalues: createFallbackTextBubble (val)
    local v1
    local TextRoot = game.Workspace:FindFirstChild("TextRoot")

    if TextRoot then
        return TextRoot
    end

    local TextRoot_2 = script:FindFirstChild("TextRoot")

    if TextRoot_2 and TextRoot_2:IsA("BasePart") then
        v1 = TextRoot_2:Clone()
        v1.Name = "TextRoot"
        v1.Anchored = true
        v1.CanCollide = false
        v1.CanTouch = false
        v1.CanQuery = false
        v1.Transparency = 1
        v1.Parent = game.Workspace

        return v1
    end

    v1 = Instance.new("Part")
    v1.Name = "TextRoot"
    v1.Anchored = true
    v1.CanCollide = false
    v1.CanTouch = false
    v1.CanQuery = false
    v1.Transparency = 1
    v1.Size = Vector3.new(1, 1, 1)
    v1.Parent = game.Workspace
    createFallbackTextBubble().Parent = v1

    return v1
end)()

if not u285:FindFirstChild("TextBubble") then
    u305 = createFallbackTextBubble()
else
    u305 = u285.TextBubble:Clone()

    if not u305 then
        u305 = createFallbackTextBubble()
    end
end

local TextLabel = u305:FindFirstChild("TextLabel")

if not TextLabel then
    u305 = createFallbackTextBubble()
    TextLabel = u305:FindFirstChild("TextLabel")
end

local u311 = {}
u311.AlwaysOnTop = u305.AlwaysOnTop
u311.Size = u305.Size
u311.LightInfluence = u305.LightInfluence
u311.MaxDistance = u305.MaxDistance
u311.LabelBackgroundTransparency = TextLabel.BackgroundTransparency
u311.LabelSize = TextLabel.Size
u311.LabelPosition = TextLabel.Position
u311.LabelRotation = TextLabel.Rotation
u311.LabelTextColor3 = TextLabel.TextColor3
u311.LabelTextStrokeColor3 = TextLabel.TextStrokeColor3
u311.LabelTextStrokeTransparency = TextLabel.TextStrokeTransparency
u311.LabelTextTransparency = TextLabel.TextTransparency
u311.LabelFont = TextLabel.Font
u311.LabelTextScaled = TextLabel.TextScaled
local u328 = {}
local u329 = nil
local u330 = {}
local u334 = setmetatable(
    {},
    {__mode = "k"}
)
local u338 = setmetatable(
    {},
    {__mode = "k"}
)

local function getFloatingTextScale(a1) -- Line: 160
    local FloatingTextScale = a1:FindFirstChild("FloatingTextScale")

    if FloatingTextScale and not FloatingTextScale:IsA("UIScale") then
        FloatingTextScale:Destroy()

        FloatingTextScale = nil
    end

    if not FloatingTextScale then
        FloatingTextScale = Instance.new("UIScale")
        FloatingTextScale.Name = "FloatingTextScale"
        FloatingTextScale.Parent = a1
    end

    return FloatingTextScale
end

local function resetFloatingText(a1)
    -- Line: 174
    -- upvalues: u311 (val), u334 (val), u338 (val), getFloatingTextScale (val), u330 (val)
    if a1.Parent ~= nil then
        a1.Parent = nil
    end

    if a1.AlwaysOnTop ~= u311.AlwaysOnTop then
        a1.AlwaysOnTop = u311.AlwaysOnTop
    end

    if not a1.Enabled then
        a1.Enabled = true
    end

    if a1.StudsOffsetWorldSpace ~= Vector3.new(0, 0, 0) then
        a1.StudsOffsetWorldSpace = Vector3.new(0, 0, 0)
    end

    if a1.Size ~= u311.Size then
        a1.Size = u311.Size
    end

    if a1.LightInfluence ~= u311.LightInfluence then
        a1.LightInfluence = u311.LightInfluence
    end

    if a1.MaxDistance ~= u311.MaxDistance then
        a1.MaxDistance = u311.MaxDistance
    end

    u334[a1] = nil
    u338[a1] = nil
    local TextLabel = a1:FindFirstChild("TextLabel")

    if TextLabel then
        local v1 = getFloatingTextScale(TextLabel)

        if v1.Scale ~= 1 then
            v1.Scale = 1
        end

        u330[TextLabel] = nil

        if TextLabel.Text ~= "" then
            TextLabel.Text = ""
        end

        if not TextLabel.Visible then
            TextLabel.Visible = true
        end

        if TextLabel.BackgroundTransparency ~= u311.LabelBackgroundTransparency then
            TextLabel.BackgroundTransparency = u311.LabelBackgroundTransparency
        end

        if TextLabel.Size ~= u311.LabelSize then
            TextLabel.Size = u311.LabelSize
        end

        if TextLabel.Position ~= u311.LabelPosition then
            TextLabel.Position = u311.LabelPosition
        end

        if TextLabel.Rotation ~= u311.LabelRotation then
            TextLabel.Rotation = u311.LabelRotation
        end

        if TextLabel.TextColor3 ~= u311.LabelTextColor3 then
            TextLabel.TextColor3 = u311.LabelTextColor3
        end

        if TextLabel.TextStrokeColor3 ~= u311.LabelTextStrokeColor3 then
            TextLabel.TextStrokeColor3 = u311.LabelTextStrokeColor3
        end

        if TextLabel.TextStrokeTransparency ~= u311.LabelTextStrokeTransparency then
            TextLabel.TextStrokeTransparency = u311.LabelTextStrokeTransparency
        end

        if TextLabel.TextTransparency ~= u311.LabelTextTransparency then
            TextLabel.TextTransparency = u311.LabelTextTransparency
        end

        if TextLabel.Font ~= u311.LabelFont then
            TextLabel.Font = u311.LabelFont
        end

        if TextLabel.TextScaled ~= u311.LabelTextScaled then
            TextLabel.TextScaled = u311.LabelTextScaled
        end
    end
end

local function cloneFloatingText()
    -- Line: 205
    -- upvalues: u305 (ref), createFallbackTextBubble (val), resetFloatingText (val), PerfDebug (val)
    local success, err = pcall(function() -- Line: 206; upvalues: u305 (upval)
        return u305:Clone()
    end)

    if not success or not err then
        err = createFallbackTextBubble()
    end

    resetFloatingText(err)
    PerfDebug.Inc("ParticleTools.TextClone")

    return err
end

local function acquireFloatingText()
    -- Line: 217
    -- upvalues: u328 (val), resetFloatingText (val), PerfDebug (val), cloneFloatingText (val)
    local u18 = table.remove(u328)

    while u18 do
        if pcall(function() -- Line: 220; upvalues: resetFloatingText (upval), u18 (ref)
            resetFloatingText(u18)
        end) then
            PerfDebug.Inc("ParticleTools.TextPoolReuse")
            return u18
        end

        PerfDebug.Inc("ParticleTools.TextPoolDiscardDestroyed")

        u18 = table.remove(u328)
    end

    PerfDebug.Inc("ParticleTools.TextPoolMiss")

    return (cloneFloatingText())
end

local function mountFloatingText(a1, a2)
    -- Line: 234
    -- upvalues: PerfDebug (val), u329 (ref), cloneFloatingText (val), u338 (val), u96 (ref)
    local success, err = pcall(function() -- Line: 235; upvalues: a1 (val), a2 (val)
        a1.Parent = a2
    end)

    if success then
        return a1
    end

    PerfDebug.Inc("ParticleTools.TextMountDiscardLocked")
    u329(a1)

    local u15 = cloneFloatingText()
    u338[u15] = true
    u96 = u96 + 1

    PerfDebug.Sample("ParticleTools.ActiveTexts", u96)

    local success_2, err_2 = pcall(function() -- Line: 250; upvalues: u15 (val), a2 (val)
        u15.Parent = a2
    end)

    if success_2 then
        return u15
    end

    u329(u15)
    warn("[ParticleTools] Failed to mount floating text:", err_2 or err)

    return nil
end

function u329(a1) -- Line: 262; upvalues: u338 (val), u96 (ref), PerfDebug (val), u334 (val), u330 (val), u328 (val)
    if not a1 then
        return
    end

    if u338[a1] then
        u338[a1] = nil
        u96 = math.max(0, u96 - 1)

        PerfDebug.Sample("ParticleTools.ActiveTexts", u96)
    end

    if not pcall(function() -- Line: 272; upvalues: a1 (val), u334 (upval), u330 (upval)
            if a1.Parent ~= nil then
                a1.Parent = nil
            end

            u334[a1] = nil
            local TextLabel = a1:FindFirstChild("TextLabel")

            if TextLabel then
                u330[TextLabel] = nil
            end
        end)
        or not (#u328 < 160) then
        a1:Destroy()
        PerfDebug.Inc("ParticleTools.TextDestroy")
    else
        table.insert(u328, a1)
        PerfDebug.Inc("ParticleTools.TextRelease")
    end

    PerfDebug.Sample("ParticleTools.TextPoolSize", #u328)
end

local u366 = {}
local u367 = {}
local u368 = nil

local function recycleFloatingTextAnimation(a1) -- Line: 296; upvalues: u367 (val)
    a1.Gui = nil
    a1.Label = nil
    a1.TextSerial = nil
    a1.ScaleObject = nil
    a1.StartScale = nil
    a1.GoalScale = nil
    a1.StartTime = nil
    a1.Duration = nil
    a1.Effects = nil
    a1.CleanupCallback = nil

    table.insert(u367, a1)
end

local function finishFloatingTextAnimation(a1) -- Line: 310; upvalues: u334 (val), u0 (val), u329 (ref), u367 (val)
    local Gui = a1.Gui
    local Label = a1.Label
    local v1 = Gui and u334[Gui] == a1.TextSerial

    if v1 and a1.Effects then
        for i, v in ipairs(a1.Effects) do
            u0.RemoveTextEffect(Label, v)
        end
    end

    if v1 then
        u329(Gui)
    end

    local CleanupCallback = a1.CleanupCallback
    a1.Gui = nil
    a1.Label = nil
    a1.TextSerial = nil
    a1.ScaleObject = nil
    a1.StartScale = nil
    a1.GoalScale = nil
    a1.StartTime = nil
    a1.Duration = nil
    a1.Effects = nil
    a1.CleanupCallback = nil

    table.insert(u367, a1)

    if CleanupCallback then
        local success, err = pcall(CleanupCallback, Gui)

        if not success then
            warn("[ParticleTools] Floating text group cleanup failed:", err)
        end
    end
end

local function removeFloatingTextAnimation(a1) -- Line: 333; upvalues: u366 (val), finishFloatingTextAnimation (val)
    local v1 = #u366
    local v2 = u366[a1]
    u366[a1] = u366[v1]
    u366[v1] = nil

    finishFloatingTextAnimation(v2)
end

local function updateFloatingTextAnimations()
    -- Line: 341
    -- upvalues: u366 (val), u334 (val), finishFloatingTextAnimation (val), TweenService (val), PerfDebug (val)
    -- upvalues: u368 (ref)
    local Gui, Label, ScaleObject, Value, v1, v2, v3, v4
    local v5 = os.clock()

    for i = #u366, 1, -1 do
        v2 = u366[i]
        Gui = v2.Gui
        Label = v2.Label
        ScaleObject = v2.ScaleObject

        if not Gui or not Label or not ScaleObject or ScaleObject.Parent ~= Label then
            v3 = #u366
            v4 = u366[i]
            u366[i] = u366[v3]
            u366[v3] = nil

            finishFloatingTextAnimation(v4)
        else
            v3 = u334[Gui]

            if v3 == v2.TextSerial then
                v3 = math.clamp((v5 - v2.StartTime) / v2.Duration, 0, 1)
                Value = TweenService:GetValue(v3, Enum.EasingStyle.Back, Enum.EasingDirection.In)
                ScaleObject.Scale = v2.StartScale + (v2.GoalScale - v2.StartScale) * Value

                if v3 >= 1 then
                    v4 = #u366
                    v1 = u366[i]
                    u366[i] = u366[v4]
                    u366[v4] = nil

                    finishFloatingTextAnimation(v1)
                end
            else
                v3 = #u366
                v4 = u366[i]
                u366[i] = u366[v3]
                u366[v3] = nil

                finishFloatingTextAnimation(v4)
            end
        end
    end

    PerfDebug.Sample("ParticleTools.ActiveTextAnimations", #u366)

    if #u366 == 0 and u368 then
        v5 = u368
        u368 = nil

        v5:Disconnect()
    end
end

local function startFloatingTextAnimation(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 368
    -- upvalues: getFloatingTextScale (val), u367 (val), u366 (val), PerfDebug (val), u368 (ref), RunService (val)
    -- upvalues: updateFloatingTextAnimations (val)
    local v1 = getFloatingTextScale(a2)
    local v2 = table.remove(u367) or {}
    v2.Gui = a1
    v2.Label = a2
    v2.TextSerial = a3
    v2.ScaleObject = v1
    v2.StartScale = v1.Scale
    v2.GoalScale = a5
    v2.StartTime = os.clock()
    v2.Duration = math.max(0.001, (tonumber(a4)) or 1)
    v2.Effects = a6
    v2.CleanupCallback = a7

    table.insert(u366, v2)
    PerfDebug.Sample("ParticleTools.ActiveTextAnimations", #u366)

    if not u368 then
        u368 = RunService.Heartbeat:Connect(updateFloatingTextAnimations)
    end
end

local function getParticlesFolder() -- Line: 389
    local Particles = game.Workspace:FindFirstChild("Particles")

    if not Particles then
        Particles = Instance.new("Folder")
        Particles.Name = "Particles"
        Particles.Parent = game.Workspace
    end

    return Particles
end

local Particles = game.Workspace:FindFirstChild("Particles")

if not Particles then
    Particles = Instance.new("Folder")
    Particles.Name = "Particles"
    Particles.Parent = game.Workspace
end

local u418 = {}
local u419 = 0

local function acquireFloatingTextAnchor(a1)
    -- Line: 403
    -- upvalues: u418 (val), PerfDebug (val), u419 (ref), Particles (ref)
    local u24 = table.remove(u418)

    while u24 do
        if pcall(function() -- Line: 406; upvalues: u24 (ref)
            u24.Parent = nil
        end) then
            break
        end

        PerfDebug.Inc("ParticleTools.TextAnchorPoolDiscardDestroyed")

        u24 = table.remove(u418)
    end

    if not u24 then
        u24 = Instance.new("Part")
        u24.Name = "FloatingTextAnchor"
        u24.Transparency = 1
        u24.Anchored = true
        u24.CanCollide = false
        u24.CanTouch = false
        u24.CanQuery = false

        PerfDebug.Inc("ParticleTools.TextAnchorClone")
        PerfDebug.Inc("ParticleTools.TextAnchorPoolMiss")
    else
        PerfDebug.Inc("ParticleTools.TextAnchorPoolReuse")
    end

    u419 = u419 + 1
    u24:SetAttribute("FloatingTextAnchorSerial", u419)

    u24.Size = Vector3.new(0.5, 0.5, 0.5)
    u24.Transparency = 1
    u24.Anchored = true
    u24.CanCollide = false
    u24.CanTouch = false
    u24.CanQuery = false
    u24.Position = a1
    u24.Parent = Particles

    return u24, u419
end

local function releaseFloatingTextAnchor(a1, a2) -- Line: 441; upvalues: u418 (val), PerfDebug (val)
    if not a1 then
        return
    end

    if a2 ~= nil and a1:GetAttribute("FloatingTextAnchorSerial") ~= a2 then
        return
    end

    a1:SetAttribute("FloatingTextAnchorSerial", nil)

    if not pcall(function() -- Line: 449; upvalues: a1 (val)
            a1.Parent = nil
        end)
        or not (#u418 < 80) then
        a1:Destroy()
        PerfDebug.Inc("ParticleTools.TextAnchorDestroy")
    else
        table.insert(u418, a1)
        PerfDebug.Inc("ParticleTools.TextAnchorRelease")
    end

    PerfDebug.Sample("ParticleTools.TextAnchorPoolSize", #u418)
end

local u424 = {}
u424.Crit = {
    Color = Color3.fromRGB(40, 255, 9),
    EntryFormat = function(a1) -- Line: 465
        return a1.TextColor3
    end,
    Update = function(a1) -- Line: 468; upvalues: u424 (val)
        local v1 = tick()
        local v2 = math.sin(v1 * 25) * 15
        v1 = math.sin(v1 * 40) * 0.5

        for k, v in pairs(a1) do
            k.TextColor3 = v:lerp(u424.Crit.Color, v1)
            k.Rotation = v2
        end
    end,
}
u424.Shimmer = {
    Color = Color3.fromRGB(253, 242, 208),
    EntryFormat = function(a1) -- Line: 483
        return {Color = a1.TextColor3, Start = tick()}
    end,
    Update = function(a1) -- Line: 489; upvalues: u424 (val)
        local v1

        for k, v in pairs(a1) do
            v1 = math.sin(((tick()) - v.Start) * 9)
            k.TextColor3 = v.Color:lerp(u424.Shimmer.Color, v1)
        end
    end,
}
u424.SuperCrit = {
    Color = Color3.fromRGB(181, 61, 255),
    StrokeColor = Color3.fromRGB(150, 75, 255),
    EntryFormat = function(a1, a2, a3, a4, a5) -- Line: 501; upvalues: u334 (val), u424 (val), u0 (val), u330 (val), u329 (ref)
        local u5 = {C = a1.TextColor3}
        local Position = a1.Position
        local Size = a1.Size
        local u10 = u334[a3]
        a1.Text = a1.Text .. "!"
        a1.Position = UDim2.new(Position.X.Scale - 1.75, Position.X.Offset, Position.Y.Scale - 2.25, Position.Y.Offset)
        a1.Size = UDim2.new(Size.X.Scale * 2, Size.X.Offset * 2, Size.Y.Scale * 2, Size.Y.Offset * 2)
        local u50 = UDim2.new(Position.X.Scale, Position.X.Offset, Position.Y.Scale - 1, Position.Y.Offset)
        a1.TextColor3 = u424.SuperCrit.Color
        a1.TextStrokeColor3 = u424.SuperCrit.StrokeColor
        local u57 = nil
        local u58 = nil
        local u59 = nil
        local u60 = nil
        local u61 = false

        local function cleanupSuperCrit()
            -- Line: 521
            -- upvalues: u61 (ref), u58 (ref), u60 (ref), u57 (ref), u59 (ref), u334 (upval), a3 (val), u10 (val)
            -- upvalues: a5 (val), u0 (upval), u330 (upval), a1 (val), u329 (upval), a4 (val)
            if u61 then
                return
            end

            u61 = true

            if u58 then
                u58:Disconnect()

                u58 = nil
            end

            if u60 then
                u60:Disconnect()

                u60 = nil
            end

            if u57 then
                u57:Destroy()

                u57 = nil
            end

            if u59 then
                u59:Destroy()

                u59 = nil
            end

            if u334[a3] == u10 then
                if a5 then
                    for i, v in ipairs(a5) do
                        u0.RemoveTextEffect(a3.TextLabel, v)
                    end
                end

                u330[a1] = nil
                u329(a3)
            end

            if a4 then
                local success, err = pcall(a4, a3)

                if not success then
                    warn("[ParticleTools] Floating text group cleanup failed:", err)
                end
            end
        end

        u57 = (game:GetService("TweenService")):Create(
            a1,
            TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
            {Size = Size, Position = Position}
        )
        u58 = (u57.Completed:Connect(function(a1_2)
            -- Line: 566
            -- upvalues: u58 (ref), u57 (ref), cleanupSuperCrit (val), a2 (val), u61 (ref), u334 (upval), a3 (val)
            -- upvalues: u10 (val), u5 (val), a1 (val), u424 (upval), u59 (ref), u50 (val), u60 (ref)
            if u58 then
                u58:Disconnect()

                u58 = nil
            end

            if u57 then
                u57:Destroy()

                u57 = nil
            end

            if a1_2 ~= Enum.PlaybackState.Completed then
                cleanupSuperCrit()
                return
            end

            task.delay(
                math.max(0, a2 - 0.35),
                function()
                    -- Line: 580
                    -- upvalues: u61 (upval), u334 (upval), a3 (upval), u10 (upval), cleanupSuperCrit (upval)
                    -- upvalues: u5 (upval), a1 (upval), u424 (upval), u59 (upval), u50 (upval), u60 (upval)
                    if not u61 and u334[a3] == u10 then
                        u5.Fade = tick()
                        a1.TextColor3 = u424.SuperCrit.Color
                        u59 = (game:GetService("TweenService")):Create(
                            a1,
                            TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.In),
                            {
                                Size = UDim2.new(0.25 * a1.Size.X.Scale, 0, 0.25 * a1.Size.Y.Scale, 0),
                                Position = u50,
                            }
                        )
                        local v1 = cleanupSuperCrit
                        u60 = u59.Completed:Connect(v1)

                        u59:Play()

                        return
                    end

                    cleanupSuperCrit()
                end
            )
        end))

        u57:Play()
        task.delay(math.max(0.5, a2 + 0.75), cleanupSuperCrit)

        u330[a1] = true

        return u5
    end,
    HoneyColor = Color3.fromRGB(255, 186, 75),
    HoneyBorderColor = Color3.fromRGB(188, 114, 48),
    Update = function(a1) -- Line: 607; upvalues: u424 (val)
        local v1 = tick()
        local v2 = math.sin(v1 * 15) * 20
        local v3 = math.sin(v1 * 6)
        local v4 = 1 - v3 * v3
        v3 = 1 - math.pow(math.sin(v1 * 10), 1.25)
        v1 = u424.SuperCrit.StrokeColor:Lerp(Color3.fromRGB(84, 42, 152), v3)

        for k, v in pairs(a1) do
            if not v.Fade then
                k.TextColor3 = v.C:lerp(u424.SuperCrit.Color, v4)
            end

            k.TextStrokeColor3 = v1
            k.Rotation = v2
        end
    end,
}
local u468 = {}

for k, v in pairs(u424) do
    u468[k] = {}
end

local u481 = 0

function u0.ApplyTextEffect(a1, a2, a3, a4, a5, a6) -- Line: 633; upvalues: u424 (val), u468 (val), u481 (ref)
    if a1 and u424[a2] then
        if u468[a2][a1] == nil then
            u481 = u481 + 1
        end

        local v1 = u468[a2]
        v1[a1] = (u424[a2].EntryFormat(a1, a3, a4, a5, a6))
    end
end

function u0.RemoveTextEffect(a1, a2) -- Line: 641; upvalues: u468 (val), u481 (ref)
    if u468[a2] and u468[a2][a1] ~= nil then
        local v1 = u468[a2]
        v1[a1] = nil
        u481 = math.max(0, u481 - 1)
    end
end

function u0.GetActiveFloatingTextCount() -- Line: 648; upvalues: u96 (ref)
    return u96
end

function u0.GetActiveTextEffectCount() -- Line: 651; upvalues: u481 (ref)
    return u481
end

function u0.GetActiveTextAnimationCount() -- Line: 654; upvalues: u366 (val)
    return #u366
end

function u0.HasActiveTextEffects() -- Line: 657; upvalues: u481 (ref)
    return u481 > 0
end

function u0.UpdateTextEffects() -- Line: 660; upvalues: u481 (ref), u424 (val), u468 (val)
    local v1

    if u481 <= 0 then
        return
    end

    for k, v in pairs(u424) do
        v1 = u468[k]
        v.Update(v1)
    end
end

function u0.Update() -- Line: 670; upvalues: PerfDebug (val), u96 (ref), u481 (ref), u0 (val)
    PerfDebug.Sample("ParticleTools.ActiveTexts", u96)
    PerfDebug.Sample("ParticleTools.ActiveTextEffects", u481)
    u0.UpdateTextEffects()
end

function u0.MakeBeam(a1, a2, a3, a4, a5, a6, a7) -- Line: 676; upvalues: Part (val), Particles (ref), Debris (val)
    local v1 = Part:Clone()
    v1.Parent = Particles

    if a4 then
        v1.Color = a4
    end

    local v2 = a7 or 0.3
    local magnitude = (a2 - a3).magnitude
    v1.Size = Vector3.new(v2, v2, magnitude)
    v1.CFrame = (CFrame.new(a2, a3)) * CFrame.new(0, 0, -magnitude / 2)

    if a6 then
        v1.Material = a6
    end

    Debris:AddItem(v1, a5 or 0.1)

    return v1
end

local u500 = -1
local u501 = 0

function u0.MakeSmokePuff(a1, a2, a3)
    -- Line: 695
    -- upvalues: WeldBetween (val), Particles (ref), u500 (ref), u501 (ref)
    local Silent
    local v1 = script:FindFirstChild("Smoke Puff")

    if not v1 then
        return
    end

    local v2 = v1:Clone()
    v2.Position = a2

    if not a3 then
        Silent = false
    else
        Silent = a3.Silent

        if a3.Scale then
            v1 = v2:FindFirstChild("Smoke")

            if v1 then
                local Time, new, v3
                local v4 = {}

                for i, v in ipairs(v1.Size.Keypoints) do
                    new = NumberSequenceKeypoint.new
                    Time = v.Time
                    v3 = v.Value * a3.Scale
                    v4[i] = (new(Time, v3, v.Envelope * a3.Scale))
                end

                v1.Size = NumberSequence.new(v4)
            end
        end

        if a3.Lifetime then
            local Lifetime = v2:FindFirstChild("Lifetime")

            if Lifetime then
                Lifetime.Value = a3.Lifetime
            end
        end

        if a3.Rate then
            local Smoke = v2:FindFirstChild("Smoke")

            if Smoke then
                Smoke.Rate = a3.Rate
            end
        end

        if a3.Part then
            v2.Anchored = false
            WeldBetween(v2, a3.Part)
        end

        if a3.LockedToPart then
            local Smoke_2 = v2:FindFirstChild("Smoke")

            if Smoke_2 then
                Smoke_2.LockedToPart = a3.LockedToPart
            end
        end
    end

    v2.Parent = Particles

    if not Silent then
        local Sound = v2:FindFirstChild("Sound")

        if Sound then
            local v5 = math.floor((tick()) * 10)

            if not (u500 < v5) then
                u501 = u501 + 1
            else
                u500 = v5
                u501 = 1
            end

            Sound.Volume = 2 / u501
            Sound.PlaybackSpeed = 0.5 + math.random() * 0.1

            Sound:Play()
        end
    end

    return v2
end

function u0.MakeExplosion(a1, a2, a3) -- Line: 753; upvalues: Particles (ref)
    local Explosion = Instance.new("Explosion")
    Explosion.BlastRadius = a3 or 12
    Explosion.ExplosionType = Enum.ExplosionType.NoCraters
    Explosion.BlastPressure = 0
    Explosion.Position = a2
    Explosion.Parent = Particles
end

function u0.MakeHoneyStream(a1, a2, a3, a4) -- Line: 762; upvalues: u278 (ref), u235 (ref)
    if a2 and a3 then
        local v1

        for i, v in ipairs(a2:GetChildren()) do
            if v.Name == "HoneyBeam" then
                v:Destroy()
            end
        end

        if not a4 then
            if not u235 then
                return
            end

            v1 = u235:Clone()
            v1.Parent = a2
            v1.Attachment0 = a2
            v1.Attachment1 = a3

            return v1
        end

        if not u278 then
            return
        end

        v1 = u278:Clone()
        v1.Name = "HoneyBeam"
        v1.Parent = a2
        v1.Attachment0 = a2
        v1.Attachment1 = a3

        return v1
    end
end

function u0.MakeShockwave(a1, a2, a3, a4, a5, a6, a7, a8) -- Line: 785; upvalues: Particles (ref)
    local v1 = a5 or 4
    local Shockwave = a6 or script:FindFirstChild("Shockwave")

    if not Shockwave then
        return
    end

    local v2 = Shockwave:Clone()
    local v3 = a7 or Vector3.new(0.01, a4, 0.01)
    local v4 = if a8 then a8 else Vector3.new(a3, a4 * 0.3, a3)
    v2.Size = v3
    v2.Position = a2
    v2.Parent = Particles
    v3 = TweenInfo.new(v1, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)

    ;(game:GetService("TweenService")):Create(
        v2,
        v3,
        {Size = v4, Transparency = 1}
    ):Play()

    ;(game:GetService("Debris")):AddItem(v2, v1)

    return v2
end

function u0.MakeGust(a1, a2, a3, a4) -- Line: 807; upvalues: Particles (ref)
    local Gust = script:FindFirstChild("Gust")

    if not Gust then
        return
    end

    local v1 = Gust:Clone()
    v1.CFrame = CFrame.new(a2, a3)
    v1.Parent = Particles
    local v2 = (((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Effects")):WaitForChild("SoundTools")

    if v2 then
        local GustSound = script:FindFirstChild("GustSound")

        if GustSound then
            (require(v2)).Play(GustSound:Clone(), a2, 4)
        end
    end

    ;(game:GetService("TweenService")):Create(
        v1,
        TweenInfo.new(a4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
        {Position = a3}
    ):Play()

    ;(game:GetService("Debris")):AddItem(v1, a4 + 2)
end

function u0.MakeOilGlob(a1, a2, a3, a4) -- Line: 826; upvalues: Particles (ref), Debris (val)
    local OilGlob = script:FindFirstChild("OilGlob")

    if not OilGlob then
        return
    end

    local v1 = OilGlob:Clone()
    v1.CFrame = CFrame.new(a2, a3)
    v1.Parent = Particles

    ;(game:GetService("TweenService")):Create(
        v1,
        TweenInfo.new(a4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
        {Position = a3}
    ):Play()

    Debris:AddItem(v1, a4 + 1)
end

function u0.MakeGlichTrail(a1, a2, a3, a4, a5) -- Line: 838; upvalues: Debris (val)
    if not a5
        and not require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Effects")):WaitForChild("GlitchFX")).IsEnabled() then
        return
    end

    local GlitchTrail = script:FindFirstChild("GlitchTrail")

    if not GlitchTrail then
        return
    end

    local v1 = GlitchTrail:Clone()
    v1.CFrame = CFrame.new(a2, a3)
    local v2 = workspace:FindFirstChild("GlitchParticlesFolder")

    if not v2 then
        v1.Parent = game.Workspace
    else
        v1.Parent = v2
    end

    ;(game:GetService("TweenService")):Create(
        v1,
        TweenInfo.new(a4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
        {Position = a3}
    ):Play()

    Debris:AddItem(v1, a4 + 1)
end

function u0.MakeHoneyGlob(a1, a2, a3, a4, a5, a6) -- Line: 857; upvalues: Particles (ref), Debris (val)
    local HoneyGlob = script:FindFirstChild("HoneyGlob")

    if not HoneyGlob then
        return
    end

    local v1 = HoneyGlob:Clone()
    v1.CFrame = CFrame.new(a2, a3)
    v1.Parent = Particles
    local v2 = v1:FindFirstChild("TrailAttach1")
    local ColoredTrail = v2 and v2:FindFirstChild("ColoredTrail")

    if ColoredTrail then
        if a5 then
            ColoredTrail.Color = a5
        end

        if a6 then
            ColoredTrail.Lifetime = a6
        end
    end

    ;(game:GetService("TweenService")):Create(
        v1,
        TweenInfo.new(a4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
        {Position = a3}
    ):Play()

    Debris:AddItem(v1, a4 + 1)
end

local u547 = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(251, 255, 34)),
    ColorSequenceKeypoint.new(0.33333, Color3.fromRGB(57, 146, 255)),
    ColorSequenceKeypoint.new(0.66666, Color3.fromRGB(232, 52, 55)),
    (ColorSequenceKeypoint.new(1, Color3.fromRGB(251, 255, 34))),
})
local u566 = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(251, 255, 34)),
    (ColorSequenceKeypoint.new(1, Color3.fromRGB(251, 255, 34))),
})

function u0.MakeStickerGlob(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 894
    -- upvalues: Particles (ref), u566 (val), u547 (val), Debris (val)
    local v1 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("ClientStatTools")).GetSetting("HideGlitchFX", false)
    local StickerGlobReducedStrobing = v1 and script:FindFirstChild("StickerGlobReducedStrobing")
        or script:FindFirstChild("StickerGlob")

    if not StickerGlobReducedStrobing then
        return
    end

    local u43 = StickerGlobReducedStrobing:Clone()
    u43.CFrame = CFrame.new(a2, a3)
    u43.Parent = Particles

    if not a5 then
        a5 = if not v1 then u547 else u566
    end

    local v2 = u43:FindFirstChild("TrailAttach1")
    v1 = v2 and v2:FindFirstChild("ColoredTrail")

    if v1 then
        v1.Color = a5

        if a6 then
            v1.Lifetime = a6
        end
    end

    v2 = u43:FindFirstChild("Sound")

    if v2 then
        v2:Play()
    end

    ;(game:GetService("TweenService")):Create(
        u43,
        TweenInfo.new(a4, Enum.EasingStyle.Linear, Enum.EasingDirection.Out),
        {Position = a3}
    ):Play()

    task.spawn(function() -- Line: 926; upvalues: a4 (val), u43 (val)
        wait(a4)

        if u43 and u43.Parent then
            for i, v in ipairs(u43:GetChildren()) do
                if v:IsA("ParticleEmitter") then
                    v.Rate = 0
                end
            end
        end
    end)

    Debris:AddItem(u43, a4 + 8)
end

function u0.MakeText(a1, a2, a3, a4, a5, a6, a7, a8, a9)
    -- Line: 938
    -- upvalues: u111 (ref), PerfDebug (val), u96 (ref), u104 (ref), acquireFloatingText (val), u97 (ref), u334 (val)
    -- upvalues: u338 (val), u285 (val), mountFloatingText (val), TextLabel (ref), u118 (ref), u0 (val), u330 (val)
    -- upvalues: startFloatingTextAnimation (val)
    if u111 then
        PerfDebug.Inc("ParticleTools.Toggle.NoAllFloatingText")
        return nil
    end

    local v1 = PerfDebug.IsEnabled() and os.clock() or nil
    PerfDebug.Inc("ParticleTools.MakeText")

    local v2 = u96

    if (if not u104 then 90 else if not (u104 > 0) then 90 else u104) <= v2 then
        PerfDebug.Inc("ParticleTools.MakeTextSkipped")
        PerfDebug.Sample("ParticleTools.ActiveTexts", u96)

        return nil
    end

    v2 = acquireFloatingText()
    u97 = u97 + 1
    local v3 = u97
    u334[v2] = v3
    u338[v2] = true
    u96 = u96 + 1

    PerfDebug.Sample("ParticleTools.ActiveTexts", u96)

    local v4 = a9 or u285
    local v5 = mountFloatingText(v2, v4)

    if not v5 then
        return nil
    end

    v2 = v5
    u334[v2] = v3
    v2.StudsOffsetWorldSpace = a2 - v4.Position
    v2.TextLabel.Text = a3

    if a5 then
        v5 = a5 * TextLabel.Size.X.Scale
        v2.TextLabel.Size = UDim2.new(v5, 0, a5 * TextLabel.Size.Y.Scale, 0)
    end

    if a4 then
        v2.TextLabel.TextColor3 = a4
    end

    v4 = a6 or 1

    if not a7 then
        if a7 then
            PerfDebug.Inc("ParticleTools.Toggle.NoTextEffects")
        end
    elseif not u118 then
        for i, v in ipairs(a7) do
            u0.ApplyTextEffect(v2.TextLabel, v, v4, v2, a8, a7)
        end
    elseif a7 then
        PerfDebug.Inc("ParticleTools.Toggle.NoTextEffects")
    end

    if not u330[v2.TextLabel] then
        startFloatingTextAnimation(v2, v2.TextLabel, v3, v4, 0.25, a7, a8)
    end

    if v1 then
        PerfDebug.Time("ParticleTools.MakeText", v1)
    end

    return v2
end

function u0.MakeItemText(a1, a2) -- Line: 998; upvalues: u0 (val)
    if a2.Category == "Pollen" then
        return u0:MakePollenText(a2)
    end

    if a2.Category == "Honey" then
        return u0:MakeHoneyText(a2)
    end

    return nil
end

local v2 = 1 / math.sqrt(199, 0.25)
local NumberCommas = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("NumberCommas"))
local PollenText = require(script.PollenText)
local u617 = nil

local function getClientStats() -- Line: 1012; upvalues: u617 (ref)
    if not u617 then
        u617 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("ClientStatCache"))
    end

    return u617:Get()
end

local u619 = {"Crit"}
local u621 = {"SuperCrit"}

function u0.MakePollenText(a1, a2)
    -- Line: 1020
    -- upvalues: u125 (ref), PerfDebug (val), getClientStats (val), u0 (val), PollenText (val)
    if u125 then
        PerfDebug.Inc("ParticleTools.Toggle.NoPollenText")
        return nil
    end

    PerfDebug.Inc("ParticleTools.MakePollenText")

    local v1 = PerfDebug.IsEnabled() and os.clock() or nil
    local v2 = getClientStats()

    if if not v2.Settings then nil else v2.Settings.PollenTextLarge then
        PerfDebug.Inc("ParticleTools.MakePollenTextOld")

        v2 = u0:MakePollenTextOld(a2)

        if v1 then
            PerfDebug.Time("ParticleTools.MakePollenText", v1)
        end

        return v2
    end

    local Pos = a2.Pos

    if Pos then
        if a2.StrideIndex then
            Pos = Vector3.new(Pos.X, Pos.Y + 2 * (a2.StrideIndex - 1), Pos.Z)
        end

        a2.Pos = Pos
    end

    local v3 = PollenText.MakeAbbreviatedText(a2)

    if v1 then
        PerfDebug.Time("ParticleTools.MakePollenText", v1)
    end

    return v3
end

function u0.MakePollenTextOld(a1, a2)
    -- Line: 1059
    -- upvalues: EconomyNumber (val), NumberCommas (val), u621 (val), u619 (val), u0 (val)
    local v1, v2
    local Pos = a2.Pos

    if not Pos then
        return
    end

    if a2.OldStride then
        Pos = Vector3.new(Pos.X, Pos.Y + a2.OldStride, Pos.Z)
    end

    local RawAmount = if not a2.RawAmount then a2.Amount else a2.RawAmount
    local v3 = nil

    if a2.Color ~= nil then
        if a2.Color == "Red" then
            v3 = Color3.fromRGB(253, 95, 52)
        elseif a2.Color == "Blue" then
            v3 = Color3.fromRGB(77, 156, 255)
        elseif a2.Color == "White" then
            v3 = Color3.new(1, 1, 1)
        end
    end

    local v4 = EconomyNumber.ToNumber(RawAmount or 0)
    local v5 = math.pow(if not (v4 < 1) then v4 else 1, 0.16666666666666666)

    if v5 > 3.162277660168379 then
        v5 = math.pow(v5 - 3.162277660168379, 0.8) + 3.162277660168379
    end

    local v6 = v5 + 0.4
    local v7 = if not (v4 < 1000) then
        "+" .. NumberCommas(RawAmount, true)
    else
        "+" .. tostring((math.floor(v4 + 0.5)))

    if not a2.Crit then
        v1 = 1
        v2 = nil
    elseif not a2.SuperCrit then
        v1 = 1.25
        v2 = u619
    else
        v1 = 1.5
        v2 = u621
    end

    v5 = u0:MakeText(Pos + Vector3.new(0, v6 + 2, 0), v7, v3, v6, v1, v2)

    if v5 and a2.Crit then
        v5.TextLabel.Font = "SourceSansBold"
    end

    return v5
end

local u627 = {}
local u628 = {}
local Part_2 = Instance.new("Part")
Part_2.Size = Vector3.new(0.5, 0.5, 0.5)

Vector3.new(0, (Part_2:GetMass()) * game.Workspace.Gravity, 0)

local function accessoryData3(a1, a2, a3)
    -- Line: 1126
    -- upvalues: u627 (val), Particles (ref), u285 (val), u0 (val), MoneyLib (val), NumberCommas (val)
    local u11
    local u4 = a3

    if not u4 then
        u4 = u627
    end

    local v1 = u4[a1]

    if v1 then
        return v1
    end

    if a2 ~= nil then
        u11 = a2
    else
        u11 = {}

        if not u11 then
            u11 = a2
        end
    end

    local PadY = u11.PadY
    local StrideY = u11.StrideY
    local MaxOffset = u11.MaxOffset
    local Duration = u11.Duration
    local Color = u11.Color
    local v2 = u11.OnTop or false
    local LockToPart = u11.LockToPart
    local u21 = PadY or 5
    local u22 = StrideY or 0.8
    local u23 = MaxOffset or 8
    local u24 = Duration or 1
    local u31 = Color

    if not u31 then
        u31 = Color3.fromRGB(0, 0, 0)
    end

    local u32 = {Active = true, OnTop = v2}
    u4[a1] = u32
    local u41 = nil

    if not LockToPart then
        u32.RootPart = u285
    else
        v2 = Instance.new("Part")
        v2.Transparency = 1
        v2.CanCollide = false
        v2.Size = Vector3.new(0.5, 0.5, 0.5)
        v2.CFrame = CFrame.new(a1.Position)
        v2.Parent = Particles
        u41 = Instance.new("Attachment")
        u41.Position = Vector3.new()
        u41.Parent = a1
        local Attachment = Instance.new("Attachment")
        Attachment.Position = Vector3.new()
        Attachment.Parent = v2
        local AlignPosition = Instance.new("AlignPosition")
        AlignPosition.Attachment0 = Attachment
        AlignPosition.Attachment1 = u41
        AlignPosition.ReactionForceEnabled = false
        AlignPosition.Responsiveness = 200
        AlignPosition.MaxForce = 8000
        AlignPosition.MaxVelocity = 20000
        AlignPosition.Parent = v2
        local BodyVelocity = Instance.new("BodyVelocity")
        BodyVelocity.Velocity = Vector3.new(0, 0, 0)
        BodyVelocity.MaxForce = Vector3.new(1000, 1000, 1000)
        BodyVelocity.P = 100
        BodyVelocity.Parent = v2
        u32.RootPart = v2
    end

    local u79 = 0
    local u80 = 0

    local function connection3(a1_2)
        -- Line: 1184
        -- upvalues: u79 (ref), u4 (val), a1 (val), u32 (val), u285 (upval), u41 (ref)
        u79 = u79 - 1

        if u79 <= 0 then
            u4[a1] = nil
            u32.Active = false

            if u32.RootPart ~= u285 then
                u32.RootPart:Destroy()

                u32.RootPart = nil

                if u41 then
                    u41:Destroy()

                    u41 = nil
                end
            end
        end
    end

    function u32.Push(a1_2, a2, a3, a4, a5)
        -- Line: 1200
        -- upvalues: a1 (val), u24 (val), u31 (val), u21 (val), u22 (val), u80 (ref), u79 (ref), u23 (val), u0 (upval)
        -- upvalues: connection3 (val), u32 (val), u4 (val), u285 (upval), u41 (ref)
        if a1 and a1.Parent then
            local v1 = a1.Position + Vector3.new(0, u21 + u22 * u80, 0)
            u79 = u79 + 1
            u80 = u80 + 1

            if u23 < u80 then
                u80 = 0
            end

            local v2 = u0:MakeText(v1, a1_2, a2 or u31, a3, a4 or u24, a5, connection3, u32.RootPart)

            if v2 then
                if u32.OnTop then
                    v2.AlwaysOnTop = true
                end

                return v2
            end

            u79 = u79 - 1

            if u79 <= 0 then
                u4[a1] = nil
                u32.Active = false

                if u32.RootPart ~= u285 then
                    u32.RootPart:Destroy()

                    u32.RootPart = nil

                    if u41 then
                        u41:Destroy()

                        u41 = nil
                    end
                end
            end

            return nil
        end
    end

    local MinSize = u11.MinSize
    local MaxSize = u11.MaxSize
    local u101 = MinSize or 0.5
    local u103 = u11.MinValue or 5
    local u105 = u11.MineValue or 1000
    local u107 = (MaxSize or 1.5) - u101
    local u109 = 1 / (u105 - u103)
    local u111 = u11.ValuePrefix or ""
    local u113 = u11.ValueSuffix or ""
    local Abbreviate = u11.Abbreviate

    function u32.PushValue(a1, a2)
        -- Line: 1234
        -- upvalues: u32 (val), u11 (val), u103 (val), u101 (val), u105 (val), u109 (val), u107 (val), u111 (val)
        -- upvalues: Abbreviate (val), MoneyLib (upval), NumberCommas (upval), u113 (val)
        local Color, Effects, Prefix, v1

        if type(a1) == "string" then
            return u32.Push(a1, u11.NilColor, u11.NilSize)
        end

        if a1 == nil then
            return u32.Push(u11.NilText, u11.NilColor, u11.NilSize)
        end

        if not (a1 <= u103) then
            local v2 = ((math.min(u105, a1)) - u103) * u109
            v1 = u101 + v2 * v2 * u107
        else
            v1 = u101
        end

        local v3 = v1 + v1 * math.log10(a1) * 0.125

        if not a2 then
            Prefix = nil
            Color = nil
            Effects = nil
        else
            Prefix = a2.Prefix
            Color = a2.Color
            Effects = a2.Effects
        end

        return u32.Push((Prefix or u111) .. (if not Abbreviate then if not (a1 >= 1000) then a1 else NumberCommas(a1, true) else MoneyLib.NumToString(a1)) .. u113, Color, v3, nil, Effects)
    end

    return u32
end

local u647 = {}
u647.Color = Color3.fromRGB(238, 195, 12)
u647.ValuePrefix = "+"
u647.Duration = 1
u647.PadY = 5
u647.StrideY = 0.8
u647.MaxOffset = 8
u647.MinSize = 0.75
u647.MaxSize = 1.5
u647.Abbreviate = true
u647.MinValue = 5
u647.MaxValue = 1000000
local u663 = {}
u663.Color = Color3.fromRGB(238, 195, 12)
u663.ValuePrefix = "+"
u663.Duration = 1
u663.PadY = 5
u663.StrideY = 0.8
u663.MaxOffset = 8
u663.MinSize = 1.5
u663.MaxSize = 2.5
u663.Abbreviate = false
u663.MinValue = 5
u663.MaxValue = 1000000
local u679 = u647

Color3.fromRGB(252, 216, 114)

function u0.MakeHoneyText(a1, a2)
    -- Line: 1300
    -- upvalues: PerfDebug (val), accessoryData3 (val), u679 (ref), u663 (val), u647 (val), u628 (val)
    local v1

    if workspace:GetAttribute("PerfDiag_Text_NoHoneyText") == true then
        PerfDebug.Inc("ParticleTools.Toggle.NoHoneyText")
        return nil
    end

    PerfDebug.Inc("ParticleTools.MakeHoneyText")

    local Pos = a2.Pos
    local Amount = a2.Amount
    local Part = a2.Part

    if a2.Pos then
        Part = {Parent = true, Position = a2.Pos}
        PerfDebug.Inc("ParticleTools.HoneyTextStaticAnchor")
    end

    if not Part then
        local Character = game:GetService("Players").LocalPlayer.Character

        if not Character then
            return
        end

        Part = Character.PrimaryPart
    end

    local v2 = a2.Conversion and {Prefix = "⇄", Effects = {"Shimmer"}} or nil
    local v3 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("ClientStatCache")):Get()

    if not (if not v3.Settings then nil else v3.Settings.PollenTextLarge) then
        u679 = u647
        v1 = u647
    else
        u679 = u663
        v1 = u663
    end

    accessoryData3(Part, v1, u628).PushValue(Amount, v2)
end

local u686 = {}
u686.Color = Color3.fromRGB(255, 40, 40)
u686.Duration = 1
u686.PadY = 10
u686.StrideY = 2.25
u686.MaxOffset = 8
u686.MinSize = 1.75
u686.MaxSize = 12
u686.MinValue = 1
u686.MaxValue = 30
u686.ValuePrefix = "-"
u686.OnTop = true
u686.NilText = "MISS"
u686.NilColor = Color3.fromRGB(200, 200, 200)
u686.NilSize = 2

function u0.MakeDamageText(a1, a2, a3, a4, a5, a6, a7) -- Line: 1362; upvalues: u686 (val), accessoryData3 (val)
    if a5 then
        u686.LockToPart = true
    end

    local Head = a2:IsA("BasePart") and a2 or a2:FindFirstChild("Head")

    if Head then
        local v1 = accessoryData3(Head, u686)
        u686.LockToPart = false

        v1.PushValue(
            if not a7 then a3 else "DODGE",
            a6 and {Effects = {"SuperCrit"}} or a4 and {Effects = {"Crit"}} or nil
        )
    end
end

local u710 = {}
u710.Color = Color3.fromRGB(249, 134, 255)
u710.Duration = 2.25
u710.PadY = 3
u710.StrideY = 1
u710.MaxOffset = 8
u710.MinSize = 1
u710.MaxSize = 5
u710.MinValue = 1
u710.MaxValue = 10
u710.ValuePrefix = "+"
u710.ValueSuffix = "💖"
u710.NilText = "MISS"
u710.NilColor = Color3.fromRGB(200, 200, 200)
u710.Nilsize = 3

function u0.MakeBondText(a1, a2, a3, a4) -- Line: 1394; upvalues: accessoryData3 (val), u710 (val)
    accessoryData3(a2, u710).PushValue(
        a3,
        a4 and {Effects = {"Crit"}} or nil
    )
end

function u0.MakeWarningDisk(a1, a2, a3, a4) -- Line: 1400; upvalues: Particles (ref), Debris (val)
    local v1 = a2 or 10
    local v2 = a3 or 2
    local WarningDisk = script:FindFirstChild("WarningDisk")

    if not WarningDisk then
        return
    end

    local v3 = WarningDisk:Clone()
    v3.CFrame = CFrame.new(a1)
    local v4 = v1 + v1
    v3.Size = Vector3.new(v4, 0.4, v4)
    v3.Transparency = 1

    if not Particles or not Particles:IsDescendantOf(game.Workspace) then
        local Particles_2 = game.Workspace:FindFirstChild("Particles")

        if not Particles_2 then
            Particles_2 = Instance.new("Folder")
            Particles_2.Name = "Particles"
            Particles_2.Parent = game.Workspace
        end

        Particles = Particles_2
    end

    v3.Parent = Particles

    if a4 then
        v3.Color = a4
    end

    v4 = TweenInfo.new(v2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out)
    ;(game:GetService("TweenService")):Create(
        v3,
        v4,
        {Transparency = 0}
    ):Play()

    Debris:AddItem(v3, v2)

    return v3
end

function u0.MakeCrosshairDisk(a1, a2, a3, a4, a5) -- Line: 1425; upvalues: u0 (val), Particles (ref)
    if a1 == u0 then
        a1 = a2
        a2 = a3
        a3 = a4
        a4 = a5
    end

    if typeof(a1) == "CFrame" then
        a1 = a1.Position
    elseif typeof(a1) ~= "Vector3" and type(a1) == "table" then
        local Pos = a1.Pos or a1.Position

        if typeof(Pos) ~= "Vector3" then
            local v1 = tonumber(a1.X or a1.x or a1[1])
            local v2 = tonumber(a1.Y or a1.y or a1[2])
            local v3 = tonumber(a1.Z or a1.z or a1[3])

            if v1 and v2 and v3 then
                a1 = Vector3.new(v1, v2, v3)
            end
        else
            a1 = Pos
        end
    end

    if typeof(a1) ~= "Vector3" then
        return nil
    end

    local v4 = a2 or 10
    local u77 = a3 or 2
    local Crosshair = script:FindFirstChild("Crosshair")

    if not Crosshair then
        return
    end

    if not Particles or not Particles.Parent then
        local Particles_2 = game.Workspace:FindFirstChild("Particles")

        if not Particles_2 then
            Particles_2 = Instance.new("Folder")
            Particles_2.Name = "Particles"
            Particles_2.Parent = game.Workspace
        end

        Particles = Particles_2
    end

    local u105 = Crosshair:Clone()
    u105.CFrame = CFrame.new(a1 + Vector3.new(0, 0.07999999821186066, 0))
    local u116 = v4 + v4
    u105.Size = Vector3.new(0, 0.4000000059604645, 0)
    u105.Anchored = true
    u105.CanCollide = false
    u105.CanTouch = false
    u105.CanQuery = false
    u105.Transparency = 0
    u105.Parent = Particles

    if a4 then
        u105.Color = a4
    end

    v4 = TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    local u143 = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    local u144 = {Activated = false, Part = u105}
    local TweenService = game:GetService("TweenService")
    local v5 = TweenService:Create(
        u105,
        v4,
        {Size = Vector3.new(u116, 0.4, u116)}
    )
    v5.Parent = u105

    v5:Play()

    local v6 = TweenService:Create(
        u105,
        TweenInfo.new(u77, Enum.EasingStyle.Linear, Enum.EasingDirection.Out),
        {Rotation = Vector3.new(0, 90 * u77, 0)}
    )
    v6:Play()

    v6.Parent = u105
    u144.RotationTween = v6

    v5.Completed:Connect(function()
        -- Line: 1488
        -- upvalues: u77 (val), u105 (val), u144 (val), u116 (val), TweenService (val), u143 (val)
        wait(u77 - 0.25)

        local LocalFX = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Effects")):WaitForChild("LocalFX"))

        if u105.Parent then
            local v1, v2
            local Position = u105.Position

            if not u144.Activated then
                v1 = TweenService:Create(
                    u105,
                    u143,
                    {Size = Vector3.new(0, 0.4000000059604645, 0), Transparency = 0.5}
                )
                v2 = Color3.fromRGB(255, 29, 32)
            else
                u105.Material = Enum.Material.Neon
                u105.Color = Color3.fromRGB(126, 126, 126)
                local v3 = u105.Position + Vector3.new(0, 3.799999952316284, 0)
                local v4 = {Size = Vector3.new(u116, 8, u116), Transparency = 1, Position = v3}
                v1 = TweenService:Create(u105, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v4)
                v2 = Color3.fromRGB(0, 255, 17)
            end

            LocalFX.ClientRun(
                "SpotlightBeam",
                {
                    Pos = Position,
                    Radius = 4,
                    Height = 5,
                    Color = v2,
                    Dur = 0.25,
                }
            )

            v1.Parent = u105
            v1:Play()

            v1.Completed:Connect(function() -- Line: 1524; upvalues: u105 (upval)
                u105:Destroy()
            end)
        end
    end)

    return u144
end

return u0