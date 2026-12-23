--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Shared.Core.RandomPools
-- Decompile time: 0.74 ms

local function getRandomValue(a1) -- Line: 1
    if typeof(a1) == "Random" then
        return a1:NextNumber()
    end

    if type(a1) == "function" then
        return a1()
    end

    return math.random()
end

local function getWeightTotal(a1) -- Line: 10
    local v1 = 0

    for k, v in pairs(a1) do
        if type(v) == "number" and v > 0 then
            v1 = v1 + v
        end
    end

    return v1
end

return {
    SelectFromMap = function(a1, a2, a3) -- Line: 20; upvalues: getWeightTotal (val)
        if type(a1) ~= "table" then
            return nil
        end

        local v1 = a3 or getWeightTotal(a1)

        if type(v1) == "number" and not (v1 <= 0) then
            local v2 = if typeof(a2) ~= "Random" then
                if type(a2) ~= "function" then math.random() else a2()
            else
                a2:NextNumber()
            local v3 = v2 * v1
            v1 = nil

            for k, v in pairs(a1) do
                if type(v) == "number" and v > 0 then
                    v1 = k
                    v3 = v3 - v

                    if v3 <= 0 then
                        return k
                    end
                end
            end

            return v1
        end

        return nil
    end,
    SelectFromOrderedList = function(a1, a2, a3) -- Line: 41
        local v1
        local random = a2 or math.random

        if a3 then
            v1 = a3
        else
            v1 = 0

            for i, v in ipairs(a1) do
                v1 = v1 + v[2]
            end
        end

        local v2 = random() * v1

        for i2, i3 in ipairs(a1) do
            v2 = v2 - i3[2]

            if v2 <= 0 then
                return i3[1]
            end
        end

        return a1[1][1]
    end,
}