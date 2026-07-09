import os
import json
from PIL import Image
from shutil import copy


def readFileData(directory):
    data_list = list()
    for root, dirs, files in os.walk(directory):
        for file in files:
            with open(os.path.join(root, file), mode='r', encoding='utf-8') as f:
                data_dict = json.load(fp=f)
                data_list.append(data_dict)
    return data_list


def createTemplate(data_list):
    if not os.path.exists('./template'):
        os.mkdir('./template')
    if not os.path.exists('./template/matrixAffix'):
        os.mkdir('./template/matrixAffix')
    if not os.path.exists('./template/matrixAffix/icon'):
        os.mkdir('./template/matrixAffix/icon')
    # 提取整个批量编辑json
    with open('./template/matrixAffix/' + '[all].json', mode='w+', encoding='utf-8') as f:
        f.writelines('{\n')
        for index, data_dict in enumerate(data_list[0]):
            # 控制台提示
            print('记忆珍宝：' + data_dict['name'])

            # 写json数据
            f.writelines([
                '\t"' + '记忆珍宝:' + data_dict['name'] + '":\n',
                '\t{\n',
                '\t\t"1":"' + data_dict['name'] + '",\n',
                '\t\t"2":"' + data_dict['rare'] + '",\n',
                '\t\t"3":"' + data_dict['desc'] + '"\n',
                '\t}' + (',\n' if index + 1 < len(data_list[0]) else '\n'),
            ])

            # 提取图标
            if not os.path.exists(os.getcwd() + './Sprite'):
                print('No directory: ./Sprite')
            else:
                for file in os.listdir('./Sprite'):
                    if data_dict['icon'] in file:
                        img = Image.open(os.getcwd() + '/Sprite/' + file)
                        if img.size == (156, 156):
                            copy(os.getcwd() + '/Sprite/' + file,
                                 './template/matrixAffix/icon/' + '记忆珍宝图标_' + data_dict['rare'] + '_' + data_dict[
                                     'name'] + '.png')
        f.writelines('}')
        f.close()


def main():
    data_list = readFileData('./output/matrixAffix')
    print(data_list)
    print('\033[32;1m<=<=<=<=<=<=<=<=<=<=|执行：提取记忆珍宝.py 开始|=>=>=>=>=>=>=>=>=>=>', '\033[0m')
    createTemplate(data_list)
    print('\033[32;1m<=<=<=<=<=<=<=<=<=<=|执行：提取记忆珍宝.py 结束|=>=>=>=>=>=>=>=>=>=>', '\033[0m')


if __name__ == '__main__':
    main()
