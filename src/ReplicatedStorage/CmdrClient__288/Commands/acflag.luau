--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").CmdrClient.Commands.acflag
-- Decompile time: 0.20 ms

return {
    Name = "acflag",
    Description = "Records report-only anti-cheat evidence and sends the webhook; never punishes players.",
    Group = "BSSOwner",
    Aliases = {"anticheatflag"},
    Args = {
        {Type = "players", Name = "players", Description = "Players to flag."},
        {
            Type = "string",
            Name = "flagType",
            Description = "Report category: CheaterFlag or AccountWipe.",
        },
        {Type = "string", Name = "reason", Description = "Evidence or reason for the flag."},
    },
}