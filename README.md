# 基于 XLua 的游戏登录页面

<p align="center">
  <img src="https://img.shields.io/badge/Unity-2022.3.62f3c1-blue?logo=unity" alt="Unity">
  <img src="https://img.shields.io/badge/XLua-2.1.16-green" alt="XLua">
  <img src="https://img.shields.io/badge/UGUI-1.0.0-purple" alt="UGUI">
</p>



## 一、项目简介

本项目是一个基于 **Unity UGUI** 的游戏登录系统 Demo，使用 **XLua**（腾讯开源的 Unity Lua 解决方案）驱动全部 UI 逻辑。实现了一套完整的游戏登录流程，包括账号注册、登录（支持记住密码 / 自动登录）、服务器选择（带状态指示）、以及基于 JSON 的数据持久化。

项目重点展示了如何用 **Lua 脚本替代 C# 来编写 UI 逻辑**，构建一套轻量级的 UGUI UI 框架。

---

## 二、功能特性

- **账号系统** — 登录 / 注册 / 记住密码 / 自动登录
- **服务器选择** — 26 个预设服务器，两栏式浏览器（分页按钮 + 服务器列表），4 种状态指示（流畅/繁忙/火爆/维护），新服标签
- **数据持久化** — 基于手写 JSON 解析器的本地存储，自动保存登录状态、账号信息、服务器列表、游戏设置
- **淡入淡出动画** — 所有面板均支持 CanvasGroup 渐变过渡动画
- **Lua OOP 体系** — 完整的 Lua 类/继承/单例模式实现
- **AssetBundle 加载** — 双端（C# + Lua）AssetBundle 加载方案，支持开发/发布双模式

---

## 三、界面预览

### 登录界面

<p align="center">
  <img src="docs/images/login.png" alt="登录界面" width="600"/>
</p>

> 用户名 / 密码输入框，记住密码和自动登录开关，登录 / 注册按钮，服务器选择入口。已勾选"记住密码"时支持自动登录。

---

### 注册界面

<p align="center">
  <img src="docs/images/register.png" alt="注册界面" width="600"/>
</p>

> 账号注册表单，包含用户名、密码输入及取消 / 确定按钮。支持重复用户名检测。

---

### 服务器选择界面

<p align="center">
  <img src="docs/images/server.png" alt="服务器选择界面" width="600"/>
</p>

> 当前选中服务器展示，带服务器状态图标。提供确认、返回、更换服务器按钮。

<p align="center">
  <img src="docs/images/server-changed.png" alt="更换服务器后" width="600"/>
</p>

> 更换服务器后，状态图标随之更新。

---

### 服务器列表界面

<p align="center">
  <img src="docs/images/change_server.png" alt="服务器列表界面" width="600"/>
</p>

> 两栏式服务器浏览器：左侧分页按钮（每页 10 个服务器区间，如 1-10、11-20、21-26），右侧服务器列表（显示 ID、名称、状态图标、新服标签）。底部显示上次登录服务器，支持 ScrollRect 滚动。维护中的服务器不可选择。

---

### 错误提示弹窗

<p align="center">
  <img src="docs/images/error.png" alt="错误提示弹窗" width="600"/>
</p>

> 统一的提示/错误弹窗（TipsPanel），用于显示用户名或密码错误等提示信息，带确认按钮。

---

## 四、项目结构

