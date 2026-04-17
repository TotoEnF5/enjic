local class = {}

---Creates a new class.
---@param name string Name of the new class.
---@param table table Base table of the class. Fields named `__name__` and `__parent__` will be overwritten.
---@return table
function class.new(name, table)
    local c = table or {}
    c.__name__ = name or "Unnamed class"
    c.__parent__ = nil

    ---Creates a new instance.
    ---@param ...? any Parameters to pass to the constructor.
    ---@return table
    function c.instance(...)
        local object = {}
        local metatable = {
            __index = c,
            __add = c.__add,
            __sub = c.__sub,
            __mul = c.__mul,
            __div = c.__div,
            __unm = c.__unm,
            __mod = c.__mod,
            __pow = c.__pow,
            __idiv = c.__idiv,
            __band = c.__band,
            __bor = c.__bor,
            __bxor = c.__bxor,
            __bnot = c.__bnot,
            __shl = c.__shl,
            __shr = c.__shr,
            __eq = c.__eq,
            __lt = c.__lt,
            __le = c.__le,
            __conctat = c.__concat,
            __len = c.__len,
            __tostring = c.__tostring,
        }
        setmetatable(object, metatable)

        if c.init then
            c.init(object, ...)
        end

        return object
    end

    ---Creates a new child class.
    ---@param childName string Name of the child class.
    ---@param childTable table Base table of the child class. Fields named `__name__` and `__parent__` will be overwritten.
    ---@return table
    function c:extend(childName, childTable)
        local child = childTable or {}
        child.__name__ = childName
        child.__parent__ = self


        function child.instance(...)
            local object = {}
            local metatable = {
                __index = function (_, key)
                    if child[key] then
                        return child[key]
                    end

                    return child.__parent__[key]
                end,

                __add = child.__add,
                __sub = child.__sub,
                __mul = child.__mul,
                __div = child.__div,
                __unm = child.__unm,
                __mod = child.__mod,
                __pow = child.__pow,
                __idiv = child.__idiv,
                __band = child.__band,
                __bor = child.__bor,
                __bxor = child.__bxor,
                __bnot = child.__bnot,
                __shl = child.__shl,
                __shr = child.__shr,
                __eq = child.__eq,
                __lt = child.__lt,
                __le = child.__le,
                __conctat = child.__concat,
                __len = child.__len,
                __tostring = child.__tostring,
            }
            setmetatable(object, metatable)

            if child.init then
                child.init(object, ...)
            end

            return object
        end

        local metatable = {
            __index = child.__parent__,
            __call = function (_, ...) return child.instance(...) end,
        }
        setmetatable(child, metatable)

        return child
    end

    ---Returns the name of the class.
    ---@return string
    function c.getName()
        return c.__name__
    end

    -- metatable
    local metatable = {
        __call = function (_, ...) return c.instance(...) end,
    }
    setmetatable(c, metatable)

    return c
end

-- metatable
local metatable = {
    __call = function (_, ...) return class.new(...) end,
}
setmetatable(class, metatable)

-- class-commons compatibility
if common_class then
    common = {}

    ---Creates a new class.
    ---@param name string Name of the new class.
    ---@param table table Base table of the class.
    ---@param super? table Parent class.
    ---@return table
    function common.class(name, table, super)
        if super then
            super.extend(name, table)
        end

        return class.new(name, table)
    end

    ---Creates a new class instance.
    ---@param c table The class to create an instance of.
    ---@param ...? any Parameters to pass to the class constructor.
    ---@return table
    function common.instance(c, ...)
        return c.instance(...)
    end
end

return class
