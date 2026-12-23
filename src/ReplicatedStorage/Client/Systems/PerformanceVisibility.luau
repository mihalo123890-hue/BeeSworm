--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Client.Systems.PerformanceVisibility
-- Decompile time: 3.36 ms

local u0 = {}
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ClientStatCache = require(((ReplicatedStorage:WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("ClientStatCache"))
local Events = require(((ReplicatedStorage:WaitForChild("Shared")):WaitForChild("Network")):WaitForChild("Events"))
local u39 = {ShowAll = true, HideOthers = true, SmileyOnly = true, HideAll = true}
local u40 = {
    Bees = "PerformanceVisibilityBees",
    Frogs = "PerformanceVisibilityFrogs",
    Marks = "PerformanceVisibilityMarks",
    Flames = "PerformanceVisibilityFlames",
    Bubbles = "PerformanceVisibilityBubbles",
    Balloons = "PerformanceVisibilityBalloons",
    ["Fuzz Balls"] = "PerformanceVisibilityFuzzBalls",
    ["Duped Tokens"] = "PerformanceVisibilityDupedTokens",
}
local u49 = {
    Bees = {Key = "HideOtherBees", Mode = "HideOthers"},
    Frogs = {Key = "HideOtherFrogs", Mode = "HideAll"},
    Marks = {Key = "HideOtherMarks", Mode = "HideAll"},
}
local BindableEvent = Instance.new("BindableEvent")
local u59 = setmetatable(
    {},
    {__mode = "k"}
)
u0.Changed = BindableEvent.Event
u0.ValidModes = u39
u0.SettingKeys = u40

local function getSettings() -- Line: 48; upvalues: ClientStatCache (val)
    local v1 = ClientStatCache:Peek()
    return v1 and v1.Settings
end

local function normalizeOwner(a1) -- Line: 53
    if typeof(a1) == "Instance" and a1:IsA("Player") then
        return a1.UserId, a1.Name
    end

    if type(a1) == "number" then
        return a1, nil
    end

    if type(a1) == "string" then
        return (tonumber(a1)), a1
    end

    return nil, nil
end

function u0.GetMode(a1) -- Line: 66; upvalues: u40 (val), ClientStatCache (val), u39 (val), u49 (val)
    local v1 = u40[a1]

    if not v1 then
        return "ShowAll"
    end

    local v2 = ClientStatCache:Peek()
    local Settings = v2 and v2.Settings
    v2 = Settings and Settings[v1]

    if u39[v2] then
        return v2
    end

    v2 = u49[a1]

    if v2 and Settings and Settings[v2.Key] == true then
        return v2.Mode
    end

    return "ShowAll"
end

function u0.ShouldHideDupedToken(a1) -- Line: 85; upvalues: u0 (val)
    local v1 = u0.GetMode("Duped Tokens")

    if v1 == "HideAll" then
        return true
    end

    if v1 == "SmileyOnly" then
        return a1 ~= true
    end

    return false
end

function u0.IsLocalOwner(a1) -- Line: 96; upvalues: Players (val)
    local Name, UserId
    local LocalPlayer = Players.LocalPlayer

    if not LocalPlayer then
        return false
    end

    if typeof(a1) ~= "Instance" then
        if type(a1) == "number" then
            UserId = a1
            Name = nil
        elseif type(a1) ~= "string" then
            UserId = nil
            Name = nil
        else
            UserId = tonumber(a1)
            Name = a1
        end
    elseif a1:IsA("Player") then
        UserId = a1.UserId
        Name = a1.Name
    elseif type(a1) == "number" then
        UserId = a1
        Name = nil
    elseif type(a1) ~= "string" then
        UserId = nil
        Name = nil
    else
        UserId = tonumber(a1)
        Name = a1
    end

    if UserId then
        return UserId == LocalPlayer.UserId
    end

    local v1 = false

    if Name ~= nil then
        v1 = Name == LocalPlayer.Name
    end

    return v1
end

function u0.ShouldHide(a1, a2, a3) -- Line: 109; upvalues: u0 (val)
    local Name, UserId
    local v1 = u0.GetMode(a1)

    if v1 == "HideAll" then
        return true
    end

    if v1 ~= "HideOthers" or a3 == true then
        return false
    end

    if typeof(a2) ~= "Instance" then
        if type(a2) == "number" then
            UserId = a2
            Name = nil
        elseif type(a2) ~= "string" then
            UserId = nil
            Name = nil
        else
            UserId = tonumber(a2)
            Name = a2
        end
    elseif a2:IsA("Player") then
        UserId = a2.UserId
        Name = a2.Name
    elseif type(a2) == "number" then
        UserId = a2
        Name = nil
    elseif type(a2) ~= "string" then
        UserId = nil
        Name = nil
    else
        UserId = tonumber(a2)
        Name = a2
    end

    if UserId ~= 0 and Name ~= "" then
        if UserId == nil and Name == nil then
            return false
        end

        return not u0.IsLocalOwner(a2)
    end

    return false
end

local function setSettingLocal(a1, a2) -- Line: 131; upvalues: ClientStatCache (val)
    local v1 = ClientStatCache:Get()

    if v1 then
        v1.Settings = not (type(v1.Settings) ~= "table") and v1.Settings or {}
        v1.Settings[a1] = a2
    end
end

local function saveSetting(a1, a2) -- Line: 139; upvalues: Events (val)
    local success, err = pcall(Events.ClientCall, "PlayerSettingsEvent", a1, a2)

    if success and err ~= false then
        return true
    end

    warn("[PerformanceVisibility] Failed to save setting", a1, err)

    return false
end

function u0.SetMode(a1, a2)
    -- Line: 148
    -- upvalues: u40 (val), u39 (val), ClientStatCache (val), BindableEvent (val), Events (val)
    local v1 = u40[a1]

    if v1 and u39[a2] then
        local v2 = ClientStatCache:Get()

        if v2 then
            v2.Settings = not (type(v2.Settings) ~= "table") and v2.Settings or {}
            v2.Settings[v1] = a2
        end

        BindableEvent:Fire(a1, a2)

        local success, err = pcall(Events.ClientCall, "PlayerSettingsEvent", v1, a2)

        if not success or err == false then
            warn("[PerformanceVisibility] Failed to save setting", v1, err)
        end

        return true
    end

    return false
end

function u0.SetBoolean(a1, a2) -- Line: 160; upvalues: ClientStatCache (val), BindableEvent (val), Events (val)
    if type(a1) == "string" and type(a2) == "boolean" then
        local v1 = ClientStatCache:Get()

        if v1 then
            v1.Settings = not (type(v1.Settings) ~= "table") and v1.Settings or {}
            v1.Settings[a1] = a2
        end

        BindableEvent:Fire(a1, a2)

        local success, err = pcall(Events.ClientCall, "PlayerSettingsEvent", a1, a2)

        if not success or err == false then
            warn("[PerformanceVisibility] Failed to save setting", a1, err)
        end

        return true
    end

    return false
end

function u0.GetBoolean(a1, a2) -- Line: 170; upvalues: ClientStatCache (val)
    local v1 = ClientStatCache:Peek()
    local Settings = v1 and v1.Settings
    v1 = Settings and Settings[a1]

    if type(v1) == "boolean" then
        return v1
    end

    return a2 == true
end

local function setEnabled(a1, a2) -- Line: 179
    pcall(function() -- Line: 180; upvalues: a1 (val), a2 (val)
        a1.Enabled = a2
    end)
end

local function applyVisualInstance(a1, a2) -- Line: 185; upvalues: u59 (val)
    if not a1 then
        return
    end

    if a2 then
        local v1 = u59[a1]

        if not v1 then
            return
        end

        if v1.LocalTransparencyModifier ~= nil and a1:IsA("BasePart") then
            a1.LocalTransparencyModifier = v1.LocalTransparencyModifier
        end

        if v1.Transparency ~= nil then
            if a1:IsA("Decal") or a1:IsA("Texture") then
                a1.Transparency = v1.Transparency
            end
        end

        if v1.Enabled ~= nil then
            local Enabled = v1.Enabled
            pcall(function() -- Line: 180; upvalues: a1 (val), Enabled (val)
                a1.Enabled = Enabled
            end)
        end

        u59[a1] = nil

        return
    end

    if u59[a1] then
        return
    end

    if a1:IsA("BasePart") then
        u59[a1] = {LocalTransparencyModifier = a1.LocalTransparencyModifier}
        a1.LocalTransparencyModifier = 1

        return
    end

    if not a1:IsA("Decal") and not a1:IsA("Texture") then
        if a1:IsA("ParticleEmitter")
            or a1:IsA("Beam")
            or a1:IsA("Trail")
            or a1:IsA("Smoke")
            or a1:IsA("Fire")
            or a1:IsA("Sparkles")
            or a1:IsA("BillboardGui")
            or a1:IsA("SurfaceGui")
            or a1:IsA("Highlight")
            or a1:IsA("PointLight")
            or a1:IsA("SpotLight")
            or a1:IsA("SurfaceLight") then
            local success_2, err = pcall(function() -- Line: 234; upvalues: a1 (val)
                return a1.Enabled
            end)

            if success_2 then
                u59[a1] = {Enabled = err}
                local u107 = false

                pcall(function() -- Line: 180; upvalues: a1 (val), u107 (val)
                    a1.Enabled = u107
                end)
            end
        end

        return
    end

    u59[a1] = {Transparency = a1.Transparency}
    a1.Transparency = 1
end

function u0.SetTreeVisible(a1, a2) -- Line: 246; upvalues: applyVisualInstance (val)
    if not a1 then
        return
    end

    applyVisualInstance(a1, a2)

    for i, v in ipairs(a1:GetDescendants()) do
        applyVisualInstance(v, a2)
    end
end

ClientStatCache:OnRefresh(
    function() -- Line: 256; upvalues: BindableEvent (val)
        BindableEvent:Fire(nil, nil)
    end,
    "PerformanceVisibility"
)

task.defer(function() -- Line: 260
    require(script.Parent:WaitForChild("ParticleVisibility")).Init()
end)

return u0