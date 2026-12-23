--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").CmdrClient.Commands.globalbeanbugs
-- Decompile time: 0.09 ms

return {
    Name = "globalbeanbugs",
    Description = "Spawns Bean Bugs in every live main-game server.",
    Group = "BSSOwner",
    Aliases = {"gbeanbugs"},
    Args = {
        {Type = "number", Name = "amount", Description = "Amount from 1 to 20."},
        {
            Type = "string",
            Name = "field",
            Description = "Optional field name or random.",
            Optional = true,
        },
    },
}