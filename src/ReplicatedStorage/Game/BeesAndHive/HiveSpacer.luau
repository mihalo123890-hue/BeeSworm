--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Game.BeesAndHive.HiveSpacer
-- Decompile time: 0.64 ms

return {
    Run = function() -- Line: 2
        local Backplate, Cell, v1, v2
        local Honeycombs = game.Workspace.Honeycombs
        local BackPillars = game.Workspace.HiveDeco.BackPillars
        local Hive1 = Honeycombs:FindFirstChild("Hive1")
        local v3 = Honeycombs:FindFirstChild("Hive" .. 6)
        local X = Hive1.PrimaryPart.Position.X
        local v4 = (v3.PrimaryPart.Position.X - X) / 5

        for i = 2, 5 do
            v3 = Honeycombs:FindFirstChild("Hive" .. i)
            v1 = BackPillars:FindFirstChild("HoneycombBackpillar" .. i)
            v2 = X + (i - 1) * v4 - v3.PrimaryPart.Position.X
            v1.Position = v1.Position + Vector3.new(v2, 0, 0)
            Cell = v3.Cell
            Cell.Position = Cell.Position + Vector3.new(v2, 0, 0)
            Backplate = v3.Backplate
            Backplate.Position = Backplate.Position + Vector3.new(v2, 0, 0)
        end
    end,
    AlignBackpillars = function() -- Line: 20
        local v1

        for k, v in pairs(game.Workspace.HivePlatforms:GetChildren()) do
            v1 = game.Workspace.HiveDeco.BackPillars:FindFirstChild("HoneycombBackpillar" .. (string.sub(v.Hive.Value.Name, 5)))
            v1.Position = Vector3.new(v.Platform.Position.X, v1.Position.Y, v1.Position.Z)
        end
    end,
}