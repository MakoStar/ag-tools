local cjson = require("cjson")

local EquipCfg = require("input.EquipCfg")
local EquipEffectCfg = require("input.EquipEffectCfg")
local EquipSkillCfg = require("input.EquipSkillCfg")
local EquipSuitCfg = require("input.EquipSuitCfg")
local DescriptionCfg = require("input.DescriptionCfg")

-- 解决控制台中文乱码
os.execute("chcp 65001")
print('==========执行：提取刻印信息.lua 开始！==========')
for i,v in ipairs(EquipSuitCfg.all) do
    local infoTable = {}
    print('刻印：  ['..EquipSuitCfg[v].name..']')
    infoTable['id'] = EquipSuitCfg[v].id
    infoTable['name'] = EquipSuitCfg[v].name
    infoTable['desc'] = EquipSuitCfg[v].desc
    infoTable['effect'] = DescriptionCfg[EquipEffectCfg[EquipSuitCfg[v]['suit_effect'][1]]['desc'][1]]['description']
    infoTable['params'] = DescriptionCfg[EquipEffectCfg[EquipSuitCfg[v]['suit_effect'][1]]['desc'][1]]['param']
    infoTable['skills'] = {}
    infoTable['skills']['fourStarSkill1'] = {}
    infoTable['skills']['fiveStarSkill1'] = {}
    infoTable['skills']['fiveStarSkill2'] = {}
    for index, value in ipairs(EquipCfg.get_id_list_by_suit[EquipSuitCfg[v]['suit']]) do
        if EquipCfg[value]['starlevel'] == 4 and EquipCfg[value]['race'] == 0 then
            table.insert(infoTable['skills']['fourStarSkill1'], EquipSkillCfg[EquipCfg[value]['effect'][1][1]]['name'])
        elseif EquipCfg[value]['starlevel'] == 5 and EquipCfg[value]['race'] == 0 then
            table.insert(infoTable['skills']['fiveStarSkill1'], EquipSkillCfg[EquipCfg[value]['effect'][1][1]]['name'])
            table.insert(infoTable['skills']['fiveStarSkill2'], EquipSkillCfg[EquipCfg[value]['effect'][2][1]]['name'])
        end
        
    end
    -- CollectMonsterCfg[v]
    local output = io.open("output/equip/" .. EquipSuitCfg[v].id .. ".json", "w+")
    if output ~= nil then
        output:write(cjson.encode(infoTable))
        output:close()
    end
end
-- 格式化json文件
os.execute("python ./library/format.py output/equip")
print('==========执行：提取刻印信息.lua 结束！==========')