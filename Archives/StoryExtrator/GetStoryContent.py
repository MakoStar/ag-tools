#!/usr/bin/env python
# -*- coding:utf-8 -*-

"""
@Project  : Py
@File     : GetStoryContent.py.py
@Date     : 2023-08-20 17:35
@Author   : MakoStar
"""
import re
import json
import lupa
from lupa import LuaRuntime

lua = LuaRuntime(unpack_returned_tuples=True)


class StoryContentGenerator(object):
    def __init__(self):
        self.all_chapter_story_content_data = []
        self.story_config_table = self.read_lua_module_data("./LuaModule/StoryCfg.lua")
        self.story_name_config_table = self.read_lua_module_data("./LuaModule/StoryNameCfg.lua")
        self.story_word_config_1_table = self.read_lua_module_data("./LuaModule/StoryWordCfg.lua")
        self.story_word_config_2_table = self.read_lua_module_data("./LuaModule/StoryWordCfg2.lua")
        self.story_choice_config_table = self.read_lua_module_data("./LuaModule/StoryChoiceCfg.lua")
        self.get_all_chapter_story_data()
        self.get_all_chapter_story_content()

    @staticmethod
    def read_lua_module_data(lua_module_path):
        with open(lua_module_path, encoding="utf-8") as lua_module_file:
            lua_module_code = lua_module_file.read()
            lua_module_exports_table = lua.execute(lua_module_code)
            return lua_module_exports_table

    def get_all_chapter_story_data(self):
        story_config_table = self.story_config_table
        if lupa.lua_type(story_config_table) == "table":
            for _, story_id in enumerate(list(story_config_table)):
                story_data_object = {
                    "id": story_id,
                    "name": story_config_table[story_id]["name"],
                    "desc": story_config_table[story_id]["desc"],
                    "content": []
                }
                self.all_chapter_story_content_data.append(story_data_object)

    def get_story_nick_name_char(self, nick_name_id_list):
        if isinstance(nick_name_id_list, list):
            story_name_id = nick_name_id_list[0] if len(nick_name_id_list) else ""
            if not story_name_id:
                return ""
            try:
                nick_name = self.story_name_config_table[int(story_name_id)]["name"]
                return nick_name
            except Exception as err:
                print(err)
        else:
            return ""

    def get_story_content_text(self, story_content_id_list):
        if isinstance(story_content_id_list, list):
            story_content_id = story_content_id_list[0] if len(story_content_id_list) else ""
            if not story_content_id:
                return ""
            try:
                nick_name = self.story_word_config_1_table[int(story_content_id)]["content"]
                return nick_name
            except Exception as err:
                try:
                    nick_name = self.story_word_config_2_table[int(story_content_id)]["content"]
                    return nick_name
                except Exception as err:
                    print(err)
        else:
            return ""

    def get_story_choice_text(self, story_choice_id_list):
        if isinstance(story_choice_id_list, list):
            story_choice_id = story_choice_id_list[0] if len(story_choice_id_list) else ""
            if not story_choice_id:
                return ""
            try:
                choice_text = self.story_choice_config_table[int(story_choice_id)]["name"]
                return choice_text
            except Exception as err:
                print(err)
        else:
            return ""

    def get_chapter_story_content(self, chapter_story_id):
        regex_lua_func_scope_code = r"Play\d+\s+=\s+function(.*?)end,"
        regex_story_nike_name = r".*StoryNameCfg\[(\d+)\].name.*"
        regex_story_content_text = r".*StoryWordCfg\[(\d+)\].content.*"
        regex_story_choice_text = r".*StoryChoiceCfg\[(\d+)\].name.*"
        regex_story_play_index = r"/*Play(\d+)\s+="
        try:
            with open("./StoryContent/Story{id}.lua".format(id=str(chapter_story_id)), encoding="utf-8") as story_file:
                # lua func scope: Play123456 = function ... end
                matches_lua_play_func_scope_code = re.finditer(regex_lua_func_scope_code, story_file.read(), re.MULTILINE | re.DOTALL)
                current_story_data_list = []
                for match_num, match_map in enumerate(matches_lua_play_func_scope_code, start=1):
                    story_play_index_list = re.findall(regex_story_play_index, match_map.group(), re.MULTILINE | re.DOTALL)
                    story_nick_name_list = re.findall(regex_story_nike_name, match_map.group(), re.MULTILINE | re.DOTALL)
                    story_content_text_list = re.findall(regex_story_content_text, match_map.group(), re.MULTILINE | re.DOTALL)
                    story_choice_text_list = re.findall(regex_story_choice_text, match_map.group(), re.MULTILINE | re.DOTALL)

                    story_nick_name = self.get_story_nick_name_char(story_nick_name_list)
                    story_content_text = self.get_story_content_text(story_content_text_list)
                    story_choice_text = self.get_story_choice_text(story_choice_text_list)

                    current_story_data_list.append({
                        "id": match_num,
                        "name": story_nick_name,
                        "text": story_content_text,
                        "choice": story_choice_text
                    })

                return current_story_data_list
        except FileNotFoundError as err:
            print("FileNotFoundError", chapter_story_id, err)

    def get_all_chapter_story_content(self):
        all_chapter_story_content_data = self.all_chapter_story_content_data
        if isinstance(all_chapter_story_content_data, list):
            for chapter_story_data_map_index, chapter_story_data_map in enumerate(all_chapter_story_content_data):
                print("[Info] 当前执行: \tid={id} \tprogress={cur}/{len}".format(id=chapter_story_data_map["id"], cur=chapter_story_data_map_index + 1, len=len(all_chapter_story_content_data)))
                story_content = self.get_chapter_story_content(chapter_story_data_map["id"])
                self.all_chapter_story_content_data[chapter_story_data_map_index]["content"] = story_content


if __name__ == '__main__':

    story_content_generator = StoryContentGenerator()
    all_chapter_story_content = story_content_generator.all_chapter_story_content_data
    save_story_content = json.dumps(all_chapter_story_content, indent=4,ensure_ascii=False)
    with open("./StoryContent.json", "w+", encoding="utf-8") as save_json_file:
        save_json_file.write(save_story_content)
        print(story_content_generator.all_chapter_story_content_data)
    # print(story_content_generator.all_chapter_story_content_data)




