--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Client.Systems.LocalPopStarManager
-- Decompile time: 2.80 ms

local u0 = {}
local Orbiter = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Animation")):WaitForChild("Orbiter"))

require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Effects")):WaitForChild("ParticleTools"))

local Value = (((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Config")):WaitForChild("Config").PopStarDur.Value
local u58 = nil
local u59 = 0
local u64 = Color3.fromRGB(31, 201, 235)
local u69 = Color3.fromRGB(255, 255, 255)
local Value_2 = ((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Config")):WaitForChild("Config")).PopStarMaxStacks.Value

function u0.CharToStar(a1) -- Line: 14; upvalues: u58 (ref)
    if not u58 then
        return nil
    end

    if a1 and a1.Parent then
        return u58[a1]
    end

    return nil
end

function u0.HeadToStarCF(a1) -- Line: 26
    local CFrame_2 = a1.CFrame
    local Position = CFrame_2.Position
    local v1 = Vector3.new(Position.X, Position.Y + 5, Position.Z)
    local LookVector = CFrame_2.LookVector

    return CFrame.new(v1, v1 + (Vector3.new(LookVector.X, 0, LookVector.Z)))
end

function u0.MakeStar(a1)
    -- Line: 39
    -- upvalues: u58 (ref), u0 (val), u59 (ref), Value (val), u64 (val), u69 (val), Orbiter (val)
    local v1

    if not u58 then
        u58 = {}

        if not workspace.Particles:FindFirstChild("PopStars") then
            local Folder = Instance.new("Folder")
            Folder.Name = "PopStars"
            Folder.Parent = workspace.Particles
        end
    end

    local Char = a1.Char

    if not Char or u58[Char] then
        return nil
    end

    if not (if not Char or Char.Parent == nil then
        nil
    else
        Char:FindFirstChild("UpperTorso")
            or Char:FindFirstChild("Torso") or Char:FindFirstChild("HumanoidRootPart") or nil) then
        return nil
    end

    local v2 = u0.HeadToStarCF(v1)

    if not v2 then
        return nil
    end

    local u46 = {Active = true}
    u46.StartTime = tick()
    u46.Head = v1
    u46.Char = Char
    u46.Age = 0
    u46.Volume = 1
    u46.CollectColor = 0
    u46.LastUpdateAge = 0
    u46.Scale = 1
    u46.LastGoo = 0
    local v3 = script["Pop Star"]:Clone()
    v3.CFrame = v2
    v3.Size = Vector3.new(5.0279998779296875, 4.815000057220459, 1.5570000410079956)
    local BodyGyro = v3:FindFirstChild("BodyGyro")

    if BodyGyro then
        BodyGyro.CFrame = v2
    end

    v3.Parent = workspace.Particles.PopStars
    local Song = v3:FindFirstChild("Song")

    if Song and Song:IsA("Sound") then
        Song:Play()

        u46.MusicDampener = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Effects")):WaitForChild("MusicPlayer")).AddSoundDampener(v3, 250, 1.05)
    end

    u59 = u59 + 1
    local v4 = Orbiter.new({
        Root = v1,
        Dur = Value,
        Model = v3,
        Scale = 1,
        OnUpdate = function(a1) -- Line: 100; upvalues: Value (upval), u46 (val), u64 (upval), u69 (upval)
            local GuiAttach = a1.Model:FindFirstChild("GuiAttach")
            local Gui = GuiAttach and GuiAttach:FindFirstChild("Gui")
            local v1 = Gui and Gui:FindFirstChild("Frame")
            local ProgressBar = v1 and v1:FindFirstChild("ProgressBar")
            v1 = ProgressBar and ProgressBar:FindFirstChild("FillBar")
            local v2 = 1 - math.clamp(a1.Age / Value, 0, 1)

            if v1 then
                v1.Size = UDim2.new(v2, 0, 1, 0)
            end

            local v3 = math.sqrt(v2)
            local Model = u46.Model and u46.Model:FindFirstChild("Song")

            if Model and Model:IsA("Sound") then
                Model.Volume = u46.Volume * 0.2 + u46.Volume * (v3 * 0.8)
            end

            if u46.MusicDampener then
                u46.MusicDampener.Power = v3 * 0.8 + 0.5
            end

            if 0 < u46.CollectColor then
                a1.Model.Color = u64:Lerp(u69, u46.CollectColor)
                u46.CollectColor = u46.CollectColor * u46.CollectColor * 0.995

                if u46.CollectColor < 0.05 then
                    u46.CollectColor = 0
                    a1.Model.Color = u64
                end
            end
        end,
        OnExpire = function(a1) -- Line: 129
            (require(((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Effects")):WaitForChild("LocalFX")))).ClientRun(
                "OrbExplode",
                {
                    Pos = a1.Model.Position,
                    Radius = 30,
                    Color = Color3.fromRGB(49, 210, 255),
                    Dur = 1,
                }
            )

            ;(require(((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Effects")):WaitForChild("SoundTools")))).Play(script.EndSound:Clone(), a1.Model.Position)
        end,
        OnDestroy = function(a1) -- Line: 138; upvalues: u58 (upval), Char (val)
            u58[Char] = nil
        end,
    })
    u46.Model = v3
    u46.Orbiter = v4
    u58[Char] = u46
end

function u0.GrowStar(a1) -- Line: 148; upvalues: u58 (ref), Value_2 (val)
    if not u58 then
        return nil
    end

    local Char = a1.Char

    if not Char then
        return nil
    end

    local v1 = u58[Char]

    if v1 and v1.Active then
        local v2 = a1.Bubbles or 0

        if v2 == v1.LastBubbles then
            return nil
        end

        v1.LastBubbles = v2
        local NumberCommas = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("NumberCommas"))
        local Model = v1.Model and v1.Model:FindFirstChild("GuiAttach")
        local Gui = Model and Model:FindFirstChild("Gui")
        local v3 = Gui and Gui:FindFirstChild("Frame")
        local TextLabel = v3 and v3:FindFirstChild("TextLabel")

        if TextLabel then
            TextLabel.Text = NumberCommas(v2)
        end

        local v4 = math.pow(math.clamp(v2 / Value_2, 0, 1), 2)
        local Model_2 = v1.Model and v1.Model:FindFirstChild("Song")

        if Model_2 and Model_2:IsA("Sound") then
            Model_2.EmitterSize = v4 * 20 + 30
        end

        v1.Volume = v4 * 0.75 + 1
        v3 = v4 * 2 + 1

        if v1.Orbiter then
            v1.Orbiter.Scale = v3
        end

        v1.Scale = v3
        local Model_3 = v1.Model and v1.Model:FindFirstChild("Bubbles")

        if Model_3 then
            Model_3.Rate = v4 * 25 + 5
        end

        local Model_4 = v1.Model and v1.Model:FindFirstChild("Sparkles")

        if Model_4 then
            Model_4.Rate = v4 * 16 + 15
        end

        if v1.Model then
            v1.Model.Size = Vector3.new(5.0279998779296875, 4.815000057220459, 1.5570000410079956):lerp(Vector3.new(30.167999267578125, 28.889999389648438, 9.342000007629395), v4)
        end

        return
    end

    return nil
end

function u0.DestroyStar(a1) -- Line: 199; upvalues: u58 (ref), u59 (ref)
    if not u58 then
        return nil
    end

    local Char = a1.Char

    if not Char then
        return nil
    end

    local v1 = u58[Char]

    if v1 and v1.Active then
        v1.Active = false
        u59 = u59 - 1

        if v1.Orbiter and v1.Orbiter.Active then
            v1.Orbiter:Destroy()
        end

        return
    end

    return nil
end

function u0.Run(a1) -- Line: 218; upvalues: u0 (val)
    local Action = a1.Action

    if not Action then
        return
    end

    if Action == "Make" then
        return u0.MakeStar(a1)
    end

    if Action == "Grow" then
        return u0.GrowStar(a1)
    end

    if Action == "Destroy" then
        return u0.DestroyStar(a1)
    end

    return nil
end

return u0