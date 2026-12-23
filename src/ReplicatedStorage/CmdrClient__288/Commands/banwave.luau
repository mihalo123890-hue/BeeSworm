--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").CmdrClient.Commands.banwave
-- Decompile time: 0.11 ms

return {
    Name = "banwave",
    Description = "Runs a report-only anti-cheat audit and webhook. Never resets, bans, or kicks.",
    Group = "BSSOwner",
    Aliases = {"acbanwave"},
    Args = {
        {
            Type = "integer",
            Name = "cheaterFlagThreshold",
            Description = "Report threshold. AccountWipe records also match.",
        },
        {
            Type = "string",
            Name = "confirmation",
            Description = "Type CONFIRM to run the report-only audit.",
        },
    },
}