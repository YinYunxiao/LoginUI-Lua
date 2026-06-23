-- Main.lua
-- 主入口文件
-- 加载基础类
require("Namespeace")
require("LuaObject")
require("SingleBase")

-- 加载管理器
require("JsonManager")
require("AccountManager")
require("ServerManager")
require("UIManager")
require("GameSetting")
require("AssetBundleManager")
require("LoginDataManager")

-- 加载数据模型
require("ServerInfo")

-- 加载UI基类
require("BasePanel")

-- 加载UI组件
require("LeftServerButton")
require("RightServerButton")

-- 加载UI面板
require("BackgroundPanel")
require("LoginPanel")
require("RegisterPanel")
require("ServerPanel")
require("ChangeServerPanel")
require("TipsPanel")

-- 显示背景面板
UIManager:Instance():ShowPanel("BackgroundPanel")

-- 显示登录面板
UIManager:Instance():ShowPanel("LoginPanel")
