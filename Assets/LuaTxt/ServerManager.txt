SingleBase:ChildClass("ServerManager")

-- 服务器列表
ServerManager.servers = {}

-- 保存服务器数据
function ServerManager:Save()
    JsonManager:Instance():Save(self.servers, "ServerInfo.json")
end

-- 加载服务器数据
function ServerManager:Load()
    local data = JsonManager:Instance():Load("ServerInfo.json")
    if data then
        self.servers = data
    else
        self.servers = {}
    end
end

-- 获取最新服务器
function ServerManager:GetNewestServer()
    self:Load()
    for _, serverInfo in ipairs(self.servers) do
        if serverInfo.isNew then
            return serverInfo.id
        end
    end
    return 1
end

-- 获取服务器信息
function ServerManager:GetServerInfo(id)
    self:Load()
    return self.servers[id]
end
