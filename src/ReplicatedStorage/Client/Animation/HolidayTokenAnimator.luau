--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Client.Animation.HolidayTokenAnimator
-- Decompile time: 0.43 ms

return {
    Animate = function(a1) -- Line: 2
        local PrimaryPart = a1.PrimaryPart

        if not PrimaryPart then
            warn("Model has no PrimaryPart set! Please set one in the model's properties.")
            return
        end

        local Position = PrimaryPart.Position
        local u4 = tick()

        ;(game:GetService("RunService")).RenderStepped:Connect(function()
            -- Line: 7
            -- upvalues: u4 (val), a1 (val), Position (val)
            local v1 = tick() - u4
            local v2 = math.rad(30 * v1)
            v1 = math.sin(v1 * 2) * 1.5

            a1:SetPrimaryPartCFrame((CFrame.new(Position.X, Position.Y + v1, Position.Z)) * (CFrame.Angles(0, v2, 0)))
        end)
    end,
}