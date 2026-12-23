--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Shared.Core.TimeString
-- Decompile time: 0.55 ms

return function(a1, a2) -- Line: 1
    local v1, v2, v3, v4, v5
    local v6 = tonumber(a1)

    if v6 <= 0 then
        return ""
    end

    local v7 = math.floor(v6 / 86400)
    local v8 = math.floor(v6 / 3600 - v7 * 24)
    local v9 = math.floor(v6 / 60 - v7 * 1440 - v8 * 60)
    v6 = math.floor(v6 - v7 * 86400 - v8 * 3600 - v9 * 60)

    if not a2 then
        v3 = ":"
        v4 = ":"
        v5 = ":"
        v1 = ""
    else
        v3 = "d"
        v4 = "h"
        v5 = "m"
        v1 = "s"
    end

    if not (v7 > 0) then
        v2 = v8 .. v4
    else
        local v10 = v7 .. v3

        if v8 <= 9 then
            v10 = v10 .. "0"
        end

        v2 = v10 .. v8 .. v4
    end

    if v7 > 0 or v8 > 0 then
        if v9 <= 9 then
            v2 = v2 .. "0"
        end

        v2 = v2 .. v9 .. v5
    elseif v9 > 0 then
        v2 = v9 .. v5
    end

    if v7 <= 0 and v8 <= 0 and v9 <= 0 then
        return v6 .. "s"
    end

    if v6 <= 9 then
        v2 = v2 .. "0"
    end

    return v2 .. v6 .. v1
end