# -*- coding: utf-8 -*-
#
# @Author: CPS
# @email: 373704015@qq.com
# @Date: 2025-12-23 17:05:25.634888
# @Last Modified by: CPS
# @Last Modified time: 2025-12-23 17:05:25.634888
# @file_path "W:\CPS\MyProject\projsect_persional\行会2-Reforged翻译\scripts"
# @Filename "打印方便复制给ai翻译.py"
# @Description: 给deepseek用
#
import os, sys

sys.path.append("..")

from os import path
from pathlib import Path
from pydantic import BaseModel
import re

PATTERN = r"^(\d+)\s+\"(.*)\"\s+\"(.*)\"\s+\|$"


def parser_lines_to_obj(line_list):
    res = {}
    for each in line_list:
        each = each.rstrip()
        match = re.match(PATTERN, each)
        if match:
            res[str(match.group(1))] = {"raw": each, "action": match.group(2), "content": match.group(3)}

    return res


if __name__ == "__main__":
    en_dbt = path.abspath(r"../English/DB/Text.dbt")
    gm_dbt = path.abspath(r"../German/DB/Text.dbt")
    en_file = open(en_dbt, "r", encoding="utf16")
    gm_file = open(gm_dbt, "r", encoding="utf16")

    gm_lines = gm_file.readlines()
    en_lines = en_file.readlines()

    gm_obj = parser_lines_to_obj(gm_lines)
    en_obj = parser_lines_to_obj(en_lines)

    start_id = "1108"
    end_count = 200

    count = 0

    found_start = False
    found_end = False

    err_list = []

    for k, v in gm_obj.items():
        try:
            if count >= end_count:
                found_end = True

            if start_id == k:
                found_start = True

            if found_start:
                if gm_obj[k] and en_obj[k]:
                    print(en_obj[k]["raw"])
                    print(gm_obj[k]["raw"])

                    count += 1
            if found_end:
                exit()
        except Exception as e:
            err_list.append(f"{en_obj[k]['raw']}\n{gm_obj[k]['raw']}")

    if len(err_list) > 0:
        print(f"错误{len(err_list)}个")
        for each_err in err_list:
            print(each_err)
