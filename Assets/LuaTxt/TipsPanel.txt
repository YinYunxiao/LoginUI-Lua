BasePanel:ChildClass("TipsPanel")

-- 通用提示面板（替代TipsPanel和ErrorPanel）

-- UI组件引用
TipsPanel.confirmButton = nil
TipsPanel.tipsText = nil

function TipsPanel:Init()
    local transform = self.canvasGroup.gameObject.transform
    self.confirmButton = transform:Find("TipsBack/ConfirmButton"):GetComponent(typeof(Button))
    self.tipsText = transform:Find("TipsBack/Text"):GetComponent(typeof(Text))

    -- 绑定事件
    self:BindEvents()
end

function TipsPanel:BindEvents()
    -- 确认按钮点击事件
    self.confirmButton.onClick:AddListener(function()
        UIManager:Instance():HidePanel("TipsPanel")
    end)
end

--- 显示提示信息
---@param message string 提示内容
function TipsPanel:ShowTips(message)
    if self.tipsText then
        self.tipsText.text = message
    end
    self:Show()
end
