#define Develop

using System.IO;
using UnityEngine;
using XLua;

public class LuaManager : SingleBase<LuaManager>
{
    private LuaManager() { }

    private LuaEnv luaEnv;

    public LuaTable Global
    {
        get
        {
            if(luaEnv == null)
            {
                Init();
            }
            return luaEnv.Global;
        }
    }

    public void Init()
    {
        if (luaEnv == null)
            luaEnv = new LuaEnv();

#if Develop
        luaEnv.AddLoader((ref string fileName) =>
        {
            string path = Path.Combine(Application.dataPath, "Lua", fileName + ".lua");
            if (File.Exists(path))
                return File.ReadAllBytes(path);
            else
            {
                Debug.LogError("未读取到" + fileName + ".lua");
                return null;
            }
        });
#else
        luaEnv.AddLoader((ref string fileName) =>
        {
            TextAsset text = AssetBundleManager.Instance.LoadAsset<TextAsset>("lua", fileName + ".lua");
            if (text != null)
                return text.bytes;
            else
            {
                Debug.LogError("未读取到" + fileName + ".lua.txt");
                return null;
            }
        });
#endif
    }

    public void DoString(string chunk)
    {
        luaEnv.DoString(chunk);
    }

    public void DoLuaFile(string fileName)
    {
        luaEnv.DoString("require('" + fileName + "')");
    }

    public void Tick()
    {
        luaEnv.Tick();
    }

    public void Dispose()
    {
        luaEnv.Dispose();
        luaEnv = null;
    }
}
