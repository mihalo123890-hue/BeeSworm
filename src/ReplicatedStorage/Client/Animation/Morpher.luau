--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Client.Animation.Morpher
-- Decompile time: 2.39 ms

local hideOriginalParts, restoreOriginalParts
local u0 = {}

function hideOriginalParts(a1) -- Line: 2; upvalues: hideOriginalParts (val)
    if not a1:FindFirstChild("NoMorph") then
        local NumberValue

        if a1.className == "Part" or a1.className == "UnionOperation" then
            if not a1:FindFirstChild("PreMorphTransparency") then
                NumberValue = Instance.new("NumberValue")
                NumberValue.Parent = a1
                NumberValue.Name = "PreMorphTransparency"
                NumberValue.Value = a1.Transparency
                a1.Transparency = 1
            end
        elseif a1.className ~= "WedgePart" then
            if a1.className == "MeshPart" then
                if not a1:FindFirstChild("PreMorphTransparency") then
                    NumberValue = Instance.new("NumberValue")
                    NumberValue.Parent = a1
                    NumberValue.Name = "PreMorphTransparency"
                    NumberValue.Value = a1.Transparency
                    a1.Transparency = 1
                end
            elseif a1.className == "Decal" and not a1:FindFirstChild("PreMorphTransparency") then
                NumberValue = Instance.new("NumberValue")
                NumberValue.Parent = a1
                NumberValue.Name = "PreMorphTransparency"
                NumberValue.Value = a1.Transparency
                a1.Transparency = 1
            end
        elseif not a1:FindFirstChild("PreMorphTransparency") then
            NumberValue = Instance.new("NumberValue")
            NumberValue.Parent = a1
            NumberValue.Name = "PreMorphTransparency"
            NumberValue.Value = a1.Transparency
            a1.Transparency = 1
        end

        for i, v in ipairs(a1:GetChildren()) do
            hideOriginalParts(v)
        end
    end
end

local function attachMorphPart(a1, a2, a3) -- Line: 17
    if not (if a2.className == "Part" then
            true
        else
            if a2.className == "UnionOperation" then
                true
            else
                if a2.className ~= "WedgePart" then a2.className == "MeshPart" else true)
        and (not a2:IsA("Model") or a2:FindFirstChild("Middle") == nil) then
        return false
    end

    local Name = a2.Name
    local v1 = a1:FindFirstChild(Name)

    if v1 ~= nil and not v1:FindFirstChild("NoMorph") then
        local Weld, v2, v3, v4, v5
        local v6 = a2:clone()
        v6.Name = "Morph" .. a3 .. Name
        v6.Parent = a1
        local Children = v6:GetChildren()
        local BoolValue = Instance.new("BoolValue")
        BoolValue.Name = "IsMorph"
        BoolValue.Value = true
        BoolValue.Parent = v6
        local Middle = if not v5 then v6.Middle else v6
        local v7 = Instance.new("BoolValue")
        v7.Name = "Morph " .. a3
        v7.Parent = v6
        v7.Value = true
        local v8 = #Children

        for i = 1, v8 do
            v7 = Children[i]

            if v7.className == "Part"
                or v7.className == "UnionOperation"
                or v7.className == "WedgePart"
                or v7.className == "MeshPart" then
                Weld = Instance.new("Weld")
                Weld.Part0 = Middle
                Weld.Part1 = Children[i]
                v2 = CFrame.new(Middle.Position)
                v3 = Middle.CFrame:inverse() * v2
                v4 = (Children[i].CFrame:inverse()) * v2
                Weld.C0 = v3
                Weld.C1 = v4
                Weld.Parent = Middle
            end
        end

        local v9 = Instance.new("Weld")
        v9.Part0 = v1
        v9.Part1 = Middle
        v9.C0 = CFrame.new(0, 0, 0)
        v9.Parent = v9.Part0
        local Children_2 = v6:GetChildren()
        v8 = #Children_2

        for j = 1, v8 do
            v9 = Children_2[j]

            if v9.className == "Part"
                or v9.className == "UnionOperation"
                or v9.className == "WedgePart"
                or v9.className == "MeshPart" then
                Children_2[j].Anchored = false
                Children_2[j].CanCollide = false
            end
        end

        return true
    end
end

function restoreOriginalParts(a1) -- Line: 78; upvalues: restoreOriginalParts (val)
    local PreMorphTransparency = a1:FindFirstChild("PreMorphTransparency")

    if PreMorphTransparency then
        a1.Transparency = PreMorphTransparency.Value
        PreMorphTransparency:Destroy()
    end

    if a1:FindFirstChild("IsMorph") then
        a1:Destroy()
    end

    for i, v in ipairs(a1:GetChildren()) do
        restoreOriginalParts(v)
    end
end

function u0.MakeMorphable(a1) -- Line: 92
    if not a1:FindFirstChild("Morph") then
        local ObjectValue = Instance.new("ObjectValue")
        ObjectValue.Parent = a1
        ObjectValue.Name = "Morph"
        ObjectValue.Value = nil
    end
end

function u0.Morph(a1, a2)
    -- Line: 100
    -- upvalues: u0 (val), restoreOriginalParts (val), hideOriginalParts (val), attachMorphPart (val)
    if not a1 then
        return false
    end

    u0.MakeMorphable(a1)

    if type(a2) == "string" then
        if a2 ~= "None" then
            local Morphs = ((game:GetService("ReplicatedStorage")):WaitForChild("Assets")):WaitForChild("Morphs")

            if not Morphs then
                return false
            end

            a2 = Morphs:FindFirstChild(a2)
        else
            a2 = nil
        end
    end

    if a2 == nil then
        u0.Demorph(a1)
        return
    end

    local Value = a1.Morph.Value

    if Value == a2 then
        return
    end

    a1.Morph.Value = a2

    if Value ~= nil then
        restoreOriginalParts(a1)
    end

    hideOriginalParts(a1)

    local Name = a2.Name

    for i, v in ipairs(a2:GetChildren()) do
        attachMorphPart(a1, v, Name)
    end
end

function u0.Demorph(a1) -- Line: 136; upvalues: u0 (val), restoreOriginalParts (val)
    u0.MakeMorphable(a1)
    restoreOriginalParts(a1)

    a1.Morph.Value = nil
end

return u0