--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Client.Systems.LocalPoppablePlants
-- Decompile time: 5.79 ms

local v1 = {}
game:GetService("ReplicatedStorage")

local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")
local Events = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Network")):WaitForChild("Events"))
local ModelScaler = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Utils")):WaitForChild("ModelScaler"))
local NumberTween = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("NumberTween"))
local NumberCommas = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("NumberCommas"))
local RadialTimer = require(((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui")):WaitForChild("RadialTimer"))
local PetalTypes = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("ItemsAndEconomy")):WaitForChild("PetalTypes"))
local Models = script:WaitForChild("Models")
local u139 = {}
local u144 = Color3.fromRGB(31, 231, 68)
local u149 = Color3.fromRGB(0, 0, 0)

local function player(a1, a2) -- Line: 15; upvalues: PetalTypes (val)
    local CorePart = a1:FindFirstChild("CorePart") or a1.PrimaryPart
    local Petal = a1:FindFirstChild("Petal")

    if CorePart and Petal then
        local v1, v2
        local CFrame_2 = CorePart.CFrame
        local v3 = (CFrame_2:Inverse()) * Petal.CFrame
        local v4 = math.atan2(v3.Z, v3.X)
        local v5 = Petal:Clone()

        for k, v in pairs(a1:GetChildren()) do
            if v.Name == "Petal" then
                v:Destroy()
            end
        end

        local v6 = #a2

        if v6 == 0 then
            return
        end

        for i, i2 in ipairs(a2) do
            v1 = v5:Clone()
            v2 = PetalTypes[i2]

            if not v2 or not v2.Color then
                v1.Color = Color3.new(1, 1, 1)
            else
                v1.Color = v2.Color
            end

            v1.CFrame = CFrame_2 * CFrame.Angles(0, -((math.rad(i / v6 * 360)) - v4), 0)
                * v3
            v1.Parent = a1
        end
    end
end

local function indexValue(a1, a2) -- Line: 51; upvalues: u149 (val), u144 (val)
    local BillboardGui = Instance.new("BillboardGui")
    BillboardGui.Name = "PlantHealthGui"
    BillboardGui.Size = UDim2.new(9, 0, 3, 0)
    BillboardGui.StudsOffset = Vector3.new(0, 4.5, 0)
    BillboardGui.AlwaysOnTop = true
    BillboardGui.MaxDistance = 100
    local TextLabel = Instance.new("TextLabel")
    TextLabel.Name = "NameLabel"
    TextLabel.Parent = BillboardGui
    TextLabel.BackgroundTransparency = 1
    TextLabel.Position = UDim2.new(0.3, 0, 0.05, 0)
    TextLabel.Size = UDim2.new(0.7, 0, 0.35, 0)
    TextLabel.Font = Enum.Font.Highway
    TextLabel.Text = a2
    TextLabel.TextColor3 = Color3.new(1, 1, 1)
    TextLabel.TextStrokeTransparency = 0.4
    TextLabel.TextScaled = true
    local UITextSizeConstraint = Instance.new("UITextSizeConstraint")
    UITextSizeConstraint.MaxTextSize = 32
    UITextSizeConstraint.Parent = TextLabel
    local Frame = Instance.new("Frame")
    Frame.Name = "BarBackground"
    Frame.Parent = BillboardGui
    Frame.BackgroundColor3 = u149
    Frame.BackgroundTransparency = 0.5
    Frame.Position = UDim2.new(0.3, 0, 0.45, 0)
    Frame.Size = UDim2.new(0.7, 0, 0.5, 0)
    Frame.BorderSizePixel = 0
    local v1 = Instance.new("UICorner")
    v1.CornerRadius = UDim.new(0.5, 0)
    v1.Parent = Frame
    local Frame_2 = Instance.new("Frame")
    Frame_2.Name = "Fill"
    Frame_2.Parent = Frame
    Frame_2.BackgroundColor3 = u144
    Frame_2.Size = UDim2.new(0, 0, 1, 0)
    Frame_2.BorderSizePixel = 0
    Frame_2.ZIndex = 1
    v1:Clone().Parent = Frame_2
    local TextLabel_2 = Instance.new("TextLabel")
    TextLabel_2.Name = "StatsLabel"
    TextLabel_2.Parent = Frame
    TextLabel_2.BackgroundTransparency = 1
    TextLabel_2.Size = UDim2.new(1, 0, 1, 0)
    TextLabel_2.Font = Enum.Font.Highway
    TextLabel_2.Text = "🌺 ..."
    TextLabel_2.TextColor3 = Color3.new(1, 1, 1)
    TextLabel_2.TextStrokeTransparency = 0.5
    TextLabel_2.TextScaled = true
    TextLabel_2.ZIndex = 2
    local v2 = Instance.new("UITextSizeConstraint")
    v2.MaxTextSize = 24
    v2.Parent = TextLabel_2

    return BillboardGui
end

local function character22(a1, a2) -- Line: 108; upvalues: NumberCommas (val)
    local Gui = a1.Gui
    local v1 = math.max(1, (tonumber(a1.MaxHP)) or 1)
    local v2 = math.clamp(tonumber(a2) or 0, 0, v1)
    local v3 = math.clamp(v2 / v1, 0, 1)
    local BarBackground = Gui and Gui:FindFirstChild("BarBackground")

    if BarBackground then
        local StatsLabel = BarBackground:FindFirstChild("StatsLabel")
        local Fill = BarBackground:FindFirstChild("Fill")

        if StatsLabel then
            StatsLabel.Text = "🌺 " .. (NumberCommas(v2)) .. " / " .. NumberCommas(v1)
        end

        if Fill then
            Fill.Size = UDim2.new(v3, 0, 1, 0)
        end

        return
    end

    local Bar = Gui and Gui:FindFirstChild("Bar", true)
    local v4 = Bar and (Bar:FindFirstChild("FillBar") or Bar:FindFirstChild("Fill"))
    local NumberLabel = Bar and (Bar:FindFirstChild("NumberLabel") or Bar:FindFirstChild("StatsLabel"))

    if NumberLabel then
        NumberLabel.Text = (NumberCommas(v2)) .. " / " .. NumberCommas(v1)
    end

    if v4 then
        v4.Size = UDim2.new(v3, 0, 1, 0)
    end
end

local function getLowLevelStemFactor(a1) -- Line: 138
    local v1 = math.clamp(math.floor((tonumber(a1)) or 1), 1, 20)
    return (math.clamp((math.pow(math.clamp((v1 - 1) / 19, 0, 1), 0.75) * 1.63 + 0.42) / math.max(math.clamp(0.95 + (v1 - 1) * 0.055, 0.95, 2.05), 0.001), 0.42, 1))
end

local function applyLowLevelStemScale(a1) -- Line: 145
    local v1 = a1.StemLengthFactor or 1

    if v1 >= 0.995 then
        return
    end

    local Model = a1.Model
    local Stem = Model and Model:FindFirstChild("Stem", true)

    if Stem and Stem:IsA("BasePart") then
        local Size = Stem.Size
        local X = Size.X
        local v2 = math.max(0.05, X * v1)
        local RightVector = Stem.CFrame.RightVector
        local v3 = Stem.Position + RightVector * (X * 0.5) - RightVector * (v2 * 0.5)
        local v4 = RightVector * (X - v2)
        Stem.Size = Vector3.new(v2, Size.Y, Size.Z)
        Stem.CFrame = Stem.CFrame + (v3 - Stem.Position)

        for k, v in pairs(Model:GetDescendants()) do
            if v:IsA("BasePart") and v ~= Stem then
                v.CFrame = v.CFrame + v4
            end
        end
    end
end

local function cframeValue2(a1, a2)
    -- Line: 174
    -- upvalues: u139 (val), Models (val), player (val), Workspace (val), ModelScaler (val), indexValue (val)
    -- upvalues: RadialTimer (val), applyLowLevelStemScale (val), NumberTween (val), character22 (val)
    if u139[a1.ID] then
        return
    end

    local v1 = a1.Type == "Brick Bloom" and Models:FindFirstChild("Test Bloom Old")
        or Models:FindFirstChild(a1.Type)

    if v1 then
        local v2, v3
        local u24 = v1:Clone()

        if v3 then
            u24.Name = "Brick Bloom"
        end

        if a1.Petals and #a1.Petals > 0 then
            player(u24, a1.Petals)
        end

        if a1.Params and a1.Params.Shaker then
            local CorePart = u24:FindFirstChild("CorePart")
                and u24.CorePart:FindFirstChild("ShakerSound")

            if CorePart then
                CorePart:Play()
            end
        end

        local SpawnSound = (u24:FindFirstChild("CorePart")):FindFirstChild("SpawnSound")

        if SpawnSound then
            if not a2 then
                if SpawnSound.Playing then
                    SpawnSound:Stop()
                end

                SpawnSound.Playing = false
            else
                SpawnSound:Destroy()

                SpawnSound = nil
            end
        end

        local Happenings = Workspace:WaitForChild("Happenings")
        local PoppablePlants = Happenings:FindFirstChild("PoppablePlants")

        if not PoppablePlants then
            PoppablePlants = Instance.new("Folder")
            PoppablePlants.Name = "PoppablePlants"
            PoppablePlants.Parent = Happenings
        end

        u24.Parent = PoppablePlants
        local u105 = ModelScaler.New(u24)
        local u114 = CFrame.new(a1.Pos)
        local PrimaryPart = u24.PrimaryPart or u24:WaitForChild("CorePart")
        local v4 = u24:FindFirstChild("GuiAttach", true) or PrimaryPart
        local v5 = nil

        if not v3 then
            v2 = indexValue(u24, a1.Type .. " (Lvl " .. a1.Level .. ")")
            v2.Parent = v4
            v5 = RadialTimer.new(
                v2,
                UDim2.new(0.02, 0, 0.14, 0),
                UDim2.new(0.72, 0, 0.72, 0),
                {
                    FillColor = Color3.fromRGB(240, 188, 105),
                    BackgroundColor = Color3.fromRGB(85, 37, 28),
                    Transparency = 0.25,
                }
            )
        else
            for i, v in ipairs(v4:GetChildren()) do
                if v:IsA("BillboardGui") then
                    v:Destroy()
                end
            end

            v2 = script:WaitForChild("PlantGui"):Clone()
            v2.Name = "PlantHealthGui"
            local NameRow = v2:FindFirstChild("NameRow") and v2.NameRow:FindFirstChild("TextLabel")

            if NameRow then
                NameRow.Text = "Brick Bloom (Lvl " .. (tostring(a1.Level or 1)) .. ")"
            end

            v2.Parent = v4
        end

        v4 = not a2 and (SpawnSound or script:FindFirstChild("SpawnSound"))

        if v4 then
            local u261

            if v4 ~= SpawnSound or not v4 then
                u261 = v4:Clone()
            else
                u261 = v4

                if not u261 then
                    u261 = v4:Clone()
                end
            end

            if u261 ~= SpawnSound then
                u261.Parent = PrimaryPart
            end

            u261.PlaybackSpeed = u261.PlaybackSpeed * 0.95
                + u261.PlaybackSpeed * 0.1 * math.random()
            u261:Play()

            if u261 ~= SpawnSound then
                task.delay(
                    u261.TimeLength + 1,
                    function() -- Line: 252; upvalues: u261 (val)
                        if u261 then
                            u261:Destroy()
                        end
                    end
                )
            end
        end

        v4 = Workspace:GetServerTimeNow()
        local v6 = math.max(0, (a1.ExpirationTime or v4) - v4)
        local v7 = a1.LifeTime or 300
        local u312 = {
            ID = a1.ID,
            Model = u24,
            Scaler = u105,
            AnchorCF = u114,
            Gui = v2,
            Timer = v5,
            MaxHP = a1.HP,
            TargetScale = a1.Scale,
        }
        local v8 = math.clamp(math.floor((tonumber(a1.Level)) or 1), 1, 20)
        local v9 = math.clamp(0.95 + (v8 - 1) * 0.055, 0.95, 2.05)
        u312.StemLengthFactor = math.clamp((math.pow(math.clamp((v8 - 1) / 19, 0, 1), 0.75) * 1.63 + 0.42) / math.max(v9, 0.001), 0.42, 1)
        local ExpirationTime_2 = a1.ExpirationTime or v4 + v7
        u312.ExpirationTime = ExpirationTime_2
        u312.TotalDuration = v7
        u312.Petals = a1.Petals
        u139[a1.ID] = u312

        if not a2 then
            NumberTween.new({
                Dur = 2,
                Start = 0.1,
                Goal = 1,
                EasingStyle = Enum.EasingStyle.Elastic,
                EasingDir = Enum.EasingDirection.Out,
                OnUpdate = function(a1)
                    -- Line: 289
                    -- upvalues: u24 (val), u105 (val), u312 (val), u114 (val), applyLowLevelStemScale (upval)
                    if u24.Parent then
                        local v1 = CFrame.Angles(0, 6.283185307179586 * (1 - a1), 0)
                        u105:Transform(a1 * u312.TargetScale, u114 * v1)
                        applyLowLevelStemScale(u312)
                    end
                end,
            }):Play()
        else
            u105:Transform(u312.TargetScale, u114)
            applyLowLevelStemScale(u312)
        end

        character22(u312, a1.CurrentPollen or 0)

        v2 = v6 / v7

        if v5 then
            v5:Update(math.clamp(v2, 0, 1), v6)
        end
    end
end

local function sourcePart3(a1) -- Line: 308; upvalues: u139 (val), NumberTween (val), applyLowLevelStemScale (val)
    local u2 = u139[a1]

    if u2 then
        u139[a1] = nil

        if u2.Gui then
            u2.Gui.Enabled = false
        end

        NumberTween.new({
            Dur = 0.15,
            Start = 1,
            Goal = 0,
            EasingStyle = Enum.EasingStyle.Back,
            EasingDir = Enum.EasingDirection.In,
            OnUpdate = function(a1) -- Line: 322; upvalues: u2 (val), applyLowLevelStemScale (upval)
                if u2.Model.Parent then
                    u2.Scaler:Transform(a1 * u2.TargetScale, u2.AnchorCF)
                    applyLowLevelStemScale(u2)
                end
            end,
        }):Play()

        task.delay(
            0.2,
            function() -- Line: 330; upvalues: u2 (val)
                if u2.Model then
                    u2.Model:Destroy()
                end

                if u2.Timer then
                    u2.Timer:Destroy()
                end
            end
        )
    end
end

function v1.Init()
    -- Line: 341
    -- upvalues: Events (val), cframeValue2 (val), u139 (val), character22 (val), sourcePart3 (val), RunService (val)
    -- upvalues: Workspace (val)
    Events.ClientListen(
        "PoppablePlant_Spawn",
        function(a1) -- Line: 343; upvalues: cframeValue2 (upval)
            cframeValue2(a1, false)
        end
    )

    Events.ClientListen(
        "PoppablePlant_Update",
        function(a1, a2) -- Line: 347; upvalues: u139 (upval), character22 (upval)
            local v1 = u139[a1]

            if v1 then
                character22(v1, a2)
            end
        end
    )

    Events.ClientListen(
        "PoppablePlant_Remove",
        function(a1) -- Line: 354; upvalues: sourcePart3 (upval)
            sourcePart3(a1)
        end
    )

    Events.ClientListen(
        "PoppablePlant_InitPlants",
        function(a1) -- Line: 358; upvalues: cframeValue2 (upval)
            for k, v in pairs(a1) do
                cframeValue2(v, true)
            end
        end
    )

    RunService.Heartbeat:Connect(function() -- Line: 364; upvalues: Workspace (upval), u139 (upval)
        local v1, v2
        local ServerTimeNow = Workspace:GetServerTimeNow()
        local v3 = nil

        for k, v in pairs(u139) do
            if not v.Model or v.Model.Parent == nil then
                v3 = v3 or {}
                table.insert(v3, k)
            elseif v.Timer then
                v1 = math.max(0, v.ExpirationTime - ServerTimeNow)
                v2 = math.clamp(v1 / v.TotalDuration, 0, 1)

                v.Timer:Update(v2, v1)
            end
        end

        if v3 then
            local v4

            for i, i2 in ipairs(v3) do
                v4 = u139[i2]

                if v4 then
                    if not v4.Model or v4.Model.Parent == nil then
                        u139[i2] = nil

                        if v4.Timer then
                            v4.Timer:Destroy()
                        end

                        if v4.Model then
                            v4.Model:Destroy()
                        end
                    end
                end
            end
        end
    end)

    task.spawn(function() -- Line: 395; upvalues: Events (upval)
        task.wait(1)
        Events.ClientCall("PoppablePlant_RequestInit")
    end)
end

return v1