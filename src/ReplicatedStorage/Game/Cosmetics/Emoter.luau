--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Game.Cosmetics.Emoter
-- Decompile time: 0.61 ms

local v1 = {}
local EmotePos = script.EmotePart.EmotePos
local u4 = {}
u4.Happy = {Texture = script.TextureHappy.Texture}
u4.Sad = {Texture = script.TextureSad.Texture}
local u16 = UDim2.fromScale(0, 0)
local u20 = UDim2.fromScale(1, 1)

function v1.Run(a1, a2) -- Line: 17; upvalues: u4 (val), EmotePos (val), u16 (val), u20 (val)
    local v1 = u4[a2]

    if v1 and a1 and a1.Parent then
        local BeeEmotion = a1:FindFirstChild("BeeEmotion")

        if BeeEmotion then
            BeeEmotion:Destroy()
        end

        local u15 = EmotePos:Clone()
        u15.Name = "BeeEmotion"
        u15.Position = Vector3.new(0, -1, 0)
        u15.Parent = a1
        local Gui = u15:FindFirstChild("Gui")

        if Gui then
            Gui = u15.Gui:FindFirstChild("Image")
        end

        if not Gui then
            u15:Destroy()
            return false
        end

        Gui.Image = v1.Texture
        Gui.Size = u16

        Gui:TweenSize(
            u20,
            Enum.EasingDirection.Out,
            Enum.EasingStyle.Elastic,
            0.65,
            true,
            function(a1) -- Line: 43; upvalues: u15 (val), Gui (val), u16 (upval)
                if a1 ~= Enum.TweenStatus.Canceled and u15.Parent then
                    task.delay(
                        1.8,
                        function() -- Line: 48; upvalues: u15 (upval), Gui (upval), u16 (upval)
                            if u15.Parent and Gui.Parent then
                                Gui:TweenSize(
                                    u16,
                                    Enum.EasingDirection.Out,
                                    Enum.EasingStyle.Quint,
                                    0.35,
                                    true,
                                    function() -- Line: 52; upvalues: u15 (upval)
                                        if u15.Parent then
                                            u15:Destroy()
                                        end
                                    end
                                )
                            end
                        end
                    )
                end
            end
        )

        return true
    end

    return false
end

return v1