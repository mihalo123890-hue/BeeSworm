--[decompiled]
-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.MailboxFeedbackPrompt
-- Decompile time: 0.71 ms

local SocialService = game:GetService("SocialService")
local u6 = false
local v1 = (function() -- Line: 7
    local MailboxFeedback = workspace:WaitForChild("MailboxFeedback")
    local FeedbackPrompt = MailboxFeedback:FindFirstChild("FeedbackPrompt", true)

    if FeedbackPrompt then
        return FeedbackPrompt
    end

    local u10 = nil
    local u11 = nil
    u11 = MailboxFeedback.DescendantAdded:Connect(function(a1) -- Line: 16; upvalues: u10 (ref), u11 (ref)
        if a1.Name == "FeedbackPrompt" and a1:IsA("ProximityPrompt") then
            u10 = a1
            u11:Disconnect()
        end
    end)
    local v1 = os.clock()

    while not u10 do
        v1 = os.clock() - v1

        if not (v1 < 10) then
            break
        end

        task.wait(0.1)
    end

    if u11.Connected then
        u11:Disconnect()
    end

    return u10
end)()

if not v1 or not v1:IsA("ProximityPrompt") then
    warn("[MailboxFeedbackPrompt] FeedbackPrompt was not found under Workspace.MailboxFeedback")
else
    v1.Triggered:Connect(function() -- Line: 33; upvalues: u6 (ref), SocialService (val)
        if u6 then
            return
        end

        u6 = true
        task.spawn(function() -- Line: 39; upvalues: SocialService (upval), u6 (upval)
            local success, err = pcall(function() -- Line: 40; upvalues: SocialService (upval)
                SocialService:PromptFeedbackSubmissionAsync({FeedbackType = Enum.FeedbackType.Feedback})
            end)

            if not success then
                warn("[MailboxFeedbackPrompt] Failed to open feedback prompt for place " .. (tostring(114529519679270)) .. ":", err)
            end

            u6 = false
        end)
    end)
end