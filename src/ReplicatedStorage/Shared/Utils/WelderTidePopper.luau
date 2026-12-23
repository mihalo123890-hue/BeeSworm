--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Shared.Utils.WelderTidePopper
-- Decompile time: 0.93 ms

return function(a1, a2) -- Line: 1
    local moduleTable2, targetObject2

    if a2 == nil then
        a2 = {Anchored = false}
    end

    function moduleTable2(a1) -- Line: 7; upvalues: moduleTable2 (val)
        for k, v in pairs(a1:GetChildren()) do
            moduleTable2(v)
        end

        if a1:IsA("Weld") then
            print("destroyed weld")
            a1:Destroy()
        end
    end

    moduleTable2(a1)

    local u100 = {}
    local u11 = nil

    local function entryData(a1) -- Line: 20; upvalues: u11 (ref), u100 (val)
        if string.sub(a1.Name, 1, 3) == "Orb" then
            print("name is orb")
            return
        end

        if a1:IsA("BasePart") and a1:FindFirstChild("Unweldable") == nil then
            a1.CanCollide = false

            if u11 then
                local Weld = Instance.new("Weld")
                Weld.Name = ("%s_Weld"):format(a1.Name)
                Weld.Part0 = u11
                Weld.Part1 = a1
                Weld.C0 = u11.CFrame:inverse()
                Weld.C1 = a1.CFrame:inverse()
                Weld.Parent = u11
            end

            u11 = a1
            table.insert(u100, a1)
        end
    end

    function targetObject2(a1) -- Line: 41; upvalues: entryData (val), targetObject2 (val)
        entryData(a1)

        for k, v in pairs(a1:GetChildren()) do
            targetObject2(v)
        end
    end

    entryData(a1)

    for k, v in pairs(a1:GetChildren()) do
        entryData(v)

        for k2, i in pairs(v:GetChildren()) do
            targetObject2(i)
        end
    end

    for k3, j in pairs(u100) do
        for k4, k5 in pairs(a2) do
            if k4 == "Anchored" then
                j.Anchored = k5
            elseif k4 == "CanCollide" then
                j.CanCollide = k5
            elseif k4 ~= "Lightweight" then
                if k4 == "CastShadow" then
                    j.CastShadow = k5
                end
            elseif k5 then
                j.CustomPhysicalProperties = PhysicalProperties.new(0, 0, 0, 0, 0)
            elseif k4 == "CastShadow" then
                j.CastShadow = k5
            end
        end
    end
end