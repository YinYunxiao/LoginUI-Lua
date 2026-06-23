LuaObject:ChildClass("BasePanel")

-- UI面板基类

-- 依附物体
BasePanel.gameObject = nil

-- 字段定义
BasePanel.canvasGroup = nil
BasePanel.loadTime = 0.1
BasePanel.isShow = false
BasePanel.showCallback = nil
BasePanel.hideCallback = nil

-- 注册生命周期函数
function BasePanel:RegisterLifecycle()
    self._startHandler = function()
        self:Start()
    end
    self._updateHandler = function()
        self:Update()
    end

    EventBus.Instance:RegisterStart(self._startHandler)
    EventBus.Instance:RegisterUpdate(self._updateHandler)
end

-- 初始化CanvasGroup
function BasePanel:Start()
    self.canvasGroup = self.gameObject:GetComponent(typeof(CanvasGroup))
    if self.canvasGroup:IsNull() then
        self.canvasGroup = self.gameObject:AddComponent(typeof(CanvasGroup))
    end

    self:RegisterLifecycle()
    self:Init()
end

-- 更新（每帧调用）
function BasePanel:Update()
    if self.canvasGroup == nil or self.canvasGroup:IsNull() then
        return
    end

    if self.isShow then
        if self.canvasGroup.alpha < 1 then
            self.canvasGroup.alpha = self.canvasGroup.alpha + Time.deltaTime / self.loadTime
        end
    else
        if self.canvasGroup.alpha > 0 then
            self.canvasGroup.alpha = self.canvasGroup.alpha - Time.deltaTime / self.loadTime
        else
            if self.hideCallback then
                self.hideCallback()
            end
        end
    end
end

-- 初始化（子类可以覆盖）
function BasePanel:Init()
    -- 子类实现
end

-- 显示面板
function BasePanel:Show()
    self.isShow = true
end

--- 隐藏面板
---@param callback function
function BasePanel:Hide(callback)
    self.isShow = false
    self.hideCallback = callback
end

-- 销毁面板
function BasePanel:Dispose()
    EventBus.Instance:UnregisterStart(self._startHandler)
    EventBus.Instance:UnregisterUpdate(self._updateHandler)
end
