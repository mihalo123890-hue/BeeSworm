--[decompiled]
-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.HiveSkinClientEffects
-- Decompile time: 3.10 ms

local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local HiveSkinTypes = require(((ReplicatedStorage:WaitForChild("Game")):WaitForChild("Cosmetics")):WaitForChild("HiveSkinTypes"))
local u29 = {}
local v1 = Color3.fromRGB(45, 8, 102)
local v2 = Color3.fromRGB(91, 25, 168)
local v3 = Color3.fromRGB(153, 51, 255)
local v4 = Color3.fromRGB(218, 112, 255)
local v5 = Color3.fromRGB(166, 62, 223)
u29[1] = v1
u29[2] = v2
u29[3] = v3
u29[4] = v4
u29[5] = v5
u29[6] = Color3.fromRGB(72, 24, 160)
local u60 = {}

local function paletteColor(a1) -- Line: 19; upvalues: u29 (val)
    local v1 = a1 % 1 * #u29
    local v2 = math.floor(v1) + 1
    local v3 = v2 % #u29 + 1
    local v4 = v1 - math.floor(v1)
    v4 = v4 * v4 * (3 - 2 * v4)

    return u29[v2]:Lerp(u29[v3], v4)
end

local function isEffectModel(a1) -- Line: 29; upvalues: HiveSkinTypes (val)
    if not a1:IsA("Model") then
        return false
    end

    local Attribute = a1:GetAttribute("HiveSkinType")
    local v1 = Attribute and HiveSkinTypes.Get(Attribute)

    return v1 and v1.ClientEffect == "SmoothPurple"
end

local function findTopEffectPart(a1, a2) -- Line: 38
    local Topper = a1:FindFirstChild("Topper")

    if Topper then
        local BasePart = Topper:FindFirstChildWhichIsA("BasePart", true)

        if BasePart and BasePart.Name ~= "OriginPart" and BasePart.Transparency < 1 then
            return BasePart
        end
    end

    return a2[1]
end

local function track(a1) -- Line: 49; upvalues: u60 (val), HiveSkinTypes (val)
    if not u60[a1] then
        local v1, v2

        if a1:IsA("Model") then
            local Attribute = a1:GetAttribute("HiveSkinType")
            v2 = Attribute and HiveSkinTypes.Get(Attribute)
            v1 = v2 and v2.ClientEffect == "SmoothPurple"
        else
            v1 = false
        end

        if v1 then
            v1 = {}

            for i, v in ipairs(a1:GetDescendants()) do
                if v:IsA("BasePart") and v.Name ~= "OriginPart" and v.Transparency < 1 then
                    v.Material = Enum.Material.Neon
                    v.Reflectance = 0.04

                    table.insert(v1, v)
                end
            end

            if #v1 == 0 then
                return
            end

            local Highlight = Instance.new("Highlight")
            Highlight.Name = "_WavyNebulaClientFX_Glow"
            Highlight.Adornee = a1
            Highlight.DepthMode = Enum.HighlightDepthMode.Occluded
            Highlight.FillTransparency = 0.9
            Highlight.OutlineTransparency = 0.16
            Highlight.Parent = a1
            local Topper = a1:FindFirstChild("Topper")

            if not Topper then
                v2 = v1[1]
            else
                local BasePart = Topper:FindFirstChildWhichIsA("BasePart", true)
                v2 = if not BasePart then
                    v1[1]
                else
                    if BasePart.Name == "OriginPart" then
                        v1[1]
                    else
                        if not (BasePart.Transparency < 1) then v1[1] else BasePart
            end

            local Attachment = Instance.new("Attachment")
            Attachment.Name = "_WavyNebulaClientFX_Attachment"
            Attachment.Position = Vector3.new(0, v2.Size.Y * 0.35, 0)
            Attachment.Parent = v2
            v2 = Instance.new("PointLight")
            v2.Name = "_WavyNebulaClientFX_Light"
            v2.Brightness = 1.25
            v2.Range = 25
            v2.Shadows = false
            v2.Parent = Attachment
            local ParticleEmitter = Instance.new("ParticleEmitter")
            ParticleEmitter.Name = "_WavyNebulaClientFX_Sparkles"
            ParticleEmitter.Texture = "rbxasset://textures/particles/sparkles_main.dds"
            ParticleEmitter.Rate = 7
            ParticleEmitter.Lifetime = NumberRange.new(1.4, 2.4)
            ParticleEmitter.Speed = NumberRange.new(0.4, 1.25)
            ParticleEmitter.Drag = 0.8
            ParticleEmitter.Acceleration = Vector3.new(0, 1.2000000476837158, 0)
            ParticleEmitter.SpreadAngle = Vector2.new(32, 32)
            ParticleEmitter.Rotation = NumberRange.new(0, 360)
            ParticleEmitter.RotSpeed = NumberRange.new(-35, 35)
            ParticleEmitter.LightEmission = 0.9
            ParticleEmitter.Size = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0),
                NumberSequenceKeypoint.new(0.2, 0.42),
                NumberSequenceKeypoint.new(0.75, 0.2),
                (NumberSequenceKeypoint.new(1, 0)),
            })
            ParticleEmitter.Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.15, 0.18),
                NumberSequenceKeypoint.new(0.75, 0.38),
                (NumberSequenceKeypoint.new(1, 1)),
            })
            ParticleEmitter.Parent = Attachment
            u60[a1] = {
                Parts = v1,
                CellColor = a1:FindFirstChild("CellColor"),
                Highlight = Highlight,
                Light = v2,
                Particles = ParticleEmitter,
            }
        end
    end
