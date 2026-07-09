import os
import re
import json

from PIL import Image
from shutil import copy


def readFileData(directory):
    role_data_list = list()
    for root, dirs, files in os.walk(directory):
        for file in files:
            with open(os.path.join(root, file), mode='r', encoding='utf-8') as f:
                role_data_dict = json.load(fp=f)
                role_data_list.append(role_data_dict)
    return role_data_list


def getHeroPoolType(pool_data_list):
    pool_type_list = []

    if bool(pool_data_list):
        for pool_data in pool_data_list:
            if 'type' in pool_data:
                pool_type_list.append(pool_data['type'])
        pool_type_list = list(set(pool_type_list))
        pool_type = '常驻' if ('常驻' in pool_type_list or pool_data_list is None) else '限定'
        return pool_type
    else:
        return '常驻'


def getHeroElementType(skills_data_dict):
    skill_type_list = []
    role_element_type = ''
    for skill_data in skills_data_dict:
        if skills_data_dict[skill_data]['element_type'] != '无':
            skill_type_list.append(skills_data_dict[skill_data]['element_type'])
    skill_type_list = list(set(skill_type_list))
    if len(skill_type_list) > 1:
        for index, skill_type in enumerate(skill_type_list):
            if index + 1 != len(skill_type_list):
                role_element_type += skill_type + ','
            else:
                role_element_type += skill_type
    else:
        role_element_type = skill_type_list[0]
    return role_element_type.replace('伤害', '')


def replaceHeroSkillDesc(skill_desc, skill_desc_params):
    skill_desc_string = re.sub(r'<color=#FF9500>', '', skill_desc)
    skill_desc_string = re.sub(r'<color=#0068C3>', '', skill_desc_string)
    skill_desc_string = re.sub(r'</color>', '', skill_desc_string)
    skill_desc_string = re.sub(r'<size=28>', '{{颜色|blue|', skill_desc_string)
    skill_desc_string = re.sub(r'</size>', '}}', skill_desc_string)

    skill_desc_template = []
    skill_desc_value = []
    # .replace(r"(?=\().*(?<=\))", '')
    for index, value in enumerate(skill_desc_params):
        for i, v in enumerate(value):
            desc_data = [j[i] for j in skill_desc_params]
            skill_desc_value.append(desc_data)
        break
    for key, value in enumerate(skill_desc_value):
        if len(list(set(value))) > 1:
            skill_value_template = '{{技能数值提示\n'
            for desc_num, desc_desc in enumerate(value):
                skill_value_template += '|' + str(desc_num + 1) + '级=' + str(re.sub(r"(?=\().*(?<=\))", '', desc_desc)) + '\n'
            skill_value_template += '}}'
            skill_desc_template.append(skill_value_template)
        else:
            skill_desc_template.append(f'<i>{list(set(value))[0]}</i>')

    for index,value in enumerate(skill_desc_template):
        # print(data) template_data
        skill_desc_string = skill_desc_string.replace("{" + str(index) + "}", value)

    return skill_desc_string.strip().replace(' ', '')

# 20221222 失效
# def getHeroSkillDesc(skill_desc_list):
#     first_skill_desc = ''
#     skill_desc_value_list = []
#     for skill_desc in skill_desc_list:
#         if first_skill_desc == '':
#             # first_skill_desc = re.sub(r'[\d|\.]{1,6}%?(?=[\(下一级|\<])', '$1', skill_desc['desc'])
#             first_skill_desc = re.sub(r'[\d|\.|]{1,7}%?(?=[+自身|\(下一级|\<|攻击力])', '$1', skill_desc['desc'])
#         # find_skill_value = re.findall(r'[\d|\.]{1,6}%?(?=[\(下一级|\<])', skill_desc['desc'])
#         find_skill_value = re.findall(r'[\d|\.|]{1,7}%?(?=[+自身|\(下一级|\<|攻击力])', skill_desc['desc'])

#         skill_desc_value_list.append(find_skill_value)

#     return replaceHeroSkillDesc(first_skill_desc, skill_desc_value_list)

def getHeroSkillDesc(skill_desc, skill_params):
    return replaceHeroSkillDesc(skill_desc, skill_params)


