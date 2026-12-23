--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Shared.Utils.CellTools
-- Decompile time: 0.53 ms

return {
    PartToHCCell = function(a1, a2, a3) -- Line: 2
        if a3 == nil then
            return nil
        end

        local Parent = a3.Parent

        if Parent == nil then
            return nil
        end

        local Parent_2 = Parent.Parent

        if Parent_2 == nil then
            return nil
        end

        if Parent_2 == a2.Cells then
            return Parent
        end

        return nil
    end,
    Neighbors = function(a1, a2) -- Line: 21
        local Parent = a2.Parent
        local Value = a2.CellX.Value
        local Value_2 = a2.CellY.Value
        local u7 = {}

        function pushNeighbor(a1, a2) -- Line: 26; upvalues: Parent (val), Value (val), Value_2 (val), u7 (val)
            local v1 = Parent:FindFirstChild("C" .. a1 + Value .. "," .. a2 + Value_2)

            if v1 ~= nil then
                table.insert(u7, v1)
            end
        end

        pushNeighbor(0, 1)
        pushNeighbor(0, -1)
        pushNeighbor(-1, 0)
        pushNeighbor(1, 0)

        local v1 = if Value % 2 ~= 1 then -1 else 1
        pushNeighbor(-1, v1)
        pushNeighbor(1, v1)

        return u7
    end,
    HasActiveNeighbor = function(a1, a2) -- Line: 41
        for i, v in ipairs((CellTools:Neighbors(a2))) do
            if v.CellType.Value ~= "Empty" then
                return true
            end
        end

        return false
    end,
}