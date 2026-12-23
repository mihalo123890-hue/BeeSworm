--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").CmdrClient.Commands.acpreview
-- Decompile time: 0.09 ms

return {
    Name = "acpreview",
    Description = "Previews online players matching a report-only anti-cheat audit threshold.",
    Group = "BSSOwner",
    Aliases = {"banwavepreview"},
    Args = {
        {
            Type = "integer",
            Name = "cheaterFlagThreshold",
            Description = "Required number of Cheater Flags.",
        },
    },
}