--[decompiled]
-- Script path: game:GetService("ReplicatedStorage").Shared.Network.RemotePayloadCodec
-- Decompile time: 8.01 ms

local u15, u16
local u0 = {}

local function canUseBuffer() -- Line: 29
    local v1 = false

    if type(buffer) == "table" then
        v1 = type(buffer.create) == "function"
    end

    return v1
end

local function newWriter() -- Line: 33
    return {
        Capacity = 256,
        Offset = 0,
        Buffer = buffer.create(256),
        Ensure = function(self, a2) -- Line: 40
            local v1 = self.Offset + a2

            if v1 <= self.Capacity then
                return
            end

            local Capacity = self.Capacity

            repeat
                Capacity = Capacity * 2
            until v1 <= Capacity

            v1 = buffer.create(Capacity)
            buffer.copy(v1, 0, self.Buffer, 0, self.Offset)

            self.Buffer = v1
            self.Capacity = Capacity
        end,
        WriteU8 = function(self, a2) -- Line: 55
            self:Ensure(1)

            local Buffer = self.Buffer
            local Offset = self.Offset

            buffer.writeu8(Buffer, Offset, a2)

            self.Offset = self.Offset + 1
        end,
        WriteU16 = function(self, a2) -- Line: 61
            self:Ensure(2)

            local Buffer = self.Buffer
            local Offset = self.Offset

            buffer.writeu16(Buffer, Offset, a2)

            self.Offset = self.Offset + 2
        end,
        WriteU32 = function(self, a2) -- Line: 67
            self:Ensure(4)

            local Buffer = self.Buffer
            local Offset = self.Offset

            buffer.writeu32(Buffer, Offset, a2)

            self.Offset = self.Offset + 4
        end,
        WriteF32 = function(self, a2) -- Line: 73
            self:Ensure(4)

            local Buffer = self.Buffer
            local Offset = self.Offset

            buffer.writef32(Buffer, Offset, a2)

            self.Offset = self.Offset + 4
        end,
        WriteF64 = function(self, a2) -- Line: 79
            self:Ensure(8)

            local Buffer = self.Buffer
            local Offset = self.Offset

            buffer.writef64(Buffer, Offset, a2)

            self.Offset = self.Offset + 8
        end,
        WriteString = function(self, a2) -- Line: 85
            local v1 = tostring(a2 or "")
            local v2 = #v1

            self:WriteU32(v2)

            if v2 > 0 then
                self:Ensure(v2)
                buffer.writestring(self.Buffer, self.Offset, v1, v2)

                self.Offset = self.Offset + v2
            end
        end,
        Finish = function(self) -- Line: 96
            local v1 = buffer.create(self.Offset)

            if 0 < self.Offset then
                buffer.copy(v1, 0, self.Buffer, 0, self.Offset)
            end

            return v1
        end,
    }
end

local function newReader(a1) -- Line: 107
    return {Offset = 0, Buffer = a1, Length = buffer.len(a1)}
end

local function readU8(a1) -- Line: 115
    local Buffer = a1.Buffer
    local Offset = a1.Offset
    local v1 = buffer.readu8(Buffer, Offset)
    a1.Offset = a1.Offset + 1

    return v1
end

local function readU16(a1) -- Line: 121
    local Buffer = a1.Buffer
    local Offset = a1.Offset
    local v1 = buffer.readu16(Buffer, Offset)
    a1.Offset = a1.Offset + 2

    return v1
end

local function readU32(a1) -- Line: 127
    local Buffer = a1.Buffer
    local Offset = a1.Offset
    local v1 = buffer.readu32(Buffer, Offset)
    a1.Offset = a1.Offset + 4

    return v1
end

local function readF32(a1) -- Line: 133
    local Buffer = a1.Buffer
    local Offset = a1.Offset
    local v1 = buffer.readf32(Buffer, Offset)
    a1.Offset = a1.Offset + 4

    return v1
end

local function readF64(a1) -- Line: 139
    local Buffer = a1.Buffer
    local Offset = a1.Offset
    local v1 = buffer.readf64(Buffer, Offset)
    a1.Offset = a1.Offset + 8

    return v1
end

local function readString(a1) -- Line: 145
    local Buffer = a1.Buffer
    local Offset = a1.Offset
    local v1 = buffer.readu32(Buffer, Offset)
    a1.Offset = a1.Offset + 4

    if v1 <= 0 then
        return ""
    end

    local v2 = buffer.readstring(a1.Buffer, a1.Offset, v1)
    a1.Offset = a1.Offset + v1

    return v2
end

