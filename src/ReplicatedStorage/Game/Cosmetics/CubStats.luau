--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Game.Cosmetics.CubStats
-- Decompile time: 0.17 ms

return {
    New = function(a1, a2) -- Line: 2
        return {
            Name = "Buddy",
            Type = a1 or "Basic",
            Skin = a2 or "Black",
            BirthTime = require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("OsTime"))(),
            BirthPlaytime = nil,
            EquippedPlaytime = 0,
            Age = 0,
            Lvl = 1,
            LastGiftTime = nil,
            GiftTimes = {},
        }
    end,
}