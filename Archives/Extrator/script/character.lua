local _cjson = require("cjson")


local HeroCfg = require("input.HeroCfg")
local HeroSkillCfg = require("input.HeroSkillCfg")
local HeroAstrolabeCfg = require("input.HeroAstrolabeCfg")
local HeroRecordCfg = require("input.HeroRecordCfg")
local HeroStarCfg = require("input.HeroStarCfg")
local HeroStarSkillCfg = require("input.HeroStarSkillCfg")
local HeroStarUpTemplateCfg = require("input.HeroStarUpTemplateCfg")

local ItemCfg = require("input.ItemCfg")
local DrawItemCfg = require("input.DrawItemCfg")

local SkillElementCfg = require("input.SkillElementCfg")
local CharactorParamCfg = require("input.CharactorParamCfg")
local DescriptionCfg = require("input.DescriptionCfg")
local AstrolabeEffectCfg = require("input.AstrolabeEffectCfg")
local ComboSkillCfg = require("input.ComboSkillCfg")
local WeaponServantCfg = require("input.WeaponServantCfg")
local WeaponEffectCfg = require("input.WeaponEffectCfg")
local PublicSkillCfg = require("input.PublicSkillCfg")
local SkillSubTypeCfg = require("input.SkillSubTypeCfg")
local DrawPoolCfg = require("input.DrawPoolCfg")
-- local DrawInfoCfg = require("input.DrawInfoCfg")

local SkinCfg = require("input.SkinCfg")
local EquipSuitCfg = require("input.EquipSuitCfg")
local EquipCfg = require("input.EquipCfg")
local EquipRecommendCfg = require("input.EquipRecommendCfg")
local PublicAttrCfg = require("input.PublicAttrCfg")

local HeroTable = {}
local cjson = _cjson.new()

-- 控制台乱码
os.execute("chcp 65001")

-- HeroTable:New()
function HeroTable:New(HeroId)
    self.slot0 = {}
    self.hero_id = HeroId

    if HeroId ~= nil and HeroCfg[HeroId] ~= nil then
        self:Init()
    else
        print("The ID:[" .. HeroId .. "] is not queried")
    end
    return self.slot0
end

-- HeroTable:Init()
function HeroTable:Init()
    if self.slot0.name == nil and HeroCfg[self.hero_id] ~= nil then
        -- Name
        self.slot0.name = self:GetHeroName()
        -- Rare
        self.slot0.rare = self:GetHeroRare()
        -- weapon_name
        self.slot0.weapon_name = self:GetWeaponName()
        -- race
        self.slot0.race = self:GetHeroRace()
        -- hero_dorm_skill
        self.slot0.hero_dorm_skill = self:GetHeroDormSkill()
        -- unlock_star
        self.slot0.unlock_star = self:GetHeroUnlockStar()
        -- star_up_skill_template
        self.slot0.star_up_skill_template = self:GetHeroStarUpSkillTemplate()
        -- hero_desc
        self.slot0.hero_desc = self:GetHeroDesc()
        -- private
        self.slot0.private = self:GetHeroPrivate()
        -- weapon_desc
        self.slot0.weapon_desc = self:GetHeroWeaponDesc()
        -- id
        self.slot0.id = self:GetHeroId()
        -- pool_data
        self.slot0.pool_data = self:GetHeroPoolData()
        -- EnergyType
        self.slot0.energy_type = self:GetHeroEnergyType()
        -- RangeType
        self.slot0.range_type = self:GetHeroRangeType()
        -- prefix
        self.slot0.prefix = self:GetHeroPrefix()
        -- suffix
        self.slot0.suffix = self:GetHeroSuffix()
        -- skills
        self.slot0.skills = self:GetHeroSkills()
        -- astrolabe
        self.slot0.astrolabe = self:GetHeroAstrolabe()
        -- recommend_combo
        self.slot0.recommend_combo = self:GetHeroRecommendCombo()
        -- comboskills
        self.slot0.comboskills = self:GetHeroComboSkills()
        -- servant
        self.slot0.servant = self:GetHeroServant()
        -- HeroRecordCfg
        self.slot0.hero_record = self:GetHeroRecord()
        -- heroSkine
        self.slot0.skins = self:GetHeroSkins()
        -- Equip
        self.slot0.Equip = self:GetHeroEquip()
        -- HeroSurpass
        self.slot0.hero_surpass = self:GetHeroSurpass()
    end
