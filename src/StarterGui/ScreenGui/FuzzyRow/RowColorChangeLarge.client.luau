--[decompiled]
-- Script path: game:GetService("StarterGui").ScreenGui.FuzzyRow.RowColorChangeLarge
-- Decompile time: 0.46 ms

local v1, v2, v3
local v4 = {}
local Parent = script.Parent
local Parent_2 = script.Parent
v4.Frame = Parent.BackgroundColor3
v4.DescBackground = Parent_2.BackgroundColor3
local v5 = Color3.fromRGB(255, 255, 255)
local v6 = math.random() * 60

while wait(0.016666666666666666) do
    v1 = (math.sin(v6 * 25 + 11.1) + 1) * 127.5
    v2 = (math.cos(v6 * 11.5213) + 1) * 127.5
    v3 = (math.sin(v6 * 6.1415) + 1) * 127.5
    Parent.BackgroundColor3 = ((Color3.fromRGB(v1, v2, v3)):Lerp(v4.Frame, 0.6)):Lerp(v5, 0.1)
    Parent_2.BackgroundColor3 = ((Color3.fromRGB(v1, v2, v3)):Lerp(v4.DescBackground, 0.6)):Lerp(v5, 0.1)
    v6 = v6 + 0.0064516129032258064
end