--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Shared.Core.BitFlags
-- Decompile time: 0.56 ms

return {
    New = function() -- Line: 2
        return 0
    end,
    Add = function(a1, a2) -- Line: 5
        if BitFlags.Check(a1, a2) then
            return a1
        end

        return a1 + math.pow(2, a2)
    end,
    Remove = function(a1, a2) -- Line: 12
        if not BitFlags.Check(a1, a2) then
            return a1
        end

        local v1 = math.pow(2, a2)
        local v2 = a1 % v1
        local v3 = v1 + v1

        return v2 + math.floor(a1 / v3 + 0.01) * v3
    end,
    Check = function(a1, a2) -- Line: 22
        return math.floor(a1 / (math.pow(2, a2)) + 0.01) % 2 == 1
    end,
    Count = function(a1, a2) -- Line: 26
        local v1 = 1
        local v2 = a2 or 32
        local v3 = 0

        while v1 <= v2 do
            if BitFlags.Check(a1, v1) then
                v3 = v3 + 1
            end

            v1 = v1 + 1
        end

        return v3
    end,
}