--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").TopbarPlus.Icon.Attribute
-- Decompile time: 0.26 ms

task.defer(function() -- Line: 21
    local RunService = game:GetService("RunService")
    local VERSION = require(script.Parent.VERSION)

    VERSION.getAppVersion()
    VERSION.getLatestVersion()

    local v1 = not VERSION.isUpToDate()

    if not RunService:IsStudio() or v1 then end
end)
return {}