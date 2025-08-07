function Class(base)
    local cls = {}
    cls.__index = cls

    setmetatable(cls, {
        __call = function(c, ...)
            local instance = setmetatable({}, c)
            if c.init then
                c.init(instance, ...)
            end
            return instance
        end,

        __index = base
    })

    return cls
end

return Class
