--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Shared.Core.NumberTween
-- Decompile time: 0.54 ms

local u0 = {}
u0.__index = u0
local TweenService = game:GetService("TweenService")

function u0.new(a1) -- Line: 4; upvalues: u0 (val), TweenService (val)
    local u2 = a1

    if not u2 then
        u2 = {}
    end

    local u3 = {}
    setmetatable(u3, u0)

    u3.Start = u2.Start or 0
    u3.Goal = u2.Goal or 1
    u3.Dur = u2.Dur or 1
    local EasingStyle = u2.EasingStyle or Enum.EasingStyle.Linear
    u3.EasingStyle = EasingStyle
    local EasingDir = u2.EasingDir or Enum.EasingDirection.Out
    u3.EasingDir = EasingDir
    u3.OnComplete = u2.OnComplete
    local NumberValue = Instance.new("NumberValue")
    NumberValue.Value = u3.Start
    u3.Ref = NumberValue

    if u2.OnUpdate then
        (NumberValue:GetPropertyChangedSignal("Value")):Connect(function()
            -- Line: 20
            -- upvalues: u2 (val), NumberValue (val)
            u2.OnUpdate(NumberValue.Value)
        end)
    end

    local u53 = TweenService:Create(
        NumberValue,
        TweenInfo.new(u3.Dur, u3.EasingStyle, u3.EasingDir),
        {Value = u3.Goal}
    )
    u53.Completed:Connect(function(a1) -- Line: 28; upvalues: u3 (val), NumberValue (val), u53 (val)
        if u3.OnComplete then
            u3.OnComplete(NumberValue.Value)
        end

        u3.Ref:Destroy()
        u53:Destroy()
    end)

    u3.Tween = u53

    return u3
end

function u0:Play() -- Line: 39
    self.Tween:Play()
end

function u0.Run(a1) -- Line: 42
    a1.Tween:Play()
end

return u0