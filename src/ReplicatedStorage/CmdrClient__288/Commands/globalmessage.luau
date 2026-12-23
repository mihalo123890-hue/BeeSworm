--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").CmdrClient.Commands.globalmessage
-- Decompile time: 0.08 ms

return {
    Name = "globalmessage",
    Description = "Shows a red message box and chat announcement in every live main-game server.",
    Group = "BSSOwner",
    Aliases = {"gmessage", "gmsg"},
    Args = {
        {Type = "string", Name = "speaker", Description = "Chat speaker, e.g. Onett or Spirit Bear."},
        {Type = "string", Name = "message", Description = "Message to show in the red box."},
    },
}