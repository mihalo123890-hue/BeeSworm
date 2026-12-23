--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Client.Animation.Orbiter
-- Decompile time: 2.05 ms

local u0 = {}
u0.__index = u0
local u1 = nil
local u2 = 0

function u0.new(a1) -- Line: 5; upvalues: u0 (val), u1 (ref), u2 (ref)
    local v1 = a1 or {}

    if not v1.Model then
        error("no model associated with orbiter")
    end

    local v2 = {}
    setmetatable(v2, u0)

    v2.Age = 0
    v2.Dur = v1.Dur
    v2.Scale = v1.Scale or 1
    v2.Active = true
    v2.Root = v1.Root
    v2.Model = v1.Model
    v2.LookVectorLast = v2.Model.CFrame.LookVector
    v2.OnDestroy = v1.OnDestroy
    v2.OnUpdate = v1.OnUpdate
    v2.OnExpire = v1.OnExpire

    u0.InitUpdate()

    local v3 = u1[v1.Root]

    if not v3 then
        v2.CycleAge = 0
        v2.AgeCycleOffset = 0
        u1[v1.Root] = {v2}
    else
        v2.CycleAge = v3[1].CycleAge
        table.insert(v3, v2)
        v2:ArrangeSiblings()
    end

    u2 = u2 + 1

    return v2
end

function u0:ArrangeSiblings() -- Line: 38; upvalues: u1 (ref)
    local v1 = u1[self.Root]

    if v1 and #v1 > 0 then
        local v2 = 2.356194490192345 / #v1

        for i, v in ipairs(v1) do
            v.AgeCycleOffset = (i - 1) * v2
        end
    end
end

function u0:Destroy(a2) -- Line: 48; upvalues: u2 (ref), u1 (ref)
    if self.Active then
        u2 = u2 - 1

        if self.OnDestroy then
            self.OnDestroy(self)
        end

        self.Model:Destroy()

        if a2 then
            local v1 = u1[self.Root]

            if v1 and #v1 > 1 then
                local v2 = {}

                for i, v in ipairs(v1) do
                    if v ~= self then
                        table.insert(v2, 0, v)
                    end
                end

                u1[self.Root] = v2
                self:ArrangeSiblings()

                return
            end

            u1[self.Root] = nil
        end
    end
end

function u0:UpdateCF() -- Line: 73
    local CFrame_2 = self.Root.CFrame
    local Position = CFrame_2.Position
    local v1 = Vector3.new(Position.X, Position.Y + 5, Position.Z)
    local LookVector = CFrame_2.LookVector
    local v2 = Vector3.new(LookVector.X, 0, LookVector.Z)
    local v3 = CFrame.new(v1, v1 + v2)
    local Scale = self.Scale
    v1 = Scale / 3
    local v4 = self.CycleAge + self.AgeCycleOffset
    local v5 = 3 + 2 * v1
    local v6 = Scale * 2 * math.sin(v4 * 5) + v5
    local v7 = 3 + 2.5 * v1
    v1 = Scale * v7 * math.sin(v4 * 2.356194490192345)
    v5 = Scale * v7 * math.cos(v4 * 2.356194490192345)
    v7 = self.LookVectorLast:Lerp(v2, 0.05)
    self.LookVectorLast = v7
    local v8 = (CFrame.new(v3.Position, v3.Position + v7)):VectorToWorldSpace((Vector3.new(v1, 0, v5)))
    v8 = v3.Position + Vector3.new(v8.X, v6, v8.Z)
    v6 = CFrame.new(v8, v8 + v7)
    self.Model.CFrame = v6

    return v6
end

function u0:Update(a2) -- Line: 110
    if not self.Active then
        return false
    end

    local Root = self.Root

    if Root and Root.Parent then
        self.Age = self.Age + a2
        self.CycleAge = self.CycleAge + a2

        if self.Dur and self.Dur <= self.Age then
            if self.OnExpire then
                self.OnExpire(self)
            end

            self:Destroy(false)

            return false
        end

        self:UpdateCF()

        if self.OnUpdate then
            self.OnUpdate(self)
        end

        return true
    end

    self:Destroy(false)

    return false
end

function u0.InitUpdate() -- Line: 137; upvalues: u1 (ref), u0 (val)
    if u1 then
        return false
    end

    u1 = {}
    local u3 = nil
    u3 = (game:GetService("RunService").RenderStepped:Connect(function(a1) -- Line: 144; upvalues: u0 (upval), u3 (ref)
        if not u0.UpdateAll(a1) then
            u3:Disconnect()

            u3 = nil
        end
    end))
end

function u0.UpdateAll(a1) -- Line: 153; upvalues: u1 (ref)
    local v1

    if not u1 then
        return false
    end

    local v2 = {}
    local v3 = 0

    for k, v in pairs(u1) do
        v1 = {}

        for i, i2 in ipairs(v) do
            if i2:Update(v4) then
                table.insert(v1, i2)
            end
        end

        if #v1 > 0 then
            if #v1 ~= #v then
                v1[1]:ArrangeSiblings()
            end

            v2[k] = v1
            v3 = v3 + 1
        end
    end

    if v3 > 0 then
        u1 = v2
        return true
    end

    u1 = nil

    return false
end

return u0