end

-- HeroTable:GetHeroName()
function HeroTable:GetHeroName()
    return HeroCfg[self.hero_id].name .. "·" .. HeroCfg[self.hero_id].suffix
end

-- HeroTable:GetHeroRare()
function HeroTable:GetHeroRare()
    local HeroRare = HeroCfg[self.hero_id].rare
    if HeroRare == 1 then
        return "B"
    elseif HeroRare == 2 then
        return "A"
    elseif HeroRare == 3 then
        return "S"
    else
        print("HeroRare Error")
    end
end

-- HeroTable:GetWeaponName()
function HeroTable:GetWeaponName()
    return HeroCfg[self.hero_id].weapon_name
end

-- HeroTable:GetHeroRace()
function HeroTable:GetHeroRace()
    return self:ConvertRace(HeroCfg[self.hero_id].race)
end

-- HeroTable:ConvertRace()
function HeroTable:ConvertRace(raceId)
    if raceId ~= nil then
        if raceId == 1 then
            return { ["id"] = 1, ["type"] = "奥山" }
        elseif raceId == 2 then
            return { ["id"] = 2, ["type"] = "尼罗" }
        elseif raceId == 3 then
            return { ["id"] = 3, ["type"] = "真樱" }
        elseif raceId == 4 then
            return { ["id"] = 4, ["type"] = "圣树" }
        elseif raceId == 5 then
            return { ["id"] = 5, ["type"] = "众星" }
        elseif raceId == 9 then
            return { ["id"] = 9, ["type"] = "天垣" }
        else
            print("ConvertRace Error")
        end
    else
        print("ConvertRace fun params can't be empty")
    end

end

-- HeroTable:GetHeroDormSkill()
function HeroTable:GetHeroDormSkill()
    return HeroCfg[self.hero_id].hero_dorm_skill
end

-- HeroTable:GetHeroUnlockStar()
function HeroTable:GetHeroUnlockStar()
    return HeroCfg[self.hero_id].unlock_star
end

-- HeroTable:GetHeroStarUpSkillTemplate()
function HeroTable:GetHeroStarUpSkillTemplate()
    return HeroCfg[self.hero_id].star_up_skill_template
end

-- HeroTable:GetHeroDesc()
function HeroTable:GetHeroDesc()
    return HeroCfg[self.hero_id].hero_desc
end

-- HeroTable:GetHeroPrivate()
function HeroTable:GetHeroPrivate()
    return HeroCfg[self.hero_id].private
end

-- HeroTable:GetHeroWeaponDesc()
function HeroTable:GetHeroWeaponDesc()
    return HeroCfg[self.hero_id].weapon_desc
end

-- HeroTable:GetHeroId()
function HeroTable:GetHeroId()
    return HeroCfg[self.hero_id].id
end

-- HeroTable:GetHeroPoolData() 失效 20230519
-- function HeroTable:GetHeroPoolData()
--     local poolDataTable = {}
--         for value in pairs(DrawInfoCfg.get_id_list_by_index) do
--             for i,v in ipairs(DrawInfoCfg.get_id_list_by_index[value]) do
--                 for _i,_v in pairs(DrawInfoCfg[v]['goods']) do
--                     if _v == self.slot0.id then
--                         local pool_info = {}
--                         pool_info['id'] = DrawInfoCfg[v]['pool_id']
--                         pool_info['index'] = DrawInfoCfg[v]['index']
--                         if DrawPoolCfg[DrawInfoCfg[v]['pool_id']].pool_type == 1 then
--                             pool_info['type'] = '常驻'
--                         elseif DrawPoolCfg[DrawInfoCfg[v]['pool_id']].pool_type == 3 then
--                             pool_info['type'] = '限定'
--                         end
--                         table.insert(poolDataTable,pool_info)
--                     end
                    
