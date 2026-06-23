LuaObject:ChildClass("SingleBase")

-- 单例实例存储
SingleBase._instance = nil

-- 获取单例实例（懒加载）
function SingleBase:Instance()
    if self._instance == nil then
        self._instance = self:new()
    end
    return self._instance
end
