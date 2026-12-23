--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Client.Effects.GlitchEffect
-- Decompile time: 3.17 ms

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

local function targetData(a1, a2) -- Line: 23; upvalues: u25 (val)
    u25:AddItem(a1, a2)
end

game:getService("ReplicatedStorage")

local u36 = game:getService("CollectionService")
local u41 = game:getService("TweenService")

game:getService("RunService")

local u47 = {}
local v1 = new_10(1, 1, 1)
local v2 = new_10(0, 1, 0)
local v3 = new_10(1, 1, 0)
local v4 = new_10(0, 1, 1)
u47[1] = v1
u47[2] = v2
u47[3] = v3
u47[4] = v4
u47[5] = new_10(1, 0, 1)
local u76 = Instance.new("Frame")
u76.BackgroundTransparency = 1
u76.BorderSizePixel = 0
u76.ClipsDescendants = true
u76.AnchorPoint = new(0.5, 0.5)
local u84 = true

local function amuletData(a1)
    -- Line: 44
    -- upvalues: u84 (ref), new_2 (val), u36 (val), new (val), random (val), u76 (val), u47 (val), u41 (val), u25 (val)
    if u84 then
        local v1, v2, v3, v4, v5, v6, v7, v8, v9
        u84 = false
        local AbsoluteSize = a1.AbsoluteSize
        local AbsolutePosition = a1.AbsolutePosition
        local X = AbsoluteSize.X
        local Y = AbsoluteSize.Y
        local v10 = new_2(0, X, 0, Y)

        new_2(0, AbsolutePosition.X, 0, AbsolutePosition.Y)

        local v11 = a1:clone()
        u36:RemoveTag(v11, "GlitchEffect")

        v11.TextStrokeTransparency = 1
        v11.Size = v10
        v11.AnchorPoint = new()
        local TextTransparency = a1.TextTransparency
        a1.TextTransparency = 1
        v10 = 0
        local v12 = a1

        while v10 < 80 do
            v8 = random(7)
            v9 = TweenInfo.new(random() * 0.3, Enum.EasingStyle.Elastic, 0, (random(2)) + random(4))

            for i = 1, v8 do
                v1 = new_2(0, (random() - 0.5) * X * 2, 0, random() * Y)
                v2 = new_2(0, random() * X * 0.5, 0, random() * Y * 0.15)
                v3 = v1 + new_2((random() - 0.5) * 0.15, 0, (random() - 0.5) * 0.05, 0)

                if not (random() < 0.5) then
                    v4 = v3
                    v3 = v1
                else
                    v4 = v1
                end

                v5 = (random() + random()) * 0.5
                v6 = u76:clone()
                v6.BackgroundColor3 = u47[random(1, #u47)]
                v6.Position = v4
                v6.Size = v2 + v2
                v6.Parent = v12

                u41:Create(
                    v6,
                    v9,
                    {Position = v3}
                ):Play()

                v7 = v11:clone()
                v7.Position = v2 - v1
                v7.TextColor3 = u47[random(1, #u47)]
                v7.Parent = v6

                u25:AddItem(v6, v5)
            end

            v10 = v10 + v8
            task.wait()
        end

        u41:Create(
            v12,
            TweenInfo.new(0.4, Enum.EasingStyle.Elastic, 0),
            {TextTransparency = 0}
        ):Play()

        u84 = true
    end
end

local function callback(a1)
    -- Line: 102
    -- upvalues: u84 (ref), new_2 (val), u36 (val), new (val), random (val), u76 (val), u47 (val), u41 (val), u25 (val)
    if u84 then
        local v1, v2, v3, v4, v5, v6, v7, v8, v9
        u84 = false
        local AbsoluteSize = a1.AbsoluteSize
        local AbsolutePosition = a1.AbsolutePosition
        local X = AbsoluteSize.X
        local Y = AbsoluteSize.Y
        local v10 = new_2(0, X, 0, Y)

        new_2(0, AbsolutePosition.X, 0, AbsolutePosition.Y)

        local v11 = a1:clone()
        u36:RemoveTag(v11, "GlitchEffect")

        v11.Size = v10
        v11.AnchorPoint = new()
        local ImageTransparency = a1.ImageTransparency
        a1.ImageTransparency = 1
        v10 = 0
        local v12 = a1

        while v10 < 80 do
            v8 = random(14)
            v9 = TweenInfo.new(random() * 0.3, Enum.EasingStyle.Elastic, 0, (random(2)) + random(4))

            for i = 1, v8 do
                v1 = new_2(0, (random() - 0.5) * X * 2, 0, random() * Y)
                v2 = new_2(0, random() * X * 0.5, 0, random() * Y * 0.1)
                v3 = v1 + new_2((random() - 0.5) * 0.15, 0, (random() - 0.5) * 0.05, 0)

                if not (random() < 0.5) then
                    v4 = v3
                    v3 = v1
                else
                    v4 = v1
                end

                v5 = (random() + random()) * 0.5
                v6 = u76:clone()
                v6.BackgroundColor3 = u47[random(1, #u47)]
                v6.Position = v4
                v6.Size = v2 + v2
                v6.Parent = v12

                u41:Create(
                    v6,
                    v9,
                    {Position = v3}
                ):Play()

                v7 = v11:clone()
                v7.Position = v2 - v1
                v7.ImageColor3 = u47[random(1, #u47)]
                v7.Parent = v6

                u25:AddItem(v6, v5)
            end

            v10 = v10 + v8
            task.wait()
        end

        u41:Create(
            v12,
            TweenInfo.new(0.4, Enum.EasingStyle.Elastic, 0),
            {ImageTransparency = 0}
        ):Play()

        u84 = true
    end
end

local function glitchEffectModule(a1) -- Line: 159; upvalues: amuletData (val), callback (val)
    if a1:IsA("Model") or a1:IsA("BasePart") then
        return
    end

    if not a1:IsA("TextButton") and not a1:IsA("TextLabel") then
        if not a1:IsA("ImageButton") and not a1:IsA("ImageLabel") then
            a1:IsA("Decal")
            return
        end

        callback(a1)

        return
    end

    amuletData(a1)
end

for k, v in pairs(u36:GetTagged("GlitchEffect")) do
    coroutine.wrap(function() -- Line: 184; upvalues: random (val), glitchEffectModule (val), v (val)
        while wait((random() + random()) * 2 + 2.5) do
            glitchEffectModule(v)
        end
    end)()
end

;(u36:GetInstanceAddedSignal("GlitchEffect")):Connect(function(a1)
    -- Line: 174
    -- upvalues: random (val), glitchEffectModule (val)
    coroutine.wrap(function() -- Line: 176; upvalues: random (upval), glitchEffectModule (upval), a1 (val)
        while wait((random() + random()) * 2 + 2.5) do
            glitchEffectModule(a1)
        end
    end)()
end)

return glitchEffectModule