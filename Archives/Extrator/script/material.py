import os
import re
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
    if not os.path.exists('./template/material'):
        os.mkdir('./template/material')
        os.mkdir('./template/material/json')
        os.mkdir('./template/material/temp')

    # 提取所有类型的批量编辑json
    for index, data_dict in enumerate(data_list[0]):
        with open('./template/material/json/' + 'material' + '-type-' + str(index + 1) + '.json', mode='w+', encoding='utf-8') as f:
            f.writelines('{\n')
            for i, v in enumerate(data_dict):
                if not os.path.exists('./template/material/temp/' + 'material' + '-type-' + str(index + 1)):
                    os.mkdir('./template/material/temp/' + 'material' + '-type-' + str(index + 1))
                with open('./template/material/temp/' + 'material' + '-type-' + str(index + 1) +'/' + v['name'] + '.txt', mode='w+', encoding='utf-8') as j:
                    j.writelines([
                        '{{材料\n',
                        '|材料名称=' + v['name'] + '\n',
                        '|材料种类=\n',
                        '|材料稀有度=' + str(ConvertItemRare(v['display_rare'])) +'\n',
                        '|材料神系类型=\n',
                        '|材料备注信息=\n',
                        '|材料获取方式=\n',
                        '|材料描述=' + v['desc'].replace('\n', '<br>').replace(
                            '<color=#9A9A9A>', '').replace('</color>', '') if 'desc' in v else "" + '\n',
                        '}}'
                    ])
                    j.close()
                print('材料：', v['name'], v['id'])
                f.writelines([
                    '\t"' + '材料:' + v['name'] + '":\n',
                    '\t{\n',
                    '\t\t"1":"' + v['name'] + '",\n',
                    '\t\t"2":"种类",\n',
                    '\t\t"3":"' + str(ConvertItemRare(v['display_rare'])) + '",\n',
                    '\t\t"4":"神系",\n',
                    '\t\t"5":"备注",\n',
                    '\t\t"6":"获取",\n',
                    '\t\t"7":"' + v['desc'].replace('\n', '<br>').replace(
                        '<color=#9A9A9A>', '').replace('</color>', '') if 'desc' in v else "" + '"\n',
                    '\t}'+ (',\n' if i + 1  < len(data_dict) else '\n')
                ])
            f.writelines('}')

def main():
    data_list = readFileData('./output/material')
    createTemplate(data_list)


if __name__ == '__main__':
    main()
