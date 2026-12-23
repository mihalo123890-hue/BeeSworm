--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").PromoCodes
-- Decompile time: 0.65 ms

local u0 = {}
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Events = require(((ReplicatedStorage:WaitForChild("Shared")):WaitForChild("Network")):WaitForChild("Events"))

function u0.Redeem(a1) -- Line: 6; upvalues: Events (val)
    Events.ClientCall("PromoCodeEvent", a1)
end

function u0.InitBox(a1) -- Line: 10; upvalues: u0 (val)
    local TextField = a1:WaitForChild("TextField")
    local RedeemButton = a1:WaitForChild("RedeemButton")
    local u9 = false

    RedeemButton.MouseButton1Click:Connect(function() -- Line: 15; upvalues: u9 (ref), TextField (val), u0 (upval)
        if u9 then
            return
        end

        local Text = TextField.Text

        if not Text then
            print("invalid code")
            return
        end

        local v1 = string.len(Text)

        if not (v1 <= 0) and not (v1 > 100) then
            u9 = true
            u0.Redeem(Text)
            task.wait(0.4)

            u9 = false

            return
        end

        print("invalid code")
    end)
end

return u0