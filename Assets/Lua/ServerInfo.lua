LuaObject:ChildClass("ServerInfo")

ServerInfo.id = 0
ServerInfo.name = ""
ServerInfo.state = 0
ServerInfo.isNew = false

--- 构造方法, 传入table初始化
---@param obj table
function ServerInfo:new(obj)
    obj = obj or {}
    setmetatable(obj, self)
    self.__index = self
    return obj
end

-- 调试输出
function ServerInfo:ToString()
    return string.format("ServerInfo{id=%d, name='%s', state=%d, isNew=%s}", self.id, self.name, self.state,
        tostring(self.isNew))
end
