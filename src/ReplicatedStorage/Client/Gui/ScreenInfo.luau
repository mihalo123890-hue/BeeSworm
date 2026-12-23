--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Client.Gui.ScreenInfo
-- Decompile time: 2.48 ms

local u0 = {}
local u1 = nil
local u2 = nil

function u0.GetScreenGui() -- Line: 4; upvalues: u1 (ref), u2 (ref), u0 (val)
    local LocalPlayer = game:GetService("Players").LocalPlayer

    if not LocalPlayer then
        return nil
    end

    while not u1 do
        u1 = LocalPlayer:WaitForChild("PlayerGui", 5)
    end

    while not u2 do
        u2 = u1:WaitForChild("ScreenGui", 5)
    end

    function u0.GetScreenGui() -- Line: 16; upvalues: u2 (upval)
        return u2
    end

    return u2
end

function u0.GetScreenSize(a1) -- Line: 22; upvalues: u0 (val)
    local v1 = a1 or u0.GetScreenGui()
    local X = v1.AbsoluteSize.X
    local Y = v1.AbsoluteSize.Y

    if Y < X then
        return X, Y
    end

    return Y, X
end

local u5 = nil
local u6 = nil

function u0.GetTileSize(a1) -- Line: 35; upvalues: u5 (ref), u6 (ref), u0 (val)
    local v1

    if u5 then
        return u5, u6
    end

    _, v1 = u0.GetScreenSize(a1)
    u5 = 80
    u6 = 1

    if v1 < 500 then
        u6 = 50 / u5
        u5 = 50
    end

    return u5, u6
end

function u0.GetTileScale() -- Line: 49; upvalues: u0 (val), u6 (ref)
    u0.GetTileSize()
    return u6
end

