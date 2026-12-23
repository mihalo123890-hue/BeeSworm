--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Shared.Core.MinuteString
-- Decompile time: 0.52 ms

return function(a1) -- Line: 1
    local v1
    local v2 = tonumber(a1)

    if v2 <= 0 then
        return "0"
    end

    local v3 = math.floor(v2 / 86400)
    local v4 = math.floor(v2 / 3600 - v3 * 24)
    local v5 = math.floor(v2 / 60 - v3 * 1440 - v4 * 60)

    if not (v3 > 0) then
        v1 = v4 .. ":"
    else
        local v6 = v3 .. ":"

        if v4 <= 9 then
            v6 = v6 .. "0"
        end

        v1 = v6 .. v4 .. ":"
    end

    if not (v3 > 0) and not (v4 > 0) then
        if v5 > 0 then
            v1 = v5 .. "m"
        end

        return v1
    end

    if v5 <= 9 then
        v1 = v1 .. "0"
    end

    return v1 .. v5
end