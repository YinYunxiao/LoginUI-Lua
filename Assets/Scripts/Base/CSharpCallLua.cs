using System;
using System.Collections.Generic;
using UnityEngine.Events;
using XLua;

public static class CSharpCallLua
{
    [CSharpCallLua]
    public static List<Type> cSharpCallLua = new List<Type>
    {
        typeof(UnityAction<bool>)
    };
}