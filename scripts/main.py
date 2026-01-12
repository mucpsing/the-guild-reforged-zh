# -*- coding: utf-8 -*-
#
# @Author: CPS
# @email: 373704015@qq.com
# @Date: 2025-12-23 17:05:25.634888
# @Last Modified by: CPS
# @Last Modified time: 2025-12-23 17:05:25.634888
# @file_path "W:\CPS\MyProject\projsect_persional\行会2-Reforged翻译\scripts"
# @Filename "main.py"
# @Description: 暂时作为测试入口
#
import os, sys

sys.path.append("..")

from os import path
from pathlib import Path
from pydantic import BaseModel
import re

if __name__ == "__main__":
    pattern = r"^(\d+)\s+\"(.*)\"\s+\"(.*)\"\s+\|$"

    text = r'16010   "_UPGRADE_WeaponShelter_TOOLTIP_+0"   "The weapons of your careless men are locked in this chamber so that they will not injure themselves on all the swords, axes, and spears lying around after they have once again had too much to drink."   |'

    match = re.match(pattern, text)

    if match:
        print(match.group(1))
        print(match.group(2))
        print(match.group(3))
