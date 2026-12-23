--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").CmdrClient.Commands.globalwindy
-- Decompile time: 0.08 ms

return {
    Name = "globalwindy",
    Description = "Spawns a Wild Windy Bee in every live main-game server.",
    Group = "BSSOwner",
    Aliases = {"gwindy"},
    Args = {
        {Type = "string", Name = "field", Description = "Field name or random."},
        {Type = "number", Name = "level", Description = "Optional Windy Bee level.", Optional = true},
    },
}