--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Shared.Utils.WeldBetween
-- Decompile time: 0.18 ms

return function(a1, a2) -- Line: 1
    local Weld = Instance.new("Weld")
    Weld.Name = ("%s_Weld"):format(a2.Name)
    Weld.Part0 = a1
    Weld.Part1 = a2
    Weld.C0 = a1.CFrame:inverse()
    Weld.C1 = a2.CFrame:inverse()
    Weld.Parent = a1

    return Weld
end