--                 end
--             end
--         end
--     return poolDataTable
-- end

-- HeroTable:GetHeroPoolData()
function HeroTable:GetHeroPoolData()
    local poolDataTable = {}

    return poolDataTable
end

-- HeroTable:GetHeroEnergyType()
function HeroTable:GetHeroEnergyType()
    local HeroEnergyType = CharactorParamCfg[self.slot0.id].EnergyType
    if HeroEnergyType == 1 then
        return { ["id"] = 1, ["type"] = "怒气" }
    elseif HeroEnergyType == 2 then
        return { ["id"] = 2, ["type"] = "能量" }
    elseif HeroEnergyType == 3 then
        return { ["id"] = 3, ["type"] = "印记" }
    elseif HeroEnergyType == 4 then
        return { ["id"] = 4, ["type"] = "神能" }
    else
        print("HeroEnergyType Error")
    end
end

-- HeroTable:GetHeroRangeType()
function HeroTable:GetHeroRangeType()
    local HeroRangeType = CharactorParamCfg[self.slot0.id].RangeType
    if HeroRangeType == 0 then
        return { ["id"] = 0, ["type"] = "近战" }
    elseif HeroRangeType == 1 then
        return { ["id"] = 1, ["type"] = "远程" }
    else
        print("HeroRangeType Error")
    end
end

-- HeroTable:GetHeroPrefix()
function HeroTable:GetHeroPrefix()
    return HeroCfg[self.hero_id].name
end

-- HeroTable:GetHeroSuffix()
function HeroTable:GetHeroSuffix()
    return HeroCfg[self.hero_id].suffix
end

-- HeroTable:GetHeroSkills()
function HeroTable:GetHeroSkills()
    local HeroSkills = {}
    for index, value in ipairs(HeroCfg[self.hero_id].skill_subhead) do
        HeroSkills[value] = {}
    end
    for index, value in ipairs(HeroCfg[self.hero_id].skills) do
        HeroSkills[HeroCfg[self.hero_id].skill_subhead[index]].id = HeroSkillCfg[value].id
        HeroSkills[HeroCfg[self.hero_id].skill_subhead[index]].name = HeroSkillCfg[value].name
        HeroSkills[HeroCfg[self.hero_id].skill_subhead[index]].cd = tostring(math.ceil(HeroSkillCfg[value].cd / 1000)) ..
            "s"
        HeroSkills[HeroCfg[self.hero_id].skill_subhead[index]].element_type = SkillElementCfg[HeroSkillCfg[value].element_type
            ].name
        HeroSkills[HeroCfg[self.hero_id].skill_subhead[index]].EnergyChange = HeroSkillCfg[value].EnergyChange..self.slot0.energy_type['type']
        -- HeroSkills[HeroCfg[self.hero_id].skill_subhead[index]].desc = {}
        HeroSkills[HeroCfg[self.hero_id].skill_subhead[index]].desc = DescriptionCfg[HeroSkillCfg[value].desc[1]].description
        HeroSkills[HeroCfg[self.hero_id].skill_subhead[index]].params = DescriptionCfg[HeroSkillCfg[value].desc[1]].param
        -- for i, v in ipairs(HeroSkillCfg[value].desc) do
        --     HeroSkills[HeroCfg[self.hero_id].skill_subhead[index]].desc[i] = {}
        --     HeroSkills[HeroCfg[self.hero_id].skill_subhead[index]].desc[i].lv = i
        --     HeroSkills[HeroCfg[self.hero_id].skill_subhead[index]].desc[i].desc = DescriptionCfg[v].description
        -- end
        HeroSkills[HeroCfg[self.hero_id].skill_subhead[index]].type = {}
        HeroSkills[HeroCfg[self.hero_id].skill_subhead[index]].type.type_id = PublicSkillCfg[HeroSkillCfg[value].id].skill_sub_type
        HeroSkills[HeroCfg[self.hero_id].skill_subhead[index]].type.type_name = SkillSubTypeCfg[
            SkillSubTypeCfg.get_id_list_by_value[PublicSkillCfg[HeroSkillCfg[value].id].skill_sub_type][1]].annotation
    end
    return HeroSkills