function u0.ResizeGui(a1, a2, a3) -- Line: 54; upvalues: u0 (val)
    local entryData, sourceObject2, u12, u13, u7
    _, u7 = u0.GetTileSize(a2)

    if u7 <= 0.99 then
        u12 = a3 or u7
        u13 = {}

        function entryData(a1) -- Line: 60; upvalues: u13 (val), entryData (val)
            if a1:IsA("GuiObject") then
                u13[a1] = a1.Visible
                a1.Visible = true
            end

            for i, v in ipairs(a1:GetChildren()) do
                entryData(v)
            end
        end

        entryData(a1)

        function sourceObject2(a1) -- Line: 71; upvalues: u12 (val), sourceObject2 (val), u7 (val)
            if a1:FindFirstChild("ScreenScaler") then
                local ScreenScaler = a1.ScreenScaler
                ScreenScaler.Scale = ScreenScaler.Scale * u12

                return
            end

            for i, v in ipairs(a1:GetChildren()) do
                sourceObject2(v)
            end

            if a1:IsA("GuiObject") then
                if not a1:FindFirstChild("SkipResizeSize") then
                    local Size = a1.Size
                    local X = Size.X
                    local Y = Size.Y
                    a1.Size = UDim2.new(X.Scale, X.Offset * u7, Y.Scale, Y.Offset * u7)
                end

                if not a1:FindFirstChild("SkipResizePosition") then
                    local Position = a1.Position
                    local X_2 = Position.X
                    local Y_2 = Position.Y
                    a1.Position = UDim2.new(X_2.Scale, X_2.Offset * u7, Y_2.Scale, Y_2.Offset * u7)
                end

                if not a1:IsA("TextLabel") and not a1:IsA("TextButton") then
                    if not a1:IsA("ScrollingFrame") then
                        return
                    end

                    a1.ScrollBarThickness = a1.ScrollBarThickness * u7

                    return
                end

                a1.TextSize = a1.TextSize * u7

                return
            end

            if a1:IsA("UICorner") then
                local CornerRadius = a1.CornerRadius
                a1.CornerRadius = UDim.new(CornerRadius.Scale, CornerRadius.Offset * u7)

                return
            end

            if a1:IsA("UIStroke") then
                a1.Thickness = a1.Thickness * u7
                return
            end

            if a1:IsA("UIListLayout") then
                local Padding = a1.Padding
                a1.Padding = UDim.new(Padding.Scale, Padding.Offset * u7)

                return
            end

            if a1:IsA("UIGridLayout") then
                local CellSize = a1.CellSize
                local X_3 = CellSize.X
                local Y_3 = CellSize.Y
                a1.CellSize = UDim2.new(X_3.Scale, X_3.Offset * u7, Y_3.Scale, Y_3.Offset * u7)
                local CellPadding = a1.CellPadding
                local X_4 = CellPadding.X
                local Y_4 = CellPadding.Y
                a1.CellPadding = UDim2.new(X_4.Scale, X_4.Offset * u7, Y_4.Scale, Y_4.Offset * u7)
            end
        end

        sourceObject2(a1)

        for k, v in pairs(u13) do
            k.Visible = v
        end
    elseif u7 >= 1.01 then
        u12 = a3 or u7
        u13 = {}

        function entryData(a1) -- Line: 60; upvalues: u13 (val), entryData (val)
            if a1:IsA("GuiObject") then
                u13[a1] = a1.Visible
                a1.Visible = true
            end

            for i, v in ipairs(a1:GetChildren()) do
                entryData(v)
            end
        end

        entryData(a1)

        function sourceObject2(a1) -- Line: 71; upvalues: u12 (val), sourceObject2 (val), u7 (val)
            if a1:FindFirstChild("ScreenScaler") then
                local ScreenScaler = a1.ScreenScaler
                ScreenScaler.Scale = ScreenScaler.Scale * u12

                return
            end

            for i, v in ipairs(a1:GetChildren()) do
                sourceObject2(v)
            end

            if a1:IsA("GuiObject") then
                if not a1:FindFirstChild("SkipResizeSize") then
                    local Size = a1.Size
                    local X = Size.X
                    local Y = Size.Y
                    a1.Size = UDim2.new(X.Scale, X.Offset * u7, Y.Scale, Y.Offset * u7)
                end

                if not a1:FindFirstChild("SkipResizePosition") then
                    local Position = a1.Position
                    local X_2 = Position.X
                    local Y_2 = Position.Y
                    a1.Position = UDim2.new(X_2.Scale, X_2.Offset * u7, Y_2.Scale, Y_2.Offset * u7)
                end

                if not a1:IsA("TextLabel") and not a1:IsA("TextButton") then
                    if not a1:IsA("ScrollingFrame") then
                        return
                    end

                    a1.ScrollBarThickness = a1.ScrollBarThickness * u7

                    return
                end

                a1.TextSize = a1.TextSize * u7

                return
            end

            if a1:IsA("UICorner") then
                local CornerRadius = a1.CornerRadius
                a1.CornerRadius = UDim.new(CornerRadius.Scale, CornerRadius.Offset * u7)

                return
            end

            if a1:IsA("UIStroke") then
                a1.Thickness = a1.Thickness * u7
                return
            end

            if a1:IsA("UIListLayout") then
                local Padding = a1.Padding
                a1.Padding = UDim.new(Padding.Scale, Padding.Offset * u7)

                return
            end

            if a1:IsA("UIGridLayout") then
                local CellSize = a1.CellSize
                local X_3 = CellSize.X
                local Y_3 = CellSize.Y
                a1.CellSize = UDim2.new(X_3.Scale, X_3.Offset * u7, Y_3.Scale, Y_3.Offset * u7)
                local CellPadding = a1.CellPadding
                local X_4 = CellPadding.X
                local Y_4 = CellPadding.Y
                a1.CellPadding = UDim2.new(X_4.Scale, X_4.Offset * u7, Y_4.Scale, Y_4.Offset * u7)
            end
        end

        sourceObject2(a1)

        for k2, i in pairs(u13) do
            k2.Visible = i
        end
    end
end

function u0.CheckIfMobile() -- Line: 135; upvalues: u0 (val)
    return u0.GetTileScale() < 0.99
end

u0.IsMobile = u0.CheckIfMobile

return u0