def getHeroSkinName(hero_skins_list):
    skin_name_list = []
    skin_name_string = ''
    for skin_dict in hero_skins_list:
        if skin_dict['portrait'] != 0 and skin_dict['display_type'] != 1:
            skin_name_list.append(skin_dict['name'])
    for index, value in enumerate(skin_name_list):
        if index + 1 != len(skin_name_list):
            skin_name_string += value + ','
        else:
            skin_name_string += value
    return skin_name_string


def replaceSkillData(data_value):
    if '无' in data_value or re.search(r'^0\S+$', data_value):
        return '-'
    else:
        if len(data_value) != 0:
            return data_value.replace('-', '')
        else:
            return '-'


def getHeroSurpassBreakData(surpass_break_data_dict, effect_key, data_key, project_key=None):
    if type(surpass_break_data_dict) == dict:
        if effect_key == '基础属性提升':
            surpass_all_data = {'B': '', 'A': '', 'S': '', 'SS': '', 'SSS': '', 'Ω': ''}
            surpass_data_dict = {'atk_ratio': [], 'arm_ratio': [], 'sta_ratio': []}
            for i, v in enumerate(surpass_break_data_dict[effect_key]['atk_ratio']):
                surpass_data_dict['atk_ratio'].append(v)
            for i, v in enumerate(surpass_break_data_dict[effect_key]['arm_ratio']):
                surpass_data_dict['arm_ratio'].append(v)
            for i, v in enumerate(surpass_break_data_dict[effect_key]['sta_ratio']):
                surpass_data_dict['sta_ratio'].append(v)

            for key in surpass_data_dict:
                for i, v in enumerate(surpass_data_dict[key]):
                    if i == 0:
                        surpass_all_data['A'] += v
                    elif i == 1:
                        surpass_all_data['S'] += v
                    elif i == 2:
                        surpass_all_data['SS'] += v
                    elif i == 3:
                        surpass_all_data['SSS'] += v
                    elif i == 4:
                        surpass_all_data['Ω'] += v
            return surpass_all_data[data_key]
        elif effect_key == '特殊效果提升':
            return surpass_break_data_dict[effect_key][data_key][project_key]


def replaceAstrolabeValue(astrolabe_desc, astrolabe_values):
    print(astrolabe_desc, astrolabe_values)
    astrolabe_desc = astrolabe_desc.replace('<color=#FF9500>', '<i>').replace('<color=#ED6117>', '<i>').replace('</color>', '</i>')

    try:
        for index, value in enumerate(astrolabe_values):
            astrolabe_desc = astrolabe_desc.replace('{' + str(index) + '}', value)
    except IndexError:
        # print("astrolabe_values 需要一个列表")
        pass

    return astrolabe_desc

