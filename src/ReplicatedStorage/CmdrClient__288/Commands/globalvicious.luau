--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").CmdrClient.Commands.globalvicious
-- Decompile time: 0.13 ms

return {
    Name = "globalvicious",
    Description = "Spawns a Vicious Bee in every live main-game server.",
    Group = "BSSOwner",
    Aliases = {"gvicious"},
    Args = {
        {Type = "string", Name = "field", Description = "Field name or random."},
        {Type = "number", Name = "level", Description = "Optional Vicious Bee level.", Optional = true},
        {
            Type = "boolean",
            Name = "gifted",
            Description = "Whether to force Gifted Vicious Bee.",
            Optional = true,
        },
    },
}