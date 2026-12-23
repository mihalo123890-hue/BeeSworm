--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").CmdrClient.Commands.globalmeteor
-- Decompile time: 0.07 ms

return {
    Name = "globalmeteor",
    Description = "Starts a Mythic Meteor Shower in every live main-game server.",
    Group = "BSSOwner",
    Aliases = {"gmeteor"},
    Args = {
        {Type = "string", Name = "field", Description = "Field name."},
        {Type = "number", Name = "count", Description = "Optional meteor count.", Optional = true},
    },
}