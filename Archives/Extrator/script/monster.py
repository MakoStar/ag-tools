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


def conversionMonsterType(race):
    if race == 6 or race == '6':
        return '人类'
    elif race == 7 or race == '7':
        return '视骸'
    elif race == 8 or race == '8':
        return '智械'
    else:
        print('conversionMonsterType error')
        return ''


def conversionMonsterLevel(type):
    if type == 0 or type == '0':
        return 'I'
    elif type == 1 or type == '1':
        return 'II'
    elif type == 2 or type == '2':
        return 'III'
    else:
        print('conversionMonsterLevel error')
        return ''


def createTemplate(monster_data_list):
    if not os.path.exists('./template'):
        os.mkdir('./template')
    if not os.path.exists('./template/monster'):
        os.mkdir('./template/monster')
    if not os.path.exists('./template/monster/batch'):
        os.mkdir('./template/monster/batch')
    if not os.path.exists('./template/monster/batch/all'):
        os.mkdir('./template/monster/batch/all')
    if not os.path.exists('./template/monster/batch/alone'):
        os.mkdir('./template/monster/batch/alone')
    if not os.path.exists('./template/monster/template'):
        os.mkdir('./template/monster/template')
    with open('./template/monster/batch/all/' + '[all].json', mode='w+', encoding='utf-8') as f:
        f.writelines('{\n')
        for index, monster_dict in enumerate(monster_data_list):
            if '<' in monster_dict['name'] and '>' in monster_dict['name']:
                if '&' in monster_dict['name']:
                    monster_prefix_name = ['']
                    monster_suffix_name = [monster_dict['name'].replace('>', '').replace('&', '').replace('<','')]
                else:
                    monster_prefix_name = re.findall(r'(.*)(?=<)', monster_dict['name'])
                    monster_suffix_name = re.findall(r'(?<=<).*(?=>)', monster_dict['name'])
            else:
                monster_prefix_name = ['']
                monster_suffix_name = [monster_dict['name']]
            print(monster_dict['id'], monster_dict['name'])

            # 整个批量编辑
            f.writelines([
                '\t"' + '敌方:' + conversionMonsterType(monster_dict['race']) + '/' + monster_dict['name'].replace('・', '').replace('<', '').replace('>','') + '":\n',
                '\t{\n',
                '\t\t"1":"' + monster_prefix_name[0] + '",\n',
                '\t\t"2":"' + monster_suffix_name[0].replace('・', '·') + '",\n',
                '\t\t"3":"' + conversionMonsterType(monster_dict['race']) + '",\n',
                '\t\t"4":"' + conversionMonsterLevel(monster_dict['type']) + '",\n',
                '\t\t"5":"' + monster_dict['desc'].replace('\n', '<br>') + '",\n',
                '\t\t"6":"' + monster_dict['information1'].replace('\n', '<br>') + '",\n',
                '\t\t"7":"' + monster_dict['information2'].replace('\n', '<br>') + '",\n',
                '\t\t"8":"' + monster_dict['information3'].replace('\n', '<br>') + '",\n',
                '\t\t"9":"' + monster_dict['skill1'] + '",\n',
                '\t\t"10":"' + monster_dict['skill_desc1'].replace('\n', '<br>') + '",\n',
                '\t\t"11":"' + monster_dict['skill2'] + '",\n',
                '\t\t"12":"' + monster_dict['skill_desc2'].replace('\n', '<br>') + '",\n',

                '\t\t"13":"' + monster_dict['skill3'] + '",\n',
                '\t\t"14":"' + monster_dict['skill_desc3'].replace('\n', '<br>') + '",\n',
                '\t\t"15":"' + monster_dict['skill4'] + '",\n',
                '\t\t"16":"' + monster_dict['skill_desc4'].replace('\n', '<br>') + '",\n',

                '\t\t"17":"' + monster_dict['skill5'] + '",\n',
                '\t\t"18":"' + monster_dict['skill_desc5'].replace('\n', '<br>') + '",\n',
                '\t\t"19":"' + monster_dict['skill6'] + '",\n',
                '\t\t"20":"' + monster_dict['skill_desc6'].replace('\n', '<br>') + '",\n',
                '\t\t"21":"' + '",\n',
                '\t\t"22":"' + '",\n',
                '\t\t"23":"' + '",\n',
                '\t\t"24":"' + '"\n',
                '\t}' + (',\n' if index + 1 < len(monster_data_list) else '\n'),
            ])

            # 单个批量编辑
            with open('./template/monster/batch/alone/' + '[' + str(monster_dict['id']) + ']' + monster_suffix_name[0].replace('・', '·').replace('<', '').replace('>','') + '.json', mode='w+', encoding='utf-8') as j:
                j.writelines([
                    '{\n',
                    '\t"' + '敌方:' + conversionMonsterType(monster_dict['race']) + '/' + monster_dict['name'].replace('・', '') + '":\n',
                    '\t{\n',
                    '\t\t"1":"' + monster_prefix_name[0] + '",\n',
                    '\t\t"2":"' + monster_suffix_name[0].replace('・', '·') + '",\n',
                    '\t\t"3":"' + conversionMonsterType(monster_dict['race']) + '",\n',
                    '\t\t"4":"' + conversionMonsterLevel(monster_dict['type']) + '",\n',
                    '\t\t"5":"' + monster_dict['desc'].replace('\n', '<br>') + '",\n',
                    '\t\t"6":"' + monster_dict['information1'].replace('\n', '<br>') + '",\n',
                    '\t\t"7":"' + monster_dict['information2'].replace('\n', '<br>') + '",\n',
                    '\t\t"8":"' + monster_dict['information3'].replace('\n', '<br>') + '",\n',
                    '\t\t"9":"' + monster_dict['skill1'] + '",\n',
                    '\t\t"10":"' + monster_dict['skill_desc1'].replace('\n', '<br>') + '",\n',
                    '\t\t"11":"' + monster_dict['skill2'] + '",\n',
                    '\t\t"12":"' + monster_dict['skill_desc2'].replace('\n', '<br>') + '",\n',

                    '\t\t"13":"' + monster_dict['skill3'] + '",\n',
                    '\t\t"14":"' + monster_dict['skill_desc3'].replace('\n', '<br>') + '",\n',
                    '\t\t"15":"' + monster_dict['skill4'] + '",\n',
                    '\t\t"16":"' + monster_dict['skill_desc4'].replace('\n', '<br>') + '",\n',

                    '\t\t"17":"' + monster_dict['skill5'] + '",\n',
                    '\t\t"18":"' + monster_dict['skill_desc5'].replace('\n', '<br>') + '",\n',
                    '\t\t"19":"' + monster_dict['skill6'] + '",\n',
                    '\t\t"20":"' + monster_dict['skill_desc6'].replace('\n', '<br>') + '",\n',
                    '\t\t"21":"' + '",\n',
                    '\t\t"22":"' + '",\n',
                    '\t\t"23":"' + '",\n',
                    '\t\t"24":"' + '"\n',
                    '\t}\n',
                    '}'           
                ])
            # 单个模板
            with open('./template/monster/template/' + '[' + str(monster_dict['id']) + ']' + monster_suffix_name[0].replace('・', '·').replace('<', '').replace('>','') + '.txt', mode='w+', encoding='utf-8') as k:
                k.writelines([
                    '{{敌方\n',
                    '|敌方种类=' + monster_prefix_name[0] + '\n',
                    '|敌方名称=' + monster_suffix_name[0].replace('・', '·') + '\n',
                    '|敌方归类=' + conversionMonsterType(monster_dict['race']) + '\n',
                    '|敌方危险等级=' + conversionMonsterLevel(monster_dict['type']) + '\n',
                    '|敌方外观描述=' + monster_dict['desc'].replace('\n', '<br>') + '\n',
                    '|敌方资料1=' + monster_dict['information1'].replace('\n', '<br>') + '\n',
                    '|敌方资料2=' + monster_dict['information2'].replace('\n', '<br>') + '\n',
                    '|敌方资料3=' + monster_dict['information3'].replace('\n', '<br>') + '\n',
                    '|敌方技能1名称=' + monster_dict['skill1'] + '\n',
                    '|敌方技能1描述=' + monster_dict['skill_desc1'].replace('\n', '<br>') + '\n',
                    '|敌方技能2名称=' + monster_dict['skill2'] + '\n',
                    '|敌方技能2描述=' + monster_dict['skill_desc2'].replace('\n', '<br>') + '\n',
                    '|敌方技能3名称=' + monster_dict['skill3'] + '\n',
                    '|敌方技能3描述=' + monster_dict['skill_desc3'].replace('\n', '<br>') + '\n',
                    '|敌方技能4名称=' + monster_dict['skill4'] + '\n',
                    '|敌方技能4描述=' + monster_dict['skill_desc4'].replace('\n', '<br>') + '\n',
                    '|敌方技能5名称=' + monster_dict['skill5'] + '\n',
                    '|敌方技能5描述=' + monster_dict['skill_desc5'].replace('\n', '<br>') + '\n',
                    '|敌方技能6名称=' + monster_dict['skill6'] + '\n',
                    '|敌方技能6描述=' + monster_dict['skill_desc6'].replace('\n', '<br>') + '\n',
                    '|敌方技能7名称=\n',
                    '|敌方技能7描述=\n',
                    '|敌方技能8名称=\n',
                    '|敌方技能8描述=\n',
                    '}}'
                ])
        f.writelines('}')



def main():
    monster_data_list = readFileData('./output/monster')
    print('\033[32;1m<=<=<=<=<=<=<=<=<=<=|执行：提取敌方信息.py 开始|=>=>=>=>=>=>=>=>=>=>', '\033[0m')
    createTemplate(monster_data_list)
    print('\033[32;1m<=<=<=<=<=<=<=<=<=<=|执行：提取敌方信息.py 结束|=>=>=>=>=>=>=>=>=>=>', '\033[0m')


if __name__ == '__main__':
    main()
