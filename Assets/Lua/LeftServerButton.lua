LuaObject:ChildClass("LeftServerButton")

-- 左侧服务器按钮组件

-- GameObject引用
LeftServerButton.gameObject = nil

-- UI组件引用
LeftServerButton.button = nil
LeftServerButton.lowerText = nil
LeftServerButton.upperText = nil

--- 初始化组件
---@param lower number 下限数值
---@param upper number 上限数值
---@param callback function 点击回调函数
function LeftServerButton:Init(lower, upper, callback)
    local transform = self.gameObject.transform
    self.button = self.gameObject:GetComponent(typeof(Button))
    self.lowerText = transform:Find("LowerText"):GetComponent(typeof(Text))
    self.upperText = transform:Find("UpperText"):GetComponent(typeof(Text))

    -- 设置文本
    self.lowerText.text = tostring(lower)
    self.upperText.text = tostring(upper)

    -- 绑定点击事件
    self.button.onClick:AddListener(function()
        callback()
    end)
end
