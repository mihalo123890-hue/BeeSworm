--[decompiled]
-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.GroupJoinPromptAfterHiveClaim
-- Decompile time: 0.94 ms

local GroupService = game:GetService("GroupService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Events = require(((ReplicatedStorage:WaitForChild("Shared")):WaitForChild("Network")):WaitForChild("Events"))
local LocalPlayer = Players.LocalPlayer
local u30 = false
local u31 = false

local function isInGroup(a1) -- Line: 12; upvalues: LocalPlayer (val)
    local success, err = pcall(function() -- Line: 13; upvalues: LocalPlayer (upval), a1 (val)
        return LocalPlayer:IsInGroup(a1)
    end)
    return success and err == true
end

Events.ClientListen(
    "PromptGroupJoinAfterHiveClaim",
    function(a1) -- Line: 19; upvalues: u30 (ref), u31 (ref), LocalPlayer (val), GroupService (val)
        local u4 = tonumber(a1) or 3982592

        if u4 == 3982592 and not u30 and not u31 then
            local u7 = u4
            local success, err = pcall(function() -- Line: 13; upvalues: LocalPlayer (upval), u7 (val)
                return LocalPlayer:IsInGroup(u7)
            end)

            if not success or not (err == true) then
                u30 = true
                task.spawn(function()
                    -- Line: 26
                    -- upvalues: GroupService (upval), u4 (ref), LocalPlayer (upval), u31 (upval), u30 (upval)
                    local success, err = pcall(function() -- Line: 27; upvalues: GroupService (upval), u4 (upval)
                        return GroupService:PromptJoinAsync(u4)
                    end)

                    if success then
                        local u4_2 = u4
                        local success_2, err_2 = pcall(function()
                            -- Line: 13
                            -- upvalues: LocalPlayer (upval), u4_2 (val)
                            return LocalPlayer:IsInGroup(u4_2)
                        end)

                        if success_2 and err_2 == true then
                            u31 = true
                        elseif not success then
                            warn("[GroupJoinPromptAfterHiveClaim] Failed to open group join prompt:", err)
                        end
                    elseif not success then
                        warn("[GroupJoinPromptAfterHiveClaim] Failed to open group join prompt:", err)
                    end

                    u30 = false
                end)
            end
        end
    end
)