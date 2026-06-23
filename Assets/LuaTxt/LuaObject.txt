_G["LuaObject"] = {
    className = "LuaObject"
}
_G["LuaObject"].__index = _G["LuaObject"]

function LuaObject:new()
    local obj = {}
    setmetatable(obj, self)
    return obj
end

function LuaObject:ChildClass(className)
    _G[className] = {
        base = self
    }
    _G[className].className = className
    _G[className].__index = _G[className]
    setmetatable(_G[className], self)
end
