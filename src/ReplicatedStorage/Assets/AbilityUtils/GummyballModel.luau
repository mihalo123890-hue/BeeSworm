--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Assets.AbilityUtils.GummyballModel
-- Decompile time: 4.36 ms

local u0 = {}
u0.__index = u0
local u5 = Color3.fromRGB(242, 129, 255)
local u10 = Color3.fromRGB(33, 255, 171)
local u11 = {}

function u0.new(a1) -- Line: 10; upvalues: u5 (val), u10 (val), u0 (val), u11 (val)
    local v1, v2, v3, v4
    local Pos = a1.Pos
    local Dir = a1.Dir
    local Rect = a1.Rect
    local v5 = math.clamp(a1.Stacks / 1000, 0, 1)
    local v6 = Vector3.new(4, 4, 4):Lerp(Vector3.new(12, 12, 12), v5)
    local u19 = v6.X * 0.5
    local v7 = Pos.Y + u19
    local v8 = script.Ball:Clone()
    v8.Size = v6
    v8.Position = Vector3.new(Pos.X, v7, Pos.Z)
    v8.Parent = workspace.Camera
    local v9 = v8.Size * 0.2
    local v10 = {}
    local v11 = {}

    for i = 1, 3 do
        v1 = v8:Clone()
        v1.GuiAttach:Destroy()

        v2 = i * 0.3333333333333333
        v1.Color = u5:Lerp(u10, v2)
        v1.Size = v8.Size:Lerp(v9, (math.pow(v2, 0.85)))
        v1.Parent = workspace.Camera
        v1.Transparency = v2 * 0.5
        v10[v1] = v1.Transparency

        table.insert(v11, v1)
    end

    v9 = math.pow(v5, 1.5)
    local u91 = v9 * 70 + 50
    local u93 = v9 * 9 + 1
    v9 = {
        ID = a1.ID,
        Active = true,
        Part = v8,
        Size = v6,
        Radius = u19,
        WallHits = 0,
        Y = v7,
        Trail = v11,
        PowerPercent = v5,
        Dur = u93,
        Vel = u91,
        PartTrans = v10,
    }

    setmetatable(v9, u0)

    u11[v9.ID] = v9
    local u135 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Utils")):WaitForChild("Utils").Geom2D)
    local u138 = Rect[1]
    local u139 = Rect[2]
    local u140 = Rect[3]
    local u141 = Rect[4]

    local function getWallNormal(a1) -- Line: 65; upvalues: u138 (val), u140 (val), u139 (val), u141 (val)
        local X = a1.X
        local Y = a1.Y
        local v1 = if not ((math.abs(X - u138)) <= 0.001) then
            if not ((math.abs(X - u140)) <= 0.001) then 0 else -1
        else
            1
        local v2 = if not ((math.abs(Y - u139)) <= 0.001) then
            if not ((math.abs(Y - u141)) <= 0.001) then 0 else -1
        else
            1

        if v1 ~= 0 and v2 ~= 0 then
            return Vector2.new(v1 * 0.707106769, v2 * 0.707106769)
        end

        return Vector2.new(v1, v2)
    end

    local u143 = 1 / u91
    local u144 = 0
    local u150 = Vector2.new(Pos.X, Pos.Z)
    local u153 = Dir
    local u154 = {{0, u150, Dir}}
    local u159 = true

    local function addNextKeypoint()
        -- Line: 102
        -- upvalues: u150 (ref), u153 (ref), u135 (val), u138 (val), u139 (val), u140 (val), u141 (val), u159 (ref)
        -- upvalues: u144 (ref), u143 (val), u93 (val), u91 (val), u19 (val), getWallNormal (val), u154 (val)
        local v1, v2, v3, v4
        local v5 = u150
        v1, _, v2 = u135.LineSecRectIntersection(v5, u150 + u153 * 999999999, u138, u139, u140, u141)

        if not v1 then
            u159 = false
            return true
        end

        local v6 = Vector2.new(math.clamp(v1.X, u138, u140), (math.clamp(v1.Y, u139, u141)))
        v1 = u144 + (math.sqrt(v2)) * u143

        if not (u93 <= v1) then
            v4 = false
            u144 = v1
            v3 = v6 - u153 * u19
            local v7 = getWallNormal(v6)
            u153 = u153 - 2 * u153:Dot(v7) * v7
        else
            v2 = u93 - u144
            v3 = v5 + u153 * u91 * v2
            v4 = true
            u144 = u93
        end

        u150 = v3
        table.insert(
            u154,
            {u144, v3, u153}
        )

        return v4
    end

    local v12 = u159

    while not addNextKeypoint() do end

    v9.Keypoints = u154

    if not v12 then
        v9.Part:Destroy()
        return nil
    end

    local v13 = #u154

    for j = 2, v13 do
        v3 = u154[j - 1]
        v4 = u154[j]

        table.insert(v4, 1 / (v4[1] - v3[1]))
        table.insert(v4, v4[2] - v3[2])
    end

    return v9
end

