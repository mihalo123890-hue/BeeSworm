--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Client.Gui.MenuTools
-- Decompile time: 0.15 ms

local v1 = {}
local u1 = nil

function v1.RegisterRoot(a1) -- Line: 4; upvalues: u1 (ref)
    u1 = a1
end

function v1.HideRoot() -- Line: 8; upvalues: u1 (ref)
    u1:HideGuiObject()
end

function v1.ShowRoot() -- Line: 12; upvalues: u1 (ref)
    u1:ShowGuiObject()
end

return v1