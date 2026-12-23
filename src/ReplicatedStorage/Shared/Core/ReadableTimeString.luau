--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Shared.Core.ReadableTimeString
-- Decompile time: 1.04 ms

return function(a1, a2, a3) -- Line: 1
    local v1 = tonumber(a1)

    if v1 <= 0 then
        return ""
    end

    local v2 = math.floor(v1 / 86400)
    local v3 = math.floor(v1 / 3600 - v2 * 24)
    local v4 = math.floor(v1 / 60 - v2 * 1440 - v3 * 60)
    v1 = math.floor(v1 - v2 * 86400 - v3 * 3600 - v4 * 60)
    local v5 = ""
    local v6 = " Second"
    local v7 = " Hour"
    local v8 = " Min"

    if v2 > 0 then
        v5 = v2 .. " Day"

        if v2 > 1 then
            v5 = v5 .. "s"
        end

        if v3 > 0 then
            v5 = v5 .. " " .. v3 .. v7

            if v3 > 1 then
                v5 = v5 .. "s"
            end
        end
    elseif v3 > 0 then
        v5 = v3 .. v7

        if v3 > 1 then
            v5 = v5 .. "s"
        end
    end

    if v4 > 0 then
        if v2 > 0 or v3 > 0 then
            v5 = v5 .. " " .. v4 .. v8
        elseif v4 > 0 then
            v5 = v4 .. v8
        end

        if v4 > 1 then
            v5 = v5 .. "s"
        end
    end

    if a3 then
        return v5
    end

    if v1 > 0 then
        v5 = if v2 > 0 then
            v5 .. " " .. v1 .. v6
        else
            if v3 > 0 then
                v5 .. " " .. v1 .. v6
            else
                if not (v4 > 0) then v1 .. v6 else v5 .. " " .. v1 .. v6

        if v1 > 1 then
            v5 = v5 .. "s"
        end
    end

    return v5
end