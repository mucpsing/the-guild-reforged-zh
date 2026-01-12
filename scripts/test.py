# -*- coding: utf-8 -*-
#
# @Author: CPS
# @email: 373704015@qq.com
# @Date: 2025-12-23 09:07:13.742399
# @Last Modified by: CPS
# @Last Modified time: 2025-12-23 09:07:10.782272
# @file_path "W:\CPS\MyProject\projsect_persional\行会2 Reforged翻译\scripts"
# @Filename "test.py"
# @Description: 功能描述
#
from io import TextIOWrapper
import os, sys

sys.path.append("..")

from os import path
from pathlib import Path
from pydantic import BaseModel


from openai import OpenAI

# 必填：从服务管控页面获取对应服务的APIKey和API Base
api_base = "http://maas-api.cn-huabei-1.xf-yun.com/v1"
api_key = ""  # 请替换为你的实际API Key

client = OpenAI(api_key=api_key, base_url=api_base)


def read_dbt(dbt_file: str):
    with open(dbt_file, "r", encoding="UTF-16") as f:
        for each_line in f.readlines():
            if len(each_line) > 0 and each_line != "\n":
                print(each_line.strip().strip("\n"))


def unified_chat_test(model_id, messages, use_stream=False, extra_body={}):
    """
    一个统一的函数，用于演示多种调用场景（已开启深度思考配置）。

    :param model_id: 要调用的模型ID。
    :param messages: 对话消息列表。
    :param use_stream: 是否使用流式输出。
    :param extra_body: 包含额外请求参数的字典，如 response_format。
    """
    try:
        response = client.chat.completions.create(
            model=model_id,
            messages=messages,
            stream=use_stream,
            # ===== 开启深度思考的核心参数修改 =====
            temperature=0.2,  # 降低随机性，提升严谨性（核心配置）
            top_p=0.3,  # 约束采样范围，聚焦高概率正确内容
            presence_penalty=0.3,  # 强化主题一致性，不偏离翻译任务
            frequency_penalty=0.2,  # 避免重复输出，提升翻译丰富度
            # ====================================
            max_tokens=8192,
            extra_headers={"lora_id": "0"},  # 调用微调大模型时,对应替换为模型服务卡片上的resourceId
            stream_options={"include_usage": True},
            extra_body=extra_body,
        )

        if use_stream:
            # 处理流式响应
            full_response = ""
            print("--- 流式输出 ---")
            for chunk in response:
                if hasattr(chunk.choices[0].delta, "content") and chunk.choices[0].delta.content:
                    content = chunk.choices[0].delta.content
                    print(content, end="", flush=True)
                    full_response += content
            print("\n\n--- 完整响应 ---")
            print(full_response)
        else:
            # 处理非流式响应
            message = response.choices[0].message
            # print("--- 非流式输出 ---", message.content)

            return message.content

    except Exception as e:
        print(f"请求出错: {e}")


