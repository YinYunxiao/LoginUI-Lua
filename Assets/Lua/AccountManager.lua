SingleBase:ChildClass("AccountManager")

-- 账户字典实例
AccountManager.accountDictionary = {}

-- 保存账户数据
function AccountManager:Save()
    JsonManager:Instance():Save(self.accountDictionary, "AccountDictionary.json")
end

-- 加载账户数据
function AccountManager:Load()
    local data = JsonManager:Instance():Load("AccountDictionary.json")
    if data then
        self.accountDictionary = data
    end
end

-- 添加账户
function AccountManager:Add(username, password)
    self.accountDictionary[username] = password
    self:Save()
end

-- 检查用户名是否存在
function AccountManager:HasUsername(username)
    self:Load()
    return self.accountDictionary[username] ~= nil
end

-- 搜索账户
function AccountManager:Search(username, password)
    self:Load()
    return self.accountDictionary[username] == password
end
