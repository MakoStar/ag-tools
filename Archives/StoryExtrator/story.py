import re

regex_code = r"Play\d+\s+=\s+function(.*?)end,"
regex_name = r".*StoryNameCfg\[(\d+)\].name.*"
regex_text = r".*StoryWordCfg\[(\d+)\].content.*"
regex_choice = r".*StoryChoiceCfg\[(\d+)\].name.*"
regex_play = r"/*Play(\d+)\s+="

with open("./Story101000102.lua", encoding="utf-8") as file:
    matches = re.finditer(regex_code, file.read(), re.MULTILINE | re.DOTALL)
    obj = {}
    for matchNum, match in enumerate(matches, start=1):
        story_index = re.findall(regex_play, match.group(), re.MULTILINE | re.DOTALL)
        story_character_name = re.findall(regex_name, match.group(), re.MULTILINE | re.DOTALL)
        story_text_content = re.findall(regex_text, match.group(), re.MULTILINE | re.DOTALL)
        story_choice_text = re.findall(regex_choice, match.group(), re.MULTILINE | re.DOTALL)
        obj[str(story_index)] = {
            "id": matchNum,
            "name": story_character_name,
            "text": story_text_content,
            "choice": story_choice_text
        }
    # print(obj)




