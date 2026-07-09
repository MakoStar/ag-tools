# -*- coding: utf-8 -*-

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


def convertRewardTemplate(reward_list):
    reward_template_string = ''
    for i,v in enumerate(reward_list):
        reward_template_string += '{{小物品图标|' + v['name'] + '|' + str(v['number']) + '}}'
    print(reward_template_string)
    return reward_template_string


def convertRewardJsonTemplate(reward_dict):
    reward_template_object = {}
    for index, data_dict in enumerate(reward_dict):
        reward_template_object['id'] = reward_dict['id']
        reward_template_object['name'] = reward_dict['name']
        reward_template_object['category'] = reward_dict['type_id']
        reward_template_object['type'] = reward_dict['is_hide']
        reward_template_object['desc'] = reward_dict['desc']
        reward_template_object['reward'] = {}
        reward_template_object['reward']['item'] = []
        reward_template_object['reward']['count'] = []
        reward_dict['reward'].sort(key=lambda v: 1 if v['name'] == '移转之辉' else 2)
        for i,v in enumerate(reward_dict['reward']):
            reward_template_object['reward']['item'].append(v['name'])
            reward_template_object['reward']['count'].append(v['number'])
    return reward_template_object


def createTemplate(data_list):
    if not os.path.exists('./template'):
        os.mkdir('./template')
    if not os.path.exists('./template/achievement'):
        os.mkdir('./template/achievement')

    # with open('./template/achievement/' + '[all].txt', mode='w+', encoding='utf-8') as f:
    #     for index, data_dict in enumerate(data_list):
    #         achievement_id = data_dict['id']
    #         achievement_name = data_dict['name']
    #         achievement_desc = data_dict['desc']
    #         achievement_type = data_dict['type_id']
    #         achievement_is_hide = data_dict['is_hide']
    #         achievement_reward = convertRewardTemplate(data_dict['reward'])
    #         f.writelines([
    #             '{{成就任务表行|%s|%s|%s|%s|%s|%s}}\n'%(achievement_id, achievement_name, achievement_type, achievement_is_hide, achievement_desc, achievement_reward)
    #         ])
    #         print(data_dict)

    with open('./template/achievement/' + '[all].json', mode='w+', encoding='utf-8') as j:
        result = []
        for index, data_dict in enumerate(data_list):
            data = convertRewardJsonTemplate(data_dict)
            result.append(data)
        json.dump(result, j, ensure_ascii=False,indent=4, separators=(',', ': '))


def main():
    data_list = readFileData('./output/achievement')
    # print(data_list)
    createTemplate(data_list)

if __name__ == '__main__':
    main()
