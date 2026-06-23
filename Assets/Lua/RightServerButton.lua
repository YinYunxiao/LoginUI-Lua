LuaObject:ChildClass("RightServerButton")

-- 右侧服务器按钮组件

-- GameObject引用
RightServerButton.gameObject = nil

-- UI组件引用
RightServerButton.button = nil
RightServerButton.serverIdText = nil
RightServerButton.serverNameText = nil
RightServerButton.newTagImage = nil
RightServerButton.serverStateImage = nil
RightServerButton.stateImages = {}

--- 初始化组件
---@param serverId number 服务器ID
function RightServerButton:Init(serverId)
    -- 物体初始化
    local transform = self.gameObject.transform
    self.button = self.gameObject:GetComponent(typeof(Button))
    self.serverIdText = transform:Find("ServerIdText"):GetComponent(typeof(Text))
    self.serverNameText = transform:Find("ServerNameText"):GetComponent(typeof(Text))
    self.newTagImage = transform:Find("NewTagImage"):GetComponent(typeof(Image))
    self.serverStateImage = transform:Find("ServerStateImage"):GetComponent(typeof(Image))

    -- 加载服务器状态图片
    self:LoadStateImages()

    -- 获取服务器信息
    local serverInfo = ServerManager:Instance():GetServerInfo(serverId)

    -- 设置服务器ID和名称
    self.serverIdText.text = tostring(serverInfo.id)
    self.serverNameText.text = serverInfo.name

    -- 设置新服务器标签
    if serverInfo.isNew then
        self.newTagImage.gameObject:SetActive(true)
    else
        self.newTagImage.gameObject:SetActive(false)
    end

    -- 设置服务器状态图片
    if serverInfo.state == 0 then
        self.serverStateImage.gameObject:SetActive(false)
    else
        self.serverStateImage.sprite = self.stateImages[serverInfo.state]
        self.serverStateImage.gameObject:SetActive(true)
    end

    -- 绑定点击事件
    self.button.onClick:AddListener(function()
        -- 如果服务器状态不是4（维护中），可以选择该服务器
        if serverInfo.state ~= 4 then
            LoginDataManager:Instance().serverId = serverInfo.id
            LoginDataManager:Instance().serverName = serverInfo.name
            LoginDataManager:Instance():Save()
            UIManager:Instance():HidePanel("ChangeServerPanel")
            UIManager:Instance():ShowPanel("ServerPanel")
        end
    end)
end

--- 加载服务器状态图片
function RightServerButton:LoadStateImages()
    -- 服务器状态图片：
    -- 1: 流畅 (ui_DL_liuchang_01)
    -- 2: 繁忙 (ui_DL_fanmang_01)
    -- 3: 火爆 (ui_DL_huobao_01)
    -- 4: 维护 (ui_DL_weihu_01)
    self.stateImages = {Resources.Load("Sprites/ui_DL_liuchang_01", typeof(CS.UnityEngine.Sprite)),
                        Resources.Load("Sprites/ui_DL_fanmang_01", typeof(CS.UnityEngine.Sprite)),
                        Resources.Load("Sprites/ui_DL_huobao_01", typeof(CS.UnityEngine.Sprite)),
                        Resources.Load("Sprites/ui_DL_weihu_01", typeof(CS.UnityEngine.Sprite))}
end
