--[decompiled]
-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.ShopMenuCosmetics
-- Decompile time: 2.69 ms

local PlayerGui = game.Players.LocalPlayer:WaitForChild("PlayerGui")
local u12 = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local u21 = setmetatable(
    {},
    {__mode = "k"}
)
local u22 = {}
local u23 = {}
local u27 = setmetatable(
    {},
    {__mode = "k"}
)

local function isVisibleInPlayerGui(a1) -- Line: 13; upvalues: PlayerGui (val)
    if a1.Parent and a1:IsDescendantOf(PlayerGui) and a1.Visible then
        local Parent = a1.Parent

        while Parent do
            if Parent == PlayerGui then
                break
            end

            if Parent:IsA("GuiObject") and not Parent.Visible then
                return false
            end

            Parent = Parent.Parent
        end

        return true
    end

    return false
end

local function stopPopupTween(a1) -- Line: 27
    local RotationTween = a1.RotationTween

    if RotationTween then
        a1.RotationTween = nil
        RotationTween:Cancel()
        RotationTween:Destroy()
    end
end

local function bindPopUp(a1) -- Line: 36; upvalues: u21 (val), isVisibleInPlayerGui (val), u12 (val), PlayerGui (val)
    if a1 and not u21[a1] then
        local u3 = {
            OriginalSize = a1.Size,
            OriginalPosition = a1.Position,
            OriginalRotation = a1.Rotation,
        }
        u21[a1] = u3

        a1.MouseEnter:Connect(function()
            -- Line: 48
            -- upvalues: isVisibleInPlayerGui (upval), a1 (val), u3 (val), u12 (upval)
            if not isVisibleInPlayerGui(a1) then
                return
            end

            local RotationTween = u3.RotationTween

            if RotationTween then
                u3.RotationTween = nil
                RotationTween:Cancel()
                RotationTween:Destroy()
            end

            local OriginalSize = u3.OriginalSize
            local OriginalPosition = u3.OriginalPosition
            local v1 = UDim2.new(0, 0, -0.25, 0)
            a1.Size = OriginalSize:Lerp(UDim2.new(0, 0, 0, 0), 0.95)
            a1.Position = OriginalPosition + v1

            a1:TweenPosition(OriginalPosition, Enum.EasingDirection.Out, Enum.EasingStyle.Back, 0.5)
            a1:TweenSize(OriginalSize, Enum.EasingDirection.Out, Enum.EasingStyle.Elastic, 1.5)

            a1.Rotation = -3
            v1 = u12:Create(
                a1,
                TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut, -1, true),
                {Rotation = 3}
            )
            u3.RotationTween = v1

            v1:Play()
        end)

        a1.MouseLeave:Connect(function() -- Line: 68; upvalues: u3 (val), a1 (val), PlayerGui (upval)
            local RotationTween = u3.RotationTween

            if RotationTween then
                u3.RotationTween = nil
                RotationTween:Cancel()
                RotationTween:Destroy()
            end

            if a1:IsDescendantOf(PlayerGui) then
                a1.Rotation = u3.OriginalRotation
            end
        end)

        a1.AncestryChanged:Connect(function()
            -- Line: 75
            -- upvalues: a1 (val), PlayerGui (upval), u3 (val), u21 (upval)
            if not a1:IsDescendantOf(PlayerGui) then
                local RotationTween = u3.RotationTween

                if RotationTween then
                    u3.RotationTween = nil
                    RotationTween:Cancel()
                    RotationTween:Destroy()
                end

                u21[a1] = nil
            end
        end)
    end
end

local function bindRowColor(a1, a2) -- Line: 83; upvalues: u22 (val)
    if a1 and a2 and not u22[a1] then
        u22[a1] = {
            Desc = a2,
            OriginalRowColor = a1.BackgroundColor3,
            OriginalDescColor = a2.BackgroundColor3,
            Phase = math.random() * 60,
        }
    end
end

