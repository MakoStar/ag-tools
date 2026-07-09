local cjson = require("cjson")
local EquipSkillCfg = require("input.EquipSkillCfg")

-- 解决控制台中文乱码
os.execute("chcp 65001")

if EquipSkillCfg ~= nil then
    print('==========执行：提取刻印技能.lua 开始！==========')
    local skillsTable = {}
    for key,value in pairs(EquipSkillCfg.get_id_list_by_skill_type) do
        -- key = 0 刻印技能
        if key == 0 or key == '0' then
            skillsTable['刻印技能'] = {}
            for i,v in pairs(value) do
            print('刻印技能：  ['..EquipSkillCfg[v]['name']..']')
                local t = {}
                t['id'] = EquipSkillCfg[v]['id']
                t['name'] = EquipSkillCfg[v]['name']
                t['skill_value'] = {}
                for num = 1, EquipSkillCfg[v]['lvmax'], 1 do
                    if EquipSkillCfg[v]['percent'] == 1000 then
                        table.insert(t['skill_value'], tostring(EquipSkillCfg[v]['upgrade'] / EquipSkillCfg[v]['percent'] * num)..'s')
                    else
                        table.insert(t['skill_value'], tostring(EquipSkillCfg[v]['upgrade'] / EquipSkillCfg[v]['percent'] * num)..'%')
                    end
                end
                t['desc'] = EquipSkillCfg[v]['desc_no_value']
                table.insert(skillsTable['刻印技能'], t)
            end
        elseif key == 1 or key == '1' then
            skillsTable['刻印跃迁技能'] = {}
            for i,v in pairs(value) do
                print('刻印跃迁技能：  ['..EquipSkillCfg[v]['name']..']')
                local t = {}
                t['id'] = EquipSkillCfg[v]['id']
                t['name'] = EquipSkillCfg[v]['name']
                t['skill_value'] = {}
                for num = 1, EquipSkillCfg[v]['lvmax'], 1 do
                    if EquipSkillCfg[v]['percent'] == 1 then
                        table.insert(t['skill_value'], tostring(EquipSkillCfg[v]['upgrade'] / EquipSkillCfg[v]['percent'] * num))
                    else
                        table.insert(t['skill_value'], tostring(EquipSkillCfg[v]['upgrade'] / EquipSkillCfg[v]['percent'] * num)..'%')
                    end
                end
                --t['effect'] = string.format(EquipSkillCfg[v]['desc'],'修正者', '$1$')
                t['effect'] = string.format(EquipSkillCfg[v]['desc'],'$1$')
                t['desc'] = EquipSkillCfg[v]['desc_no_value']
                table.insert(skillsTable['刻印跃迁技能'], t)
            end
        end
    end

    local output = io.open("output/equipSkills/all.json", "w+")
    if output ~= nil then
        output:write(cjson.encode(skillsTable))
        output:close()
    end
    os.execute("python ./library/format.py output/equipSkills")
    print('==========执行：提取刻印技能.lua 结束！==========')
else
    print('no file EquipSkillCfg')
end