```
UGUI Lua Demo/
├── Assets/
│   ├── Scripts/                              # C# 框架层
│   │   ├── Main.cs                           # 入口：初始化 LuaManager，启动 Main.lua
│   │   ├── Base/
│   │   │   ├── SingleBase.cs                 # 通用单例基类（非 MonoBehaviour，反射构造）
│   │   │   ├── SingleBaseMono.cs             # MonoBehaviour 单例基类（DontDestroyOnLoad）
│   │   │   ├── EventBus.cs                   # 生命周期事件总线（Start/Update/FixedUpdate/LateUpdate）
│   │   │   └── ExtensionMethods.cs           # C# 扩展方法（IsNull）+ XLua Delegate 配置
│   │   └── Manager/
│   │       ├── LuaManager.cs                 # XLua 环境管理，自定义 Loader，文件/AB 双模式加载
│   │       └── AssetBundleManager.cs         # AssetBundle 加载器（依赖解析 + 缓存）
│   │
│   ├── Lua/                                  # Lua 脚本层（全部 UI + 游戏逻辑）
│   │   ├── Main.lua                          # Lua 入口：加载所有模块，显示 BackgroundPanel + LoginPanel
│   │   ├── Base/
│   │   │   ├── Namespeace.lua                # C# 命名空间别名映射（25 种 Unity 类型）
│   │   │   ├── LuaObject.lua                 # 根基类：new() 构造 + ChildClass() 继承
│   │   │   ├── SingleBase.lua                # Lua 单例模式（懒加载 Instance()）
│   │   │   └── LuaMonoBehavior.lua           # 预留 MonoBehaviour 桥接（暂为空）
│   │   ├── Manager/
│   │   │   ├── UIManager.lua                 # 面板生命周期管理：Show/Hide/Get
│   │   │   ├── LoginDataManager.lua          # 登录状态持久化（LoginData.json）
│   │   │   ├── AccountManager.lua            # 账号字典 CRUD（AccountDictionary.json）
│   │   │   ├── ServerManager.lua             # 服务器列表管理（ServerInfo.json）
│   │   │   ├── GameSetting.lua               # 通用游戏设置持久化（GameSetting.json）
│   │   │   ├── JsonManager.lua               # JSON 读写（persistentDataPath）
│   │   │   └── AssetBundleManager.lua        # Lua 端 AB 加载（镜像 C# 版本）
│   │   ├── Models/
│   │   │   └── ServerInfo.lua                # 服务器数据模型（id, name, state, isNew）
│   │   ├── Json/
│   │   │   └── LuaJson.lua                   # 手写 JSON 解析/序列化（零外部依赖，255 行）
│   │   └── UI/
│   │       ├── BasePanel.lua                 # UI 面板基类：淡入淡出动画 + 生命周期钩子
│   │       └── LoginUI/
│   │           ├── Panels/
│   │           │   ├── BackgroundPanel.lua   # 背景面板
│   │           │   ├── LoginPanel.lua        # 登录表单（记住密码/自动登录）
│   │           │   ├── RegisterPanel.lua     # 注册表单
│   │           │   ├── ServerPanel.lua       # 服务器确认面板
│   │           │   ├── ChangeServerPanel.lua # 服务器列表浏览器（两栏式）
│   │           │   └── TipsPanel.lua         # 统一提示/错误弹窗（替代原 ErrorPanel）
│   │           └── Components/
│   │               ├── LeftServerButton.lua  # 分页按钮组件（显示服务器区间）
│   │               └── RightServerButton.lua # 服务器按钮组件（ID/名称/状态/新服标签）
│   │
│   ├── Scenes/
│   │   └── LoginScene.unity                  # 主场景（Canvas + EventSystem）
│   │
│   ├── Resources/
│   │   ├── BK.jpg                            # 背景图
│   │   ├── LoginSpriteAtlas.spriteatlasv2    # UI 图集
│   │   ├── Fonts/
│   │   │   └── STHUPO.TTF                    # 书体中文字体
│   │   ├── Sprites/                          # UI 图片资源（~25 张）
│   │   │   ├── ui_DL_*.png                   # 登录相关（按钮、输入框、标题等）
│   │   │   ├── ui_TY_*.png                   # 通用组件（边框、开关、标题栏等）
│   │   │   └── bk.png                        # 背景 Sprite
│   │   └── UI/                               # 8 个 UI Prefab
│   │       ├── BackgroundPanel.prefab
│   │       ├── LoginPanel.prefab
│   │       ├── RegisterPanel.prefab
│   │       ├── ServerPanel.prefab
│   │       ├── ChangeServerPanel.prefab
│   │       ├── TipsPanel.prefab
│   │       └── Components/
│   │           ├── LeftButtonPrefab.prefab   # 分页按钮预制体
│   │           └── RightButtonPrefab.prefab  # 服务器按钮预制体
│   │
│   ├── Plugins/                              # XLua 原生库（多平台）
│   │   ├── x86_64/  x86/  arm64/  iOS/  WebGL/  Android/  WSA/  xlua.bundle/
│   │
│   └── XLua/                                 # XLua 框架完整源码
│       ├── Src/  Editor/  Gen/  Resources/
│
├── docs/
│   ├── images/                               # README 截图资源
│   └── initdata/
│       └── ServerInfo.json                   # 预设服务器数据（26 个服务器）
│
├── Packages/
│   └── manifest.json
│
└── ProjectSettings/
```

---

## 五、架构设计

### 整体架构

