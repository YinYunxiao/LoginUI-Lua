BasePanel:ChildClass("ServerPanel")

-- 服务器面板

-- UI组件引用
ServerPanel.backButton = nil
ServerPanel.serverIdText = nil
ServerPanel.serverNameText = nil
ServerPanel.changeServerButton = nil
ServerPanel.confirmButton = nil

function ServerPanel:Init()
    local transform = self.canvasGroup.gameObject.transform
    self.backButton = transform:Find("BackButton"):GetComponent(typeof(Button))
    self.serverIdText = transform:Find("ServerField/ServerIdText"):GetComponent(typeof(Text))
    self.serverNameText = transform:Find("ServerField/ServerNameText"):GetComponent(typeof(Text))
    self.changeServerButton = transform:Find("ServerField/ChangeServerButton"):GetComponent(typeof(Button))
    self.confirmButton = transform:Find("ConfirmButton"):GetComponent(typeof(Button))

    -- 绑定事件
    self:BindEvents()
end

function ServerPanel:BindEvents()
    -- 返回按钮点击事件
    self.backButton.onClick:AddListener(function()
        LoginDataManager:Instance().canAutoLogin = false
        LoginDataManager:Instance():Save()
        UIManager:Instance():HidePanel("ServerPanel")
        UIManager:Instance():ShowPanel("LoginPanel")
    end)

    -- 切换服务器按钮点击事件
    self.changeServerButton.onClick:AddListener(function()
        UIManager:Instance():HidePanel("ServerPanel")
        UIManager:Instance():ShowPanel("ChangeServerPanel")
    end)

    -- 确认按钮点击事件
    self.confirmButton.onClick:AddListener(function()
        UIManager:Instance():HidePanel("ServerPanel")
        UIManager:Instance():HidePanel("BackgroundPanel")
    end)
end

function ServerPanel:Show()
    self.base.Show(self)
    LoginDataManager:Instance():Load()
    -- 如果服务器ID为0，获取最新服务器
    if LoginDataManager:Instance().serverId == 0 then
        LoginDataManager:Instance().serverId = ServerManager:Instance():GetNewestServer()
        LoginDataManager:Instance().serverName = ServerManager:Instance():GetServerInfo(
                                                     LoginDataManager:Instance().serverId).name
        LoginDataManager:Instance():Save()
    end

    -- 更新UI显示
    self.serverIdText.text = tostring(LoginDataManager:Instance().serverId)
    self.serverNameText.text = LoginDataManager:Instance().serverName
end
