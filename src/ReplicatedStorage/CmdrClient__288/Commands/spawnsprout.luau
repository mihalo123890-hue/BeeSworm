--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").CmdrClient.Commands.spawnsprout
-- Decompile time: 0.12 ms

return {
    Name = "spawnsprout",
    Description = "Spawns a sprout type in a specific field.",
    Group = "BSSOwner",
    Aliases = {"sprout"},
    Args = {
        {
            Type = "string",
            Name = "sproutType",
            Description = "Regular, Rare, Epic, Legendary, Supreme, Gummy, Moon, etc.",
        },
        {Type = "string", Name = "field", Description = "Field name, quote multi-word fields."},
    },
}