end

-- HeroTable:GetHeroAstrolabe()
function HeroTable:GetHeroAstrolabe()
    self.slot0.astrolabe = {}
    local _flag = true
    for i, v in ipairs(HeroCfg[self.slot0.id].astrolabe) do
        self.slot0.astrolabe[i] = {}
        for _i, _v in ipairs(HeroAstrolabeCfg.get_id_list_by_hero_astrolabe_suit_id[v]) do
            self.slot0.astrolabe[i][_i] = {}
            self.slot0.astrolabe[i][_i].suit_id = v
            self.slot0.astrolabe[i][_i].id = _v
            self.slot0.astrolabe[i][_i].suit_name = HeroAstrolabeCfg[_v].suit_name
            self.slot0.astrolabe[i][_i].name = HeroAstrolabeCfg[_v].name
            for _i_, _v_ in ipairs(AstrolabeEffectCfg.all) do
                if _v_ == _v then
                    if AstrolabeEffectCfg[_v] ~= nil and AstrolabeEffectCfg[_v].desc[1] ~= nil then
                        _flag = false
                        local _desc = DescriptionCfg[AstrolabeEffectCfg[_v].desc[1]].description
                        local _param = DescriptionCfg[AstrolabeEffectCfg[_v].desc[1]].param[1]
                        self.slot0.astrolabe[i][_i].desc = _desc
                        self.slot0.astrolabe[i][_i].params = _param
                    end
                end
            end
            if _flag == true then
                self.slot0.astrolabe[i][_i].desc = ""
                self.slot0.astrolabe[i][_i].params = ""
            end
        end
    end
    return self.slot0.astrolabe
end

-- HeroTable:GetHeroRecommendCombo()
function HeroTable:GetHeroRecommendCombo()
    return HeroCfg[self.hero_id].recommend_combo
end

-- HeroTable:GetHeroComboSkills()
function HeroTable:GetHeroComboSkills()
    local comboskills = {}
    for i1, v1 in ipairs(ComboSkillCfg.all) do
        for i2, v2 in ipairs(ComboSkillCfg[v1].cooperate_role_ids) do
            if v2 == self.slot0.id then
                comboskills[HeroSkillCfg[ComboSkillCfg[v1].skill_id].name] = {}
                comboskills[HeroSkillCfg[ComboSkillCfg[v1].skill_id].name].prefab_path = ComboSkillCfg[v1].prefab_path
                comboskills[HeroSkillCfg[ComboSkillCfg[v1].skill_id].name].skill_id = ComboSkillCfg[v1].skill_id
                comboskills[HeroSkillCfg[ComboSkillCfg[v1].skill_id].name].cooperate_role_ids = ComboSkillCfg[v1].cooperate_role_ids
                comboskills[HeroSkillCfg[ComboSkillCfg[v1].skill_id].name].cooperate_role_names = {}
                for i3, v3 in ipairs(ComboSkillCfg[v1].cooperate_role_ids) do
                    comboskills[HeroSkillCfg[ComboSkillCfg[v1].skill_id].name].cooperate_role_names[i3] = HeroCfg[v3].name
                        .. "·" .. HeroCfg[v3].suffix
                end
                comboskills[HeroSkillCfg[ComboSkillCfg[v1].skill_id].name].cd = HeroSkillCfg[ComboSkillCfg[v1].skill_id].cd
                comboskills[HeroSkillCfg[ComboSkillCfg[v1].skill_id].name].element_type = SkillElementCfg[
                    HeroSkillCfg[ComboSkillCfg[v1].skill_id].element_type].name
                comboskills[HeroSkillCfg[ComboSkillCfg[v1].skill_id].name].desc = DescriptionCfg[HeroSkillCfg[ComboSkillCfg[v1].skill_id].desc[1]].description
            end
        end
    end
    return comboskills
