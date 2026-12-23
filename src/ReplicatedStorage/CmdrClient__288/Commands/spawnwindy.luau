--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").CmdrClient.Commands.spawnwindy
-- Decompile time: 0.08 ms

return {
    Name = "spawnwindy",
    Description = "Spawns a dormant Wild Windy Bee cloud in a field.",
    Group = "BSSOwner",
    Aliases = {"windy"},
    Args = {
        {Type = "string", Name = "field", Description = "Field name, quote multi-word fields."},
        {Type = "number", Name = "level", Description = "Optional Windy Bee level.", Optional = true},
    },
}