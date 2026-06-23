using XLua;

[LuaCallCSharp]
public static class ExtensionMethods
{
    public static bool IsNull(this UnityEngine.Object obj)
    {
        return obj == null;
    }
}
