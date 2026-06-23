BasePanel:ChildClass("ChangeServerPanel")

-- 左侧滚动区域
ChangeServerPanel.leftScrollRect = nil
ChangeServerPanel.leftButtonPrefab = nil
ChangeServerPanel.leftButtons = {}

-- 上次登录服务器信息
ChangeServerPanel.lastServerButton = nil
ChangeServerPanel.lastServerIdText = nil
ChangeServerPanel.lastServerNameText = nil
ChangeServerPanel.lastServerStateImage = nil
ChangeServerPanel.stateImages = {}

-- 文本显示
ChangeServerPanel.lowerText = nil
ChangeServerPanel.upperText = nil

-- 右侧滚动区域
ChangeServerPanel.rightScrollRect = nil
ChangeServerPanel.rightButtons = {}

function ChangeServerPanel:Init()
    local transform = self.canvasGroup.gameObject.transform

    -- 初始化变量
    self.leftScrollRect = transform:Find("Background/LeftPanel/LeftScrollRect"):GetComponent(typeof(ScrollRect))
    self.leftButtonPrefab = Resources.Load("UI/Components/LeftButtonPrefab", typeof(GameObject))

    self.lastServerButton = transform:Find("Background/RightPanel/BackImage/LastServerButton"):GetComponent(typeof(
        Button))
    self.lastServerIdText = transform:Find("Background/RightPanel/BackImage/LastServerButton/LastServerIdText")
        :GetComponent(typeof(Text))
    self.lastServerNameText = transform:Find("Background/RightPanel/BackImage/LastServerButton/LastServerNameText")
        :GetComponent(typeof(Text))
    self.lastServerStateImage = transform:Find("Background/RightPanel/BackImage/LastServerButton/LastServerStateImage")
        :GetComponent(typeof(Image))
    self.stateImages = {Resources.Load("Sprites/ui_DL_liuchang_01", typeof(Sprite)),
                        Resources.Load("Sprites/ui_DL_fanmang_01", typeof(Sprite)),
                        Resources.Load("Sprites/ui_DL_huobao_01", typeof(Sprite)),
                        Resources.Load("Sprites/ui_DL_weihu_01", typeof(Sprite))}

    self.lowerText = transform:Find("Background/RightPanel/BackImage/TextBack/LowerText"):GetComponent(typeof(Text))
    self.upperText = transform:Find("Background/RightPanel/BackImage/TextBack/UpperText"):GetComponent(typeof(Text))

    self.rightScrollRect = transform:Find("Background/RightPanel/BackImage/RightScrollRect"):GetComponent(typeof(
        ScrollRect))

    -- 绑定事件
    self.lastServerButton.onClick:AddListener(function()
        UIManager:Instance():HidePanel("ChangeServerPanel")
    end)
end

function ChangeServerPanel:Show()
    self.base.Show(self)

    -- 获取右侧滚动区域下的子物体，创建RightServerButton对象
    self.rightButtons = {}
    local childCount = self.rightScrollRect.content.childCount
    for i = 1, childCount do
        local rightButton = RightServerButton:new()
        rightButton.gameObject = self.rightScrollRect.content:GetChild(i - 1).gameObject
        self.rightButtons[i] = rightButton
    end

    -- 显示上次登录服务器信息
    self.lastServerIdText.text = tostring(LoginDataManager:Instance().serverId)
    self.lastServerNameText.text = LoginDataManager:Instance().serverName

    -- 设置上次登录服务器状态图片
    local lastServerInfo = ServerManager:Instance():GetServerInfo(LoginDataManager:Instance().serverId)
    if lastServerInfo.state == 0 then
        self.lastServerStateImage.gameObject:SetActive(false)
    else
        self.lastServerStateImage.sprite = self.stateImages[lastServerInfo.state]
        self.lastServerStateImage.gameObject:SetActive(true)
    end

    -- 动态创建左侧按钮（每10个服务器一个按钮）
    local serverCount = #ServerManager:Instance().servers
    for i = 1, serverCount, 10 do
        local j = i
        local k = math.min(i + 9, serverCount)
        local leftButtonObj = Object.Instantiate(self.leftButtonPrefab, self.leftScrollRect.content, false)
        local leftButton = LeftServerButton:new()
        leftButton.gameObject = leftButtonObj

        if i + 10 < serverCount then
            leftButton:Init(j, k, function()
                self:FreshRightButton(j, k)
            end)
        elseif i ~= serverCount then
            leftButton:Init(j, serverCount, function()
                self:FreshRightButton(j, serverCount)
            end)
        end
    end

    -- 显示服务器列表
    if serverCount > 10 then
        self:FreshRightButton(1, 10)
    else
        self:FreshRightButton(1, serverCount)
    end
end

function ChangeServerPanel:FreshRightButton(lower, upper)
    self.lowerText.text = tostring(lower)
    self.upperText.text = tostring(upper)

    local j = 0
    for i = lower, upper do
        j = j + 1
        self.rightButtons[j].gameObject:SetActive(true)
        self.rightButtons[j]:Init(i)
    end
    -- 隐藏多余的按钮
    for j = j + 1, #self.rightButtons do
        self.rightButtons[j].gameObject:SetActive(false)
    end
end
