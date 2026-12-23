--[decompiled]
-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.FavoriteTopbarButton
-- Decompile time: 0.67 ms

local AvatarEditorService = game:GetService("AvatarEditorService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Icon = require((ReplicatedStorage:WaitForChild("TopbarPlus")):WaitForChild("Icon"))
local u37 = if not require(((ReplicatedStorage:WaitForChild("Shared")):WaitForChild("Config")):WaitForChild("TestPlaceAccess")).AreRebirthsEnabled() then
    114529519679270
else
    80360818830403
local u38 = false
local u81 = ((((((((Icon.new():setName("FavoriteGame")):setImage("rbxassetid://73348187986107")):setCaption("Favorite")):setOrder(9)):setWidth(40)):setImageScale(0.7)):setCornerRadius((UDim2.fromScale(1, 1)))):align("Right")):oneClick(true)

u81:bindEvent(
    "selected",
    function() -- Line: 25; upvalues: u81 (val), u38 (ref), AvatarEditorService (val), u37 (val)
        u81:deselect()

        if u38 then
            return
        end

        u38 = true
        local success, err = pcall(function() -- Line: 33; upvalues: AvatarEditorService (upval), u37 (upval)
            AvatarEditorService:PromptSetFavorite(u37, Enum.AvatarItemType.Asset, true)
        end)

        if not success then
            warn("[FavoriteTopbarButton] Failed to open favorite prompt:", err)

            u38 = false
        end
    end
)

AvatarEditorService.PromptSetFavoriteCompleted:Connect(function() -- Line: 42; upvalues: u38 (ref)
    u38 = false
end)