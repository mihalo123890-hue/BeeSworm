--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Shared.Core.AgeString
-- Decompile time: 1.00 ms

return function(a1, a2) -- Line: 1
    local v1, v2, v3
    local v4 = tonumber(a1)
    local v5 = math.floor(v4 / 86400)
    local v6 = math.floor(v4 / 3600 - v5 * 24)

    if v5 < 1 then
        if v6 < 1 then
            if not a2 then
                return "Newborn"
            end

            v1 = math.floor(v4 / 60 + 0.5)

            if v1 == 1 then
                return "1 Minute"
            end

            return v1 .. " Minutes"
        end

        if v6 == 1 then
            if not a2 then
                return "1 Hour"
            end

            v2 = math.floor(v4 / 60 + 0.5) - 60

            if v2 <= 0 then
                return "1 Hour"
            end

            return "1 Hour, " .. (if v2 ~= 1 then v2 .. " Minutes" else "1 Minute")
        end

        v1 = v6 .. " Hours"

        if not a2 then
            return v1
        end

        v3 = (math.floor(v4 / 60 + 0.5)) - v6 * 60

        if v3 > 0 then
            return v1 .. ", " .. (if v3 ~= 1 then v3 .. " Minutes" else "1 Minute")
        end

        return v1
    end

    v2 = math.floor(v5 / 7)

    if v2 < 1 then
        v1 = v5 .. " Day"

        if v5 > 1 then
            v1 = v1 .. "s"
        end

        if v6 > 0 then
            if v6 == 1 then
                return v1 .. ", 1 Hour"
            end

            return v1 .. ", " .. v6 .. " Hours"
        end
    end

    v3 = v2 .. " Week"

    if v2 > 1 then
        v3 = v3 .. "s"
    end

    local v7 = math.floor(v2 / 4)

    if v7 < 1 then
        local v8 = v5 - v2 * 7

        if v8 > 0 then
            if v8 == 1 then
                return v3 .. ", 1 Day"
            end

            return v3 .. ", " .. v8 .. " Days"
        end

        if not (v6 > 0) then
            return v3
        end

        if v6 == 1 then
            return v3 .. ", 1 Hour"
        end

        return v3 .. ", " .. v6 .. " Hours"
    end

    local v9 = v7 .. " Month"

    if v7 > 1 then
        v9 = v9 .. "s"
    end

    local v10 = math.floor(v7 / 12)

    if v10 < 1 then
        local v11 = v2 - v7 * 4

        if not (v11 > 0) then
            return v9
        end

        if v11 == 1 then
            return v9 .. ", 1 Week"
        end

        return v9 .. ", " .. v11 .. " Weeks"
    end

    local v12 = v7 - v10 * 12
    local v13 = v10 .. " Year"

    if v10 > 1 then
        v13 = v13 .. "s"
    end

    if not (v12 > 0) then
        return v13
    end

    if v12 == 1 then
        return v13 .. ", 1 Month"
    end

    return v13 .. ", " .. v12 .. " Months"
end