end

Workspace.ChildAdded:Connect(function(a1) -- Line: 126; upvalues: track (val)
    task.defer(track, a1)
end)

Workspace.ChildRemoved:Connect(function(a1) -- Line: 122; upvalues: u60 (val)
    u60[a1] = nil
end)

for i, v in ipairs(Workspace:GetChildren()) do
    track(v)
end

RunService.RenderStepped:Connect(function() -- Line: 135; upvalues: Workspace (val), u60 (val), u29 (val)
    local v1, v2, v3, v4, v5, v6, v7
    local ServerTimeNow = Workspace:GetServerTimeNow()
    local v8 = ServerTimeNow / 12

    for k, v in pairs(u60) do
        if k.Parent then
            v7 = v8 % 1 * #u29
            v6 = math.floor(v7) + 1
            v1 = v6 % #u29 + 1
            v2 = v7 - math.floor(v7)
            v2 = v2 * v2 * (3 - 2 * v2)
            v5 = u29[v6]:Lerp(u29[v1], v2)
            v2 = (v8 + 0.19) % 1 * #u29
            v1 = math.floor(v2) + 1
            v3 = v1 % #u29 + 1
            v4 = v2 - math.floor(v2)
            v4 = v4 * v4 * (3 - 2 * v4)
            v6 = u29[v1]:Lerp(u29[v3], v4)

            for i, i2 in ipairs(v.Parts) do
                if i2.Parent then
                    i2.Color = v5
                end
            end

            if v.CellColor and v.CellColor:IsA("Color3Value") then
                v.CellColor.Value = v5:Lerp(Color3.new(0.08, 0.01, 0.14), 0.28)
            end

            v.Highlight.FillColor = v5
            v.Highlight.OutlineColor = v6
            v.Highlight.FillTransparency = math.sin(ServerTimeNow * 1.15) * 0.025 + 0.9
            v.Highlight.OutlineTransparency = math.sin(ServerTimeNow * 0.8 + 1.4) * 0.055 + 0.12
            v.Light.Color = v6
            v.Light.Brightness = math.sin(ServerTimeNow * 1.05) * 0.3 + 1.15
            v.Particles.Color = ColorSequence.new(v5, v6)
        else
            u60[k] = nil
        end
    end
end)