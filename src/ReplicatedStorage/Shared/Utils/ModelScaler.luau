--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Shared.Utils.ModelScaler
-- Decompile time: 0.76 ms

local u0 = {}
u0.__index = u0

function u0.New(a1, a2) -- Line: 3; upvalues: u0 (val)
    local v1 = setmetatable(
        {},
        u0
    )
    v1.Model = a1

    if not a2 then
        v1.AnchorCFrame = u0._GetDefaultAnchor(v1)
    else
        v1.AnchorCFrame = a2
    end

    local v2, v3 = u0._CaptureState(v1)
    v1.PartCache = v2
    v1.AttachmentCache = v3

    return v1
end

function u0.Transform(a1, a2, a3) -- Line: 18
    if a1.Model.Parent then
        local v1
        local AnchorCFrame = a3 or a1.AnchorCFrame

        for k, v in pairs(a1.PartCache) do
            k.Size = v.OriginalSize * a2
            v1 = v.RelativeCF.Position * a2
            k.CFrame = AnchorCFrame * CFrame.new(v1) * v.RelativeCF.Rotation
        end

        for k2, i in pairs(a1.AttachmentCache) do
            k2.Position = i.OriginalPosition * a2
        end
    end
end

function u0._CaptureState(a1) -- Line: 32
    local v1
    local v2 = a1.AnchorCFrame:Inverse()
    local v3 = {}
    local v4 = {}

    for k, v in pairs(a1.Model:GetDescendants()) do
        if v:IsA("BasePart") then
            v1 = {OriginalSize = v.Size, RelativeCF = v2 * v.CFrame}
            v3[v] = v1
        elseif v:IsA("Attachment") then
            v1 = {OriginalPosition = v.Position}
            v4[v] = v1
        end
    end

    return v3, v4
end

function u0._GetDefaultAnchor(a1) -- Line: 50
    local PrimaryPart = a1.Model.PrimaryPart

    if PrimaryPart then
        return PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y / 2, 0)
    end

    return a1.Model:GetPivot()
end

return u0