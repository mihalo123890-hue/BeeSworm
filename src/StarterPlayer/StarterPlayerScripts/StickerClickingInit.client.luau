--[decompiled]
-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.StickerClickingInit
-- Decompile time: 0.52 ms

local StickerPlacer = require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Cosmetics")):WaitForChild("Stickers").StickerPlacer)
local Mouse = game:GetService("Players").LocalPlayer:GetMouse()
local UserInputService = game:GetService("UserInputService")

if UserInputService.MouseEnabled then
    Mouse.Button1Down:Connect(function() -- Line: 5; upvalues: StickerPlacer (val)
        StickerPlacer.ResolveMouseClick()
    end)
    return
end

UserInputService.TouchTap:Connect(function(a1, a2) -- Line: 10; upvalues: StickerPlacer (val)
    if not a2 then
        StickerPlacer.ResolveMouseClick((game.Workspace.CurrentCamera:ScreenPointToRay(a1[1].X, a1[1].Y, 0)))
    end
end)