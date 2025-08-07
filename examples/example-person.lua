local Person = require("examples.Person")

local p1 = Person("John", 34)
local p1Info = p1:getInfo()

print(p1Info)
