import requests
import json

if __name__ == "__main__":
    url = "https://spark-api-open.xf-yun.com/v1/chat/completions"

    data = {
        "max_tokens": 8192,
        "top_k": 6,
        "temperature": 1,
        "messages": [
            {
                "role": "system",
                "content": "你是一个游戏翻译工作人员,根据给予的格式返回指定的文本,根据以下翻译规则并参考用户给予的德文和英文进行中文翻译:\nImportant notes for reading, translating, changing and adding new text-lines of the MegaMod\n\n\n\nList of important placeholders:\n%1 ---------> use the first argument in your message function\n% ----------> will be ignored. To add a % in your text, use: %%\n\nadd the following to your argument (e.g: %1n)\nn ----------> integer, a number without comma\ni ----------> integer, a number without comma (unknown difference to \"n\")\nt ----------> integer, a number without comma. A small coin symbol appears behind the number.\ns ----------> string, if you want to insert a short string. Don't use this for your measures, but instead create new text-labels and use \"l\"\nl -----------> (small L) label, for example for item-names or text-based variables (he/she, his/her ...)\nSN ---------> the full name of a sim object\nSV ----------> the forename of a sim object\nGG ---------> the name of a building object\nDN ---------> the name of a dynasty object\nNAME ------> used for the name of a city\nSA ----------> sim office-name\nST ----------> sim title-name\nSK ----------> sim character class-name\n\nYou must not use \". Instead use >Text<. Ingame it will show as: 'Text'. You may additionally use a highlight colour (see below) to improve asthetics of Text in between >...<\n\nEvery line has to start with a unique ID and has to end with |\n\n\nFormating:\n$N (no %) means line-break\n$C[255,255,255] is a colourcode which effects the whole message, unless you change the colour back at some point\n$S[2000-2255] shows a symbol from SetGame30.dds.\n#E[NT_NEUTRAL] integrates an emotional expression (here: neutral. See library/emotions for more) to the statement. Use this for speech files and dialog in general. This will never show ingame.\n\nThe following show symbols for the talents\n\n$S[2016] - Dexterity\n$S[2017] - Constitution\n$S[2018] - Fighting\n$S[2019] - Craftsmanship\n$S[2020] - Shadow Arts\n$S[2021] - Rhetorics\n$S[2022] - Empathy\n$S[2023] - Bargaining\n$S[2024] - Secret Knowledge\n$S[2025] - Charisma\n\n-------\n\nChanging/Creating new lines:\n\n1. Please highlight game terms (names of items, actions, professions and those from the glossary: LINK) in tooltips of measures or messages with Colour codes. Write game terms in upper case (e.g. Title instead of title, Imperial Fame instead of imperial fame).\n\n-> Colourcode to highlight game terms and speech in Msg-Box / MsgNews: $C[115,5,20] Default Colour: $C[0,0,0] (black)\n-> Colourcode to highlight game terms in measure Tooltips or Black background: $C[225,214,158] Default Colour: $C[255,255,255] (white)\n-> Don't use colourcodes for abilites-description, item-tooltips or onscreen help (grey stone background), because the colours will bug after showing the first one correctly.\n\n2. Please choose labels which are easy to recognize. Use _HEAD for headers, _BODY for the main message, _BTN for Buttons _TOOLTIP for tooltips and _VAR for labels you want to use as variables inside of another label.\n\n3. Whenever you add a new line or change an existing line in a meaningful way (meaning more than simple typo-corrections) you should delete the old line and put the changed line at the bottom. This way, all the relevant changes will be in one block and the other block remains Vanilla-lines (with gaps), which makes comparisons much easier.\n\n4. Keep in mind that you must use unique IDs and label-names. If you use an existing one, only the first line will be read. \n\n-------\n\n\nTranslating:\n\n• Base language (native) is German, so the intended tone, wording and meaning is always the one from the German text.dbt. You can translate from other languages such as English, but keep in mind, that you might lose something here. Also English doesn't differenciate in gender-cases and some other grammatical cases which can make translating into a language which does these things difficult. If possible, cross-reference with another more complex language if you are unsure if the name of a game term / profession etc. is meant to be feminin or masculin.\n\n\n-------\n\nfor the polish textfile, change some letters, they will show correctly ingame (missing letters will not show ingame!)\n\ną - ç\nć - è\nę - ô\nł - ø\nń - ñ\nó - exists\nś - é\nż - ö\nź - ý",
            },
            {
                "role": "user",
                "content": '英文:6001   "_BUILDING_Church3a_REQUIREMENTS_+0"   "Requirements: Scholar, level 5"   |\n德文:6001   "_BUILDING_Church3a_REQUIREMENTS_+0"   "Voraussetzungen: Gelehrter, Stufe 5"   |\n',
            },
        ],
        "model": "4.0Ultra",
    }
    data["stream"] = False

    en = '6001   "_BUILDING_Church3a_REQUIREMENTS_+0"   "Requirements: Scholar, level 5"   |\n'
    gm = '6001   "_BUILDING_Church3a_REQUIREMENTS_+0"   "Voraussetzungen: Gelehrter, Stufe 5"   |\n'

    data["messages"][1]["content"] = f"{en}{gm}"
    header = {"Authorization": "Bearer "}
    response = requests.post(url, headers=header, json=data)

    # 流式响应解析示例
    response.encoding = "utf-8"
    print(response.json())