```
┌─────────────────────────────────────────────────────┐
│                    Unity Engine                       │
│  ┌─────────────────────────────────────────────────┐ │
│  │                C# 框架层                         │ │
│  │  Main.cs → LuaManager → EventBus                │ │
│  │  SingleBase / SingleBaseMono (单例)              │ │
│  │  AssetBundleManager (资源加载)                   │ │
│  │  ExtensionMethods (IsNull + Delegate 桥接)       │ │
│  └──────────────────────┬──────────────────────────┘ │
│                         │ XLua 桥接                   │
│  ┌──────────────────────▼──────────────────────────┐ │
│  │                Lua 逻辑层                        │ │
│  │                                                  │ │
│  │  ┌──────────┐  ┌──────────────┐  ┌───────────┐ │ │
│  │  │ UIManager│  │ Data Layer   │  │ JsonLayer │ │ │
│  │  │          │  │ LoginData    │  │ LuaJson   │ │ │
│  │  │ Show/    │  │ Account      │  │ JsonMgr   │ │ │
│  │  │ Hide/Get │  │ Server       │  │           │ │ │
│  │  │          │  │ GameSetting  │  │           │ │ │
│  │  └────┬─────┘  └──────────────┘  └───────────┘ │ │
│  │       │                                         │ │
│  │  ┌────▼─────────────────────────────────────┐   │ │
│  │  │            BasePanel (基类)               │   │ │
│  │  │  Init() → Show() → Hide(callback)        │   │ │
│  │  │  CanvasGroup 淡入淡出动画                 │   │ │
│  │  └────┬──────┬──────┬──────┬──────┬────────┘   │ │
│  │       │      │      │      │      │             │ │
│  │    Login  Register Server Change  Tips          │ │
│  │    Panel   Panel   Panel  Server  Panel         │ │
│  │                         Panel                   │ │
│  └─────────────────────────────────────────────────┘ │
└─────────────────────────────────────────────────────┘
```

### 面板生命周期

```
UIManager:ShowPanel(name)
    │
    ├── Resources.Load("UI/" .. name)    # 加载预制体
    ├── Instantiate(prefab, canvas)      # 实例化到 Canvas
    ├── panel:Init(go)                   # 初始化 UI 绑定（子类重写）
    ├── panel:Show()                     # 显示 + 淡入动画
    └── 存入 activePanels 字典

UIManager:HidePanel(name)
    │
    ├── panel:Hide(callback)             # 淡出动画
    ├── callback → Destroy(go)           # 销毁 GameObject
    └── 从 activePanels 字典移除
```

### Lua 继承体系

```
LuaObject                              # 根基类（new + ChildClass）
  │
  ├── SingleBase (单例)                # 懒加载 Instance()
  │   ├── UIManager                    # 面板管理
  │   ├── LoginDataManager             # 登录数据
  │   ├── AccountManager               # 账号管理
  │   ├── ServerManager                # 服务器管理
  │   └── GameSetting                  # 游戏设置
  │
  └── BasePanel                        # UI 面板基类
      ├── BackgroundPanel              # 背景
      ├── LoginPanel                   # 登录
      ├── RegisterPanel                # 注册
      ├── ServerPanel                  # 服务器确认
      ├── ChangeServerPanel            # 服务器列表
      └── TipsPanel                    # 统一提示弹窗
```

### 数据持久化

| 数据模块 | 存储文件 | 内容 |
|---------|---------|------|
| `LoginDataManager` | `LoginData.json` | 用户名、密码、记住密码、自动登录、选中服务器 |
| `AccountManager` | `AccountDictionary.json` | 用户名→密码字典 |
| `ServerManager` | `ServerInfo.json` | 服务器列表（26 个服务器） |
| `GameSetting` | `GameSetting.json` | 通用键值对设置 |

所有数据存储于 `Application.persistentDataPath`，使用手写 `LuaJson` 解析器（零外部依赖）。

---

## 六、核心模块说明

### LuaManager — XLua 环境管理

- 初始化 `LuaEnv`，注册自定义 Loader
- 根据 `#define Develop` 预编译宏切换加载模式：
  - **开发模式**：从文件系统直接读取 `.lua` 文件，支持热修改
  - **发布模式**：从 AssetBundle 加载 Lua 字节码，性能更优

### UIManager — 面板管理器

- `ShowPanel(name)` — 加载、实例化、初始化并显示面板
- `HidePanel(name)` — 淡出动画后销毁面板
- `GetPanel(name)` — 获取已激活面板实例
- 面板通过全局类名 `_G[panelName]` 查找对应的 Lua 类

### BasePanel — 面板基类

- `Init(go)` — 绑定 UI 元素（子类重写）
- `Show()` — 激活面板 + CanvasGroup alpha 淡入动画
- `Hide(callback)` — 淡出动画 + 回调销毁
- `Dispose()` — 清理资源
- 通过 `EventBus` 桥接 `Start` / `Update` 生命周期到 Lua

### ExtensionMethods — C#-Lua 桥接

- `IsNull()` 扩展方法 — 让 Lua 代码可以调用 `obj:IsNull()` 替代 `obj == null`
- `UnityAction<bool>` 委托注册 — 让 Lua 可以订阅 `Toggle.onValueChanged` 等事件

### LuaJson — JSON 解析器

- 零外部依赖，255 行纯 Lua 实现
- `json2lua(str)` — JSON 字符串 → Lua table
- `table2json(tbl)` — Lua table → JSON 字符串
- 支持：字符串、数字、布尔、null、数组、嵌套对象