if __name__ == "__main__":
    rule_file = open(path.abspath("./翻译规则.md"), "r", encoding="utf8")
    rule_str = rule_file.read()
    rule_file.close()
    model_id = "xop3qwen1b7"  # 必填：调用大模型时，对应为推理服务的模型卡片上对应的modelId
    SPLITER = "   "

    # 1. 普通非流式调用（已优化系统指令，强化深度思考）
    # print("********* 1. 普通非流式调用（深度思考模式） *********")
    en = '6002   "_BUILDING_Robber1_REQUIREMENTS_+0"   "Requirements: Rogue, level 1"   |"   |\n'
    gm = '6002   "_BUILDING_Robber1_REQUIREMENTS_+0"   "Voraussetzungen: Gauner, Stufe 1"   |\n'
    plain_messages = [
        {
            "role": "system",
            "content": rule_str,
        },
        {
            "role": "user",
            "content": f"这是英文：{en}， 这是德语：{gm}，翻译成中文",
        },
    ]
    res = unified_chat_test(model_id, plain_messages, use_stream=False)
    print("res: ", res)
    exit()

    # 2. 普通流式调用（如需开启深度思考，参数已在函数内统一配置）
    # print("\n********* 2. 普通流式调用 *********")
    # stream_messages = [{"role": "user", "content": "写一首关于夏天的诗。"}]
    # unified_chat_test(model_id, stream_messages, use_stream=True)

    # # 3. JSON Mode 调用（深度思考参数已统一配置）
    # print("\n********* 3. JSON Mode 调用 *********")
    # json_messages = [
    #     {"role": "user", "content": "请给我一个关于上海的JSON对象，包含城市名称(city)和人口数量(population)。"}
    # ]
    # json_extra_body = {
    #     "response_format": {"type": "json_object"},
    #     "search_disable": True,  # JSON Mode下建议关闭搜索
    # }
    # unified_chat_test(
    #     model_id, json_messages, use_stream=False, extra_body=json_extra_body
    # )

    # # 4. 测试stop和前缀续写功能（深度思考参数已统一配置）
    # print("\n********* 4. 测试stop和前缀续写功能 *********")
    # print("设置stop词: ['。', '！'] - 模型遇到句号或感叹号时会停止生成")
    # stream_messages = [{"role": "user", "content": "给我解释下1加1等于多少。"}]
    # unified_chat_test(
    #     model_id,
    #     stream_messages,
    #     use_stream=True,
    #     extra_body={"stop": ["。", "！"], "continue_final_message": True},
    # )

    en_dbt = path.abspath(r"../English/DB/Text.dbt")
    gm_dbt = path.abspath(r"../German/DB/Text.dbt")

    en_file = open(en_dbt, "r", encoding="utf16")
    gm_file = open(gm_dbt, "r", encoding="utf16")
    start = 6290
    end = 6500
    new_file = open(f"{start}_{end}.dbt", "w+", encoding="utf16")

    gm_lines = gm_file.readlines()
    en_lines = en_file.readlines()

    def get_line_from_line_id(lines, search_line_id: str):
        start_index = 0
        for each_line in lines:
            if "// Vanilla lines" in each_line:
                start_index = line_index
            if start_index == 0:
                pass
            elif each_line != "\n" and len(each_line) > 0:
                line_list = each_line.split(SPLITER)

                if len(line_list) == 4:
                    line_id, line_name, line_context, end_mark = line_list
                    if search_line_id == line_id:
                        print("gm_each_line: ", each_line)
                        return line_context
                    else:
                        continue

        return ""

    line_index = 0
    start_index = 0
    max_count = 12
    handler_count = 0
    for en_each_line in en_lines:
        if handler_count >= max_count:
            break

        if f"{start}   " in en_each_line:
            start_index = line_index

        if start_index == 0:
            pass
        elif en_each_line != "\n" and len(en_each_line) > 0:
            print("en_each_line: ", en_each_line)

            en_line_list = en_each_line.split(SPLITER)
            if len(en_line_list) >= 4:
                en_line = en_each_line
                en_line_id, en_line_name, en_line_context, en_end_mark = en_line_list
                print("en_line_context: ", en_line_context)

                gm_line_context = get_line_from_line_id(gm_lines, en_line_id)
                print("gm_line_context: ", gm_line_context)
                if gm_line_context and len(gm_line_context) > 0:
                    plain_messages[1]["content"] = f"英文：{en_line_context}，\n 德语：{gm_line_context}，\n 翻译成中文"
                    zh_line_context = unified_chat_test(model_id, plain_messages)

                    # print("zh_line_context: ", zh_line_context)

                    if zh_line_context and len(zh_line_context) > 0:
                        en_each_line = f"{zh_line_context}\n"
                        zh_line_res = (
                            f"{en_line_id}{SPLITER}{en_line_name}{SPLITER}{zh_line_context}{SPLITER}{en_end_mark}"
                        )
                        print("zh_line_res: ", zh_line_res)
                        # new_file.write(zh_line_res)
                        handler_count += 1
                        continue

        # new_file.write(en_each_line)
        line_index += 1

    en_file.close()
    gm_file.close()
    new_file.close()
    # read_dbt(en_dbt)
