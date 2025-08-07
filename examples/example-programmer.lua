local Programmer = require("examples.Programmer")

local p1 = Programmer("Max", 54, "lua")
local p1Info = p1:getInfo()

print(p1Info)
