SingleBase:ChildClass("LoginDataManager")

LoginDataManager.username = ""
LoginDataManager.password = ""
LoginDataManager.isAutoLogin = false
LoginDataManager.isRememberPassword = false
LoginDataManager.canAutoLogin = false
LoginDataManager.serverId = 1
LoginDataManager.serverName = ""

-- 保存登录数据
function LoginDataManager:Save()
    JsonManager:Instance():Save(self, "LoginData.json")
end

-- 加载登录数据
function LoginDataManager:Load()
    local data = JsonManager:Instance():Load("LoginData.json")
    if data then
        self.username = data.username or ""
        self.password = data.password or ""
        self.isAutoLogin = data.isAutoLogin or false
        self.isRememberPassword = data.isRememberPassword or false
        self.canAutoLogin = data.canAutoLogin or false
        self.serverId = data.serverId or 1
        self.serverName = data.serverName or ""
    end
end

-- 搜索账户
function LoginDataManager:Search()
    return AccountManager:Instance():Search(self.username, self.password)
end
