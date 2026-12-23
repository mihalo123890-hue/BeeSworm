--[decompiled]
-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.BeeArrivalSignal
-- Decompile time: 4.50 ms

game:GetService("ReplicatedStorage")

local Events = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Network")):WaitForChild("Events"))
local PerfDebug = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("PerfDebug"))
local LocalFlyingEntity = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Animation")):WaitForChild("LocalFlyingEntity"))

local function isFetchTarget(a1) -- Line: 12
    return a1 and a1.Name == "FetchTarget"
end

local function entityIsNearPosition(a1, a2, a3) -- Line: 16
    if a1 and typeof(a2) == "Vector3" then
        local Pos = a1.Pos or a1.Part and a1.Part.Position

        if typeof(Pos) ~= "Vector3" then
            return false
        end

        return (Pos - a2).Magnitude <= a3
    end

    return false
end

local function getTargetPosition(a1, a2) -- Line: 27
    if not a1 then
        return nil
    end

    local Position = a1.Position

    return Position + (not (typeof(a2) ~= "Vector3") and a2 or Vector3.new(0, 0, 0))
end

local function entityIsNearTarget(a1, a2, a3, a4) -- Line: 32
    local v1

    if a2 then
        local Position = a2.Position
        v1 = Position + (not (typeof(a3) ~= "Vector3") and a3 or Vector3.new(0, 0, 0))
    else
        v1 = nil
    end

    local v2 = v1

    if not v2 then
        return v2
    end

    if a1 and typeof(v1) == "Vector3" then
        local Pos = a1.Pos or a1.Part and a1.Part.Position

        if typeof(Pos) ~= "Vector3" then
            return false
        end

        return (Pos - v1).Magnitude <= (a4 or 7)
    end

    return false
end

