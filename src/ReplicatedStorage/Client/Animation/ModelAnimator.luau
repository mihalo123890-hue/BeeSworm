--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Client.Animation.ModelAnimator
-- Decompile time: 0.51 ms

return {
    TweenCF = function(a1, a2, a3, a4) -- Line: 2
        local TweenService = game:GetService("TweenService")
        local CFrameValue = Instance.new("CFrameValue")
        CFrameValue.Value = a1:GetPrimaryPartCFrame()

        ;(CFrameValue:GetPropertyChangedSignal("Value")):Connect(function()
            -- Line: 6
            -- upvalues: a1 (val), CFrameValue (val)
            if a1 and a1.Parent then
                a1:SetPrimaryPartCFrame(CFrameValue.Value)
            end
        end)

        local v1 = TweenService:Create(
            CFrameValue,
            TweenInfo.new(a3, Enum.EasingStyle.Linear, Enum.EasingDirection.Out),
            {Value = a2}
        )
        v1:Play()

        if a4 then
            v1.Completed:Connect(function() -- Line: 17; upvalues: a4 (val)
                a4()
            end)
        end
    end,
}