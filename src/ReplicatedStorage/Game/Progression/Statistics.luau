--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Game.Progression.Statistics
-- Decompile time: 1.54 ms

local u0 = {series = {}}

function u0.series.sum(a1) -- Line: 4
    local v1 = 0
    local v2 = #a1

    for i = 1, v2 do
        v1 = v1 + a1[i]
    end

    return v1
end

function u0.series.mean(a1) -- Line: 11; upvalues: u0 (val)
    return (u0.series.sum(a1)) / #a1
end

function u0.series.median(a1) -- Line: 15
    local v1 = #a1
    local v2 = {}
    local v3 = #a1

    for i = 1, v3 do
        v2[i] = a1[i]
    end

    table.sort(v2)

    if v1 % 2 == 0 then
        return (v2[v1 / 2] + v2[v1 / 2 + 1]) / 2
    end

    return v2[math.ceil(v1 / 2)]
end

function u0.series.mode(a1) -- Line: 28
    local v1 = {}
    local v2 = #a1

    for i = 1, v2 do
        v1[i] = a1[i]
    end

    table.sort(v1)

    v2 = {v1[1]}
    local v3 = v1[1]
    local v4 = 1
    local v5 = 1
    local v6 = #v1

    for j = 2, v6 do
        if v1[j] ~= v3 then
            v3 = v1[j]
            v4 = 1
        else
            v4 = v4 + 1
        end

        if v4 == v5 then
            table.insert(v2, v3)
        elseif v5 < v4 then
            v5 = v4
            v2 = {v3}
        end
    end

    if #v2 == 1 then
        return v2[1]
    end

    return v2
end

function u0.series.variance(a1) -- Line: 58; upvalues: u0 (val)
    local v1
    local v2 = u0.series.mean(a1)
    local v3 = 0
    local v4 = #a1

    for i = 1, v4 do
        v1 = a1[i] - v2
        v3 = v3 + v1 * v1
    end

    return v3 / #a1
end

function u0.series.standardDeviation(a1) -- Line: 68; upvalues: u0 (val)
    return (math.sqrt((u0.series.variance(a1))))
end

function u0.series.getExtremes(a1) -- Line: 73
    assert(#a1 > 0, "Cannot find extremes on an empty list")

    local v1 = a1[1]
    local v2 = a1[1]
    local v3 = #a1

    for i = 2, v3 do
        v1 = math.min(a1[i], v1)
        v2 = math.max(a1[i], v2)
    end

    return v1, v2
end

function u0.series.generate(a1, a2, ...) -- Line: 86
    local v1 = {}

    for i = 1, a1 do
        v1[i] = (a2(...))
    end

    return v1
end

u0.distributions = {}

function u0.distributions.standardNormal() -- Line: 94
    local v1

    repeat
        v1 = math.random()
        math.random()
    until v1 > 0.0001

    return (math.sqrt((math.log(randomA)) * -2))
        * math.cos(6.283185307179586 * randomB)
end

function u0.distributions.normal(a1, a2) -- Line: 104; upvalues: u0 (val)
    return u0.distributions.standardNormal() * math.sqrt(a2) + a1
end

function u0.distributions.exponential(a1) -- Line: 108
    return -math.log(1 - (math.random())) / a1
end

function u0.distributions.bernoulli(a1) -- Line: 112
    if a1 <= math.random() then
        return 1
    end

    return 0
end

function u0.distributions.binomial(a1, a2) -- Line: 115; upvalues: u0 (val)
    local v1 = 0

    for i = 1, a1 do
        v1 = v1 + u0.distributions.bernoulli(a2)
    end

    return v1
end

function u0.distributions.standardDiscrete(a1, a2) -- Line: 123
    assert(#a1 == #a2, "Distribution and values array lengths do not match")

    local v1 = math.random()
    local v2 = 0
    local v3 = #a1

    for i = 1, v3 do
        v2 = v2 + a1[i]

        if v1 <= v2 then
            return a2[i]
        end
    end

    return a2[#a2]
end

function u0.distributions.geometric(a1) -- Line: 136
    return (math.floor((math.log((math.random()))) / (math.log(1 - a1))))
end

return u0