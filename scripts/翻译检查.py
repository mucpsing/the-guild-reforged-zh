# -*- coding: utf-8 -*-
#
# @Author: CPS
# @email: 373704015@qq.com
# @Date: 2025-12-24 16:12:50.046414
# @Last Modified by: CPS
# @Last Modified time: 2025-12-24 16:12:50.046414
# @file_path "W:\CPS\MyProject\projsect_persional\行会2-Reforged翻译\scripts"
# @Filename "翻译检查.py"
# @Description: 检查
#
import os, sys

sys.path.append("..")

from os import path
from pathlib import Path
from pydantic import BaseModel
import re

l = """
184   "OverheadSymbolHPInc"   "$C[255,255,255]HP: +%1i"   |
"""
PATTERN = r"^(\d+)\s+\"(.*)\"\s+\"(.*)\"\s+\|$"


def read_file(file: str):
    f = open(file, "r", encoding="utf16")
    data = f.readlines()
    f.close()
    return data


class DataObjT(BaseModel):
    raw: str
    id: int
    action: str
    content: str


def parser_lines_to_obj(line_list) -> list[DataObjT]:
    res = {}
    for each in line_list:
        each = each.rstrip()
        match = re.match(PATTERN, each)
        if match:
            res[str(match.group(2))] = DataObjT(
                **{
                    "raw": each,
                    "id": int(match.group(1)),
                    "action": match.group(2),
                    "content": match.group(3),
                }
            )

    return res


if __name__ == "__main__":
    en_lines = read_file(path.abspath(r"../English/DB/Text.dbt"))
    gm_lines = read_file(path.abspath(r"../German/DB/Text.dbt"))
    zh_lines = read_file(path.abspath(r"../Chinese/DB/Text.dbt"))
    zh_lines_plus = read_file(path.abspath(r"./翻译并转码后1.dbt"))

    zh_Alpha2_lines = read_file(path.abspath(r"../0.1(Alpha2)汉化/DB/Text.dbt"))

    new_zh_lines = read_file(path.abspath(r"./new.dbt"))

    gm_obj = parser_lines_to_obj(gm_lines)
    en_obj = parser_lines_to_obj(en_lines)
    zh_obj = parser_lines_to_obj(zh_lines)
    zh_lines_plus_obj = parser_lines_to_obj(zh_lines_plus)

    zh_Alpha2_obj = parser_lines_to_obj(zh_Alpha2_lines)

    new_zh_obj = parser_lines_to_obj(new_zh_lines)

    # 逐行检查
    res = []
    for each_gm_key in gm_obj.keys():
        if each_gm_key not in new_zh_obj:
            print(gm_obj[each_gm_key].raw)
            if each_gm_key in en_obj:
                print(en_obj[each_gm_key].raw)
            else:
                gm_obj[each_gm_key].raw

    # 合并
    # new_f = open("./new.dbt", "w", encoding="utf16")

    # with open(path.abspath(r"../English/DB/Text.dbt"), "r", encoding="utf16") as f:
    #     for each in f.readlines():
    #         new_line = each
    #         each_match = re.match(PATTERN, each.rstrip())
    #         if each and len(each) > 0 and each != "\n" and each_match:
    #             if each_match.group(2) in zh_Alpha2_obj:
    #                 new_line = f"{zh_Alpha2_obj[each_match.group(2)].raw}\n"
    #             elif each_match.group(2) in zh_lines_plus_obj:
    #                 new_line = f"{zh_lines_plus_obj[each_match.group(2)].raw}\n"
    #             else:
    #                 print(zh_obj[each_match.group(2)].raw)

    #         new_f.write(new_line)
    # new_f.close()
