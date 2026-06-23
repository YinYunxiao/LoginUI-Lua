SingleBase:ChildClass("JsonManager")

--- 传入table储存到persistentDataPath
---@param dataTab table
---@param fileNameStr string
function JsonManager:Save(dataTab, fileNameStr)
    local path = Path.Combine(Application.persistentDataPath, fileNameStr)
    local luaJson = require("LuaJson")
    local jsonStr = luaJson.table2json(dataTab)
    File.WriteAllText(path, jsonStr)
end

--- 从persistentDataPath加载json文件
--- 返回table
---@param fileNameStr string
function JsonManager:Load(fileNameStr)
    local path = Path.Combine(Application.persistentDataPath, fileNameStr)
    if File.Exists(path) then
        local jsonStr = File.ReadAllText(path)
        local luaJson = require("LuaJson")
        local table = luaJson.json2lua(jsonStr)
        return table
    end
    return nil
end
