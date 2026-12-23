--[decompiled]
-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.PuffshroomNumberFormatter
-- Decompile time: 1.09 ms

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local NumberCommas = require(((ReplicatedStorage:WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("NumberCommas"))
local MoneyLib = require((((ReplicatedStorage:WaitForChild("Shared")):WaitForChild("Utils")):WaitForChild("Utils")):WaitForChild("MoneyLib"))
local ClientStatCache = require(((ReplicatedStorage:WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("ClientStatCache"))

local function formatNumber(a1) -- Line: 7; upvalues: ClientStatCache (val), MoneyLib (val), NumberCommas (val)
    local v1 = ClientStatCache:Peek()
    local Settings = v1 and v1.Settings

    if Settings and Settings.AbbreviateAllNumbers == true then
        return MoneyLib.NumToString(a1)
    end

    return NumberCommas(a1, true)
end

task.spawn(function() -- Line: 16; upvalues: ClientStatCache (val)
    ClientStatCache:Get()
end)

task.spawn(function() -- Line: 19; upvalues: ReplicatedStorage (val)
    require(((ReplicatedStorage:WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("LocalPuffshrooms")).Init()
end)

local Puffshrooms = (workspace:WaitForChild("Happenings")):WaitForChild("Puffshrooms")

local function updatePollenHealthText(a1)
    -- Line: 25
    -- upvalues: ClientStatCache (val), MoneyLib (val), NumberCommas (val), formatNumber (val)
    local Pollen = a1:FindFirstChild("Pollen")
    local MaxPollen = a1:FindFirstChild("MaxPollen")
    local v1 = a1:FindFirstChild("Puffball Top")
    local Attachment = v1 and v1:FindFirstChild("Attachment")
    v1 = Attachment and Attachment:FindFirstChild("Gui")
    local BarRow = v1 and v1:FindFirstChild("BarRow")
    v1 = BarRow and BarRow:FindFirstChild("Bar")
    local NumberLabel = v1 and v1:FindFirstChild("NumberLabel")

    if Pollen
        and MaxPollen
        and Pollen:IsA("ValueBase")
        and MaxPollen:IsA("ValueBase")
        and NumberLabel
        and NumberLabel:IsA("TextLabel") then
        local format = string.format
        local Value = Pollen.Value
        v1 = ClientStatCache:Peek()
        local Settings = v1 and v1.Settings
        NumberLabel.Text = format("🌺 %s/%s", if not Settings then NumberCommas(Value, true) else if Settings.AbbreviateAllNumbers ~= true then NumberCommas(Value, true) else MoneyLib.NumToString(Value), formatNumber(MaxPollen.Value))
    end
end

local u73 = 0

RunService.Heartbeat:Connect(function(a1)
    -- Line: 42
    -- upvalues: u73 (ref), Puffshrooms (val), updatePollenHealthText (val)
    u73 = u73 + a1

    if u73 < 0.1 then
        return
    end

    u73 = 0

    for i, v in ipairs(Puffshrooms:GetChildren()) do
        updatePollenHealthText(v)
    end
end)