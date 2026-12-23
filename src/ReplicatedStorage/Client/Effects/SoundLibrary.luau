--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Client.Effects.SoundLibrary
-- Decompile time: 0.97 ms

local Debris = game:GetService("Debris")
local SoundService = game:GetService("SoundService")
local SoundDefs = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Audio")):WaitForChild("SoundDefs"))
local AudioSettings = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("AudioSettings"))
local u48 = {}
local u49 = {
    PlaybackSpeed = "PlaybackSpeed",
    Volume = "Volume",
    Looped = "Looped",
    RollOffMaxDistance = "RollOffMaxDistance",
    RollOffMinDistance = "RollOffMinDistance",
    RollOffMode = "RollOffMode",
}

local function resolveParent(a1) -- Line: 18; upvalues: SoundService (val)
    if typeof(a1) == "Instance" then
        return a1
    end

    if type(a1) == "table" and typeof(a1.Parent) == "Instance" then
        return a1.Parent
    end

    return SoundService
end

function u48.Get(a1) -- Line: 28; upvalues: SoundDefs (val)
    return SoundDefs.Get(a1)
end

function u48.SoundId(a1) -- Line: 32; upvalues: SoundDefs (val)
    return SoundDefs.SoundId(a1)
end

function u48.Apply(a1, a2) -- Line: 36; upvalues: SoundDefs (val), u49 (val)
    local v1

    if not a1 then
        return nil
    end

    local v2 = SoundDefs.Get(a2)

    if not v2 then
        warn("[SoundLibrary] Missing sound definition: " .. tostring(a2))
        return a1
    end

    if v2.SoundId then
        a1.SoundId = v2.SoundId
    end

    for k, v in pairs(u49) do
        v1 = v2[k]

        if v1 ~= nil then
            a1[v] = v1
        end
    end

    return a1
end

function u48.Create(a1, a2) -- Line: 57; upvalues: u48 (val), AudioSettings (val), SoundService (val)
    local Sound = Instance.new("Sound")
    Sound.Name = string.gsub(a1, ".*%.", "")

    u48.Apply(Sound, a1)
    AudioSettings.AssignSoundEffect(Sound)

    Sound.Parent = a2 or SoundService

    return Sound
end

function u48.PlayLocal(a1, a2) -- Line: 66; upvalues: u48 (val), SoundService (val), Debris (val)
    local v1 = not (type(a2) ~= "table") and a2 or nil
    local u31 = u48.Create(a1, if typeof(a2) == "Instance" then a2 else if type(a2) ~= "table" then SoundService else if typeof(a2.Parent) ~= "Instance" then SoundService else a2.Parent)

    if v1 then
        for k, v in pairs(v1) do
            if k ~= "Parent" and k ~= "Lifetime" then
                pcall(function() -- Line: 72; upvalues: u31 (val), k (val), v (val)
                    u31[k] = v
                end)
            end
        end
    end

    local Lifetime = v1 and v1.Lifetime or 10
    SoundService:PlayLocalSound(u31)
    Debris:AddItem(u31, Lifetime)

    return u31
end

return u48