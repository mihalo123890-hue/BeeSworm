--[decompiled]
-- Script path: game:GetService("StarterGui").Testers.PresetWarning.PresetWarningClient
-- Decompile time: 0.96 ms

game:GetService("ReplicatedStorage")

local Events = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Network")):WaitForChild("Events"))
local Parent = script.Parent
local Box = Parent:WaitForChild("Box")
local TextBox = Box:WaitForChild("TextBox")
local YesButton = Box:WaitForChild("YesButton")
local NoButton = Box:WaitForChild("NoButton")
local u42 = nil
local u43 = nil
local u44 = nil
Parent.Visible = false

local function hide() -- Line: 17; upvalues: u42 (ref), u43 (ref), u44 (ref), Parent (val)
    u42 = nil
    u43 = nil
    u44 = nil
    Parent.Visible = false
end

local function showPresetHive(a1, a2)
    -- Line: 24
    -- upvalues: u42 (ref), u43 (ref), u44 (ref), TextBox (val), Parent (val)
    u42 = "PresetHive"
    u43 = a1
    u44 = a2 or a1
    TextBox.Text = "WARNING: This will REPLACE your current hive with a preset "
        .. (tostring(u44)) .. " hive, are you sure you want to do this?"
    Parent.Visible = true
end

local function showResetData() -- Line: 32; upvalues: u42 (ref), u43 (ref), u44 (ref), TextBox (val), Parent (val)
    u42 = "ResetData"
    u43 = nil
    u44 = nil
    TextBox.Text = "WARNING: This will permanently RESET your data and kick you from the server. This cannot be undone. Are you sure you want to do this?"
    Parent.Visible = true
end

YesButton.MouseButton1Click:Connect(function()
    -- Line: 40
    -- upvalues: u42 (ref), u43 (ref), u44 (ref), Parent (val), Events (val)
    local v1 = u42
    local v2 = u43
    u42 = nil
    u43 = nil
    u44 = nil
    Parent.Visible = false

    if v1 == "ResetData" then
        Events.ClientCall("PresetHiveEvent", "ConfirmResetData")
        return
    end

    if v2 then
        Events.ClientCall("PresetHiveEvent", "Confirm", v2)
    end
end)

NoButton.MouseButton1Click:Connect(function()
    -- Line: 51
    -- upvalues: u42 (ref), u43 (ref), u44 (ref), Parent (val), Events (val)
    local v1 = u42
    u42 = nil
    u43 = nil
    u44 = nil
    Parent.Visible = false

    if v1 == "ResetData" then
        Events.ClientCall("PresetHiveEvent", "CancelResetData")
    end
end)

Events.ClientListen(
    "PresetHiveEvent",
    function(a1, a2, a3) -- Line: 59; upvalues: u42 (ref), u43 (ref), u44 (ref), TextBox (val), Parent (val)
        if a1 == "Show" then
            u42 = "PresetHive"
            u43 = a2
            u44 = a3 or a2
            TextBox.Text = "WARNING: This will REPLACE your current hive with a preset "
                .. (tostring(u44)) .. " hive, are you sure you want to do this?"
            Parent.Visible = true

            return
        end

        if a1 == "ShowResetData" then
            u42 = "ResetData"
            u43 = nil
            u44 = nil
            TextBox.Text = "WARNING: This will permanently RESET your data and kick you from the server. This cannot be undone. Are you sure you want to do this?"
            Parent.Visible = true

            return
        end

        if a1 == "Hide" then
            u42 = nil
            u43 = nil
            u44 = nil
            Parent.Visible = false
        end
    end
)