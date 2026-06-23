using System.IO;
using System.Collections.Generic;
using UnityEditor;
using UnityEngine;

public class LuaBundleBuilder : Editor
{
    [MenuItem("XLua/BuildLuaAB")]
    public static void CopyLuaToTxt()
    {
        // 得到所有lua文件的路径
        string sourcePath = Path.Combine(Application.dataPath, "Lua");
        if (!Directory.Exists(sourcePath))
            return;

        string[] strs = Directory.GetFiles(sourcePath, "*.lua", SearchOption.AllDirectories);

        // 将Lua文件拷贝到一个新的文件夹中
        string targetPath = Path.Combine(Application.dataPath, "LuaTxt");
        // 清空目标文件夹
        if (Directory.Exists(targetPath))
            Directory.Delete(targetPath, true);
        Directory.CreateDirectory(targetPath);

        List<string> newFiles = new List<string>();
        string fileName;
        for (int i = 0; i < strs.Length; ++i)
        {
            // 得到新的文件路径用于拷贝
            string rawFileName = Path.GetFileName(strs[i]);        // "Main.lua"
            string newFileName = Path.GetFileNameWithoutExtension(strs[i]) + ".txt";  // "Main.txt"
            fileName = Path.Combine(targetPath, newFileName);

            newFiles.Add(fileName);
            File.Copy(strs[i], fileName, true);
        }

        AssetDatabase.Refresh();

        // 设置打包
        for (int i = 0; i < newFiles.Count; i++)
        {
            AssetImporter importer = AssetImporter.GetAtPath(newFiles[i].Substring(newFiles[i].IndexOf("Assets")));
            if (importer != null)
                importer.assetBundleName = "lua";
        }
    }
}
