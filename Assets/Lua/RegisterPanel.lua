BasePanel:ChildClass("RegisterPanel")

-- 注册面板

-- UI组件引用
RegisterPanel.idField = nil
RegisterPanel.passwordField = nil
RegisterPanel.cancelButton = nil
RegisterPanel.confirmButton = nil

function RegisterPanel:Init()
    local transform = self.canvasGroup.gameObject.transform
    self.idField = transform:Find("IDField/IdField"):GetComponent(typeof(InputField))
    self.passwordField = transform:Find("PASSWORDField/PasswordField"):GetComponent(typeof(InputField))
    self.cancelButton = transform:Find("CancelButton"):GetComponent(typeof(Button))
    self.confirmButton = transform:Find("ConfirmButton"):GetComponent(typeof(Button))

    -- 绑定事件
    self:BindEvents()
end

function RegisterPanel:BindEvents()
    -- 取消按钮点击事件
    self.cancelButton.onClick:AddListener(function()
        UIManager:Instance():HidePanel("RegisterPanel")
        UIManager:Instance():ShowPanel("LoginPanel")
    end)

    -- 确认按钮点击事件
    self.confirmButton.onClick:AddListener(function()
        if self.idField.text == "" or self.passwordField.text == "" then
            UIManager:Instance():ShowPanel("TipsPanel"):ShowTips("用户名密码不能为空")
        else
            if not AccountManager:Instance():HasUsername(self.idField.text) then
                -- 用户名不存在，可以注册
                AccountManager:Instance():Add(self.idField.text, self.passwordField.text)
                UIManager:Instance():HidePanel("RegisterPanel")
                UIManager:Instance():ShowPanel("LoginPanel")
            else
                -- 用户名已存在，显示提示
                UIManager:Instance():ShowPanel("TipsPanel"):ShowTips("用户名已存在")
            end
        end
    end)
end
