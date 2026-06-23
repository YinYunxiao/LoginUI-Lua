SingleBase:ChildClass("AssetBundleManager")

-- AssetBundle管理器

-- 已加载的AssetBundle字典
AssetBundleManager.assetBundles = {}
-- AssetBundleManifest对象
AssetBundleManager.manifest = nil
-- AssetBundle路径（StreamingAssets）
AssetBundleManager.AssetBundlePath = Application.streamingAssetsPath
-- 主AssetBundle名称（根据平台）
AssetBundleManager.MainBundleName = "PC"

--- 加载指定名称的AssetBundle
---@param bundleName string AssetBundle名称
---@return AssetBundle 加载的AssetBundle对象
function AssetBundleManager:LoadAssetBundle(bundleName)
    -- 如果已加载，直接返回缓存的AssetBundle
    if self.assetBundles[bundleName] ~= nil then
        return self.assetBundles[bundleName]
    end

    -- 如果manifest未加载，先加载主AssetBundle
    if self.manifest == nil then
        self:LoadMainBundle()
    end

    -- 获取并加载所有依赖的AssetBundle
    local dependencies = self.manifest:GetAllDependencies(bundleName)
    for i = 0, dependencies.Length - 1 do
        self:LoadAssetBundle(dependencies[i])
    end

    -- 从文件加载AssetBundle
    local bundle = AssetBundle.LoadFromFile(Path.Combine(self.AssetBundlePath, bundleName))
    -- 存入字典缓存
    self.assetBundles[bundleName] = bundle
    return bundle
end

--- 加载AssetBundle中的资源
---@param bundleName string AssetBundle名称
---@param assetName string 资源名称
---@param assetType userdata 资源类型（typeof(CS.XXX)）
---@return Object 加载的资源对象
function AssetBundleManager:LoadAsset(bundleName, assetName, assetType)
    -- 如果AssetBundle已加载，直接从缓存加载资源
    if self.assetBundles[bundleName] ~= nil then
        return self.assetBundles[bundleName]:LoadAsset(assetName, assetType)
    end

    -- 如果manifest未加载，先加载主AssetBundle
    if self.manifest == nil then
        self:LoadMainBundle()
    end

    -- 获取并加载所有依赖的AssetBundle
    local dependencies = self.manifest:GetAllDependencies(bundleName)
    for i = 0, dependencies.Length - 1 do
        self:LoadAssetBundle(dependencies[i])
    end

    -- 从文件加载AssetBundle
    local bundle = AssetBundle.LoadFromFile(Path.Combine(self.AssetBundlePath, bundleName))
    -- 存入字典缓存
    self.assetBundles[bundleName] = bundle
    -- 从AssetBundle中加载资源并返回
    return bundle:LoadAsset(assetName, assetType)
end

--- 卸载指定的AssetBundle
---@param bundleName string AssetBundle名称
---@param unloadAllLoadedObjects boolean 是否卸载所有已加载的对象
function AssetBundleManager:UnloadAssetBundle(bundleName, unloadAllLoadedObjects)
    -- 检查AssetBundle是否已加载
    if self.assetBundles[bundleName] ~= nil then
        -- 卸载AssetBundle
        self.assetBundles[bundleName]:Unload(unloadAllLoadedObjects)
        -- 从字典中移除
        self.assetBundles[bundleName] = nil
    end
end

--- 卸载所有AssetBundle
---@param unloadAllObjects boolean 是否卸载所有已加载的对象
function AssetBundleManager:UnloadAllAssetBundle(unloadAllObjects)
    -- 卸载所有AssetBundle
    AssetBundle.UnloadAllAssetBundles(unloadAllObjects)
    -- 清空字典
    self.assetBundles = {}
end

--- 加载主AssetBundle（包含Manifest信息）
function AssetBundleManager:LoadMainBundle()
    -- 加载主AssetBundle
    local mainBundle = AssetBundle.LoadFromFile(Path.Combine(self.AssetBundlePath, self.MainBundleName))
    -- 从主AssetBundle中加载AssetBundleManifest
    self.manifest = mainBundle:LoadAsset("AssetBundleManifest", typeof(AssetBundleManifest))
end

