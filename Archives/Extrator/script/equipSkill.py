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


def splitValue(value):
    if re.search(r'(?<=\d)\.[1-9](0)(?=\%)', value):
        return value.replace('0%', '%')
    elif re.search(r'(?<=\d)\.00(?=\%)', value):
        return value.replace('.00%', '%')
    elif re.search(r'(?<=\d)\.0(?=\%)', value):
        return value.replace('.0%', '%')
    elif re.search(r'(?<=\d)\.0$', value):
        return value.replace('.0', '')
    elif re.search(r'(?<=\d)\.00$', value):
        return value.replace('.00', '')
    else:
        return value


def createTemplate(data_list):
    if not os.path.exists('./template'):
        os.mkdir('./template')
    if not os.path.exists('./template/equipSkills'):
        os.mkdir('./template/equipSkills')
    # 提取整个批量编辑json 刻印技能
    with open('./template/equipSkills/' + '[all]刻印技能.json', mode='w+', encoding='utf-8') as f:
        f.writelines('{\n')
        for index, data_dict in enumerate(data_list[0]['刻印技能']):
            print('刻印技能：', data_dict['name'])
            f.writelines([
                '\t"' + '刻印技能:' + data_dict['name'] + '":\n',
                '\t{\n',
                '\t\t"1":"' + '红' + '",\n',
                '\t\t"2":"' + data_dict['name'] + '",\n',
                '\t\t"3":"' + data_dict['desc'].replace('\n', '<br>') + '",\n',
                '\t\t"4":"' + (str(splitValue(data_dict['skill_value'][0])) + '",\n' if 0 < len(data_dict['skill_value']) else '",\n'),
                '\t\t"5":"' + (str(splitValue(data_dict['skill_value'][1])) + '",\n' if 1 < len(data_dict['skill_value']) else '",\n'),
                '\t\t"6":"' + (str(splitValue(data_dict['skill_value'][2])) + '",\n' if 2 < len(data_dict['skill_value']) else '",\n'),
                '\t\t"7":"' + (str(splitValue(data_dict['skill_value'][3])) + '",\n' if 3 < len(data_dict['skill_value']) else '",\n'),
                '\t\t"8":"' + (str(splitValue(data_dict['skill_value'][4])) + '",\n' if 4 < len(data_dict['skill_value']) else '",\n'),
                '\t\t"9":"' + (str(splitValue(data_dict['skill_value'][5])) + '",\n' if 5 < len(data_dict['skill_value']) else '",\n'),
                '\t\t"10":"' + (str(splitValue(data_dict['skill_value'][6])) + '",\n' if 6 < len(data_dict['skill_value']) else '",\n'),
                '\t\t"11":"' + (str(splitValue(data_dict['skill_value'][7])) + '"\n' if 7 < len(data_dict['skill_value']) else '"\n'),
                '\t}'+ (',\n' if index + 1 < len(data_list[0]['刻印技能']) else '\n'),
            ])
        f.writelines('}')
    
    print('---------------------------------')
    # 提取整个批量编辑json 刻印跃迁技能
    with open('./template/equipSkills/' + '[all]刻印跃迁技能.json', mode='w+', encoding='utf-8') as f:
        f.writelines('{\n')
        for index, data_dict in enumerate(data_list[0]['刻印跃迁技能']):
            print('刻印跃迁技能：', data_dict['name'].replace('・', '').replace('·', '').replace('Ⅰ', 'I').replace('Ⅱ', 'II').replace('Ⅲ', 'III').replace('Ⅳ', 'IV'))
            f.writelines([
                '\t"' + '刻印跃迁技能:' + data_dict['name'].replace('・', '').replace('·', '').replace('Ⅰ', 'I').replace('Ⅱ', 'II').replace('Ⅲ', 'III').replace('Ⅳ', 'IV') + '":\n',
                '\t{\n',
                '\t\t"1":"' + data_dict['name'].replace('・', '').replace('·', '').replace('Ⅰ', 'I').replace('Ⅱ', 'II').replace('Ⅲ', 'III').replace('Ⅳ', 'IV') + '",\n',
                '\t\t"2":"' + data_dict['effect'].replace('\n', '<br>').replace('$1$', splitValue(data_dict['skill_value'][0])).replace('<color=#ED6117>', '<font color=#ED6117>').replace('</color>', '</font>') + '",\n',
                '\t\t"3":"' + data_dict['desc'].replace('\n', '<br>') + '",\n',
                '\t\t"4":"' + (str(splitValue(data_dict['skill_value'][0])) + '",\n' if 0 < len(data_dict['skill_value']) else '",\n'),
                '\t\t"5":"' + (str(splitValue(data_dict['skill_value'][1])) + '",\n' if 1 < len(data_dict['skill_value']) else '",\n'),
                '\t\t"6":"' + (str(splitValue(data_dict['skill_value'][2])) + '",\n' if 2 < len(data_dict['skill_value']) else '",\n'),
                '\t\t"7":"' + "红" + '"\n'
                '\t}'+ (',\n' if index + 1 < len(data_list[0]['刻印跃迁技能']) else '\n'),
            ])
        f.writelines('}')


def main():
    data_list = readFileData('./output/equipSkills')
    print('\033[32;1m<=<=<=<=<=<=<=<=<=<=|执行：提取刻印技能.py 开始|=>=>=>=>=>=>=>=>=>=>','\033[0m')
    createTemplate(data_list)
    print('\033[32;1m<=<=<=<=<=<=<=<=<=<=|执行：提取刻印技能.py 结束|=>=>=>=>=>=>=>=>=>=>','\033[0m')


if __name__ == '__main__':
    main()