local function packetBufferFromValue(a1) -- Line: 155
    if typeof(a1) == "buffer" then
        return a1
    end

    if type(a1) == "table"
        and a1.__BSSRemotePacket == true
        and typeof(a1.Buffer) == "buffer" then
        return a1.Buffer
    end

    return nil
end

function u0.IsPacket(a1) -- Line: 165
    local Buffer_2 = if typeof(a1) == "buffer" then
        a1
    else
        if type(a1) ~= "table" or a1.__BSSRemotePacket ~= true then
            nil
        else
            if typeof(a1.Buffer) ~= "buffer" then nil else a1.Buffer

    if Buffer_2 then
        local v1 = buffer.len(Buffer_2)

        if not (v1 < 5) then
            v1 = false

            if buffer.readu8(Buffer_2, 0) == 66 then
                v1 = false

                if buffer.readu8(Buffer_2, 1) == 83 then
                    v1 = false

                    if buffer.readu8(Buffer_2, 2) == 82 then
                        v1 = false

                        if buffer.readu8(Buffer_2, 3) == 80 then
                            v1 = buffer.readu8(Buffer_2, 4) == 1
                        end
                    end
                end
            end

            return v1
        end
    end

    return false
end

local function countPairs(a1) -- Line: 180
    local v1 = 0

    for k in pairs(a1) do
        v1 = v1 + 1
    end

    return v1
end

