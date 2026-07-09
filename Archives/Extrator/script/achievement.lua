local AchievementCfg = require("input.AchievementCfg")
local ItemCfg = require("input.ItemCfg")

local cjson = require("cjson")

os.execute("chcp 65001")

-- 成就属于哪个分类里面的，现阶段有养成(1)、收集(2)、玩家(4)、战斗(5)、关卡(3)、其他(6)。
local function ConvertType(typeId)
    if typeId == 1 then
        return '养成'
    elseif typeId == 2 then
        return '收集'
    elseif typeId == 3 then
        return '关卡'
    elseif typeId == 4 then
        return '玩家'
    elseif typeId == 5 then
        return '战斗'
    elseif typeId == 6 then
        return '其他'
    else
        return '错误'
    end
end

-- 转换是否是隐藏类型
local function ConvertHidenState(hideNum)
    if hideNum == 0 then
        return '普通'
    elseif hideNum == 1 then
        return '隐藏'
    else
        return '错误'
    end
end

-- 转换奖励字符串
local function ConvertRewardItemString(rewardTable)
    local itemTable = {}
    for value in pairs(rewardTable) do
        local item = {}
        item['name'] = ItemCfg[rewardTable[value][1]].name
        item['number'] = rewardTable[value][2]
        table.insert(itemTable, item)
    end
    return itemTable
end

-- 替换非法gbk字符
local function replaceGBKString(str)
    local newStr = string.gsub(str, '・', '·')
    newStr = string.gsub(newStr, 'Ⅰ', 'I')
    newStr = string.gsub(newStr, 'Ⅱ', 'II')
    newStr = string.gsub(newStr, 'Ⅲ', 'III')
    newStr = string.gsub(newStr, 'Ⅳ', 'IV')
    newStr = string.gsub(newStr, 'Ⅴ', 'V')
    newStr = string.gsub(newStr, 'Ⅵ', 'VI')
    newStr = string.gsub(newStr, 'Ⅶ', 'VII')
    newStr = string.gsub(newStr, 'Ⅷ', 'VIII')
    newStr = string.gsub(newStr, 'Ⅸ', 'IX')
    return newStr
end


for index, value in ipairs(AchievementCfg.all) do
    local achievementTable = {}
    print(index, cjson.encode(AchievementCfg[value]))
    achievementTable['id'] = AchievementCfg[value].id
    achievementTable['name'] = replaceGBKString(AchievementCfg[value].name)
    local desc = string.gsub(AchievementCfg[value].desc, '……', '......')
    achievementTable['desc'] = string.gsub(desc, '？', '?')
    achievementTable['type_id'] = ConvertType(AchievementCfg[value].type_id)
    achievementTable['is_hide'] = ConvertHidenState(AchievementCfg[value].is_hide)
    achievementTable['reward'] = ConvertRewardItemString(AchievementCfg[value].reward)

    local output = io.open("output/achievement/"..AchievementCfg[value].id..'.json', "w+")
    if output ~= nil then
        output:write(cjson.encode(achievementTable))
        output:close()
    end
end
-- 格式化
os.execute("python library/format.py output/achievement")