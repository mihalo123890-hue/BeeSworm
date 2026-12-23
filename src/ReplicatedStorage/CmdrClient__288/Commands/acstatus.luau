--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").CmdrClient.Commands.acstatus
-- Decompile time: 0.09 ms

return {
    Name = "acstatus",
    Description = "Shows anti-cheat flag counts and protection status for online players.",
    Group = "BSSOwner",
    Aliases = {"anticheatstatus"},
    Args = {{Type = "players", Name = "players", Description = "Players to inspect."}},
}