import os
import io
import sys
import json

sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8')


def readFileData(directory):
    data_list = list()
    for root, dirs, files in os.walk(directory):
        for file in files:
            with open(os.path.join(root, file), mode='r', encoding='utf-8') as f:
                data_dict = json.load(fp=f)
                data_list.append(data_dict)
    return data_list


def ConvertItemRare(rare):
    match rare:
        case 1:
            return '1星'
        case 2:
            return '2星'
        case 3:
            return '3星'
        case 4:
            return '4星'
        case 5:
            return '5星'
        case default:
            return rare


def createTemplate(data_list):
    if not os.path.exists('./template'):
        os.mkdir('./template')
    if not os.path.exists('./template/gift'):
        os.mkdir('./template/gift')
        os.mkdir('./template/gift/json')
        os.mkdir('./template/gift/temp')

    # 提取所有类型的批量编辑json
    with open('./template/gift/json/all.json', mode='w+', encoding='utf-8') as f:
        f.writelines('{\n')
        for index, data_dict in enumerate(data_list[0]):
            print('礼物：', data_dict['id'], data_dict['name'])
            with open('./template/gift/temp/' + data_dict['name'] + '.txt', mode='w+', encoding='utf-8') as j:
                j.writelines([
                    '{{礼物\n',
                    '|礼物名称=' + data_dict['name'] + '\n',
                    '|礼物稀有度=' + str(data_dict['rare']) + '\n',
                    '|礼物对应角色=' + data_dict['hero'] + '\n',
                    '|礼物好感度加成=+5\n',
                    '|礼物获取方式=签到\n',
                    '|礼物备注信息=\n',
                    '|礼物描述信息=' + data_dict['desc'].replace('\n', '<br>').replace('<color=#9A9A9A>', '').replace('</color>', '').replace('……', '......') + '\n',
                    '}}'
                ])
                j.close()
            
            f.writelines([
                '\t"' + '礼物:' + data_dict['name'] + '":\n',
                '\t{\n',
                '\t\t"1":"' + data_dict['name'] + '",\n',
                '\t\t"2":"' + str(data_dict['rare']) + '",\n',
                '\t\t"3":"' + data_dict['hero'] + '",\n',
                '\t\t"4":"+5",\n',
                '\t\t"5":"签到",\n',
                '\t\t"6":"",\n',
                '\t\t"7":"' + data_dict['desc'].replace('\n', '<br>').replace('<color=#9A9A9A>', '').replace('</color>', '').replace('……', '......') + '"\n',
                '\t}'+ (',\n' if index + 1  < len(data_list[0]) else '\n')
            ])
        f.writelines('}')

def main():
    data_list = readFileData('./output/gift')
    createTemplate(data_list)


if __name__ == '__main__':
    main()