local function bindRotate(a1) -- Line: 95; upvalues: u23 (val)
    if a1 and not u23[a1] then
        u23[a1] = {Rotation = a1.Rotation}
    end
end

local u33 = {
    FuzzyRow = true,
    BuoyantRow = true,
    PreciseRow = true,
    MythicRow = true,
    DigitalRow = true,
}
local u34 = {IconMythics = true, IconPack = true, IconVoucher = true}

local function bindObject(a1)
    -- Line: 118
    -- upvalues: u33 (val), bindRowColor (val), u34 (val), bindPopUp (val), u23 (val)
    if not a1:IsA("GuiObject") then
        return
    end

    if u33[a1.Name] then
        local Desc = a1:FindFirstChild("Desc") or a1:FindFirstChild("Description")

        if Desc and Desc:IsA("GuiObject") then
            bindRowColor(a1, Desc)
        end
    end

    if u34[a1.Name] then
        bindPopUp(a1)
    end

    if a1.Name == "IconCub2" then
        if a1 then
            if u23[a1] then
                return
            end

            u23[a1] = {Rotation = a1.Rotation}
        end

        return
    end

    if a1.Name == "Icon" and a1.Parent and a1.Parent.Name == "MediumRow" and a1 then
        if u23[a1] then
            return
        end

        u23[a1] = {Rotation = a1.Rotation}
    end
end

RunService.RenderStepped:Connect(function(a1)
    -- Line: 136
    -- upvalues: u22 (val), PlayerGui (val), isVisibleInPlayerGui (val), u23 (val)
    local Desc, Phase, v1, v2
    local v3 = Color3.fromRGB(255, 255, 255)
    local v4 = a1

    for k, v in pairs(u22) do
        Desc = v.Desc

        if not k:IsDescendantOf(PlayerGui) then
            u22[k] = nil
        elseif Desc:IsDescendantOf(k) then
            v.Phase = v.Phase + 0.387096774 * v4

            if isVisibleInPlayerGui(k) then
                Phase = v.Phase
                v2 = Color3.fromRGB((math.sin(Phase * 25 + 11.1) + 1) * 127.5, (math.cos(Phase * 11.5213) + 1) * 127.5, (math.sin(Phase * 6.1415) + 1) * 127.5)
                v1 = v2:Lerp(v.OriginalRowColor, 0.6)
                k.BackgroundColor3 = v1:Lerp(v3, 0.1)
                Desc.BackgroundColor3 = (v2:Lerp(v.OriginalDescColor, 0.6)):Lerp(v3, 0.1)
            end
        else
            u22[k] = nil
        end
    end

    for k2, i in pairs(u23) do
        if k2:IsDescendantOf(PlayerGui) then
            i.Rotation = (i.Rotation + 60 * v4) % 360

            if isVisibleInPlayerGui(k2) then
                k2.Rotation = i.Rotation
            end
        else
            u23[k2] = nil
        end
    end
end)

local function onScreenGuiAdded(a1) -- Line: 168; upvalues: u27 (val), bindObject (val), PlayerGui (val)
    if a1.Name == "ScreenGui" and not u27[a1] then
        for i, v in ipairs(a1:GetDescendants()) do
            bindObject(v)
        end

        local u18 = {}
        u18.DescendantAdded = a1.DescendantAdded:Connect(bindObject)
        u18.AncestryChanged = a1.AncestryChanged:Connect(function()
            -- Line: 178
            -- upvalues: a1 (val), PlayerGui (upval), u18 (val), u27 (upval)
            if not a1:IsDescendantOf(PlayerGui) then
                u18.DescendantAdded:Disconnect()
                u18.AncestryChanged:Disconnect()

                u27[a1] = nil
            end
        end)
        u27[a1] = u18
    end
end

PlayerGui.ChildAdded:Connect(onScreenGuiAdded)

for i, v in ipairs(PlayerGui:GetChildren()) do
    onScreenGuiAdded(v)
end