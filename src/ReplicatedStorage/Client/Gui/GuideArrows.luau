--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Client.Gui.GuideArrows
-- Decompile time: 1.05 ms

local v1 = {}
local IsHiveHub = require(game.ReplicatedFirst.PlaceInfo).IsHiveHub
local u7 = false
local u8 = false

game.Workspace:WaitForChild("Honeycombs"):GetChildren()

local function moduleTable() -- Line: 6; upvalues: u8 (ref)
    if u8 then
        local localpatharrow

        for i, v in ipairs((game.Workspace:WaitForChild("Honeycombs"):GetChildren())) do
            localpatharrow = v:FindFirstChild("localpatharrow")

            if localpatharrow then
                localpatharrow:Destroy()
            end
        end

        u8 = false
    end
end

local function entryData(a1) -- Line: 19; upvalues: IsHiveHub (val), u8 (ref)
    local PrimaryPartCFrame, localpatharrow, patharrow, unit, v1, v2, v3

    if IsHiveHub then
        return
    end

    local Character = a1.Character

    if not Character then
        return
    end

    local Children = game.Workspace:WaitForChild("Honeycombs"):GetChildren()
    local LowerTorso = Character:FindFirstChild("LowerTorso")

    if not LowerTorso then
        return
    end

    local WaistFrontAttachment = LowerTorso:FindFirstChild("WaistFrontAttachment")

    if not WaistFrontAttachment then
        return
    end

    for i, v in ipairs(Children) do
        localpatharrow = v:FindFirstChild("localpatharrow")

        if v.Owner.Value == nil then
            patharrow = v:WaitForChild("patharrow")

            if not localpatharrow then
                localpatharrow = patharrow:Clone()
                localpatharrow.Name = "localpatharrow"
                localpatharrow.Parent = v
            end

            PrimaryPartCFrame = patharrow:GetPrimaryPartCFrame()
            v1 = Character:GetPrimaryPartCFrame()

            if not (10 < (PrimaryPartCFrame.p - v1.p).Magnitude) then
                localpatharrow.Beam.Attachment1 = nil
                v2 = 1
            else
                unit = (PrimaryPartCFrame.p - v1.p).unit
                v3 = Vector3.new(unit.X, 0, unit.Z)

                localpatharrow:SetPrimaryPartCFrame((CFrame.new(PrimaryPartCFrame.p - v3 * 5, PrimaryPartCFrame.p + v3)) * (CFrame.fromOrientation(-1.5707963267948966, 0, 0)))

                localpatharrow.Beam.Attachment1 = WaistFrontAttachment
                v2 = 0
            end

            localpatharrow.Point1.Transparency = v2
            localpatharrow.Point2.Transparency = v2
            localpatharrow.Base.Transparency = v2
        elseif localpatharrow then
            localpatharrow:Destroy()
        end
    end

    u8 = true
end

function v1.Update() -- Line: 72; upvalues: u7 (ref), moduleTable (val), entryData (val)
    if u7 then
        return
    end

    local LocalPlayer = game:GetService("Players").LocalPlayer

    if not LocalPlayer then
        return
    end

    local Honeycomb = LocalPlayer:FindFirstChild("Honeycomb")

    if Honeycomb and Honeycomb.Value ~= nil then
        moduleTable()

        u7 = true

        return
    end

    entryData(LocalPlayer)
end

return v1