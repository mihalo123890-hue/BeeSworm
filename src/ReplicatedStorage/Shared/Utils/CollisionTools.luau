--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Shared.Utils.CollisionTools
-- Decompile time: 1.01 ms

local entryData, moduleTable, sourceObject2
local v1 = {}

game:GetService("PhysicsService")

function moduleTable(a1, a2) -- Line: 70; upvalues: moduleTable (val)
    if a1:IsA("BasePart") then
        a1.CollisionGroup = a2
    end

    for i, v in ipairs(a1:GetChildren()) do
        moduleTable(v, a2)
    end
end

function entryData(a1, a2) -- Line: 79; upvalues: entryData (val)
    if a1:IsA("BasePart") then
        a1.CanCollide = false

        if a2 then
            a1.Anchored = true
        end
    end

    for i, v in ipairs(a1:GetChildren()) do
        entryData(v, a2)
    end
end

function sourceObject2(a1, a2) -- Line: 91; upvalues: sourceObject2 (val)
    if a1:IsA("BasePart") then
        a1.CanCollide = false
        a1.Anchored = false

        if a2 then
            a1.Anchored = true
        end
    end

    for i, v in ipairs(a1:GetChildren()) do
        sourceObject2(v, a2)
    end
end

function v1.SetGroup(a1, a2, a3) -- Line: 104; upvalues: moduleTable (val)
    moduleTable(a2, a3)
end

function v1.Disable(a1, a2, a3) -- Line: 108; upvalues: entryData (val)
    entryData(a2, if a3 ~= nil then a3 else true)
    a2.DescendantAdded:Connect(entryData)
    a2.DescendantRemoving:Connect(entryData)
end

function v1.Unanchor(a1, a2) -- Line: 114; upvalues: sourceObject2 (val)
    sourceObject2(a2)
    a2.DescendantAdded:Connect(sourceObject2)
    a2.DescendantRemoving:Connect(sourceObject2)
end

return v1