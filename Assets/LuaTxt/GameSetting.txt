SingleBase:ChildClass("GameSetting")

-- 游戏设置管理器

-- 保存游戏设置
function GameSetting:Save()
    JsonManager:Instance():Save(self, "GameSetting.json")
end

-- 加载游戏设置
function GameSetting:Load()
    local data = JsonManager:Instance():Load("GameSetting.json")
    if data then
        -- 将加载的数据赋值给当前实例
        for k, v in pairs(data) do
            self[k] = v
        end
    end
end