Events.ClientListen(
    "BeeWaitAndSignal",
    function(a1, a2, a3, a4, a5, a6) -- Line: 37; upvalues: PerfDebug (val), LocalFlyingEntity (val), Events (val)
        task.spawn(function()
            -- Line: 38
            -- upvalues: a4 (ref), a5 (ref), a6 (ref), a2 (val), PerfDebug (upval), LocalFlyingEntity (upval), a1 (val)
            -- upvalues: Events (upval), a3 (val)
            local Pos_3, Pos_4, Pos_5, Pos_6, Position_2, Position_3, v1, v2, v3, v4
            a4 = not (typeof(a4) ~= "Vector3") and a4 or Vector3.new(0, 0, 0)
            a5 = math.max(0.01, (tonumber(a5)) or 7)
            a6 = a6 == true
            local v5 = a2 and a2.Name == "AbilityTokenArrivalTarget"
            local v6 = v5 and a2.Position + Vector3.new(0, 2, 0) or nil

            if v5 then
                PerfDebug.Inc("BeeArrivalSignal.AbilityCast.WaitStart")
            end

            if a2 and a2.Name == "FetchTarget" then end

            local v7 = LocalFlyingEntity.GetByID(a1)
            local v8 = os.clock() + 10

            while not v7 do
                if not (os.clock() < v8) then
                    break
                end

                task.wait()

                v7 = LocalFlyingEntity.GetByID(a1)
            end

            if not v7 then
                return
            end

            os.clock()

            if a2 then
                local Pos, Pos_2, Position, v9, v10
                v1 = os.clock() + 2

                while v7.DestPart ~= a2 do
                    if not v5 then
                        v3 = a4
                        v4 = a5

                        if a2 then
                            Position = a2.Position
                            v9 = Position
                                + (not (typeof(v3) ~= "Vector3") and v3 or Vector3.new(0, 0, 0))
                        else
                            v9 = nil
                        end

                        v10 = v9

                        if v10 then
                            if not v7 then
                                v10 = false
                            elseif typeof(v9) == "Vector3" then
                                Pos_2 = v7.Pos or v7.Part and v7.Part.Position
                                v10 = if typeof(Pos_2) == "Vector3" then
                                    (Pos_2 - v9).Magnitude <= (v4 or 7)
                                else
                                    false
                            else
                                v10 = false
                            end
                        end
                    elseif not v7 then
                        v10 = false
                    elseif typeof(v6) == "Vector3" then
                        Pos = v7.Pos or v7.Part and v7.Part.Position
                        v10 = if typeof(Pos) == "Vector3" then (Pos - v6).Magnitude <= 4 else false
                    else
                        v10 = false
                    end

                    if v10 then
                        break
                    end

                    if v1 <= os.clock() then
                        return
                    end

                    task.wait()
                end

                if v5 then
                    PerfDebug.Inc(if v7.DestPart ~= a2 then "BeeArrivalSignal.AbilityCast.AlreadyArrived" else "BeeArrivalSignal.AbilityCast.DestMatched")
                end
            end

            v8 = os.clock()

            while v7.Moving do
                if v6 then
                    if not v7 then
                        v1 = false
                    elseif typeof(v6) == "Vector3" then
                        Pos_3 = v7.Pos or v7.Part and v7.Part.Position
                        v1 = if typeof(Pos_3) == "Vector3" then
                            (Pos_3 - v6).Magnitude <= 2.75
                        else
                            false
                    else
                        v1 = false
                    end

                    if v1 then
                        PerfDebug.Inc("BeeArrivalSignal.AbilityCast.NearEnough")
                        break
                    end
                end

                if not a6 and a2 and not v5 then
                    v2 = a4
                    v3 = a5

                    if a2 then
                        Position_2 = a2.Position
                        v4 = Position_2
                            + (not (typeof(v2) ~= "Vector3") and v2 or Vector3.new(0, 0, 0))
                    else
                        v4 = nil
                    end

                    v1 = v4

                    if v1 then
                        if not v7 then
                            v1 = false
                        elseif typeof(v4) == "Vector3" then
                            Pos_4 = v7.Pos or v7.Part and v7.Part.Position
                            v1 = if typeof(Pos_4) == "Vector3" then
                                (Pos_4 - v4).Magnitude <= (v3 or 7)
                            else
                                false
                        else
                            v1 = false
                        end
                    end

                    if v1 then
                        break
                    end
                end

                if a2 and v7.DestPart and v7.DestPart ~= a2 then
                    if not v5 then
                        v2 = a4
                        v3 = a5

                        if a2 then
                            Position_3 = a2.Position
                            v4 = Position_3
                                + (not (typeof(v2) ~= "Vector3") and v2 or Vector3.new(0, 0, 0))
                        else
                            v4 = nil
                        end

                        v1 = v4

                        if v1 then
                            if not v7 then
                                v1 = false
                            elseif typeof(v4) == "Vector3" then
                                Pos_6 = v7.Pos or v7.Part and v7.Part.Position
                                v1 = if typeof(Pos_6) == "Vector3" then
                                    (Pos_6 - v4).Magnitude <= (v3 or 7)
                                else
                                    false
                            else
                                v1 = false
                            end
                        end
                    else
                        if not v7 then
                            v1 = false
                        elseif typeof(v6) == "Vector3" then
                            Pos_5 = v7.Pos or v7.Part and v7.Part.Position
                            v1 = if typeof(Pos_5) == "Vector3" then
                                (Pos_5 - v6).Magnitude <= 4
                            else
                                false
                        else
                            v1 = false
                        end

                        if not v1 then
                            v2 = a4
                            v3 = a5

                            if a2 then
                                Position_3 = a2.Position
                                v4 = Position_3
                                    + (not (typeof(v2) ~= "Vector3") and v2
                                        or Vector3.new(0, 0, 0))
                            else
                                v4 = nil
                            end

                            v1 = v4

                            if v1 then
                                if not v7 then
                                    v1 = false
                                elseif typeof(v4) == "Vector3" then
                                    Pos_6 = v7.Pos or v7.Part and v7.Part.Position
                                    v1 = if typeof(Pos_6) == "Vector3" then
                                        (Pos_6 - v4).Magnitude <= (v3 or 7)
                                    else
                                        false
                                else
                                    v1 = false
                                end
                            end
                        end
                    end

                    if not v1 then
                        return
                    end
                end

                if 60 < os.clock() - v8 then
                    break
                end

                task.wait()
            end

            if a2 and not v5 then
                v2 = a4
                v3 = a5

                if a2 then
                    local Position_4 = a2.Position
                    v8 = Position_4
                        + (not (typeof(v2) ~= "Vector3") and v2 or Vector3.new(0, 0, 0))
                else
                    v8 = nil
                end

                v1 = v8

                if v1 then
                    if not v7 then
                        v1 = false
                    elseif typeof(v8) == "Vector3" then
                        local Pos_7 = v7.Pos or v7.Part and v7.Part.Position
                        v1 = if typeof(Pos_7) == "Vector3" then
                            (Pos_7 - v8).Magnitude <= (v3 or 7)
                        else
                            false
                    else
                        v1 = false
                    end
                end

                if not v1 then
                    return
                end
            end

            if v6 then
                if not v7 then
                    v1 = false
                elseif typeof(v6) == "Vector3" then
                    local Pos_8 = v7.Pos or v7.Part and v7.Part.Position
                    v1 = if typeof(Pos_8) == "Vector3" then (Pos_8 - v6).Magnitude <= 4 else false
                else
                    v1 = false
                end

                if not v1 then
                    PerfDebug.Inc("BeeArrivalSignal.AbilityCast.TooFar")
                    return
                end
            end

            if v5 then
                PerfDebug.Inc("BeeArrivalSignal.AbilityCast.Arrived")
            end

            local Pos_9 = v7.Pos or v7.Part and v7.Part.Position

            if typeof(Pos_9) == "Vector3" then
                Events.ClientCall("BeeSignalArrived", a1, a3, Pos_9, "Completed")
            end
        end)
    end
)