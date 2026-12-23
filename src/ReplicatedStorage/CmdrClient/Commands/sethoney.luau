--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").CmdrClient.Commands.sethoney
-- Decompile time: 0.08 ms

return {
    Name = "sethoney",
    Description = "Sets your exact real honey amount.",
    Group = "BSSOwner",
    Aliases = {"honey", "realhoney"},
    Args = {
        {
            Type = "string",
            Name = "amount",
            Description = "Exact honey amount. Supports commas or scientific notation.",
        },
    },
}