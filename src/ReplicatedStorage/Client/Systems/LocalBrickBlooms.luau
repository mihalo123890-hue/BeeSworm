--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Client.Systems.LocalBrickBlooms
-- Decompile time: 0.84 ms

return {
    Init = function() -- Line: 2
        (workspace:WaitForChild("Happenings")):WaitForChild("BrickBlooms").ChildAdded:Connect(function(a1) -- Line: 3
            local NumberTween = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("NumberTween"))
            task.wait()

            if a1.Parent ~= nil then
                local CorePart = a1:WaitForChild("CorePart")
                local CFrame = CorePart.CFrame
                local u28 = {}
                local u29 = {}

                for k, v in pairs(a1:GetDescendants()) do
                    if v:IsA("BasePart") then
                        u28[v] = v.Size
                        u29[v] = v.Position
                    end
                end

                local u47 = CorePart.Size.Y * 0.5
                NumberSequence.new(0)

                local v1 = script.SpawnSound:Clone()
                v1.PlaybackSpeed = v1.PlaybackSpeed * 0.95
                    + v1.PlaybackSpeed * 0.1 * math.random()
                v1.Parent = CorePart

                v1:Play()

                NumberTween.new({
                    Dur = 2,
                    Start = 0.1,
                    Goal = 1,
                    EasingStyle = Enum.EasingStyle.Elastic,
                    EasingDir = Enum.EasingDirection.Out,
                    OnUpdate = function(a1_2)
                        -- Line: 29
                        -- upvalues: a1 (val), u47 (val), u28 (val), CorePart (val), CFrame (val), u29 (val)
                        if a1.Parent ~= nil then
                            local v1, v2
                            local v3 = -u47 + u47 * a1_2

                            for k, v in pairs(a1:GetDescendants()) do
                                if u28[v] and v:IsA("BasePart") then
                                    v.Size = u28[v] * a1_2

                                    if v ~= CorePart then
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
    end,
}