end

-- HeroTable:GetHeroServant()
function HeroTable:GetHeroServant()
    local CovertServantType = function(typeNum)
        if typeNum ~= nil then
            if typeNum == 1 then
                return { ["id"] = 1, ["type"] = "无专属" }
            elseif typeNum == 2 then
                return { ["id"] = 2, ["type"] = "有专属" }
            elseif typeNum == 3 then
                return { ["id"] = 3, ["type"] = "睡眠之子" }
            end
        end
    end
    local servantTable = {}
    for i1, v1 in ipairs(WeaponServantCfg.get_id_list_by_race[self.slot0.race.id]) do
        if WeaponServantCfg[v1].effect[1] == self.slot0.recommend_combo[1] then
            servantTable.id = WeaponServantCfg[v1].id
            servantTable.name = ItemCfg[WeaponServantCfg[v1].id].name
            servantTable.starlevel = WeaponServantCfg[v1].starlevel
            servantTable.race = self:ConvertRace(WeaponServantCfg[v1].race)
            servantTable.type = CovertServantType(WeaponServantCfg[v1].type)
            servantTable.story = WeaponServantCfg[v1].story
            servantTable.effect_desc = WeaponServantCfg[v1].effect_desc
            servantTable.desc = WeaponServantCfg[v1].desc
            servantTable.attrib_addition = WeaponServantCfg[v1].attrib_addition
            servantTable.display_type = WeaponServantCfg[v1].display_type
            servantTable.effect = WeaponServantCfg[v1].effect
        end
    end
    return servantTable
end

-- HeroTable:GetHeroRecord()
function HeroTable:GetHeroRecord()
    local HeroRecord = {}
    for index,value in pairs(HeroRecordCfg) do
        if value.hero_id ~= nil then
            for i,v in pairs(value.hero_id) do
                if v == self.slot0.id then
                    HeroRecord = value
                end
            end
        end
    end
    -- HeroRecord = HeroRecordCfg[self.slot0.id]
    return HeroRecord
end

-- HeroTable:GetHeroSkins()
function HeroTable:GetHeroSkins()
    local HeroSkines = {}
    for key,value in pairs(SkinCfg.get_id_list_by_hero) do
        if key == self.slot0.id then
            for i,v in ipairs(value) do
                table.insert(HeroSkines, SkinCfg[v])
            end
        end
    end
    return HeroSkines
end

-- HeroTable:GetHeroEquip()
function HeroTable:GetHeroEquip()
    local equip = {}
        if EquipRecommendCfg[self.slot0.id]['equip_list3'] ~= nil then
            for key,value in ipairs(EquipRecommendCfg[self.slot0.id]['equip_list3']) do
                table.insert(equip, EquipSuitCfg[EquipCfg[value]['suit']]['name'])
            end
        end
    return equip
end

