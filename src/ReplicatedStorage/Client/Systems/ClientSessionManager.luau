--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Client.Systems.ClientSessionManager
-- Decompile time: 3.97 ms

local u0 = {}
local PlaceInfo = require(game.ReplicatedFirst.PlaceInfo)

function u0.Init() -- Line: 3; upvalues: u0 (val)
    local CameraTools = require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("CameraTools"))
    CameraTools.DisablePlayerMovement()

    local ClientGuiManager = require(script.ClientGuiManager)
    ClientGuiManager.PreloadAssets()
    ClientGuiManager.Init()
    u0.InitSystemsPreFileLoad()
    u0._InitListeners()
    require((((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Network")):WaitForChild("Events")).ClientCall("ClientSetUpListeners")
    require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("ClientStatCache")).WaitUntilLoad()
    u0.InitSystemsPostFileLoad()
    ClientGuiManager.EndLoadingSequence()
    CameraTools.EnablePlayerMovement()
end

function u0._InitListeners() -- Line: 18
    local err, success
    local v1 = {}
    local Children = (((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("ClientScripts")):WaitForChild("Listeners")):GetChildren()
    local u25 = {GooFlowerListener = -100}

    table.sort(
        Children,
        function(a1, a2) -- Line: 25; upvalues: u25 (val)
            local v1 = u25[a1.Name] or 0
            local v2 = u25[a2.Name] or 0

            if v1 ~= v2 then
                return v1 < v2
            end

            return a1.Name < a2.Name
        end
    )

    for i, v in ipairs(Children) do
        if v:IsA("ModuleScript") then
            success, err = pcall(require, v)

            if not success then
                warn("[ClientSessionManager] Failed to load listener " .. (v:GetFullName()) .. ": " .. tostring(err))
            else
                v1[v.Name] = err
            end
        end
    end
end

function u0.InitSystemsPreFileLoad() -- Line: 44; upvalues: PlaceInfo (val)
    task.spawn(function() -- Line: 46
        require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("CharacterGui")).ClientInit()
    end)

    task.spawn(function() -- Line: 47
        require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Effects")):WaitForChild("LocalFX")).ClientInit()
    end)

    task.spawn(function() -- Line: 48
        require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("LocalPlanters")).RegisterListeners()
    end)

    task.spawn(function() -- Line: 49
        require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("LocalPuffshrooms")).Init()
    end)

    task.spawn(function() -- Line: 50
        require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Animation")):WaitForChild("LocalFlyingEntity")).ClientInit()
    end)

    task.spawn(function() -- Line: 51
        require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").MonsterGui).ClientInit()
    end)

    task.spawn(function() -- Line: 52
        require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Animation")):WaitForChild("CollectiblesAnimator")).Init()
    end)

    task.spawn(function() -- Line: 53
        require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("LocalBalloons")).Init()
    end)

    task.spawn(function() -- Line: 54
        require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("LocalAmulets")).Init()
    end)

    task.spawn(function() -- Line: 55
        require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Animation")):WaitForChild("DupedTokensAnimator")).Init()
    end)

    task.spawn(function() -- Line: 56
        require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Animation")):WaitForChild("FieldCorruptionAnimator")).Init()
    end)

    task.spawn(function() -- Line: 57
        require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Cosmetics")):WaitForChild("Stickers").HiddenStickers).ClientInit()
    end)

    task.spawn(function() -- Line: 58
        require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Cosmetics")):WaitForChild("Stickers").StickerPrinters).InitListeners()
    end)

    if PlaceInfo.PlaceType == "Classic Minigame" then
        task.spawn(function() -- Line: 60
            require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("LocalBrickBlooms")).Init()
        end)
    end

    task.spawn(function() -- Line: 62
        require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("LocalPoppablePlants")).Init()
    end)

    task.spawn(function() -- Line: 63
        require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("ClientGlobalChat")).Init()
    end)

    task.spawn(function() -- Line: 64
        require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("ClientScripts").LocalPartTools).HideSproutsOnLoad()
    end)

    task.spawn(function() -- Line: 65
        require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("Gui").ServerShutdownGui).Init()
    end)
end

function u0.InitSystemsPostFileLoad() -- Line: 67; upvalues: PlaceInfo (val)
    task.spawn(function() -- Line: 69
        require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Equipment")):WaitForChild("Collectors").LocalCollect).Init()
    end)

    task.spawn(function() -- Line: 70
        require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("LocalNectarPots")).Init()
    end)

    task.spawn(function() -- Line: 71
        require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Animation")):WaitForChild("LocalBees")).Init()
    end)

    task.spawn(function() -- Line: 72
        require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("WorldAndToys")):WaitForChild("ShopTools").CyclingShopTools).ClientInit()
    end)

    task.spawn(function() -- Line: 73
        require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Animation")):WaitForChild("LocalAnimation").LocalRoboBearNPC).Init()
    end)

    task.spawn(function() -- Line: 74
        require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("ClientScripts").LocalPartTools).InitLocalPartsPostLoad()
    end)

    task.spawn(function() -- Line: 75
        require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Animation")):WaitForChild("LocalAnimation").LocalBees).Init()
    end)

    if game.ReplicatedFirst.IsBeesmas.Value then
        task.spawn(function() -- Line: 77
            require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Cosmetics")):WaitForChild("BeesmasDecorations2020")).ClientInit()
        end)

        task.spawn(function() -- Line: 78
            require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Cosmetics")):WaitForChild("XmasTreeTools")).LocalInit()
        end)
    end

    task.spawn(function() -- Line: 80
        pcall(function() -- Line: 81
            require((((game:GetService("ReplicatedStorage")):WaitForChild("Game")):WaitForChild("Cosmetics")):WaitForChild("StickerStack").StickerStackMachine).InitModel()
        end)
    end)

    task.spawn(function() -- Line: 85
        task.wait(2)
        require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Systems")):WaitForChild("LocalFlowerTools")).UpdateFieldBoostParticles()
    end)

    task.spawn(function() -- Line: 89
        workspace:WaitForChild("GlitchParticlesFolder").ChildAdded:Connect(function(a1) -- Line: 90
            if not require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Effects")):WaitForChild("GlitchFX")).IsEnabled() then
                a1:Destroy()
            end
        end)
    end)

    if not PlaceInfo.IsHiveHub then
        task.spawn(function() -- Line: 97
            local CloverFieldWallDoor = workspace.Map.Ground:FindFirstChild("CloverFieldWallDoor")

            if CloverFieldWallDoor then
                local v1 = Color3.fromRGB(38, 255, 31)
                local v2 = 0

                while task.wait(0.2) do
                    CloverFieldWallDoor.Color = (Color3.fromRGB((math.sin(v2 * 25 + 11.1) + 1) * 127.5, (math.cos(v2 * 11.5213) + 1) * 127.5, (math.sin(v2 * 6.1415) + 1) * 127.5)):Lerp(v1, 0.6)
                    v2 = v2 + 0.025
                end
            end
        end)
    end

    task.spawn(function() -- Line: 115
        require((((game:GetService("ReplicatedStorage")):WaitForChild("Client")):WaitForChild("Gui")):WaitForChild("ImmersiveAdTools")).Update()
    end)

    pcall(function() -- Line: 116
        local MonsterBarriers = workspace:WaitForChild("MonsterBarriers", 5)

        if MonsterBarriers then
            MonsterBarriers.Parent = game.ReplicatedStorage
        end
    end)
end

return u0