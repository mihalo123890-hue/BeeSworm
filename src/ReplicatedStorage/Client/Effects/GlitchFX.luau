--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Client.Effects.GlitchFX
-- Decompile time: 12.27 ms

local v1
local new_3 = Vector3.new
local new_4 = CFrame.new
local Angles = CFrame.Angles
local fromAxisAngle = CFrame.fromAxisAngle
local new_5 = Color3.new
local new_6 = Region3.new
local new_7 = Ray.new
local new = Vector2.new
local new_8 = Vector3.new
local new_9 = CFrame.new
local Angles_2 = CFrame.Angles
local new_10 = Color3.new
local new_2 = UDim2.new
local ceil = math.ceil
local floor = math.floor
local random = math.random
local max = math.max
local rad = math.rad
local sin = math.sin
local cos = math.cos
local abs = math.abs
local u25 = game:getService("Debris")

game:getService("ReplicatedStorage")

local u35 = game:getService("CollectionService")
local u40 = game:getService("TweenService")

game:getService("RunService")

local PerfDebug = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("PerfDebug"))
PerfDebug.StartLoop()

local u67 = 0

local function perfEnabled() -- Line: 31
    return workspace:GetAttribute("PerfDebugEnabled") == true
end

local u69 = {}
local v2 = new_10(1, 1, 1)
local v3 = new_10(0, 1, 0)
local v4 = new_10(1, 1, 0)
local v5 = new_10(0, 1, 1)
u69[1] = v2
u69[2] = v3
u69[3] = v4
u69[4] = v5
u69[5] = new_10(1, 0, 1)
local u95 = {}
local u96 = {}

local function fieldData(a1, a2) -- Line: 43; upvalues: u25 (val), PerfDebug (val), u67 (ref)
    u25:AddItem(a1, a2)
    PerfDebug.Inc("GlitchFX.DebrisAdd")

    if a1 and a1.Name == "GlitchPart" then
        u67 = u67 + 1
        PerfDebug.Inc("GlitchFX.PartClone")
        PerfDebug.Sample("GlitchFX.LiveParts", u67)

        if workspace:GetAttribute("PerfDebugEnabled") == true then
            task.delay(
                math.max(0, (tonumber(a2)) or 0) + 0.25,
                function() -- Line: 52; upvalues: u67 (upval), PerfDebug (upval)
                    u67 = math.max(0, u67 - 1)
                    PerfDebug.Sample("GlitchFX.LiveParts", u67)
                end
            )
        end
    end
end

local function createGlitchTween(a1, a2, a3) -- Line: 60; upvalues: PerfDebug (val), u40 (val)
    PerfDebug.Inc("GlitchFX.TweenCreate")
    return u40:Create(a1, a2, a3)
end

for i, v in ipairs(u69) do
    v1 = new_10(0, 0, 0)
    table.insert(u95, (v:Lerp(v1, 0.4)))
end

local u114 = Instance.new("Frame")
u114.BackgroundTransparency = 1
u114.BorderSizePixel = 0
u114.ClipsDescendants = true
u114.AnchorPoint = new(0.5, 0.5)

function u96.IsEnabled() -- Line: 73
    local v1 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("ClientStatCache")):Get()

    if not v1 then
        return false
    end

    local HideGlitchFX = v1.Settings.HideGlitchFX

    if HideGlitchFX == nil then
        return true
    end

    return not HideGlitchFX
end