-- HeroTable:ConvertWikiCode(break_data_table)
function HeroTable:ConvertWikiCode(break_data_table)
    local result
    if type(break_data_table) == 'table' and break_data_table.params ~= nil then
        if break_data_table.type == 1 then
            local attr_name = PublicAttrCfg[break_data_table.params[1][1]].name
            local attr_percent = PublicAttrCfg[break_data_table.params[1][1]].percent
            local attr_value
            if attr_percent == 0 then
                attr_value = break_data_table.params[1][2]
            elseif attr_percent == 1 then
                attr_value = break_data_table.params[1][2] / 1000 * 100 .. '%'
            end
            result = '{{神识超越调用框架|'..attr_name..'|+'..attr_value..'}}'
        elseif break_data_table.type == 2 then
            local attr_value = string.format(break_data_table.desc, HeroCfg[self.hero_id].skill_subhead[break_data_table.params[1][1]], self.slot0.skills[HeroCfg[self.hero_id].skill_subhead[break_data_table.params[1][1]]].name, break_data_table.params[1][2])
            result = '{{神识超越调用框架|框架=技能提升|'..attr_value..'}}'
        elseif break_data_table.type == 3 then
            result = '{{神识超越调用框架|框架=技能提升|'..break_data_table.desc..'}}'
        elseif break_data_table.type == 4 then
            result = '{{神识超越调用框架|框架=技能提升|'..break_data_table.desc..'}}'
        elseif break_data_table.type == 5 then
            result = '{{神识超越调用框架|框架=技能提升|'..break_data_table.desc..'}}'
        end
    end
    return result
end

