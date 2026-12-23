--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Client.Animation.PartAnimator
-- Decompile time: 0.43 ms

return {
    TweenPos = function(a1, a2, a3, a4) -- Line: 2
        local TweenService = game:GetService("TweenService")
        local CFrameValue = Instance.new("CFrameValue")
        CFrameValue.Value = model:GetPrimaryPartCFrame()

        ;(CFrameValue:GetPropertyChangedSignal("Value")):Connect(function() -- Line: 6; upvalues: CFrameValue (val)
            if model and model.Parent then
                model:SetPrimaryPartCFrame(CFrameValue.Value)
            end
        end)

        local v1 = TweenService:Create(
            a1,
            TweenInfo.new(a3, Enum.EasingStyle.Linear, Enum.EasingDirection.Out),
            {Value = cf}
        )
        v1:Play()

        if a4 then
            v1.Completed:Connect(function() -- Line: 17; upvalues: a4 (val)
                a4()
            end)
        end
    end,
}