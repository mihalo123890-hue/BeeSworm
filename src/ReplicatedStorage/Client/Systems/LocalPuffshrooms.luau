--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Client.Systems.LocalPuffshrooms
-- Decompile time: 1.06 ms

local v1 = {}
local u1 = false
local u2 = {}
u2.PuffballMushroomModelCommon = script:FindFirstChild("SpawnSound1")
u2.PuffballMushroomModelRare = script:FindFirstChild("SpawnSound2")
u2.PuffballMushroomModelEpic = script:FindFirstChild("SpawnSound3")
u2.PuffballMushroomModelLegendary = script:FindFirstChild("SpawnSound4")
u2.PuffballMushroomModelMythic = script:FindFirstChild("SpawnSound4")

function v1.Init() -- Line: 11; upvalues: u1 (ref), u2 (val)
    if u1 then
        return
    end

    u1 = true
    ;((workspace:WaitForChild("Happenings")):WaitForChild("Puffshrooms")).ChildAdded:Connect(function(a1)
        -- Line: 18
        -- upvalues: u2 (upval)
        local NumberTween = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("NumberTween"))
        task.wait()

        if a1.Parent ~= nil then
            local u26 = a1:WaitForChild("Puffball Stem")
            local CFrame = u26.CFrame
            local u28 = {}
            local u29 = {}

            for k, v in pairs(a1:GetDescendants()) do
                if v:IsA("BasePart") then
                    u28[v] = v.Size
                    u29[v] = v.Position
                end
            end

            local u47 = u26.Size.Y * 0.5
            NumberSequence.new(0)

            local v1 = (u2[a1.Name] or script.SpawnSound1):Clone()
            v1.PlaybackSpeed = v1.PlaybackSpeed * 0.95
                + v1.PlaybackSpeed * 0.1 * math.random()
            v1.Parent = u26

            v1:Play()

            NumberTween.new({
                Dur = 1,
                Start = 0.1,
                Goal = 1,
                EasingStyle = Enum.EasingStyle.Elastic,
                EasingDir = Enum.EasingDirection.Out,
                OnUpdate = function(a1_2)
                    -- Line: 45
                    -- upvalues: a1 (val), u47 (val), u28 (val), u26 (val), CFrame (val), u29 (val)
                    if a1.Parent ~= nil then
                        local v1, v2
                        local v3 = -u47 + u47 * a1_2

                        for k, v in pairs(a1:GetDescendants()) do
                            if u28[v] and v:IsA("BasePart") then
                                v.Transparency = 0
                                v.Size = u28[v] * a1_2

                                if v ~= u26 then
                                    v1 = CFrame:inverse()
                                    v2 = u29[v]
                                    v.CFrame = CFrame
                                        + v1 * (v2 + Vector3.new(0, v3, 0)) * a1_2
                                end
                            end
                        end
                    end
                end,
            }):Play()
        end
    end)
end

return v1