-- HeroTable:GetHeroSurpass()
function HeroTable:GetHeroSurpass()
    local heroSurpassTable = {}
    local surpass_break_list = {}
    local hero_rare = HeroCfg[self.slot0.id].rare
    local surpass_template_list = HeroStarUpTemplateCfg.get_id_list_by_template[HeroCfg[self.slot0.id].star_up_skill_template]

    for key,value in ipairs(HeroStarCfg.all) do
        if value >= HeroCfg[self.slot0.id].unlock_star + 1 then
            table.insert(surpass_break_list, HeroStarCfg[value])
        end
    end

    local surpass_break_attribute = {}
    surpass_break_attribute['atk_ratio'] = {}
    surpass_break_attribute['arm_ratio'] = {}
    surpass_break_attribute['sta_ratio'] = {}

    for key,value in ipairs(HeroCfg[self.slot0.id].atk_ratio) do
        if key < hero_rare then
            table.insert(surpass_break_attribute['atk_ratio'], '')
        elseif key >= hero_rare and HeroCfg[self.slot0.id].atk_ratio[key + 1] ~= nil then
            table.insert(surpass_break_attribute['atk_ratio'], '{{神识超越调用框架|攻击成长|'..value..'|'..HeroCfg[self.slot0.id].atk_ratio[key + 1]..'}}')
        end
    end

    for key,value in ipairs(HeroCfg[self.slot0.id].arm_ratio) do
        if key < hero_rare then
            table.insert(surpass_break_attribute['arm_ratio'], '')
        elseif key >= hero_rare and HeroCfg[self.slot0.id].arm_ratio[key + 1] ~= nil then
            table.insert(surpass_break_attribute['arm_ratio'], '{{神识超越调用框架|防御成长|'..value..'|'..HeroCfg[self.slot0.id].arm_ratio[key + 1]..'}}')
        end
    end

    for key,value in ipairs(HeroCfg[self.slot0.id].sta_ratio) do
        if key < hero_rare then
            table.insert(surpass_break_attribute['sta_ratio'], '')
        elseif key >= hero_rare and HeroCfg[self.slot0.id].sta_ratio[key + 1] ~= nil then
            table.insert(surpass_break_attribute['sta_ratio'], '{{神识超越调用框架|生命成长|'..value..'|'..HeroCfg[self.slot0.id].sta_ratio[key + 1]..'}}')
        end
    end

    local surpass_break_data = {}
    surpass_break_data['B'] = {}
    surpass_break_data['A'] = {}
    surpass_break_data['S'] = {}
    surpass_break_data['SS'] = {}
    surpass_break_data['SSS'] = {}
    surpass_break_data['Ω'] = {}

    for key,value in ipairs(surpass_break_list) do
        for k,v in ipairs(surpass_template_list) do
            if HeroStarUpTemplateCfg[v].stage == value.id then
                local temp_data = HeroStarSkillCfg[HeroStarUpTemplateCfg[v].skill_id]
                if value.star == 1 then
                    if value.phase == 1 then
                        surpass_break_data['B']['神识超越'] = ''
                        surpass_break_data['B']['计划I'] = self:ConvertWikiCode(temp_data)
                    elseif value.phase == 2 then
                        surpass_break_data['B']['计划II'] = self:ConvertWikiCode(temp_data)
                    elseif value.phase == 3 then
                        surpass_break_data['B']['计划III'] = self:ConvertWikiCode(temp_data)
                    elseif value.phase == 4 then
                        surpass_break_data['B']['计划IV'] = self:ConvertWikiCode(temp_data)
                    end
                elseif value.star == 2 then
                    if self.slot0.rare == 'A' then
                        surpass_break_data['B']['神识超越'] = ''
                        surpass_break_data['A']['神识超越'] = ''
                        surpass_break_data['B']['计划I'] = ''
                        surpass_break_data['B']['计划II'] = ''
                        surpass_break_data['B']['计划III'] = ''
                        surpass_break_data['B']['计划IV'] = ''
                        if value.phase == 0 then
                            surpass_break_data['A']['神识超越'] = self:ConvertWikiCode(temp_data)
                            break
                        elseif value.phase == 1 then
                            surpass_break_data['A']['计划I'] = self:ConvertWikiCode(temp_data)
                        elseif value.phase == 2 then
                            surpass_break_data['A']['计划II'] = self:ConvertWikiCode(temp_data)
                        elseif value.phase == 3 then
                            surpass_break_data['A']['计划III'] = self:ConvertWikiCode(temp_data)
                        elseif value.phase == 4 then
                            surpass_break_data['A']['计划IV'] = self:ConvertWikiCode(temp_data)
                        end
                    else
                        if value.phase == 0 then
                            surpass_break_data['A']['神识超越'] = self:ConvertWikiCode(temp_data)
                            break
                        elseif value.phase == 1 then
                            surpass_break_data['A']['计划I'] = self:ConvertWikiCode(temp_data)
                        elseif value.phase == 2 then
                            surpass_break_data['A']['计划II'] = self:ConvertWikiCode(temp_data)
                        elseif value.phase == 3 then
                            surpass_break_data['A']['计划III'] = self:ConvertWikiCode(temp_data)
                        elseif value.phase == 4 then
                            surpass_break_data['A']['计划IV'] = self:ConvertWikiCode(temp_data)
                        end
                    end
                elseif value.star == 3 then
                    if self.slot0.rare == 'S' then
                        surpass_break_data['B']['神识超越'] = ''
                        surpass_break_data['A']['神识超越'] = ''
                        surpass_break_data['S']['神识超越'] = ''
                        surpass_break_data['B']['计划I'] = ''
                        surpass_break_data['B']['计划II'] = ''
                        surpass_break_data['B']['计划III'] = ''
                        surpass_break_data['B']['计划IV'] = ''
                        surpass_break_data['A']['计划I'] = ''
                        surpass_break_data['A']['计划II'] = ''
                        surpass_break_data['A']['计划III'] = ''
                        surpass_break_data['A']['计划IV'] = ''
                        if value.phase == 0 then
                            surpass_break_data['S']['神识超越'] = self:ConvertWikiCode(temp_data)
                        elseif value.phase == 1 then
                            surpass_break_data['S']['计划I'] = self:ConvertWikiCode(temp_data)
                        elseif value.phase == 2 then
                            surpass_break_data['S']['计划II'] = self:ConvertWikiCode(temp_data)
                        elseif value.phase == 3 then
                            surpass_break_data['S']['计划III'] = self:ConvertWikiCode(temp_data)
                        elseif value.phase == 4 then
                            surpass_break_data['S']['计划IV'] = self:ConvertWikiCode(temp_data)
                        end
                    else
                        if value.phase == 0 then
                            surpass_break_data['S']['神识超越'] = self:ConvertWikiCode(temp_data)
                        elseif value.phase == 1 then
                            surpass_break_data['S']['计划I'] = self:ConvertWikiCode(temp_data)
                        elseif value.phase == 2 then
                            surpass_break_data['S']['计划II'] = self:ConvertWikiCode(temp_data)
                        elseif value.phase == 3 then
                            surpass_break_data['S']['计划III'] = self:ConvertWikiCode(temp_data)
                        elseif value.phase == 4 then
                            surpass_break_data['S']['计划IV'] = self:ConvertWikiCode(temp_data)
                        end
                    end
                elseif value.star == 4 then
                    if value.phase == 0 then
                        surpass_break_data['SS']['神识超越'] = self:ConvertWikiCode(temp_data)
                    elseif value.phase == 1 then
                        surpass_break_data['SS']['计划I'] = self:ConvertWikiCode(temp_data)
                    elseif value.phase == 2 then
                        surpass_break_data['SS']['计划II'] = self:ConvertWikiCode(temp_data)
                    elseif value.phase == 3 then
                        surpass_break_data['SS']['计划III'] = self:ConvertWikiCode(temp_data)
                    elseif value.phase == 4 then
                        surpass_break_data['SS']['计划IV'] = self:ConvertWikiCode(temp_data)
                    end
                elseif value.star == 5 then
                    if value.phase == 0 then
                        surpass_break_data['SSS']['神识超越'] = self:ConvertWikiCode(temp_data)
                    elseif value.phase == 1 then
                        surpass_break_data['SSS']['计划I'] = self:ConvertWikiCode(temp_data)
                    elseif value.phase == 2 then
                        surpass_break_data['SSS']['计划II'] = self:ConvertWikiCode(temp_data)
                    elseif value.phase == 3 then
                        surpass_break_data['SSS']['计划III'] = self:ConvertWikiCode(temp_data)
                    elseif value.phase == 4 then
                        surpass_break_data['SSS']['计划IV'] = self:ConvertWikiCode(temp_data)
                    end
                elseif value.star == 6 then
                    if value.phase == 0 then
                        surpass_break_data['Ω']['神识超越'] = self:ConvertWikiCode(temp_data)
                    end
                end
            end
        end
    end
    heroSurpassTable['特殊效果提升'] = surpass_break_data
    heroSurpassTable['基础属性提升'] = surpass_break_attribute
    return heroSurpassTable
