--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Shared.Core.ChatTools
-- Decompile time: 0.45 ms

return {
    InitChat = function() -- Line: 2
        local StarterGui = game:GetService("StarterGui")
        StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Chat, true)
        require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").AdminFeedbackListener).Init()

        task.spawn(function() -- Line: 6; upvalues: StarterGui (val)
            local err, success

            while true do
                success, err = pcall(function() -- Line: 8; upvalues: StarterGui (upval)
                    StarterGui:SetCore("ChatActive", false)
                end)

                if success then
                    break
                end

                print(err)
                wait(0.15)
            end

            while not StarterGui:GetCore("ChatWindowSize") do
                wait(0.15)
            end

            require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("ScreenInfo")).GetTileScale()
            game.StarterGui:SetCore("ChatWindowPosition", (UDim2.new(1 - chatWindowSize.X.Scale, 0, 0, 0)))
            StarterGui:SetCore("ChatActive", true)
        end)
    end,
}