function u15(a1, a2, a3, a4) -- Line: 188; upvalues: u15 (ref)
    local v1
    local v2 = typeof(a2)

    if a2 == nil then
        a1:WriteU8(0)
        return
    end

    if a2 == false then
        a1:WriteU8(1)
        return
    end

    if a2 == true then
        a1:WriteU8(2)
        return
    end

    if v2 == "number" then
        a1:WriteU8(3)
        a1:WriteF64(a2)

        return
    end

    if v2 == "string" then
        a1:WriteU8(4)
        a1:WriteString(a2)

        return
    end

    if v2 == "table" then
        if a3.Seen[a2] then
            error("cyclic table")
        end

        if a4 > 64 then
            error("table too deep")
        end

        a3.Seen[a2] = true
        a1:WriteU8(5)

        local v3 = 0

        for k in pairs(a2) do
            v3 = v3 + 1
        end

        a1:WriteU32(v3)

        for k2, v in pairs(a2) do
            u15(a1, k2, a3, a4 + 1)
            u15(a1, v, a3, a4 + 1)
        end

        a3.Seen[a2] = nil

        return
    end

    if v2 == "Vector2" then
        a1:WriteU8(6)
        a1:WriteF64(a2.X)
        a1:WriteF64(a2.Y)

        return
    end

    if v2 == "Vector3" then
        a1:WriteU8(7)
        a1:WriteF64(a2.X)
        a1:WriteF64(a2.Y)
        a1:WriteF64(a2.Z)

        return
    end

    if v2 == "CFrame" then
        a1:WriteU8(8)

        v1 = {a2:GetComponents()}

        for i = 1, 12 do
            a1:WriteF64(v1[i] or 0)
        end

        return
    end

    if v2 == "Color3" then
        a1:WriteU8(9)
        a1:WriteF32(a2.R)
        a1:WriteF32(a2.G)
        a1:WriteF32(a2.B)

        return
    end

    if v2 == "EnumItem" then
        a1:WriteU8(10)
        a1:WriteString(tostring(a2.EnumType):match("Enum%.(.+)") or tostring(a2.EnumType))
        a1:WriteString(tostring(a2):match("%.([^%.]+)$") or tostring(a2))

        return
    end

    if v2 == "BrickColor" then
        a1:WriteU8(11)
        a1:WriteU16(a2.Number)

        return
    end

    if v2 == "Instance" then
        a1:WriteU8(12)
        table.insert(a3.Refs, a2)
        a1:WriteU32(#a3.Refs)

        return
    end

    if v2 ~= "buffer" then
        error("unsupported type " .. tostring(v2))
        return
    end

    v1 = buffer.tostring(a2)
    a1:WriteU8(13)
    a1:WriteString(v1)
end

function u16(a1, a2) -- Line: 259; upvalues: u16 (ref)
    local v1, v2, v3, v4
    local Buffer = a1.Buffer
    local Offset = a1.Offset
    local v5 = buffer.readu8(Buffer, Offset)
    a1.Offset = a1.Offset + 1

    if v5 == 0 then
        return nil
    end

    if v5 == 1 then
        return false
    end

    if v5 == 2 then
        return true
    end

    if v5 == 3 then
        local Buffer_2 = a1.Buffer
        local Offset_2 = a1.Offset
        v1 = buffer.readf64(Buffer_2, Offset_2)
        a1.Offset = a1.Offset + 8

        return v1
    end

    if v5 == 4 then
        local Buffer_3 = a1.Buffer
        local Offset_3 = a1.Offset
        v2 = buffer.readu32(Buffer_3, Offset_3)
        a1.Offset = a1.Offset + 4

        if v2 <= 0 then
            return ""
        end

        v3 = buffer.readstring(a1.Buffer, a1.Offset, v2)
        a1.Offset = a1.Offset + v2

        return v3
    end

    if v5 == 5 then
        local v6, v7
        local Buffer_4 = a1.Buffer
        local Offset_4 = a1.Offset
        v1 = buffer.readu32(Buffer_4, Offset_4)
        a1.Offset = a1.Offset + 4
        v2 = {}
        local v8, v9 = a1, a2

        for j = 1, v1 do
            v6 = u16(v8, v9)
            v7 = u16(v8, v9)

            if v6 ~= nil then
                v2[v6] = v7
            end
        end

        return v2
    end

    if v5 == 6 then
        local new = Vector2.new
        local Buffer_5 = a1.Buffer
        local Offset_5 = a1.Offset
        v2 = buffer.readf64(Buffer_5, Offset_5)
        a1.Offset = a1.Offset + 8
        local Buffer_6 = a1.Buffer
        local Offset_6 = a1.Offset
        v3 = buffer.readf64(Buffer_6, Offset_6)
        a1.Offset = a1.Offset + 8

        return new(v2, v3)
    end

    if v5 == 7 then
        local Buffer_7 = a1.Buffer
        local Offset_7 = a1.Offset
        v2 = buffer.readf64(Buffer_7, Offset_7)
        a1.Offset = a1.Offset + 8
        local Buffer_8 = a1.Buffer
        local Offset_8 = a1.Offset
        v3 = buffer.readf64(Buffer_8, Offset_8)
        a1.Offset = a1.Offset + 8
        local Buffer_9 = a1.Buffer
        local Offset_9 = a1.Offset
        v4 = buffer.readf64(Buffer_9, Offset_9)
        a1.Offset = a1.Offset + 8

        return (Vector3.new(v2, v3, v4))
    end

    if v5 == 8 then
        local Buffer_10, Offset_10, v10
        v1 = table.create(12)

        for i = 1, 12 do
            Buffer_10 = a1.Buffer
            Offset_10 = a1.Offset
            v10 = buffer.readf64(Buffer_10, Offset_10)
            a1.Offset = a1.Offset + 8
            v1[i] = v10
        end

        return CFrame.new(unpack(v1, 1, 12))
    end

    if v5 == 9 then
        local new_2 = Color3.new
        local Buffer_11 = a1.Buffer
        local Offset_11 = a1.Offset
        v2 = buffer.readf32(Buffer_11, Offset_11)
        a1.Offset = a1.Offset + 4
        local Buffer_12 = a1.Buffer
        local Offset_12 = a1.Offset
        v3 = buffer.readf32(Buffer_12, Offset_12)
        a1.Offset = a1.Offset + 4
        local Buffer_13 = a1.Buffer
        local Offset_13 = a1.Offset
        v4 = buffer.readf32(Buffer_13, Offset_13)
        a1.Offset = a1.Offset + 4

        return new_2(v2, v3, v4)
    end

    if v5 == 10 then
        local u166, u183
        local Buffer_14 = a1.Buffer
        local Offset_14 = a1.Offset
        v2 = buffer.readu32(Buffer_14, Offset_14)
        a1.Offset = a1.Offset + 4

        if not (v2 <= 0) then
            v3 = buffer.readstring(a1.Buffer, a1.Offset, v2)
            a1.Offset = a1.Offset + v2
            u166 = v3
        else
            u166 = ""
        end

        local Buffer_15 = a1.Buffer
        local Offset_15 = a1.Offset
        v3 = buffer.readu32(Buffer_15, Offset_15)
        a1.Offset = a1.Offset + 4

        if not (v3 <= 0) then
            v4 = buffer.readstring(a1.Buffer, a1.Offset, v3)
            a1.Offset = a1.Offset + v3
            u183 = v4
        else
            u183 = ""
        end

        local success, err = pcall(function() -- Line: 297; upvalues: u166 (val), u183 (val)
            return Enum[u166][u183]
        end)

        return success and err or nil
    end

    if v5 == 11 then
        local new_3 = BrickColor.new
        local Buffer_16 = a1.Buffer
        local Offset_16 = a1.Offset
        v2 = buffer.readu16(Buffer_16, Offset_16)
        a1.Offset = a1.Offset + 2

        return new_3(v2)
    end

    if v5 == 12 then
        local Buffer_17 = a1.Buffer
        local Offset_17 = a1.Offset
        v1 = buffer.readu32(Buffer_17, Offset_17)
        a1.Offset = a1.Offset + 4

        return a2 and a2[v1] or nil
    end

    if v5 ~= 13 then
        error("unknown tag " .. tostring(v5))
        return
    end

    local fromstring = buffer.fromstring
    local Buffer_18 = a1.Buffer
    local Offset_18 = a1.Offset
    v3 = buffer.readu32(Buffer_18, Offset_18)
    a1.Offset = a1.Offset + 4

    if not (v3 <= 0) then
        v4 = buffer.readstring(a1.Buffer, a1.Offset, v3)
        a1.Offset = a1.Offset + v3
        v2 = v4
    else
        v2 = ""
    end

    return fromstring(v2)
end

function u0.PackArgs(...) -- Line: 312; upvalues: newWriter (val), u15 (ref)
    local v1 = false

    if type(buffer) == "table" then
        v1 = type(buffer.create) == "function"
    end

    if not v1 then
        return nil, "buffer unavailable"
    end

    local u14 = table.pack(...)
    local u16 = newWriter()
    local u17 = {Refs = {}, Seen = {}}
    local success, err = pcall(function() -- Line: 324; upvalues: u16 (val), u14 (val), u15 (upval), u17 (val)
        u16:WriteU8(66)
        u16:WriteU8(83)
        u16:WriteU8(82)
        u16:WriteU8(80)
        u16:WriteU8(1)
        u16:WriteU16(u14.n)

        local n_2 = u14.n

        for i = 1, n_2 do
            u15(u16, u14[i], u17, 0)
        end
    end)

    if not success then
        return nil, err
    end

    local v2 = u16:Finish()

    if #u17.Refs > 0 then
        return {__BSSRemotePacket = true, Buffer = v2, Refs = u17.Refs}
    end

    return v2
end

function u0.UnpackArgs(...) -- Line: 351; upvalues: u0 (val), u16 (ref)
    local Refs

    if select("#", ...) ~= 1 then
        return table.pack(...)
    end

    local v1 = select(1, ...)

    if not u0.IsPacket(v1) then
        return table.pack(...)
    end

    local Buffer = if typeof(v1) == "buffer" then
        v1
    else
        if type(v1) ~= "table" or v1.__BSSRemotePacket ~= true then
            nil
        else
            if typeof(v1.Buffer) ~= "buffer" then nil else v1.Buffer

    if type(v1) ~= "table" then
        Refs = nil
    else
        Refs = v1.Refs

        if not Refs then
            Refs = nil
        end
    end

    local success, err = pcall(function() -- Line: 363; upvalues: Buffer (val), u16 (upval), Refs (val)
        local v1 = {Offset = 0, Buffer = Buffer, Length = buffer.len(Buffer)}
        local Buffer_2 = v1.Buffer
        local Offset = v1.Offset
        local v2 = buffer.readu8(Buffer_2, Offset)
        v1.Offset = v1.Offset + 1

        if v2 ~= 66 then
            error("bad packet magic")
        else
            local Buffer_3 = v1.Buffer
            local Offset_2 = v1.Offset
            v2 = buffer.readu8(Buffer_3, Offset_2)
            v1.Offset = v1.Offset + 1

            if v2 ~= 83 then
                error("bad packet magic")
            else
                local Buffer_4 = v1.Buffer
                local Offset_3 = v1.Offset
                v2 = buffer.readu8(Buffer_4, Offset_3)
                v1.Offset = v1.Offset + 1

                if v2 ~= 82 then
                    error("bad packet magic")
                else
                    local Buffer_5 = v1.Buffer
                    local Offset_4 = v1.Offset
                    v2 = buffer.readu8(Buffer_5, Offset_4)
                    v1.Offset = v1.Offset + 1

                    if v2 ~= 80 then
                        error("bad packet magic")
                    end
                end
            end
        end

        local Buffer_6 = v1.Buffer
        local Offset_5 = v1.Offset
        v2 = buffer.readu8(Buffer_6, Offset_5)
        v1.Offset = v1.Offset + 1

        if v2 ~= 1 then
            error("unsupported packet version " .. tostring(v2))
        end

        local Buffer_7 = v1.Buffer
        local Offset_6 = v1.Offset
        v2 = buffer.readu16(Buffer_7, Offset_6)
        v1.Offset = v1.Offset + 2
        local v3 = table.create(v2)
        v3.n = v2

        for i = 1, v2 do
            v3[i] = (u16(v1, Refs))
        end

        return v3
    end)

    if success and type(err) == "table" then
        return err
    end

    return table.pack(...)
end

function u0.GetPacketBytes(a1) -- Line: 387
    local Buffer_2 = if typeof(a1) == "buffer" then
        a1
    else
        if type(a1) ~= "table" or a1.__BSSRemotePacket ~= true then
            nil
        else
            if typeof(a1.Buffer) ~= "buffer" then nil else a1.Buffer
    return Buffer_2 and buffer.len(Buffer_2) or 0
end

function u0.PackPetalShurikenHits(a1) -- Line: 392
    local v1 = false

    if type(buffer) == "table" then
        v1 = type(buffer.create) == "function"
    end

    if v1 and type(a1) == "table" then
        local Pos, Pos_2, X, Y, Z, v2, v3, v4
        v1 = 0
        local v5 = a1

        for i, v in ipairs(a1) do
            v3 = type(v) == "table" and tonumber(v.FEID) or tonumber(v)
            Pos_2 = not (type(v) ~= "table") and v.Pos or nil

            if v3 and typeof(Pos_2) == "Vector3" then
                v1 = v1 + 1
                continue
            end

            return v5
        end

        if v1 <= 0 then
            return nil
        end

        local v6 = buffer.create(v1 * 20)
        v1 = 0

        for i2, i3 in ipairs(v5) do
            v4 = math.floor((tonumber(i3.FEID)) or 0)
            Pos = i3.Pos

            buffer.writef64(v6, v1, v4)

            v2 = v1 + 8
            X = Pos.X

            buffer.writef32(v6, v2, X)

            v2 = v1 + 12
            Y = Pos.Y

            buffer.writef32(v6, v2, Y)

            v2 = v1 + 16
            Z = Pos.Z

            buffer.writef32(v6, v2, Z)

            v1 = v1 + 20
        end

        return v6
    end

    return a1
end

function u0.UnpackPetalShurikenHits(a1) -- Line: 428
    if typeof(a1) ~= "buffer" then
        return a1
    end

    local v1 = buffer.len(a1)

    if not (v1 <= 0) and v1 % 20 == 0 then
        local v2, v3, v4, v5, v6, v7
        local v8 = table.create(v1 / 20)
        local v9 = 1
        local v10 = v1 - 20

        for i = 0, v10, 20 do
            v6 = {FEID = buffer.readf64(a1, i)}
            v3 = i + 8
            v7 = buffer.readf32(a1, v3)
            v4 = i + 12
            v2 = buffer.readf32(a1, v4)
            v5 = i + 16
            v6.Pos = Vector3.new(v7, v2, (buffer.readf32(a1, v5)))
            v8[v9] = v6
            v9 = v9 + 1
        end

        return v8
    end

    return {}
end

function u0.GetPetalShurikenHitByteCount(a1) -- Line: 455
    if typeof(a1) == "buffer" then
        return buffer.len(a1)
    end

    if type(a1) == "table" then
        return #a1 * 20
    end

    return 0
end

local function escapePackedString(a1) -- Line: 465
    return (tostring(a1 or ""):gsub("\030", "\030e"):gsub("\031", "\030s"))
end

local function unescapePackedString(a1) -- Line: 472
    return (tostring(a1 or ""):gsub("\030s", "\031"):gsub("\030e", "\030"))
end

function u0.PackStringArray(a1, a2) -- Line: 479
    local v1

    if type(a1) ~= "table" then
        return a1
    end

    local v2 = math.max(0, tonumber(a2) or #a1)
    local v3 = table.create(v2)

    for i = 1, v2 do
        v1 = a1[i]
        v3[i] = (tostring(v1 or "nil" or ""):gsub("\030", "\030e"):gsub("\031", "\030s"))
    end

    return table.concat(v3, "\031")
end

function u0.UnpackStringArray(a1, a2) -- Line: 492
    local v1, v2, v3

    if type(a1) == "table" then
        return a1
    end

    if type(a1) ~= "string" then
        return nil
    end

    local v4 = {}
    local v5 = tonumber(a2) or (1 / 0)

    if v5 < 0 then
        v5 = 0
    end

    local v6 = 1
    local v7 = a1

    while #v4 < v5 do
        v1, v2 = string.find(v7, "\031", v6, true)

        if not v1 then
            v3 = string.sub(v7, v6)
            v6 = #v7 + 1
        else
            v3 = string.sub(v7, v6, v1 - 1)
            v6 = v2 + 1
        end

        table.insert(v4, (tostring(v3 or ""):gsub("\030s", "\031"):gsub("\030e", "\030")))

        if not v1 then
            break
        end
    end

    return v4
end

return u0