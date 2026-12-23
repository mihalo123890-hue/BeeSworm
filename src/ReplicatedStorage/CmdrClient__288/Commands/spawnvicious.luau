--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").CmdrClient.Commands.spawnvicious
-- Decompile time: 0.08 ms

return {
    Name = "spawnvicious",
    Description = "Spawns a dormant Vicious Bee spike in a field.",
    Group = "BSSOwner",
    Aliases = {"vicious"},
    Args = {
        {Type = "string", Name = "field", Description = "Field name, quote multi-word fields."},
        {Type = "number", Name = "level", Description = "Optional Vicious Bee level.", Optional = true},
        {
            Type = "boolean",
            Name = "gifted",
            Description = "Whether to force Gifted Vicious Bee.",
            Optional = true,
        },
    },
}