end

-- -- run main code all 
-- for index, value in ipairs(HeroCfg.all) do
--     local hero = HeroTable:New(value)
--     -- print(cjson.encode(hero.servant))
--     if hero.id ~= nil then
--         local output = io.open("output/hero/" .. hero.id .. ".json", "w+")
--         if output ~= nil then
--             output:write(cjson.encode(hero))
--             output:close()
--         end
--     end
--     os.execute("python library/format.py output/hero")
-- end

-- run main code private[0]
print('==========执行：提取角色信息.lua 开始！==========')
for index, value in ipairs(HeroCfg.get_id_list_by_private[0]) do
    local hero = HeroTable:New(value)
    if hero.id ~= nil then
        print(hero.name)
        local output = io.open("output/hero/" .. hero.id .. ".json", "w+")
        if output ~= nil then
            output:write(cjson.encode(hero))
            output:close()
        end
    end
    os.execute("python library/format.py output/hero")
end
print('==========执行：提取角色信息.lua 结束！==========')

-- run test
-- local hero = HeroTable:New(1048)
-- print(cjson.encode(hero.hero_surpass['特殊效果提升']['S']))
-- if hero.id ~= nil then
--     local output = io.open("output/hero/" .. hero.id .. ".json", "w+")
--     if output ~= nil then
--         output:write(cjson.encode(hero))
--         output:close()
--     end
-- end
-- os.execute("python library/format.py output/hero")