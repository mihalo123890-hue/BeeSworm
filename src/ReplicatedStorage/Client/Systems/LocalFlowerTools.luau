--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Client.Systems.LocalFlowerTools
-- Decompile time: 1.80 ms

local u0 = {Initiated = false}
local u2 = nil
local u3 = nil
local u4 = nil
local OsTime = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("OsTime"))

function u0.Init() -- Line: 8; upvalues: u0 (val), u2 (ref), u3 (ref), u4 (ref)
    if not u0.Initiated then
        local ID, Value, v1
        u2 = {}
        u3 = {}
        u4 = {}
        local v2 = game.Workspace:WaitForChild("FlowerZones"):getChildren()

        game.Workspace:WaitForChild("Flowers")

        for i, v in ipairs(v2) do
            ID = v:FindFirstChild("ID")

            if not ID then
                error("no id ref for flower zone " .. v.Name)
            end

            Value = ID.Value

            if u3[Value] ~= nil then
                error("flower zone id " .. Value .. " assigned to multiple zones")
            end

            v1 = {
                ID = Value,
                SourceRect = v,
                Name = v.Name,
                ShortName = v.ShortName.Value,
            }
            u3[Value] = v1
            u4[v.Name] = v1

            table.insert(u2, v1)
        end

        u0.Initiated = true
    end
end

function u0.FetchStamp(a1, a2, a3, a4, a5) -- Line: 39
end

local u26 = {}
local u27 = 0

function u0.GetZone(a1) -- Line: 42; upvalues: u4 (ref)
    if u4 then
        return u4[a1]
    end

    return nil
end

function u0.GetZones() -- Line: 50; upvalues: u0 (val), u4 (ref)
    if not u0.Initiated then
        u0.Init()
    end

    return u4
end

function u0.UpdateFieldBoostParticles() -- Line: 57; upvalues: u0 (val), u2 (ref), u26 (val), OsTime (val), u27 (ref)
    local v1, v2, v3, v4, v5
    u0.Init()

    local BuffTile = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").TileDisplay.BuffTile)
    require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("ClientStatCache")):Get()

    local v6 = (1 / 0)

    for i, v in ipairs(u2) do
        v4, v5 = BuffTile.GetBuffInfo(v.Name .. " Boost")
        v3 = u26[v]

        if v4 then
            if not v3 or not v3.Particles or v3.Particles.Parent ~= v.SourceRect then
                if v3 and v3.Particles then
                    v3.Particles:Destroy()
                end

                v3 = {Particles = script.BoostSparkles:Clone(), StartTime = v4, Stacks = nil}
                v3.Particles.Parent = v.SourceRect
                u26[v] = v3
            end

            v1 = v5 or 1

            if v3.Stacks ~= v1 then
                v3.Stacks = v1
                v3.Particles.Rate = 200 + 150 * (v3.Stacks - 1)
                v2 = (v1 - 1) / 2
                v3.Particles.Size = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0.2, 0.1),
                    (NumberSequenceKeypoint.new(1, 0.4 + 0.4 * v2, 0.2 + 0.4 * v2)),
                })
            end

            v3.Particles.Enabled = true
            v3.StartTime = v4
            v6 = math.min(v4, v6)
        elseif v3 and v3.Particles then
            v3.Particles.Enabled = false
        end
    end

    if not (v6 < (1 / 0)) then
        u27 = u27 + 1
        return
    end

    local v7 = math.max(1, v6 + 900 - (OsTime()))
    u27 = u27 + 1
    local u70 = u27

    task.delay(
        v7,
        function() -- Line: 99; upvalues: u70 (val), u27 (upval), u0 (upval)
            if u70 == u27 then
                u0.UpdateFieldBoostParticles()
            end
        end
    )
end

return u0