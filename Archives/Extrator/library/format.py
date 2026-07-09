import os
import re

import json
from sys import argv


class Format(object):
    def __init__(self, directory) -> None:
        self.file_path = os.getcwd() + os.sep + directory + os.sep
        self.file_list = os.listdir(os.path.split(self.file_path)[0])

    def formatJson(self):
        for i in self.file_list:
            if re.match('.*(.json)', i):
                try:
                    f = open(self.file_path + i, "r", encoding="UTF-8")
                    o = f.read()
                except UnicodeDecodeError:
                    f = open(self.file_path + i, "r", encoding="GBK")
                    o = f.read()
                except Exception as e:
                    print(e)
                    f = open(self.file_path + i, "r", encoding="gb18030")
                    o = f.read()
                finally:
                    j = json.loads(o)
                    with open(self.file_path + i, "w", encoding="UTF-8") as l:
                        json.dump(j, l, indent=4, ensure_ascii=False)


if __name__ == "__main__":
    directory = argv[1]
    # directory = "../output/hero"
    formatData = Format(directory)
    formatData.formatJson()
