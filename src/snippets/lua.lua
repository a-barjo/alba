local Vector = {}
Vector.__index = Vector

function Vector:new(x, y)
   return setmetatable({x = x, y = y}, self)
end

function Vector:__add(other)
   return Vector:new(self.x + other.x, self.y + other.y)
end

function Vector:__tostring()
   return "(" .. self.x .. ", " .. self.y .. ")"
end

local a = Vector:new(1, 2)
local b = Vector:new(3, 4)
print(a + b)
