--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").CmdrClient.Commands.acclear
-- Decompile time: 0.16 ms

return {
    Name = "acclear",
    Description = "Clears CheaterFlag, AccountWipe, or all anti-cheat markers after review.",
    Group = "BSSOwner",
    Aliases = {"anticheatclear"},
    Args = {
        {Type = "players", Name = "players", Description = "Players whose flags should be cleared."},
        {Type = "string", Name = "flagType", Description = "CheaterFlag, AccountWipe, or All."},
        {Type = "string", Name = "reason", Description = "Reason for clearing the flag."},
    },
}