function u96.GlitchDigitalBeeOld(a1, a2) -- Line: 81; upvalues: PerfDebug (val), u96 (val), u69 (val), random (val)
    PerfDebug.Inc("GlitchFX.Call.GlitchDigitalBeeOld")
    u96.AuraAroundPart(a1, 2)
    u96.GlitchImageGui(a1.FaceGui.Frame.ImageLabel)

    local u21 = Color3.fromRGB(127, 134, 136)
    local u26 = Color3.fromRGB(254, 240, 189)
    local u31 = Color3.fromRGB(213, 202, 156)
    local u36 = Color3.fromRGB(87, 122, 0)
    local v1 = Color3.fromRGB(61, 94, 39)
    a1.AntennaBall.Color = v1

    task.spawn(function()
        -- Line: 92
        -- upvalues: u69 (upval), a1 (val), random (upval), u26 (val), u21 (val), u31 (val), u36 (val)
        local v1, v2, v3, v4
        local v5 = {"Bottom", "Left", "Right", "Top"}
        local v6 = 0

        for i = 1, 5 do
            v2 = u69
            a1.ComputerFrame.Color = v2[random(1, #v2)]
            v2 = u69
            a1.Color = v2[random(1, #v2)]

            for i2, v in ipairs(v5) do
                v2 = u69
                v1 = a1[v .. "Texture"]
                v1.Color3 = v2[random(1, #v2)]
            end

            v3 = 0.025 + random() * 0.125
            v6 = v6 + v3

            wait(v3)

            if not a1.Parent then
                return
            end
        end

        a1.ComputerFrame.Color = u26
        a1.Color = u21

        for i3, j in ipairs(v5) do
            v4 = a1[j .. "Texture"]
            v4.Color3 = u31
        end

        wait(1.25 - v6)

        if a1.Parent then
            a1.AntennaBall.Color = u36
        end
    end)
end

function u96.GlitchDigitalColors(a1, a2) -- Line: 128; upvalues: PerfDebug (val), u69 (val), random (val)
    PerfDebug.Inc("GlitchFX.Call.GlitchDigitalColors")

    local u10 = Color3.fromRGB(127, 134, 136)
    local u15 = Color3.fromRGB(254, 240, 189)
    local u20 = Color3.fromRGB(213, 202, 156)
    local u25 = Color3.fromRGB(87, 122, 0)
    local v1 = Color3.fromRGB(61, 94, 39)
    a1.AntennaBall.Color = v1

    task.spawn(function()
        -- Line: 137
        -- upvalues: u69 (upval), a1 (val), random (upval), u15 (val), u10 (val), u20 (val), u25 (val)
        local v1, v2, v3, v4
        local v5 = {"Bottom", "Left", "Right", "Top"}
        local v6 = 0

        for i = 1, 5 do
            v2 = u69
            a1.ComputerFrame.Color = v2[random(1, #v2)]
            v2 = u69
            a1.Color = v2[random(1, #v2)]

            for i2, v in ipairs(v5) do
                v2 = u69
                v1 = a1[v .. "Texture"]
                v1.Color3 = v2[random(1, #v2)]
            end

            v3 = 0.025 + random() * 0.125
            v6 = v6 + v3

            wait(v3)

            if not a1.Parent then
                return
            end
        end

        a1.ComputerFrame.Color = u15
        a1.Color = u10

        for i3, j in ipairs(v5) do
            v4 = a1[j .. "Texture"]
            v4.Color3 = u20
        end

        wait(1.25 - v6)

        if a1.Parent then
            a1.AntennaBall.Color = u25
        end
    end)
end

function u96.GlitchPartColor(a1, a2) -- Line: 173; upvalues: PerfDebug (val), u69 (val), random (val)
    PerfDebug.Inc("GlitchFX.Call.GlitchPartColor")

    local Color = a2

    if not Color then
        Color = a1.Color
    end

    task.spawn(function() -- Line: 177; upvalues: u69 (upval), a1 (val), random (upval), Color (val)
        local v1
        local v2 = 0

        for i = 1, 5 do
            v1 = u69
            a1.Color = v1[random(1, #v1)]
            v1 = 0.025 + random() * 0.125
            v2 = v2 + v1

            wait(v1)

            if not a1 then
                return
            end
        end

        a1.Color = Color
    end)
end

function u96.GlitchDigitalBeeFace(a1) -- Line: 193; upvalues: PerfDebug (val), u96 (val)
    PerfDebug.Inc("GlitchFX.Call.GlitchDigitalBeeFace")
    u96.GlitchImageGui(a1.FaceGui.Frame.ImageLabel)
end

function u96.GlitchDigitalBee(a1, a2) -- Line: 198; upvalues: PerfDebug (val), u96 (val), u69 (val), random (val)
    PerfDebug.Inc("GlitchFX.Call.GlitchDigitalBee")
    u96.AuraAroundPart(a1, 2)
    u96.GlitchImageGui(a1.FaceGui.Frame.ImageLabel)

    local u21 = Color3.fromRGB(127, 134, 136)
    local u26 = Color3.fromRGB(254, 240, 189)
    local u31 = Color3.fromRGB(213, 202, 156)
    local u36 = Color3.fromRGB(87, 122, 0)
    local v1 = Color3.fromRGB(61, 94, 39)
    a1.AntennaBall.Color = v1

    task.spawn(function()
        -- Line: 209
        -- upvalues: u69 (upval), a1 (val), random (upval), u26 (val), u21 (val), u31 (val), u36 (val)
        local v1, v2, v3, v4
        local v5 = {"Bottom", "Left", "Right", "Top"}
        local v6 = 0

        for i = 1, 5 do
            v2 = u69
            a1.ComputerFrame.Color = v2[random(1, #v2)]
            v2 = u69
            a1.Color = v2[random(1, #v2)]

            for i2, v in ipairs(v5) do
                v2 = u69
                v1 = a1[v .. "Texture"]
                v1.Color3 = v2[random(1, #v2)]
            end

            v3 = 0.025 + random() * 0.125
            v6 = v6 + v3

            wait(v3)

            if not a1.Parent then
                return
            end
        end

        a1.ComputerFrame.Color = u26
        a1.Color = u21

        for i3, j in ipairs(v5) do
            v4 = a1[j .. "Texture"]
            v4.Color3 = u31
        end

        wait(1.25 - v6)

        if a1.Parent then
            a1.AntennaBall.Color = u36
        end
    end)
end

function u96.AuraAroundPos(a1, a2, a3) -- Line: 245; upvalues: PerfDebug (val), u96 (val)
    PerfDebug.Inc("GlitchFX.Call.AuraAroundPos")

    if typeof(a1) ~= "Vector3" then
        return
    end

    local Part = Instance.new("Part")

    if typeof(a2) == "Vector3" then
        Part.Size = a2
    elseif type(a2) ~= "number" then
        Part.Size = Vector3.new(6, 6, 6)
    else
        Part.Size = Vector3.new(a2, a2, a2)
    end

    Part.Position = a1
    u96.AuraAroundPart(Part, 1, 2, nil, a3)
end

function u96.AuraAroundPart(a1, a2, a3, a4, a5)
    -- Line: 262
    -- upvalues: PerfDebug (val), u96 (val), random (val), u69 (val), u95 (val), u40 (val), fieldData (val)
    PerfDebug.Inc("GlitchFX.Call.AuraAroundPart")

    if u96.IsEnabled() then
        local Size = a1.Size
        local Position = a1.Position
        local X = Size.X
        local Y = Size.Y
        local Z = Size.Z
        local v1 = a1:Clone()
        local u21 = a5 or 15
        local u22 = a2 or 2

        for i, v in ipairs(v1:GetChildren()) do
            if not v:IsA("SpecialMesh") and not v:IsA("CylinderMesh") then
                v:Destroy()
            end
        end

        v1.Anchored = true
        v1.CanCollide = false
        v1.CastShadow = false
        v1.Transparency = 0
        local u44 = v1:Clone()
        u44.Name = "GlitchPart"
        u44.Anchored = true
        u44.CanCollide = false
        u44.Material = Enum.Material.Neon
        u44.CastShadow = false
        local u51 = a3 or 1

        if a4 then
            Position = a4 + Position
        end

        local u57 = 1.66666 / u21
        task.spawn(function()
            -- Line: 294
            -- upvalues: u21 (val), random (upval), X (val), u22 (val), Y (val), u51 (val), Z (val), Position (ref)
            -- upvalues: u44 (val), u69 (upval), u95 (upval), PerfDebug (upval), u40 (upval), fieldData (upval)
            -- upvalues: u57 (val)
            local v1, v2, v3, v4, v5, v6, v7, v8
            local v9 = 0

            while v9 < u21 do
                v1 = 2 + random(4)
                v4 = TweenInfo.new(random() * 0.3, Enum.EasingStyle.Elastic, 0, (random(2)) + random(4))

                for i = 1, v1 do
                    v8 = (Vector3.new((random() - 0.5) * X * 2 * 0.4 * u22, (random() - 0.5) * Y * 2 * 0.4 * u22 * u51, (random() - 0.5) * Z * 2 * 0.4 * u22))
                        + Position
                    v2 = Vector3.new(X * 0.1 + random() * X * 0.4 * u22, Y * 0.025 + random() * Y * 0.1 * u22 * u51, Z * 0.1 + random() * Z * 0.4 * u22)
                    v3 = v8
                        + Vector3.new(X * (random() - 0.5) * 0.15 * u22, Y * (random() - 0.5) * 0.05 * u22 * u51, Z * (random() - 0.5) * 0.15 * u22)

                    if 0.5 <= random() then
                        v7 = v3
                        v3 = v8
                        v8 = v7
                    end

                    v6 = (random() + random()) * 0.5
                    v5 = u44:clone()
                    v5.Position = v8
                    v5.Size = v2
                    v5.Parent = workspace.Particles

                    if not (random() < 0.5) then
                        v5.Transparency = 0.8 - math.random() * 0.8
                        v8 = u95
                        v5.Color = v8[random(1, #v8)]
                    else
                        v5.Material = Enum.Material.ForceField
                        v2 = u69
                        v5.Color = v2[random(1, #v2)]
                    end

                    PerfDebug.Inc("GlitchFX.TweenCreate")

                    u40:Create(
                        v5,
                        v4,
                        {Position = v3}
                    ):Play()

                    fieldData(v5, v6)
                end

                v9 = v9 + v1
                wait(u57)
            end
        end)

        v1:Destroy()
        u44:Destroy()
    end
end

function u96.AuraAroundZonePart(a1, a2, a3, a4, a5)
    -- Line: 345
    -- upvalues: PerfDebug (val), u96 (val), random (val), u69 (val), u95 (val), u40 (val), fieldData (val)
    PerfDebug.Inc("GlitchFX.Call.AuraAroundZonePart")

    if u96.IsEnabled() then
        local Size = a1.Size
        local Position = a1.Position
        local X = Size.X
        local Y = Size.Y
        local Z = Size.Z
        local v1 = a1:Clone()
        v1.Anchored = true
        v1.CanCollide = false
        v1.CastShadow = false
        v1.Transparency = 0
        local u27 = v1:Clone()
        u27.Name = "GlitchPart"
        u27.Anchored = true
        u27.CanCollide = false
        u27.Material = Enum.Material.Neon
        u27.CastShadow = false

        if a4 then
            Position = a4 + Position
        end

        local u35 = 1.66666 / a5
        local u37 = a2 * 0.5

        task.spawn(function()
            -- Line: 370
            -- upvalues: a5 (val), random (upval), X (val), a2 (val), Y (val), Z (val), Position (ref), u37 (val)
            -- upvalues: a3 (val), u27 (val), u69 (upval), u95 (upval), PerfDebug (upval), u40 (upval)
            -- upvalues: fieldData (upval), u35 (val)
            local v1, v2, v3, v4, v5, v6, v7, v8
            local v9 = 0

            while v9 < a5 do
                v1 = 2 + random(4)
                v4 = TweenInfo.new(random() * 0.3, Enum.EasingStyle.Elastic, 0, (random(2)) + random(4))

                for i = 1, v1 do
                    v8 = (Vector3.new((random() - 0.5) * X * 2 * 0.4 * a2, (random() - 0.5) * Y * 2 * 0.4 * a2, (random() - 0.5) * Z * 2 * 0.4 * a2))
                        + Position
                    v2 = Vector3.new(X * 0.1 + random() * X * 0.4 * u37, Y * 0.025 + random() * Y * 0.1 * u37 * a3, Z * 0.1 + random() * Z * 0.4 * u37)
                    v3 = v8
                        + Vector3.new(X * (random() - 0.5) * 0.15 * a2, Y * (random() - 0.5) * 0.05 * a2, Z * (random() - 0.5) * 0.15 * a2)

                    if 0.5 <= random() then
                        v7 = v3
                        v3 = v8
                        v8 = v7
                    end

                    v6 = (random() + random()) * 0.5
                    v5 = u27:clone()
                    v5.Position = v8
                    v5.Size = v2
                    v5.Parent = workspace.Particles

                    if not (random() < 0.5) then
                        v5.Transparency = 0.8 - math.random() * 0.3
                        v8 = u95
                        v5.Color = v8[random(1, #v8)]
                    else
                        v5.Material = Enum.Material.ForceField
                        v2 = u69
                        v5.Color = v2[random(1, #v2)]
                    end

                    PerfDebug.Inc("GlitchFX.TweenCreate")

                    u40:Create(
                        v5,
                        v4,
                        {Position = v3}
                    ):Play()

                    fieldData(v5, v6)
                end

                v9 = v9 + v1
                wait(u35)
            end
        end)

        v1:Destroy()
        u27:Destroy()
    end
end

function u96.AuraAroundToken(a1, a2, a3, a4)
    -- Line: 421
    -- upvalues: PerfDebug (val), u96 (val), random (val), u69 (val), u95 (val), u40 (val), fieldData (val)
    PerfDebug.Inc("GlitchFX.Call.AuraAroundToken")

    if u96.IsEnabled() then
        local Size = a1.Size
        local Position = a1.Position
        local X = Size.X
        local Y = Size.Y
        local Z = Size.Z
        local v1 = a1:Clone()
        v1.Anchored = true
        v1.CanCollide = false
        v1.CastShadow = false
        v1.Transparency = 0
        local u26 = v1:Clone()
        u26.Name = "GlitchPart"
        u26.Anchored = true
        u26.CanCollide = false
        u26.Material = Enum.Material.Neon
        u26.CastShadow = false

        if a3 then
            Position = a3 + Position
        end

        local u34 = 1.66666 / a4
        task.spawn(function()
            -- Line: 445
            -- upvalues: a4 (val), random (upval), X (val), a2 (val), Y (val), Z (val), Position (ref), u26 (val)
            -- upvalues: u69 (upval), u95 (upval), PerfDebug (upval), u40 (upval), fieldData (upval), u34 (val)
            local v1, v2, v3, v4, v5, v6, v7, v8
            local v9 = 0

            while v9 < a4 do
                v1 = 2 + random(4)
                v4 = TweenInfo.new(random() * 0.3, Enum.EasingStyle.Elastic, 0, (random(2)) + random(4))

                for i = 1, v1 do
                    v8 = (Vector3.new((random() - 0.5) * X * 2 * 0.4 * a2 * 2, (random() - 0.5) * Y * 2 * 0.4 * a2 * 2, (random() - 0.5) * Z * 2 * 0.4 * a2 * 2))
                        + Position
                    v2 = Vector3.new(X * 0.1 + random() * X, Y * 0.1 + random() * Y, Z * 0.1 + random() * Z)
                    v3 = v8
                        + Vector3.new(X * (random() - 0.5) * 0.15 * a2 * 2, Y * (random() - 0.5) * 0.05 * a2 * 2, Z * (random() - 0.5) * 0.15 * a2 * 2)

                    if 0.5 <= random() then
                        v7 = v3
                        v3 = v8
                        v8 = v7
                    end

                    v6 = (random() + random()) * 0.5
                    v5 = u26:clone()
                    v5.Position = v8
                    v5.Size = v2
                    v5.Parent = workspace.Particles

                    if not (random() < 0.5) then
                        v5.Transparency = 0.8 - math.random() * 0.3
                        v8 = u95
                        v5.Color = v8[random(1, #v8)]
                    else
                        v5.Material = Enum.Material.ForceField
                        v2 = u69
                        v5.Color = v2[random(1, #v2)]
                    end

                    PerfDebug.Inc("GlitchFX.TweenCreate")

                    u40:Create(
                        v5,
                        v4,
                        {Position = v3}
                    ):Play()

                    fieldData(v5, v6)
                end

                v9 = v9 + v1
                wait(u34)
            end
        end)

        v1:Destroy()
        u26:Destroy()
    end
end

function u96.GlitchImageGui(a1)
    -- Line: 496
    -- upvalues: PerfDebug (val), u96 (val), new_2 (val), u35 (val), new (val), random (val), u114 (val), u69 (val)
    -- upvalues: u40 (val), fieldData (val)
    PerfDebug.Inc("GlitchFX.Call.GlitchImageGui")

    if u96.IsEnabled() then
        local AbsoluteSize = a1.AbsoluteSize
        local AbsolutePosition = a1.AbsolutePosition
        local X = AbsoluteSize.X
        local Y = AbsoluteSize.Y
        local v1 = new_2(0, X, 0, Y)

        new_2(0, AbsolutePosition.X, 0, AbsolutePosition.Y)

        local u28 = a1:clone()
        u35:RemoveTag(u28, "GlitchEffect")

        u28.Size = v1
        u28.AnchorPoint = new()
        local ImageTransparency = a1.ImageTransparency
        a1.ImageTransparency = 1

        task.spawn(function()
            -- Line: 512
            -- upvalues: random (upval), new_2 (upval), X (val), Y (val), u114 (upval), u69 (upval), a1 (val)
            -- upvalues: PerfDebug (upval), u40 (upval), u28 (val), fieldData (upval)
            local v1, v2, v3, v4, v5, v6, v7, v8, v9
            local v10 = 0

            while v10 < 12 do
                v1 = 3 + random(6)
                v5 = TweenInfo.new(random() * 0.3, Enum.EasingStyle.Elastic, 0, (random(2)) + random(4))

                for i = 1, v1 do
                    v6 = new_2(0, (random() - 0.5) * X * 2, 0, random() * Y)
                    v7 = new_2(0, random() * X * 0.5, 0, random() * Y * 0.1)
                    v8 = v6 + new_2((random() - 0.5) * 0.15, 0, (random() - 0.5) * 0.05, 0)

                    if not (random() < 0.5) then
                        v9 = v8
                        v8 = v6
                    else
                        v9 = v6
                    end

                    v2 = (random() + random()) * 0.5
                    v3 = u114:clone()
                    v4 = u69
                    v3.BackgroundColor3 = v4[random(1, #v4)]
                    v3.Position = v9
                    v3.Size = v7 + v7
                    v3.Parent = a1

                    PerfDebug.Inc("GlitchFX.TweenCreate")

                    u40:Create(
                        v3,
                        v5,
                        {Position = v8}
                    ):Play()

                    v4 = u28:clone()
                    v4.Position = v7 - v6
                    v9 = u69
                    v4.ImageColor3 = v9[random(1, #v9)]
                    v4.Parent = v3

                    fieldData(v3, v2)
                end

                v10 = v10 + v1
                wait(0.016666666666666666)
            end
        end)

        local v2 = TweenInfo.new(0.4, Enum.EasingStyle.Elastic, 0)
        PerfDebug.Inc("GlitchFX.TweenCreate")

        u40:Create(
            a1,
            v2,
            {ImageTransparency = 0}
        ):Play()
    end
end

function u96.GlitchDigitalShopGui(a1)
    -- Line: 555
    -- upvalues: PerfDebug (val), u96 (val), new_2 (val), u35 (val), new (val), random (val), u114 (val), u69 (val)
    -- upvalues: u40 (val), fieldData (val)
    PerfDebug.Inc("GlitchFX.Call.GlitchDigitalShopGui")

    if u96.IsEnabled() then
        local AbsoluteSize = a1.AbsoluteSize
        local AbsolutePosition = a1.AbsolutePosition
        local X = AbsoluteSize.X
        local Y = AbsoluteSize.Y
        local v1 = new_2(0, X, 0, Y)

        new_2(0, AbsolutePosition.X, 0, AbsolutePosition.Y)

        local u28 = a1:clone()
        u35:RemoveTag(u28, "GlitchEffect")

        u28.Size = v1
        u28.AnchorPoint = new()
        local ImageTransparency = a1.ImageTransparency
        a1.ImageTransparency = 1

        task.spawn(function()
            -- Line: 571
            -- upvalues: random (upval), new_2 (upval), X (val), Y (val), u114 (upval), u69 (upval), a1 (val)
            -- upvalues: PerfDebug (upval), u40 (upval), u28 (val), fieldData (upval)
            local v1, v2, v3, v4, v5, v6, v7, v8, v9
            local v10 = 0

            while v10 < 8 do
                v1 = 3 + random(6)
                v5 = TweenInfo.new(random() * 0.3, Enum.EasingStyle.Elastic, 0, (random(2)) + random(4))

                for i = 1, v1 do
                    v6 = new_2(0, (random() - 0.5) * X * 2, 0, random() * Y)
                    v7 = new_2(0, random() * X * 0.5, 0, random() * Y * 0.1)
                    v8 = v6 + new_2((random() - 0.5) * 0.15, 0, (random() - 0.5) * 0.05, 0)

                    if not (random() < 0.5) then
                        v9 = v8
                        v8 = v6
                    else
                        v9 = v6
                    end

                    v2 = (random() + random()) * 0.5
                    v3 = u114:clone()
                    v4 = u69
                    v3.BackgroundColor3 = v4[random(1, #v4)]
                    v3.Position = v9
                    v3.Size = v7 + v7
                    v3.Parent = a1

                    PerfDebug.Inc("GlitchFX.TweenCreate")

                    u40:Create(
                        v3,
                        v5,
                        {Position = v8}
                    ):Play()

                    v4 = u28:clone()
                    v4.Position = v7 - v6
                    v9 = u69
                    v4.ImageColor3 = v9[random(1, #v9)]
                    v4.Parent = v3

                    fieldData(v3, v2)
                end

                v10 = v10 + v1
                wait(0.016666666666666666)
            end
        end)

        local v2 = TweenInfo.new(0.4, Enum.EasingStyle.Elastic, 0)
        PerfDebug.Inc("GlitchFX.TweenCreate")

        u40:Create(
            a1,
            v2,
            {ImageTransparency = 0}
        ):Play()
    end
end

function u96.RunForPartWithFade(a1, a2)
    -- Line: 614
    -- upvalues: PerfDebug (val), u40 (val), fieldData (val), random (val), u69 (val)
    local v1, v2, v3, v4, v5, v6, v7
    PerfDebug.Inc("GlitchFX.Call.RunForPartWithFade")

    local Size = a1.Size
    local Position = a1.Position
    local X = Size.X
    local Y = Size.Y
    local Z = Size.Z
    a1.Transparency = 1
    local u256 = a1:Clone()

    for i, v in ipairs(u256:GetChildren()) do
        v:Destroy()
    end

    u256.Anchored = true
    u256.CanCollide = false
    u256.CastShadow = false
    u256.Parent = workspace
    u256.Transparency = 0
    local v8 = u256:Clone()
    v8.Name = "GlitchPart"
    v8.Anchored = true
    v8.CanCollide = false
    v8.Material = Enum.Material.Neon
    v8.CastShadow = false
    local u50 = TweenInfo.new(0.2, Enum.EasingStyle.Quint, 0, 0, false)
    local v9 = {Transparency = 1}

    PerfDebug.Inc("GlitchFX.TweenCreate")

    local v10 = u40:Create(u256, u50, v9)

    if a2 then
        v10.Completed:Connect(function() -- Line: 643; upvalues: u256 (val), u50 (val), PerfDebug (upval), u40 (upval)
            wait(0.6)
            PerfDebug.Inc("GlitchFX.TweenCreate")

            u40:Create(
                u256,
                u50,
                {Transparency = 0}
            ):Play()
        end)
    end

    v10:Play()
    fieldData(u256, 2)

    v10 = 0

    while v10 < 10 do
        v9 = random(3)
        v1 = TweenInfo.new(random() * 0.3, Enum.EasingStyle.Elastic, 0, (random(2)) + random(4))

        for i2 = 1, v9 do
            v5 = Vector3.new((random() - 0.5) * X * 2 * 0.4, (random() - 0.5) * X * 2 * 0.4, ((random()) - 0.5) * Z * 2 * 0.4)
                + Position
            v6 = Vector3.new(X * 0.1 + random() * X * 0.4, Y * 0.05 + random() * Y * 0.2, Z * 0.1 + random() * Z * 0.4)
            v7 = v5
                + Vector3.new(X * (random() - 0.5) * 0.15, Y * (random() - 0.5) * 0.05, Z * ((random()) - 0.5) * 0.15)

            if 0.5 <= random() then
                v4 = v5
                v5 = v7
                v7 = v4
            end

            v3 = (random() + random()) * 0.5
            v2 = v8:clone()
            v2.Position = v5
            v2.Size = v6
            v2.Color = u69[random(1, #u69)]
            v2.Parent = u256

            PerfDebug.Inc("GlitchFX.TweenCreate")

            u40:Create(
                v2,
                v1,
                {Position = v7}
            ):Play()

            fieldData(v2, v3)
        end

        v10 = v10 + v9
        wait(0.016666666666666666)
    end
end

function u96.RunForPartOld(a1)
    -- Line: 691
    -- upvalues: PerfDebug (val), random (val), u69 (val), u40 (val), fieldData (val)
    local v1, v2, v3, v4, v5, v6, v7, v8
    PerfDebug.Inc("GlitchFX.Call.RunForPartOld")

    local Size = a1.Size
    local Position = a1.Position
    local X = Size.X
    local Y = Size.Y
    local Z = Size.Z
    local v9 = a1:Clone()
    v9.Name = "GlitchPart"
    v9.Anchored = true
    v9.CanCollide = false
    v9.Material = Enum.Material.Neon
    v9.CastShadow = false
    a1.Transparency = 0.5
    local v10 = 0
    local v11 = a1

    while v10 < 30 do
        v7 = random(7)
        v8 = TweenInfo.new(random() * 0.3, Enum.EasingStyle.Elastic, 0, (random(2)) + random(4))

        for i = 1, v7 do
            v4 = Vector3.new((random() - 0.5) * X * 2 * 0.2, (random() - 0.5) * X * 2 * 0.2, ((random()) - 0.5) * Z * 2 * 0.2)
                + Position
            v5 = Vector3.new(X * 0.1 + random() * X * 0.4, Y * 0.05 + random() * Y * 0.2, Z * 0.1 + random() * Z * 0.4)
            v6 = v4
                + Vector3.new(X * (random() - 0.5) * 0.15, Y * (random() - 0.5) * 0.05, Z * ((random()) - 0.5) * 0.15)

            if 0.5 <= random() then
                v3 = v4
                v4 = v6
                v6 = v3
            end

            v2 = (random() + random()) * 0.5
            v1 = v9:clone()
            v1.Position = v4
            v1.Size = v5
            v1.Color = u69[random(1, #u69)]
            v1.Parent = v11

            PerfDebug.Inc("GlitchFX.TweenCreate")

            u40:Create(
                v1,
                v8,
                {Position = v6}
            ):Play()

            fieldData(v1, v2)
        end

        v10 = v10 + v7
        task.wait()
    end

    v11.Transparency = 1
    wait(0.5)

    v11.Transparency = 0
end

return u96