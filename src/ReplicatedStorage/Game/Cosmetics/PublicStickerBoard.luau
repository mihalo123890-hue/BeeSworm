--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Game.Cosmetics.PublicStickerBoard
-- Decompile time: 1.68 ms

local v1, v2
local u0 = {}
local PlaceInfo = require(game.ReplicatedFirst.PlaceInfo)

if not (if PlaceInfo.ExperienceName ~= "Public Test Realm" then
    PlaceInfo.ExperienceName == "Buzz"
else
    true) then
    v1 = 79200
    v2 = 600
else
    v1 = 20
    v2 = 10
end

u0.CLAIM_COOLDOWN = v1
u0.PLACEMENT_COOLDOWN = v2
u0.PLACE_CD_TAG = "PubStickerPlace"
u0.CLAIM_CD_TAG = "PubStickerClaim"
u0.CANVAS_ID = 3

local function showClientCooldownMessage(a1, a2, a3) -- Line: 18
    local v1, v2 = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("ClientStatTools")).CheckCooldown(a1, a2)

    if v1 then
        return true
    end

    if v1 == nil then
        require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").MessagePromptBox).Show("Your Sticker data is still loading. Please try again.")
        return false
    end

    v1 = math.max(a2 - (require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("OsTime"))() - (tonumber(v2) or 0)), 1)
    ;(require(((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui")).MessagePromptBox)).Show("You must wait to " .. a3 .. " another Sticker on the board (" .. (require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Core")):WaitForChild("TimeString"))(v1)) .. " remaining).")

    return false
end

function u0.ConfirmClientClaim() -- Line: 36; upvalues: showClientCooldownMessage (val), u0 (val)
    return (showClientCooldownMessage(u0.CLAIM_CD_TAG, u0.CLAIM_COOLDOWN, "take"))
end

function u0.ConfirmClientPlacement(a1, a2) -- Line: 40; upvalues: showClientCooldownMessage (val), u0 (val)
    if a2 then
        a2.HiddenForPopUp = true
        a2.Obj.Visible = false
    end

    if not showClientCooldownMessage(u0.PLACE_CD_TAG, u0.PLACEMENT_COOLDOWN, "place") then
        return false
    end

    if a1:GetDupeFlag() then
        require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").MessagePromptBox).Show("This Sticker is flagged as a duplicate and cannot be given away.")
        return false
    end

    if not a1:GetValidatedFlag() then
        require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").MessagePromptBox).Show("This Sticker is waiting to be validated by the server. Please try again later.")
        return false
    end

    if a1:IsTradeRestricted() then
        require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").MessagePromptBox).Show("This Sticker is above its trade limit, and cannot be given away.")
        return false
    end

    local TypeName = a1:GetTypeName()

    if TypeName ~= "Play Button" and TypeName ~= "Gamer Chat Icon" and TypeName ~= "Game Chat Icon" then
        local v1 = "⚠️ Stick the "
            .. (a1:GetDisplayName())
                .. " to the Sticker Board? It will be permanently removed from your inventory. ⚠️"
        local QuestionBox = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").QuestionBox)

        if not QuestionBox.Ask(v1) then
            return false
        end

        v1 = a1:GetCosmeticType()

        if v1 ~= "Sticker"
            and (not QuestionBox.Ask("⚠️ You are trying to stick a " .. v1 .. " to the board. Proceed? ⚠️")
                or not QuestionBox.Ask("⚠️ Are you ABSOLUTELY sure? This cannot be undone. Donate " .. (a1:GetDisplayName()) .. " to the board? ⚠️")) then
            return false
        end

        return true
    end

    require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").MessagePromptBox).Show("This special Sticker cannot be donated to the Public Sticker Board.")

    return false
end

return u0