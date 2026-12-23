--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Shared.Core.eval
-- Decompile time: 0.46 ms

if game:GetService("RunService"):IsServer() then
    local v1 = workspace.FlowerZones["Sunflower Field"]

    if v1 then
        print("====== FLOWER ZONE INFO ======")
        print("Class:", v1.ClassName)

        if v1:IsA("Model") then
            local BoundingBox_2
            _, BoundingBox_2 = v1:GetBoundingBox()

            print("Model BoundingBox Size:", BoundingBox_2)
            print("Model PrimaryPart:", v1.PrimaryPart and v1.PrimaryPart.Name or "None")
        elseif v1:IsA("BasePart") then
            print("Part Size:", v1.Size)
            print("Part CFrame Y:", v1.CFrame.Y)
        end

        print("==============================")

        return
    end

    print("Not found.")
end