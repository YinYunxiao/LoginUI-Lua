BasePanel:ChildClass("LoginPanel")

LoginPanel.idField = nil
LoginPanel.passwordField = nil
LoginPanel.rememberPasswordToggle = nil
LoginPanel.autoLoginToggle = nil
LoginPanel.registerButton = nil
LoginPanel.loginButton = nil

function LoginPanel:Init()
    local transform = self.canvasGroup.gameObject.transform
    self.idField = transform:Find("IDField/IdField"):GetComponent(typeof(InputField))
    self.passwordField = transform:Find("PASSWORDField/PasswordField"):GetComponent(typeof(InputField))
    self.rememberPasswordToggle = transform:Find("RememberPasswordToggle"):GetComponent(typeof(Toggle))
    self.autoLoginToggle = transform:Find("AutoLoginToggle"):GetComponent(typeof(Toggle))
    self.registerButton = transform:Find("RegisterButton"):GetComponent(typeof(Button))
    self.loginButton = transform:Find("LoginButton"):GetComponent(typeof(Button))

    -- 绑定事件
    self:BindEvents()
end

function LoginPanel:BindEvents()
    -- 用户名输入框结束编辑事件
    self.idField.onEndEdit:AddListener(function(text)
        LoginDataManager:Instance().username = text
        LoginDataManager:Instance():Save()
    end)

    -- 密码输入框结束编辑事件
    self.passwordField.onEndEdit:AddListener(function(text)
        LoginDataManager:Instance().password = text
        LoginDataManager:Instance():Save()
    end)

    -- 记住密码开关事件
    self.rememberPasswordToggle.onValueChanged:AddListener(function(isOn)
        LoginDataManager:Instance().isRememberPassword = isOn
        if not isOn then
            -- 记住密码为false时, 自动登录一定为false
            self.autoLoginToggle.isOn = false
            LoginDataManager:Instance().isAutoLogin = false
            LoginDataManager:Instance().username = ""
            LoginDataManager:Instance().password = ""
        end
        LoginDataManager:Instance():Save()
    end)

    -- 自动登录开关事件
    self.autoLoginToggle.onValueChanged:AddListener(function(isOn)
        LoginDataManager:Instance().isAutoLogin = isOn
        if isOn then
            -- 自动登录为true时, 记住密码必须为true
            self.rememberPasswordToggle.isOn = true
            LoginDataManager:Instance().isRememberPassword = true
        end
        LoginDataManager:Instance():Save()
    end)

    -- 注册按钮点击事件
    self.registerButton.onClick:AddListener(function()
        LoginDataManager:Instance().isRememberPassword = false
        LoginDataManager:Instance().isAutoLogin = false
        LoginDataManager:Instance().username = ""
        LoginDataManager:Instance().password = ""
        UIManager:Instance():HidePanel("LoginPanel")
        UIManager:Instance():ShowPanel("RegisterPanel")
    end)

    -- 登录按钮点击事件
    self.loginButton.onClick:AddListener(function()
        self:Login()
    end)
end

function LoginPanel:Show()
    self.base.Show(self)
    LoginDataManager:Instance():Load()

    -- 面板显示时加载面板中的信息
    self.rememberPasswordToggle.isOn = LoginDataManager:Instance().isRememberPassword
    self.autoLoginToggle.isOn = LoginDataManager:Instance().isAutoLogin

    if self.rememberPasswordToggle.isOn then
        self.idField.text = LoginDataManager:Instance().username
        self.passwordField.text = LoginDataManager:Instance().password
    end

    if self.autoLoginToggle.isOn and LoginDataManager:Instance().canAutoLogin then
        self:Login()
    end

    LoginDataManager:Instance():Save()
end

function LoginPanel:Login()
    if self.idField.text == "" or self.passwordField.text == "" then
        UIManager:Instance():ShowPanel("TipsPanel"):ShowTips("用户名密码不能为空")
    else
        if LoginDataManager:Instance():Search() then
            LoginDataManager:Instance().canAutoLogin = true
            UIManager:Instance():HidePanel("LoginPanel")
            UIManager:Instance():ShowPanel("ServerPanel")
        else
            LoginDataManager:Instance().canAutoLogin = false
            UIManager:Instance():ShowPanel("TipsPanel"):ShowTips("登录失败，请检查用户名和密码")
        end
        LoginDataManager:Instance():Save()
    end

end
