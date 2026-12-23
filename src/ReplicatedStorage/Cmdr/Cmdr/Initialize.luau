--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Cmdr.Cmdr.Initialize
-- Decompile time: 0.47 ms

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local StarterGui = game:GetService("StarterGui")
local CreateGui = require(script.Parent.CreateGui)

return function(a1) -- Line: 6; upvalues: ReplicatedStorage (val), StarterGui (val), CreateGui (val)
    local CmdrClient = nil

    local function Create(a1, a2, a3) -- Line: 9; upvalues: CmdrClient (ref)
        local v1 = Instance.new(a1)
        v1.Name = a2
        v1.Parent = a3 or CmdrClient

        return v1
    end

    CmdrClient = script.Parent.CmdrClient
    CmdrClient.Parent = ReplicatedStorage
    local v1 = Instance.new("RemoteFunction")
    v1.Name = "CmdrFunction"
    v1.Parent = CmdrClient
    local v2 = Instance.new("RemoteEvent")
    v2.Name = "CmdrEvent"
    v2.Parent = CmdrClient
    local Folder = Instance.new("Folder")
    Folder.Name = "Commands"
    Folder.Parent = CmdrClient
    local Folder_2 = Instance.new("Folder")
    Folder_2.Name = "Types"
    Folder_2.Parent = CmdrClient
    script.Parent.Shared.Parent = CmdrClient
    a1.ReplicatedRoot = CmdrClient
    a1.RemoteFunction = v1
    a1.RemoteEvent = v2

    a1:RegisterTypesIn(script.Parent.BuiltInTypes)
    script.Parent.BuiltInTypes:Destroy()

    script.Parent.BuiltInCommands.Name = "Server commands"

    if StarterGui:FindFirstChild("Cmdr") == nil then
        CreateGui()
    end
end