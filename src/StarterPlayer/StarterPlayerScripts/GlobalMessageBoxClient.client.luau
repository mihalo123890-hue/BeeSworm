--[decompiled]
-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.GlobalMessageBoxClient
-- Decompile time: 0.25 ms

local Players = game:GetService("Players")
local GlobalMessageBox = game:GetService("ReplicatedStorage"):WaitForChild("GlobalMessageBox")
local u28 = (Players.LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("ScreenGui")):WaitForChild("ServerMessage")
local u33 = u28:WaitForChild("TextBox")

GlobalMessageBox.OnClientEvent:Connect(function(a1, a2) -- Line: 10; upvalues: u28 (val), u33 (val)
    if a1 == "Clear" then
        u28.Visible = false
        return
    end

    if a1 == "Show" and type(a2) == "string" then
        u33.Text = a2
        u28.Visible = true
    end
end)

GlobalMessageBox:FireServer("Ready")