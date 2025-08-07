local Class = require("Class")

local Person = Class()

function Person:init(name, age)
    self.name = name
    self.age = age
end

function Person:getInfo()
    return "Name: " .. self.name .. ", Age: " .. self.age
end

return Person
