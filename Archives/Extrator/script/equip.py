import os
import re
import json

def readFileData(directory):
    data_list = list()
    for root, dirs, files in os.walk(directory):
        for file in files:
            with open(os.path.join(root, file), mode='r', encoding='utf-8') as f:
                data_dict = json.load(fp=f)
                data_list.append(data_dict)
    return data_list

def getEquipATKTrend(skill_list):
    result = ''
    for i,v in enumerate(skill_list):
        if v in ['强攻', '狂暴', '狂怒', '战术强化']:
            if i + 1 == 1:
                result += 'I-'
            elif i + 1 == 2:
                result += 'II-'
            elif i + 1 == 3:
                result += 'III-'
            elif i + 1 == 4:
                result += 'IV-'
            elif i + 1 == 5:
                result += 'V-'
            elif i + 1 == 6:
                result += 'VI-'
    return result.strip('-')

def getEquipType(skill_info_str):
    if '神能' in skill_info_str:
        return '神能'
    elif '印记' in skill_info_str:
        return '印记'
    elif '能量' in skill_info_str:
        return '能量'
    elif '怒气' in skill_info_str:
        return '怒气'
    else:
        return ''


def replaceEquipValue(equip_desc, equip_values):
    equip_desc = equip_desc.replace('\n', '<br>')

    for index,value in enumerate(equip_values[0]):
        equip_desc = equip_desc.replace('{' + str(index) + '}', value)
    return equip_desc

def createTemplate(data_list):
    if not os.path.exists('./template'):
        os.mkdir('./template')
    if not os.path.exists('./template/equip'):
        os.mkdir('./template/equip')
    # for data_dict in data_list:
    #     # print(data_dict)      
    #     # with open('./template/equip/' + '[' + str(data_dict['id']) + ']' + data_dict['name'].replace('・', '·') + '.txt', mode='w+', encoding='utf-8') as f:
    #         # 刻印模板
    #         # f.writelines([
    #         #     '{{刻印描述标题|为修正者提供各种特殊力量的纹章。<br>'+ data_dict['desc'] +'}}\n',
    #         #     '{{Bootstrap|开始|xs-12,sm-12,md-12,lg-12}}\n',
    #         #     '<!--检索类型可同时设置多个利用英文逗号分隔-->\n',
    #         #     '{{刻印信息表\n',
    #         #     '|刻印名称=' + data_dict['name'] + '\n',

    #         #     '|刻印套装效果=' + data_dict['effect'].replace('\n', '<br>') + '\n',
    #         #     '|刻印获取方式=战场清扫、限时特供、刻印研发\n',
    #         #     '|刻印攻击倾向位置=' + getEquipATKTrend(data_dict['skills']['fourStarSkill1']) + '\n',
    #         #     '|刻印检索类型='+ getEquipType(data_dict['effect']) + '\n',
    #         #     '}}\n',
    #         #     '<!--初始技能四星有6个五星12个一次填写6个利用英文逗号分隔-->\n',
    #         #     '{{刻印属性表\n',
    #         #     '|刻印4星初始技能=' + ','.join(data_dict['skills']['fourStarSkill1']) + '\n',
    #         #     '|刻印5星初始技能1=' + ','.join(data_dict['skills']['fiveStarSkill1']) + '\n',
    #         #     '|刻印5星初始技能2=' + ','.join(data_dict['skills']['fiveStarSkill2']) + '\n',
    #         #     '}}\n',
    #         #     '==玩家点评==\n',
    #         #     '待填充\n',
    #         #     '{{Bootstrap|结束|结束}}\n',
    #         #     '<br>\n',
    #         #     '<br>\n',
    #         #     '{{刻印导航}}'
    #         # ])
            
    #         # 刻印批量编辑 json 数据
    #     with open('./template/equip/' + '[' + str(data_dict['id']) + ']' + data_dict['name'].replace('・', '·') + '.json', mode='w+', encoding='utf-8') as f:
    #         f.writelines([
    #             '{\n',
    #             '\t"' + '刻印:' + data_dict['name'] + '":\n',
    #             '\t{\n',
    #             '\t\t"1":"' + data_dict['desc'] + '",\n',
    #             '\t\t"2":"' + data_dict['name'] + '",\n',
    #             '\t\t"3":"' + data_dict['effect'].replace('\n', '<br>') + '",\n',
    #             '\t\t"4":"' + '战场清扫、限时特供、刻印研发' + '",\n',
    #             '\t\t"5":"' + getEquipATKTrend(data_dict['skills']['fourStarSkill1']) + '",\n',
    #             '\t\t"6":"' + getEquipType(data_dict['effect']) + '",\n',
    #             '\t\t"7":"' + ','.join(data_dict['skills']['fourStarSkill1']) + '",\n',
    #             '\t\t"8":"' + ','.join(data_dict['skills']['fiveStarSkill1']) + '",\n',
    #             '\t\t"9":"' + ','.join(data_dict['skills']['fiveStarSkill2']) + '"\n',
    #             '\t}\n',
    #             '}'
    #         ])

    # 提取整个批量编辑json
    with open('./template/equip/' + '[all].json', mode='w+', encoding='utf-8') as f:
        f.writelines('{\n')
        for index, data_dict in enumerate(data_list):
            print('刻印：' + data_dict['name'])
            f.writelines([
                '\t"' + '刻印:' + data_dict['name'] + '":\n',
                '\t{\n',
                '\t\t"1":"' + data_dict['desc'] + '",\n',
                '\t\t"2":"' + data_dict['name'] + '",\n',
                '\t\t"3":"' + replaceEquipValue(data_dict['effect'],data_dict['params']) + '",\n',
                '\t\t"4":"' + '战场清扫、限时特供、刻印研发' + '",\n',
                '\t\t"5":"' + getEquipATKTrend(data_dict['skills']['fourStarSkill1']) + '",\n',
                '\t\t"6":"' + getEquipType(data_dict['effect']) + '",\n',
                '\t\t"7":"' + ','.join(data_dict['skills']['fourStarSkill1']) + '",\n',
                '\t\t"8":"' + ','.join(data_dict['skills']['fiveStarSkill1']) + '",\n',
                '\t\t"9":"' + ','.join(data_dict['skills']['fiveStarSkill2']) + '"\n',
                '\t}'+ (',\n' if index + 1 < len(data_list) else '\n'),
            ])
        f.writelines('}')
def main():
    data_list = readFileData('./output/equip')
    print('\033[32;1m<=<=<=<=<=<=<=<=<=<=|执行：提取刻印信息.py 开始|=>=>=>=>=>=>=>=>=>=>','\033[0m')
    createTemplate(data_list)
    print('\033[32;1m<=<=<=<=<=<=<=<=<=<=|执行：提取刻印信息.py 结束|=>=>=>=>=>=>=>=>=>=>','\033[0m')

if __name__ == '__main__':
    main()