function u0.Animate(a1) -- Line: 151; upvalues: u11 (val)
    local NumberTween = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("NumberTween"))
    local Keypoints = a1.Keypoints
    local u21 = 1
    local u22 = 1
    local Part = a1.Part
    local PowerPercent = a1.PowerPercent
    local SoundLaunch = Part.SoundLaunch
    SoundLaunch.Volume = 0.5 + 1.5 * PowerPercent
    SoundLaunch.PlaybackSpeed = 0.95 * (1.1 - 0.2 * PowerPercent) + math.random() * 0.1

    SoundLaunch:Play()

    local u43 = a1.Dur - 1
    local TextLabel = Part.GuiAttach.Gui.TextLabel
    local SoundTools = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Effects")):WaitForChild("SoundTools"))
    local u67 = os.clock()

    NumberTween.new({
        Start = 0,
        Goal = a1.Dur,
        Dur = a1.Dur,
        OnUpdate = function(a1_2)
            -- Line: 172
            -- upvalues: u43 (val), Part (val), TextLabel (val), a1 (val), Keypoints (val), u22 (ref), u21 (ref)
            -- upvalues: SoundTools (val), u67 (ref)
            local v1, v2

            if u43 < a1_2 then
                local v3
                v2 = math.clamp((a1_2 - u43) * 1, 0, 1)
                v1 = v2 * v2
                Part.Transparency = v1
                TextLabel.TextTransparency = v1
                TextLabel.TextStrokeTransparency = v1

                for i, v in ipairs(a1.Trail) do
                    v3 = a1.PartTrans[v]
                    v.Transparency = v3 + (1 - a1.PartTrans[v] * v1)
                end
            end

            v1 = Keypoints[u22]
            v2 = Keypoints[math.min(u22 + 1, #Keypoints)]

            if v1 and v2 then
                local v4, v5, v6, v7

                while not (a1_2 <= v2[1]) do
                    u22 = u22 + 1
                    a1.WallHits = a1.WallHits + 1
                    v4 = Keypoints[math.min(u22 + 1, #Keypoints)]

                    if v4 and v2 ~= v4 then
                        v1 = v2
                        v2 = v4
                        continue
                    end

                    if v2 and v4 then
                        if u22 ~= u21 then
                            u21 = u22
                            v1 = script.BounceSound:Clone()
                            v1.PlaybackSpeed = (u22 - 1) * 0.09090909090909091 + 1

                            SoundTools.Play(v1, Part.Position)
                        end

                        if v2 == v4 then
                            v5 = v4[2]
                            Part.CFrame = CFrame.new((Vector3.new(v5.X, a1.Y, v5.Y)))

                            return
                        end

                        v5 = a1_2 - v2[1]
                        v6 = v4[1] - v2[1]
                        v6 = v5 * v4[4]
                        v5 = v2[2] + v4[5] * v6
                        Part.CFrame = CFrame.new((Vector3.new(v5.X, a1.Y, v5.Y)))

                        if a1.Trail then
                            v6 = os.clock()
                            v5 = v6 - u67
                            v7 = if not (v5 > 0.08) then math.min(1, v5 * 12.5) else 1
                            u67 = v6
                            v6 = Part

                            for i2, i3 in ipairs(a1.Trail) do
                                v5 = i3.Position:Lerp(v6.Position, v7)
                                i3.CFrame = CFrame.new(v5)
                                v6 = i3
                            end
                        end

                        return
                    end

                    return
                end

                v4 = v2
                v2 = v1

                if v2 and v4 then
                    if u22 ~= u21 then
                        u21 = u22
                        v1 = script.BounceSound:Clone()
                        v1.PlaybackSpeed = (u22 - 1) * 0.09090909090909091 + 1

                        SoundTools.Play(v1, Part.Position)
                    end

                    if v2 == v4 then
                        v5 = v4[2]
                        Part.CFrame = CFrame.new((Vector3.new(v5.X, a1.Y, v5.Y)))

                        return
                    end

                    v5 = a1_2 - v2[1]
                    v6 = v4[1] - v2[1]
                    v6 = v5 * v4[4]
                    v5 = v2[2] + v4[5] * v6
                    Part.CFrame = CFrame.new((Vector3.new(v5.X, a1.Y, v5.Y)))

                    if a1.Trail then
                        v6 = os.clock()
                        v5 = v6 - u67
                        v7 = if not (v5 > 0.08) then math.min(1, v5 * 12.5) else 1
                        u67 = v6
                        v6 = Part

                        for i4, j in ipairs(a1.Trail) do
                            v5 = j.Position:Lerp(v6.Position, v7)
                            j.CFrame = CFrame.new(v5)
                            v6 = j
                        end
                    end
                end
            end
        end,
        OnComplete = function() -- Line: 245; upvalues: a1 (val), Part (val), u11 (upval)
            a1.Active = nil
            Part:Destroy()

            if a1.Trail then
                for i, v in ipairs(a1.Trail) do
                    v:Destroy()
                end
            end

            u11[a1.ID] = nil
        end,
    }):Play()
end

function u0.GetPos(a1) -- Line: 258
    return a1.Part.Position
end

function u0.IsActive(a1) -- Line: 262
    return a1.Active
end

local Size = script.Ball.GuiAttach.Gui.TextLabel.Size

function u0.UpdateCombo(a1, a2) -- Line: 268; upvalues: u11 (val), Size (val)
    local v1 = u11[a1]

    if v1 and v1.Active then
        local GuiAttach = v1.Part:FindFirstChild("GuiAttach")

        if not GuiAttach then
            return
        end

        local ComboSound = v1.Part.ComboSound
        local v2 = a2 - 1
        ComboSound.PlaybackSpeed = math.min(3, 0.6 + v2 * 0.5)
        ComboSound.Volume = math.min(0.5, 0.2 * v2) + 0.5

        ComboSound:Play()

        local v3 = math.clamp(tonumber(a2) or 0, 0, 1000) * 0.01 + 1
        local v4 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Utils")):WaitForChild("Utils").DecimalShorten)(v3)
        local TextLabel = GuiAttach.Gui.TextLabel
        TextLabel.Text = "x" .. v4
        TextLabel.Size = UDim2.new(0.2, 0, 0.2, 0)

        TextLabel:TweenSize(Size, Enum.EasingDirection.Out, Enum.EasingStyle.Elastic, 0.5, true)
    end
end

return u0