--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").CmdrClient.Commands.spawnbeanbugs
-- Decompile time: 0.09 ms

return {
    Name = "spawnbeanbugs",
    Description = "Spawns a chosen number of Bean Bugs in a field.",
    Group = "BSSOwner",
    Aliases = {"beanbugs", "spawnbeanbug"},
    Args = {
        {Type = "number", Name = "amount", Description = "Number of Bean Bugs to spawn (1-20)."},
        {
            Type = "string",
            Name = "field",
            Description = "Optional field name; omit or use random for a random field.",
            Optional = true,
        },
    },
}