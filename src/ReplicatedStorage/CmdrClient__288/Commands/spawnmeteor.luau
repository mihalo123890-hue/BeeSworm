--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").CmdrClient.Commands.spawnmeteor
-- Decompile time: 0.14 ms

return {
    Name = "spawnmeteor",
    Description = "Drops mythic meteor(s) in a specific field.",
    Group = "BSSOwner",
    Aliases = {"meteor", "meteors"},
    Args = {
        {Type = "string", Name = "field", Description = "Field name, quote multi-word fields."},
        {
            Type = "number",
            Name = "count",
            Description = "How many meteors to drop, 1-50.",
            Optional = true,
        },
    },
}