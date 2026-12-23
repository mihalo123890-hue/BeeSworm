--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Game.BeesAndHive.HiveSlotId
-- Decompile time: 0.47 ms

local u0 = {USER_STRIDE = 1000000, SIZE_X = 5}

function u0.GetSlotIndex(a1, a2) -- Line: 6; upvalues: u0 (val)
    local v1 = math.max(1, (math.floor(((tonumber(a1)) or 1) + 0.5)))
    return (math.max(1, (math.floor(((tonumber(a2)) or 1) + 0.5))) - 1) * u0.SIZE_X
        + v1
end

function u0.GetFlyingEntityID(a1, a2, a3) -- Line: 12; upvalues: u0 (val)
    local UserId = not (typeof(a1) ~= "Instance") and a1.UserId or tonumber(a1)
    return (UserId or 0) * u0.USER_STRIDE + u0.GetSlotIndex(a2, a3)
end

function u0.FlyingEntityIDToCell(a1, a2) -- Line: 17; upvalues: u0 (val)
    local UserId = not (typeof(a1) ~= "Instance") and a1.UserId or tonumber(a1)
    local v1 = tonumber(a2)

    if not v1 then
        return nil, nil, nil
    end

    local v2 = v1 - (UserId or 0) * u0.USER_STRIDE

    if v2 <= 0 then
        return nil, nil, nil
    end

    return (v2 - 1) % u0.SIZE_X + 1, math.floor((v2 - 1) / u0.SIZE_X) + 1, v2
end

return u0