--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").CmdrClient.Commands.globalsprout
-- Decompile time: 0.14 ms

return {
    Name = "globalsprout",
    Description = "Spawns a sprout in every live main-game server.",
    Group = "BSSOwner",
    Aliases = {"gsprout"},
    Args = {
        {Type = "string", Name = "sproutType", Description = "Sprout type."},
        {Type = "string", Name = "field", Description = "Field name."},
    },
}