def createTemplate(role_data_list):
    if not os.path.exists('./template'):
        os.mkdir('./template')
    if not os.path.exists('./template/hero'):
        os.mkdir('./template/hero')
    if not os.path.exists('./template/hero/icon'):
        os.mkdir('./template/hero/icon')
    for role_dict in role_data_list:
        print('角色：  ' + role_dict['name'])
        if not os.path.exists('./template/hero/icon/' + role_dict['name']):
            os.mkdir('./template/hero/icon/' + role_dict['name'])
        with open('./template/hero/' + role_dict['name'] + '.txt', mode='w+', encoding='utf-8') as f:
            f.writelines([
                '{{Bootstrap|开始|md-8|图鉴页面:修正者一览}}\n',
                '<!--角色介绍开始-->\n', '{{修正者/角色介绍\n',
                '|修正者名称=' + role_dict['name'].replace('·', '') + '\n',
                '|修正者性别=\n',
                '|修正者稀有度=' + role_dict['rare'] + '\n',
                '|修正者显示名称=' + role_dict['name'] + '\n',
                '|修正者神系类型=' + role_dict['race']['type'] + '\n',
                '|修正者实装状态=已实装\n',
                '|修正者卡池类型=' + getHeroPoolType(role_dict['pool_data']) + '\n',
                '|修正者作战类型=' + role_dict['range_type']['type'] + '\n',
                '|修正者机制类型=' + role_dict['energy_type']['type'] + '\n',
                '|修正者获取方式=' + getHeroPoolType(role_dict['pool_data']) + '卡池\n',
                '|修正者元素属性=' + getHeroElementType(role_dict['skills']) + '\n',
                '}}\n',
                '<!--角色介绍结束-->\n',
                '<!--基础属性开始-->\n',
                '{{修正者/基础属性\n',
                '|攻击力MIN=\n',
                '|攻击力MAX=\n',
                '|生命值MIN=\n',
                '|生命值MAX=\n',
                '|防御力MIN=\n',
                '|防御力MAX=\n',
                '|会心率MIN=\n',
                '|会心率MAX=\n',
                '}}\n',
                '<!--基础属性结束-->\n',
                '<!--角色技能开始-->\n',
                '{{修正者/角色技能\n',
                '|普通攻击=' + role_dict['skills']['普通攻击']['name'] + '\n',
                '|普攻伤害类型=' + replaceSkillData(role_dict['skills']['普通攻击']['element_type']) + '\n',
                '|普攻冷却时间=' + replaceSkillData(role_dict['skills']['普通攻击']['cd']) + '\n',
                '|普攻释放消耗=' + replaceSkillData(role_dict['skills']['普通攻击']['EnergyChange']) + '\n',
                '|普攻技能类型=' + replaceSkillData(role_dict['skills']['普通攻击']['type']['type_name']) + '\n',
                '|普攻技能描述=' + getHeroSkillDesc(role_dict['skills']['普通攻击']['desc'], role_dict['skills']['普通攻击']['params']) + '\n\n',
                '|技能一=' + role_dict['skills']['技能一']['name'] + '\n',
                '|技一伤害类型=' + replaceSkillData(role_dict['skills']['技能一']['element_type']) + '\n',
                '|技一冷却时间=' + replaceSkillData(role_dict['skills']['技能一']['cd']) + '\n',
                '|技一释放消耗=' + replaceSkillData(role_dict['skills']['技能一']['EnergyChange']) + '\n',
                '|技一技能类型=' + replaceSkillData(role_dict['skills']['技能一']['type']['type_name']) + '\n',
                '|技一技能描述=' + getHeroSkillDesc(role_dict['skills']['技能一']['desc'], role_dict['skills']['技能一']['params']) + '\n\n',
                '|技能二=' + role_dict['skills']['技能二']['name'] + '\n',
                '|技二伤害类型=' + replaceSkillData(role_dict['skills']['技能二']['element_type']) + '\n',
                '|技二冷却时间=' + replaceSkillData(role_dict['skills']['技能二']['cd']) + '\n',
                '|技二释放消耗=' + replaceSkillData(role_dict['skills']['技能二']['EnergyChange']) + '\n',
                '|技二技能类型=' + replaceSkillData(role_dict['skills']['技能二']['type']['type_name']) + '\n',
                '|技二技能描述=' + getHeroSkillDesc(role_dict['skills']['技能二']['desc'], role_dict['skills']['技能二']['params']) + '\n\n',
                '|技能三=' + role_dict['skills']['技能三']['name'] + '\n',
                '|技三伤害类型=' + replaceSkillData(role_dict['skills']['技能三']['element_type']) + '\n',
                '|技三冷却时间=' + replaceSkillData(role_dict['skills']['技能三']['cd']) + '\n',
                '|技三释放消耗=' + replaceSkillData(role_dict['skills']['技能三']['EnergyChange']) + '\n',
                '|技三技能类型=' + replaceSkillData(role_dict['skills']['技能三']['type']['type_name']) + '\n',
                '|技三技能描述=' + getHeroSkillDesc(role_dict['skills']['技能三']['desc'], role_dict['skills']['技能三']['params']) + '\n\n',
                '|奥义=' + (
                    replaceSkillData(role_dict['skills']['奥义']['name']) + '\n' if '奥义' in role_dict['skills'] else
                    replaceSkillData(role_dict['skills']['技能四']['name']) + '\n'),
                '|奥义伤害类型=' + (
                    replaceSkillData(role_dict['skills']['奥义']['element_type']) + '\n' if '奥义' in role_dict[
                        'skills'] else
                    replaceSkillData(role_dict['skills']['技能四']['element_type']) + '\n'),
                '|奥义冷却时间=' + (
                    replaceSkillData(role_dict['skills']['奥义']['cd']) + '\n' if '奥义' in role_dict['skills'] else
                    replaceSkillData(role_dict['skills']['技能四']['cd']) + '\n'),
                '|奥义释放消耗=' + (
                    replaceSkillData(role_dict['skills']['奥义']['EnergyChange']) + '\n' if '奥义' in role_dict[
                        'skills'] else
                    replaceSkillData(role_dict['skills']['技能四']['EnergyChange']) + '\n'),
                '|奥义技能类型=' + (
                    replaceSkillData(role_dict['skills']['奥义']['type']['type_name']) + '\n' if '奥义' in role_dict[
                        'skills'] else
                    replaceSkillData(role_dict['skills']['技能四']['type']['type_name']) + '\n'),
                '|奥义技能描述=' + (
                    getHeroSkillDesc(role_dict['skills']['奥义']['desc'], role_dict['skills']['奥义']['params']) + '\n\n' if '奥义' in role_dict[
                        'skills'] else getHeroSkillDesc(role_dict['skills']['技能四']['desc'], role_dict['skills']['技能四']['params']) + '\n\n'),
                '|闪避技能=' + role_dict['skills']['闪避']['name'] + '\n',
                '|闪避伤害类型=' + replaceSkillData(role_dict['skills']['闪避']['element_type']) + '\n',
                '|闪避冷却时间=' + replaceSkillData(role_dict['skills']['闪避']['cd']) + '\n',
                '|闪避释放消耗=' + replaceSkillData(role_dict['skills']['闪避']['EnergyChange']) + '\n',
                '|闪避技能类型=' + replaceSkillData(role_dict['skills']['闪避']['type']['type_name']) + '\n',
                '|闪避技能描述=' + getHeroSkillDesc(role_dict['skills']['闪避']['desc'], role_dict['skills']['闪避']['params']) + '\n\n',
                '}}\n',
                '<!--角色技能结束-->\n',
                '<!--角色权钥开始-->\n',
                '{{修正者/角色权钥\n',
                '|权钥名=' + role_dict['weapon_name'] + '\n',
                '|权钥说明=' + role_dict['weapon_desc'] + '\n',
                '}}\n',
                '<!--角色权钥结束-->\n',
                '<!--专属钥从开始-->\n',
                '{{修正者/角色钥从}}\n',
                '<!--专属钥从结束-->\n',
                '{{Bootstrap|结束|md-4}}\n',
                '<!--角色立绘开始-->\n',
                '{{修正者/角色立绘\n',
                '|修正者皮肤列表=' + getHeroSkinName(role_dict['skins']) + '\n',
                '}}\n',
                '<!--角色立绘结束-->\n',
                '<!--角色档案开始-->\n',
                '{{修正者/角色档案\n',
                '|简介=' + role_dict['hero_desc'].replace('\n', '<br>') + '\n',
                '|昵称=' + role_dict['name'] + '\n',
                '|组织=' + role_dict['hero_record']['organization'] + '\n',
                '|体格=' + role_dict['hero_record']['height'] + ' ' + role_dict['hero_record']['weight'] + '\n',
                '|生日=' + role_dict['hero_record']['birthday'] + '\n',
                '|喜好=' + role_dict['hero_record']['like'] + '\n',
                '|画师=\n',
                '|中配=' + role_dict['hero_record']['cv_zh'] + '\n',
                '|日配=' + role_dict['hero_record']['cv_ja'] + '\n',
                '|ID=' + str(role_dict['id']) + '\n',
                '}}\n',
                '<!--角色档案结束-->\n',
                '<!--心链档案开始-->\n',
                '{{修正者/心链档案\n',
                '|心链档案1=' + role_dict['hero_record']['heart_chain1'].replace('\n', '<br>') + '\n\n',
                '|心链档案2=' + role_dict['hero_record']['heart_chain2'].replace('\n', '<br>') + '\n\n',
                '|心链档案3=' + role_dict['hero_record']['heart_chain3'].replace('\n', '<br>') + '\n\n',
                '|心链档案4=' + role_dict['hero_record']['heart_chain4'].replace('\n', '<br>') + '\n\n',
                '|心链档案5=' + role_dict['hero_record']['heart_chain5'].replace('\n', '<br>') + '\n\n',
                '}}\n',
                '<!--心链档案结束-->\n',
                '<!--角色突破开始-->\n',
                '{{修正者/角色突破\n',
                '|突破所需材料总数=\n',
                '|突破阶段一数据=\n',
                '|突破阶段二数据=\n',
                '|突破阶段三数据=\n',
                '|突破阶段四数据=\n',
                '|突破阶段五数据=\n',
                '|突破阶段六数据=\n',
                '}}\n',
                '<!--角色突破结束-->\n',
                '<!--刻印推荐开始-->\n',
                '{{刻印展示\n',
                '|刻印推荐位置1=' + role_dict['Equip'][0] + '\n',
                '|刻印推荐位置2=' + role_dict['Equip'][1] + '\n',
                '|刻印推荐位置3=' + role_dict['Equip'][2] + '\n',
                '|刻印推荐位置4=' + role_dict['Equip'][3] + '\n',
                '|刻印推荐位置5=' + role_dict['Equip'][4] + '\n',
                '|刻印推荐位置6=' + role_dict['Equip'][5] + '\n',
                '}}\n',
                '<!--刻印推荐结束-->\n',
                '{{Bootstrap|结束|结束}}\n',
                '{{Bootstrap|开始|md-12}}\n',
                '<!--角色神格开始-->\n',
                '{{修正者/角色神格\n',
                '|黄神格系列名=' + role_dict['astrolabe'][0][0]['suit_name'] + '\n',
                '|黄神格一=' + role_dict['astrolabe'][0][0]['name'] + '\n',
                '|黄神格一效果=' + replaceAstrolabeValue(role_dict['astrolabe'][0][0]['desc'], role_dict['astrolabe'][0][0]['params']) + '\n',
                '|黄神格二=' + role_dict['astrolabe'][0][1]['name'] + '\n',
                '|黄神格二效果=' + replaceAstrolabeValue(role_dict['astrolabe'][0][1]['desc'], role_dict['astrolabe'][0][1]['params']) + '\n',
                '|黄神格三=' + role_dict['astrolabe'][0][2]['name'] + '\n',
                '|黄神格三效果=' + replaceAstrolabeValue(role_dict['astrolabe'][0][2]['desc'], role_dict['astrolabe'][0][2]['params']) + '\n',
                '|红神格系列名=' + role_dict['astrolabe'][1][0]['suit_name'] + '\n',
                '|红神格一=' + role_dict['astrolabe'][1][0]['name'] + '\n',
                '|红神格一效果=' + replaceAstrolabeValue(role_dict['astrolabe'][1][0]['desc'], role_dict['astrolabe'][1][0]['params']) + '\n',
                '|红神格二=' + role_dict['astrolabe'][1][1]['name'] + '\n',
                '|红神格二效果=' + replaceAstrolabeValue(role_dict['astrolabe'][1][1]['desc'], role_dict['astrolabe'][1][1]['params']) + '\n',
                '|红神格三=' + role_dict['astrolabe'][1][2]['name'] + '\n',
                '|红神格三效果=' + replaceAstrolabeValue(role_dict['astrolabe'][1][2]['desc'], role_dict['astrolabe'][1][2]['params']) + '\n',
                '|蓝神格系列名=' + role_dict['astrolabe'][2][0]['suit_name'] + '\n',
                '|蓝神格一=' + role_dict['astrolabe'][2][0]['name'] + '\n',
                '|蓝神格一效果=' + replaceAstrolabeValue(role_dict['astrolabe'][2][0]['desc'], role_dict['astrolabe'][2][0]['params']) + '\n',
                '|蓝神格二=' + role_dict['astrolabe'][2][1]['name'] + '\n',
                '|蓝神格二效果=' + replaceAstrolabeValue(role_dict['astrolabe'][2][1]['desc'], role_dict['astrolabe'][2][1]['params']) + '\n',
                '|蓝神格三=' + role_dict['astrolabe'][2][2]['name'] + '\n',
                '|蓝神格三效果=' + replaceAstrolabeValue(role_dict['astrolabe'][2][2]['desc'], role_dict['astrolabe'][2][2]['params']) + '\n',
                '}}\n',
                '<!--角色神格结束-->\n',
                '<!--角色超越开始-->\n',
                '{{修正者/角色超越\n',
                '|超越B效果=' + getHeroSurpassBreakData(role_dict['hero_surpass'], '基础属性提升', 'B') + role_dict['hero_surpass']['特殊效果提升']['B']['神识超越'] + '\n',
                '|B1效果=' + getHeroSurpassBreakData(role_dict['hero_surpass'], '特殊效果提升', 'B', '计划I') + '\n',
                '|B2效果=' + getHeroSurpassBreakData(role_dict['hero_surpass'], '特殊效果提升', 'B', '计划II') + '\n',
                '|B3效果=' + getHeroSurpassBreakData(role_dict['hero_surpass'], '特殊效果提升', 'B', '计划III') + '\n',
                '|B4效果=' + getHeroSurpassBreakData(role_dict['hero_surpass'], '特殊效果提升', 'B', '计划IV') + '\n',
                '|超越A效果=' + getHeroSurpassBreakData(role_dict['hero_surpass'], '基础属性提升', 'A') + role_dict['hero_surpass']['特殊效果提升']['A']['神识超越'] + '\n',
                '|A1效果=' + getHeroSurpassBreakData(role_dict['hero_surpass'], '特殊效果提升', 'A', '计划I') + '\n',
                '|A2效果=' + getHeroSurpassBreakData(role_dict['hero_surpass'], '特殊效果提升', 'A', '计划II') + '\n',
                '|A3效果=' + getHeroSurpassBreakData(role_dict['hero_surpass'], '特殊效果提升', 'A', '计划III') + '\n',
                '|A4效果=' + getHeroSurpassBreakData(role_dict['hero_surpass'], '特殊效果提升', 'A', '计划IV') + '\n',
                '|超越S效果=' + getHeroSurpassBreakData(role_dict['hero_surpass'], '基础属性提升', 'S') + role_dict['hero_surpass']['特殊效果提升']['S']['神识超越'] + '\n',
                '|S1效果=' + getHeroSurpassBreakData(role_dict['hero_surpass'], '特殊效果提升', 'S', '计划I') + '\n',
                '|S2效果=' + getHeroSurpassBreakData(role_dict['hero_surpass'], '特殊效果提升', 'S', '计划II') + '\n',
                '|S3效果=' + getHeroSurpassBreakData(role_dict['hero_surpass'], '特殊效果提升', 'S', '计划III') + '\n',
                '|S4效果=' + getHeroSurpassBreakData(role_dict['hero_surpass'], '特殊效果提升', 'S', '计划IV') + '\n',
                '|超越SS效果=' + getHeroSurpassBreakData(role_dict['hero_surpass'], '基础属性提升', 'SS') + role_dict['hero_surpass']['特殊效果提升']['SS']['神识超越'] + '\n',
                '|SS1效果=' + getHeroSurpassBreakData(role_dict['hero_surpass'], '特殊效果提升', 'SS', '计划I') + '\n',
                '|SS2效果=' + getHeroSurpassBreakData(role_dict['hero_surpass'], '特殊效果提升', 'SS', '计划II') + '\n',
                '|SS3效果=' + getHeroSurpassBreakData(role_dict['hero_surpass'], '特殊效果提升', 'SS', '计划III') + '\n',
                '|SS4效果=' + getHeroSurpassBreakData(role_dict['hero_surpass'], '特殊效果提升', 'SS', '计划IV') + '\n',
                '|超越SSS效果=' + getHeroSurpassBreakData(role_dict['hero_surpass'], '基础属性提升', 'SSS') + role_dict['hero_surpass']['特殊效果提升']['SSS']['神识超越'] + '\n',
                '|SSS1效果=' + getHeroSurpassBreakData(role_dict['hero_surpass'], '特殊效果提升', 'SSS', '计划I') + '\n',
                '|SSS2效果=' + getHeroSurpassBreakData(role_dict['hero_surpass'], '特殊效果提升', 'SSS', '计划II') + '\n',
                '|SSS3效果=' + getHeroSurpassBreakData(role_dict['hero_surpass'], '特殊效果提升', 'SSS', '计划III') + '\n',
                '|SSS4效果=' + getHeroSurpassBreakData(role_dict['hero_surpass'], '特殊效果提升', 'SSS', '计划IV') + '\n',
                '|超越Ω效果=' + getHeroSurpassBreakData(role_dict['hero_surpass'], '基础属性提升', 'Ω') + role_dict['hero_surpass']['特殊效果提升']['Ω']['神识超越'] + '\n',
                '|可转化角色情报=\n',
                '|相当于消耗角色个=\n',
                '}}',
                '{{Bootstrap|结束}}\n',
                '<!--角色超越结束-->\n',
                '<!--角色连携开始-->\n',
                '{{修正者/角色连携}}\n',
                '<!--角色跃迁攻略-->\n',
                '<!--角色配队攻略-->\n',
                '{{角色配队攻略}}\n',
                '<!--角色图鉴导航-->\n',
                '{{角色图鉴导航}}\n',
                '{{Bootstrap|结束}}\n'
            ])
            f.close()
            # 提取图标资源
            if not os.path.exists(os.getcwd() + './Sprite'):
                print('No directory: ./Sprite')
            else:
                print(role_dict['id'])
                for file in os.listdir('./Sprite'):
                    if str(role_dict['id']) in file:
                        img = Image.open(os.getcwd() + '/Sprite/' + file)
                        if img.size[0] == 512 or re.search(rf"({int(role_dict['id'])})[\s|#]+.*.png", file):
                            if img.size[0] == 512:
                                # 角色头像
                                crop_image = img.crop((0, 0, 512, 512))
                                if not os.path.exists('./template/hero/icon/' + role_dict['name'] + '/' + f"角色头像_{role_dict['race']['type']}_{role_dict['name'].replace('·', '')}.png"):
                                    crop_image.save('./template/hero/icon/' + role_dict['name'] + '/' + f"角色头像_{role_dict['race']['type']}_{role_dict['name'].replace('·', '')}.png", 'png')
                                # 角色教学图片
                                copy(os.getcwd() + './Sprite/' + file, './template/hero/icon/' + role_dict['name'] + '/' + f"角色教学图片_{role_dict['race']['type']}_{role_dict['prefix']}.png")
                        # 材料情报
                        if 184 <= img.size[0] <= 187:
                            if not os.path.exists('./template/hero/icon/' + role_dict['name'] + '/' + f"材料图标_{role_dict['prefix']}情报.png"):
                                copy(os.getcwd() + './Sprite/' + file, './template/hero/icon/' + role_dict['name'] + '/' + f"材料图标_{role_dict['prefix']}情报.png")
                        # 角色技能
                        for k in role_dict['skills']:
                            if str(role_dict['skills'][k]['id']) in file:
                                if not os.path.exists('./template/hero/icon/' + role_dict['name'] + '/' + f"角色技能图标_{role_dict['name'].replace('·', '')}_{k}_{role_dict['skills'][k]['name'].replace('·', '')}.png"):
                                    copy(os.getcwd() + './Sprite/' + file, './template/hero/icon/' + role_dict['name'] + '/' + f"角色技能图标_{role_dict['name'].replace('·', '')}_{k}_{role_dict['skills'][k]['name'].replace('·', '')}.png")
                        # 角色立绘
                        # for skin_dict in role_dict['skins']:
                        #     if skin_dict['portrait'] != 0 and skin_dict['display_type'] != 1:
                        #         print(skin_dict)


def main():
    role_data_list = readFileData('output/hero')
    print('\033[32;1m<=<=<=<=<=<=<=<=<=<=|执行：提取角色信息.py 开始|=>=>=>=>=>=>=>=>=>=>', '\033[0m')
    createTemplate(role_data_list)
    print('\033[32;1m<=<=<=<=<=<=<=<=<=<=|执行：提取角色信息.py 结束|=>=>=>=>=>=>=>=>=>=>', '\033[0m')


if __name__ == '__main__':
    main()
