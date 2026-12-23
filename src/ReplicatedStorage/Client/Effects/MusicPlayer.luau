--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Client.Effects.MusicPlayer
-- Decompile time: 5.00 ms

local Position, X, X_2, Y, Y_2, Z, Z_2, v1, v2, v3, v4, v5, v6, v7, v8, v9
local u416 = {}
local u378 = {}
local u400 = {}
local u436 = false
local u4 = {}

if require(game.ReplicatedFirst.PlaceInfo).PlaceType == "Classic Minigame" then
    script.Wax.Sound.Volume = 0
    script.Wax.BaseVolume.Value = 0
end

local ClientStatCache = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("ClientStatCache"))
local v10 = ClientStatCache:Get()

while v10 == nil do
    v10 = ClientStatCache:Get()
    task.wait()
end

local u452 = 0
local u468 = 0
local u484 = 1
local u500 = false
local u53 = nil
local u516 = nil

function u416.SetClientOverrideSong(a1) -- Line: 22; upvalues: u53 (ref), u516 (ref), u416 (val)
    u53 = a1
    u516 = a1

    u416.ForceUpdate()
end

function u416.AddEventListeners() -- Line: 30; upvalues: u416 (val)
    (require(((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Network")):WaitForChild("Events")))).ClientListen(
        "ClientMusicEvent",
        function(a1) -- Line: 32; upvalues: u416 (upval)
            u416.SetClientOverrideSong(a1)
        end
    )
end

function u416.AddSoundDampener(a1, a2, a3) -- Line: 37; upvalues: u4 (ref)
    local v1 = {
        Part = a1,
        Radius = a2,
        Power = a3 or 0.5,
        Rad2 = a2 * a2,
        InvRad = 1 / a2,
    }
    table.insert(u4, v1)

    return v1
end

function u416.UpdateSoundDampening() -- Line: 50; upvalues: u4 (ref)
    local v1, v2

    if #u4 <= 0 then
        return 0
    end

    local CurrentCamera = game.Workspace.CurrentCamera

    if not CurrentCamera then
        return 0
    end

    local v3 = 0
    local v4 = {}

    for i, v in ipairs(u4) do
        if v.Part and v.Part.Parent then
            v1 = v.Part.Position - CurrentCamera.CFrame.Position
            v2 = v1:Dot(v1)

            if v2 <= v.Rad2 then
                v3 = math.max((1 - (math.sqrt(v2)) * v.InvRad) * v.Power, v3)
            end

            table.insert(v4, v)
        end
    end

    u4 = v4

    return v3
end

function u416.SetMute(a1) -- Line: 76; upvalues: u436 (ref)
    u436 = a1
end

function u416.GetMuted() -- Line: 80; upvalues: u436 (ref)
    local v1 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("ClientStatCache")):Get()
    u436 = if v1.Settings ~= nil then v1.Settings.MusicMuted == true else false

    return u436
end

local u532 = false

local function getOverrideSong() -- Line: 93; upvalues: u516 (ref)
    if game.Workspace:GetAttribute("RoboPartyActive") == true then
        return "Digitize"
    end

    return u516
end

for i, v in ipairs(script:GetChildren()) do
    v9 = {}

    if not v:FindFirstChild("Zones") then
        v1 = nil
        v2 = nil
    else
        X = (1 / 0)
        Y = (1 / 0)
        Z = (1 / 0)
        X_2 = (-1 / 0)
        Y_2 = (-1 / 0)
        Z_2 = (-1 / 0)

        for i2, i3 in ipairs(v.Zones:GetChildren()) do
            Position = i3.Position
            v6 = i3.Size * Vector3.new(0.5, 0.5, 0.5)
            v7 = Position - v6
            v8 = Position + v6

            if v7.X < X then
                X = v7.X
            end

            if v7.Y < Y then
                Y = v7.Y
            end

            if v7.Z < Z then
                Z = v7.Z
            end

            if X_2 < v8.X then
                X_2 = v8.X
            end

            if Y_2 < v8.Y then
                Y_2 = v8.Y
            end

            if Z_2 < v8.Z then
                Z_2 = v8.Z
            end

            table.insert(
                v9,
                {v7, v8}
            )
        end

        v1 = Vector3.new(X, Y, Z)
        v2 = Vector3.new(X_2, Y_2, Z_2)
    end

    v3 = v:FindFirstChild("Event") ~= nil
    v4 = v:FindFirstChild("Silent") ~= nil
    v5 = {
        Name = v.Name,
        Sound = v.Sound,
        Volume = v:FindFirstChild("BaseVolume").Value,
        Zones = v9,
        BoundingZoneMin = v1,
        BoundingZoneMax = v2,
        StopTime = nil,
        StartTime = nil,
        NoFadeIn = true,
        Action = "Stopped",
        LastAction = "Stopped",
        Activated = nil,
        AbruptStart = nil,
        AbruptEnd = nil,
        ImmediateStart = nil,
        ImmediateEnd = nil,
        Silent = v4,
        Event = v3,
        Priority = 1,
    }
    v5.Sound.Playing = false
    v5.Sound.Volume = 0

    if v:FindFirstChild("Priority") then
        v5.Priority = v.Priority.Value
    end

    if v:FindFirstChild("AbruptStart") then
        v5.AbruptStart = v.AbruptStart.Value
    end

    if v:FindFirstChild("AbruptEnd") then
        v5.AbruptEnd = v.AbruptEnd.Value
    end

    if v:FindFirstChild("ImmediateStart") then
        v5.ImmediateStart = v.ImmediateStart.Value
    end

    if v:FindFirstChild("ImmediateEnd") then
        v5.ImmediateEnd = v.ImmediateEnd.Value
    end

    if v:FindFirstChild("PlayOnce") then
        v5.PlayOnce = v.PlayOnce.Value
    end

    table.insert(u378, v5)

    u400[v5.Name] = v5
end

local Players = game:GetService("Players")

local function position() -- Line: 190; upvalues: Players (val), u378 (val), u500 (ref)
    local BoundingZoneMax, BoundingZoneMin, EventSong, v1, v2
    local LocalPlayer = Players.LocalPlayer

    if not LocalPlayer then
        return nil
    end

    local Character = LocalPlayer.Character

    if not Character or not Character.PrimaryPart then
        return nil
    end

    local v3 = Character:GetPrimaryPartCFrame()

    if not v3 then
        return nil
    end

    local p = v3.p
    local X = p.X
    local Y = p.Y
    local Z = p.Z
    local Priority = 0
    local v4 = nil

    for k, v in pairs(u378) do
        v1 = false

        if v.Silent then
            v1 = u500
        elseif not v.Event then
            BoundingZoneMin = v.BoundingZoneMin
            BoundingZoneMax = v.BoundingZoneMax

            if BoundingZoneMin.X <= X
                and BoundingZoneMin.Y <= Y
                and BoundingZoneMin.Z <= Z
                and X <= BoundingZoneMax.X
                and Y <= BoundingZoneMax.Y
                and Z < BoundingZoneMax.Z then
                for i, i2 in ipairs(v.Zones) do
                    if i2[1].X < X
                        and i2[1].Y < Y
                        and i2[1].Z < Z
                        and X < i2[2].X
                        and Y < i2[2].Y
                        and Z < i2[2].Z then
                        v1 = true
                        break
                    end
                end
            end
        elseif v.Name ~= "Stickbug" then
            EventSong = game.Workspace:FindFirstChild("EventSong")
            v2 = false

            if EventSong ~= nil then
                v2 = EventSong.Value == v.Name
            end

            v1 = v2
        else
            v1 = game.Workspace:FindFirstChild("StickBugChallenge") ~= nil
        end

        if v1 and Priority < v.Priority then
            Priority = v.Priority
            v4 = v
        end
    end

    return v4
end

local u92 = nil

local function fieldData2(a1) -- Line: 248; upvalues: u92 (ref), u436 (ref), u484 (ref)
    if a1.Action ~= "Stopped" then
        local v1, v2, v3

        if a1.Action == "FadeOut" then
            if a1.LastAction ~= "FadeOut" then
                a1.StopTime = tick()
            end

            if a1.Activated then
                v1 = tick() - a1.StopTime
                v2 = a1.FadeOutTime or 3

                if u92 and u92.AbruptStart then
                    v2 = v2 * 0.5
                end

                if v2 < v1 then
                    v1 = v2
                end

                v3 = v1 / v2

                if a1.NoFadeIn and a1.Activated and v3 >= 0.9999 then
                    a1.Activated = false
                    a1.Sound:Stop()
                end

                if a1.Activated then
                    v2 = if not u436 then a1.Volume - a1.Volume * v3 else 0
                    a1.Sound.Volume = v2 * u484
                end
            end
        elseif a1.Action == "Play" then
            if a1.LastAction ~= "Play" then
                a1.StartTime = tick()

                if a1.NoFadeIn and a1.Activated then
                    a1.Sound:Stop()
                end
            end

            if not a1.ImmediateStart then
                v1 = tick() - a1.StartTime

                if a1.Silent then
                    a1.Sound.Volume = 0
                elseif not (v1 < 1) then
                    v2 = v1 - 1
                    v3 = if not a1.AbruptStart then 2 else 0.01

                    if v3 < v2 then
                        v2 = v3
                    end

                    local v4 = if not u436 then v2 / v3 else 0

                    if a1.Activated then
                        if not a1.Sound.IsPlaying and v4 > 0.001 then
                            a1.Sound:Play()
                        end

                        a1.Sound.Volume = a1.Volume * v4 * u484
                    elseif v4 >= 0.9999 then
                        a1.Activated = true
                        a1.Sound:Play()

                        a1.Sound.Volume = a1.Volume * u484
                    end
                else
                    a1.Sound.Volume = 0
                end
            else
                v1 = if a1.Silent then 0 else if not u436 then u484 else 0
                a1.Sound.Volume = a1.Volume * v1

                if not a1.Activated then
                    a1.Activated = true
                    a1.Sound:Play()
                end
            end
        end
    elseif a1.LastAction ~= "Stopped" then
        a1.Activated = false
        a1.Sound:Stop()
    end

    a1.LastAction = a1.Action
end

function u416.ForceUpdate()
    -- Line: 320
    -- upvalues: u516 (ref), u400 (val), u92 (ref), position (val), u378 (val), fieldData2 (val)
    local v1
    local v2 = if game.Workspace:GetAttribute("RoboPartyActive") ~= true then u516 else "Digitize"

    if not v2 then
        v1 = position()
    else
        v1 = u400[v2]

        if v1 == u92 then
            v1 = nil
        end
    end

    if v1 then
        if u92 then
            if u92.ImmediateEnd then
                u92.Action = "Stopped"
            elseif not v1.ImmediateStart then
                u92.Action = "FadeOut"
                u92.FadeOutTime = if not v1.AbruptStart then 3 else 2
            else
                u92.Action = "Stopped"
            end
        end

        v1.Action = "Play"
        u92 = v1
    end

    for i, v in ipairs(u378) do
        fieldData2(v)
    end
end

function u416.UpdateLoop()
    -- Line: 348
    -- upvalues: u532 (ref), u516 (ref), u400 (val), u92 (ref), position (val), u452 (ref), u416 (val), u468 (ref)
    -- upvalues: u484 (ref), u378 (val), fieldData2 (val)
    local v1, v2
    local v3 = 0

    while true do
        if u532 or v3 % 10 == 0 then
            u532 = false
            v2 = if game.Workspace:GetAttribute("RoboPartyActive") ~= true then u516 else "Digitize"

            if not v2 then
                v1 = position()
            else
                v1 = u400[v2]

                if v1 == u92 then
                    v1 = nil
                end
            end

            if v1 then
                if u92 then
                    if u92.ImmediateEnd then
                        u92.Action = "Stopped"
                    elseif not v1.ImmediateStart then
                        u92.Action = "FadeOut"
                        u92.FadeOutTime = if not v1.AbruptStart then 3 else 2
                    else
                        u92.Action = "Stopped"
                    end
                end

                v1.Action = "Play"
                u92 = v1
            end
        end

        if v3 % 3 == 0 then
            u452 = u416.UpdateSoundDampening()
            u468 = u468 + (u452 - u468) * 0.2
            u484 = 1 - math.min(u468, 0.95)
        end

        v3 = v3 + 1

        for i, v in ipairs(u378) do
            fieldData2(v)
        end

        wait(0.05)
    end
end

function u416.SetSilence(a1) -- Line: 390; upvalues: u500 (ref)
    u500 = a1
end

;(game.Workspace:GetAttributeChangedSignal("RoboPartyActive")):Connect(function() -- Line: 395; upvalues: u416 (val)
    u416.ForceUpdate()
end)

return u416