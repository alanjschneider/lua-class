# Lua Class

A simple class utility for Lua.

## Usage

Import `Class.lua` and create your class:

```lua
local Class = require("Class")

local Person = Class()
```

Initialize the properties with the `init` constructor method:

```lua
function Person:init(name, age)
    self.name = name
    self.age = age
end
```

Add your desired methods:

```lua
function Person:getInfo()
    return "Name: " .. self.name .. ", Age: " .. self.age
end
```

Create an instance:

```lua
local p1 = Person("John", 34)
local p1Info = p1:getInfo()

print(p1Info) -- output: Name: John, Age: 34
```

## Inheritance

To implement inheritance, you need to provide the parent class as a parameter when calling `Class`:

```lua
local Class = require("Class")
local Person = require("Person") -- class created in the previous examples

local Programmer = Class(Person)
```

If you need to call the superclass constructor:

```lua
function Programmer:init(name, age, codingLang)
    -- Call the superclass constructor using dot notation, not a colon
    Person.init(self, name, age)
    self.condingLang = codingLang
end
```

To call superclass methods:

```lua
function Programmer:getInfo(name, age, codingLang)
    -- Call the superclass method using dot notation, not a colon
    return Person.getInfo(self) .. ", Coding Lang: " .. self.codingLang
end
```

Create an instance:

```lua
local Programmer = require("Programmer")

local p1 = Programmer("Max", 54, "lua")
local p1Info = p1:getInfo()

print(p1Info) -- output:  Name: Max, Age: 54, Coding Lang: lua
```
