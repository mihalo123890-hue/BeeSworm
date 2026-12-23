--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Shared.Core.CentralTime
-- Decompile time: 1.50 ms

local u0 = nil
u0 = {
    IsDST = function() -- Line: 3
        return false
    end,
    GetTime = function() -- Line: 6; upvalues: u0 (ref)
        return (os.time()) + (if not u0.IsDST() then -21600 else -18000)
    end,
    GetDayOfMonth = function() -- Line: 10; upvalues: u0 (ref)
        return (tonumber((os.date("%d", (u0.GetTime())))))
    end,
    GetMonthOfYear = function() -- Line: 16; upvalues: u0 (ref)
        return (tonumber((os.date("%m", (u0.GetTime())))))
    end,
    GetWeekOfYear = function() -- Line: 22; upvalues: u0 (ref)
        return (tonumber((os.date("%W", (u0.GetTime())))))
    end,
    GetYear = function() -- Line: 28; upvalues: u0 (ref)
        return (tonumber((os.date("%Y", (u0.GetTime())))))
    end,
    GetHourSinceEpoch = function() -- Line: 34; upvalues: u0 (ref)
        local v1 = u0.GetTime()
        local v2 = math.floor(v1 * 0.0002777777777777778)

        return v2, 3600 - (v1 - v2 * 3600)
    end,
    GetDaySinceEpoch = function() -- Line: 41; upvalues: u0 (ref)
        local v1 = u0.GetTime()
        local v2 = math.floor(v1 * 1.1574074074074073e-05)

        return v2, 86400 - (v1 - v2 * 86400)
    end,
    GetMonthSinceEpoch = function() -- Line: 48; upvalues: u0 (ref)
        local v1 = u0.GetMonthOfYear()
        return (u0.GetYear() - 1) * 12 + v1
    end,
    GetWeekSinceEpoch = function() -- Line: 53; upvalues: u0 (ref)
        local v1 = u0.GetWeekOfYear()
        return math.floor(((u0.GetYear()) - 1) * 52.1429) + v1
    end,
    GetEpochID = function(a1) -- Line: 59; upvalues: u0 (ref)
        return u0["Get" .. a1 .. "SinceEpoch"]()
    end,
    SecondsUntilNextDayOld = function() -- Line: 63; upvalues: u0 (ref)
        local v1 = u0.GetTime()
        return os.time(os.date("*t", v1)) + 86400 - os.date("%S", v1)
            - os.date("%M", v1) * 60
            - os.date("%H", v1) * 3600
            - v1
    end,
    SecondsUntilNextHour = function() -- Line: 68; upvalues: u0 (ref)
        return (u0.GetHourSinceEpoch() + 1) * 3600 - u0.GetTime()
    end,
    SecondsUntilNextDay = function() -- Line: 72; upvalues: u0 (ref)
        return (u0.GetDaySinceEpoch() + 1) * 86400 - u0.GetTime()
    end,
    SecondsUntilNextWeek = function() -- Line: 76; upvalues: u0 (ref)
        local v1 = u0.GetTime()
        local v2 = os.date("*t", v1)
        local v3 = if v2.wday ~= 1 then 8 - v2.wday else 7

        return (os.time({
            year = v2.year,
            month = v2.month,
            day = v2.day,
            hour = 23,
            min = 59,
            sec = 59,
        }))
            + (v3 - 1) * 86400
            - v1
    end,
    SecondsUntilNextMonth = function() -- Line: 90; upvalues: u0 (ref)
        local v1 = u0.GetTime()
        local v2 = os.date("*t", v1)
        local year = v2.year
        local v3 = v2.month + 1

        if v3 > 12 then
            year = year + 1
            v3 = 1
        end

        return os.time({
            year = year,
            month = v3,
            day = 1,
            hour = 0,
            min = 0,
            sec = 0,
        }) - 1 - v1
    end,
    SecondsUntilNextYear = function() -- Line: 109; upvalues: u0 (ref)
        local v1 = u0.GetTime()
        return os.time({
            year = (os.date("*t", v1)).year + 1,
            month = 1,
            day = 1,
            hour = 0,
            min = 0,
            sec = 0,
        })
            - 1
            - v1
    end,
    TestDate = function() -- Line: 122; upvalues: u0 (ref)
        local v1 = u0.GetTime()
        os.date("*t", v1)

        local v2 = u0.GetMonthOfYear()
        local v3 = u0.GetDayOfMonth()
        local v4 = os.date("%W", v1)
        v1 = u0.GetYear()

        print("year", v1, "month", v2, "day", v3, "week", v4)
        print("since epoch: month", u0.GetMonthSinceEpoch(), "week", u0.GetWeekSinceEpoch(), "day", u0.GetDaySinceEpoch())
        print((type(v2)))
    end,
    TestSecondsUntilInterval = function() -- Line: 134; upvalues: u0 (ref)
        local TimeString = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("TimeString"))
        local v1 = u0.SecondsUntilNextYear()

        print(v1)
        print(TimeString(v1))
    end,
}

return u0