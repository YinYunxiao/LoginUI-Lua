using System.Collections.Generic;
using System.IO;
using UnityEngine;

public class AssetBundleManager : SingleBase<AssetBundleManager>
{
    private Dictionary<string, AssetBundle> assetBundles = new Dictionary<string, AssetBundle>();
    private AssetBundleManifest manifest;

    private string AssetBundlePath
    {
        get
        {
            return Application.streamingAssetsPath;
        }
    }
    private string MainBundleName
    {
        get
        {
#if IOS
            return "IOS";
#elif Android
            return "Android";
#else
            return "PC";
#endif
        }
    }


    public AssetBundle LoadAssetBundle(string bundleName)
    {
        if (assetBundles.ContainsKey(bundleName))
            return assetBundles[bundleName];

        if (manifest == null)
            LoadMainBundle();

        string[] dependencies = manifest.GetAllDependencies(bundleName);
        foreach (string dependency in dependencies)
            LoadAssetBundle(dependency);

        AssetBundle bundle = AssetBundle.LoadFromFile(Path.Combine(AssetBundlePath, bundleName));
        assetBundles.Add(bundleName, bundle);
        return bundle;
    }

    public T LoadAsset<T>(string bundleName, string assetName) where T : Object
    {
        if (assetBundles.ContainsKey(bundleName))
            return assetBundles[bundleName].LoadAsset<T>(assetName);

        if (manifest == null)
            LoadMainBundle();

        string[] dependencies = manifest.GetAllDependencies(bundleName);
        foreach (string dependency in dependencies)
            LoadAssetBundle(dependency);

        AssetBundle bundle = AssetBundle.LoadFromFile(Path.Combine(AssetBundlePath, bundleName));
        assetBundles.Add(bundleName, bundle);
        return bundle.LoadAsset<T>(assetName);
    }

    public void UnloadAssetBundle(string bundleName, bool unloadAllLoadedObjects)
    {
        if (assetBundles.ContainsKey(bundleName))
        {
            assetBundles[bundleName].Unload(unloadAllLoadedObjects);
            assetBundles.Remove(bundleName);
        }
    }

    public void UnloadAllAssetBundle(bool unloadAllObjects)
    {
        AssetBundle.UnloadAllAssetBundles(unloadAllObjects);
        assetBundles.Clear();
    }

    private void LoadMainBundle()
    {
        AssetBundle mainBundle = AssetBundle.LoadFromFile(Path.Combine(AssetBundlePath, MainBundleName));
        manifest = mainBundle.LoadAsset<AssetBundleManifest>("AssetBundleManifest");
    }

}
