--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").CmdrClient.Commands.bssmessage
-- Decompile time: 0.07 ms

return {
    Name = "bssmessage",
    Description = "Shows a global BSS-style server message box.",
    Group = "BSSOwner",
    Aliases = {"servermessage", "sm"},
    Args = {{Type = "string", Name = "message", Description = "Message to show to all players."}},
}