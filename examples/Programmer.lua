local Class = require("Class")
local Person = require("examples.Person")

local Programmer = Class(Person)

function Programmer:init(name, age, codingLang)
    Person.init(self, name, age)
    self.codingLang = codingLang
end

function Programmer:getInfo()
    return Person.getInfo(self) .. ", Coding Lang: " .. self.codingLang
end

return Programmer
