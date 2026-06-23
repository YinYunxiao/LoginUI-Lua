SingleBase:ChildClass("UIManager")

UIManager.panels = {}
UIManager.canvas = nil

function UIManager:new()
    local obj = self.base.new(self)
    obj.canvas = GameObject.Find("Canvas")
    Object.DontDestroyOnLoad(obj.canvas)
    return obj
end

--- 显示panelName对应的Panel, 存入字典, 返回Panel
---@param panelName string
function UIManager:ShowPanel(panelName)
    if self.panels[panelName] ~= nil then
        return self.panels[panelName]
    end

    local prefab = Resources.Load(Path.Combine("UI", panelName))
    local go = Object.Instantiate(prefab, self.canvas.transform, false)
    go.name = panelName

    -- 获取Lua类并创建实例
    local panelClass = _G[panelName]
    if panelClass then
        local panel = panelClass:new()
        panel.gameObject = go
        self.panels[panelName] = panel

        panel:Start()
        panel:Show()

        return panel
    end

    return nil
end

--- 隐藏Panel后删除对应挂载物体, 从字典中移除
---@param panelName string
function UIManager:HidePanel(panelName)
    local panel = self.panels[panelName]
    if panel ~= nil then
        panel:Hide(function()
            panel:Dispose()
            Object.Destroy(panel.gameObject)
            self.panels[panelName] = nil
        end)
    end
end

--- 从字典获取panelName对应的Panel
---@param panelName string
function UIManager:GetPanel(panelName)
    if self.panels[panelName] ~= nil then
        return self.panels[panelName]
    else
        return nil
    end
end
