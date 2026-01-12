function Run()
	if GetLocalPlayerDynasty("dyn") then
		DynastyGetMember("dyn",0,"boss")
	end
	local nom = GetName("")
	local sex = SimGetGender("")
	-- Cheat < 人物|家族|建筑|选项|物品|取消 >
	local panel = "@B[1,@LCharacter_+0]".."@B[2,@L_IMPORTANTPERSONS_TOPICS_+0]".."@B[3,@L_MESSAGE_CLASSES_building_+0]".."@B[4,@LOptions_+0]".."@B[5,Item]".."@B[-1,@LCancel_+0]"
	local res = -1
	res = MsgBox("boss",nil,panel,"Cheating role "..nom, "")
	-- 人物 < 魅力|生命|职业|信仰|年龄|经验|技能|姓名|外观 >
	if res == 1 then
		local panel = "@B[1,Charm]".."@B[2,Health]".."@B[3,Uccopation]".."@B[4,Faith]".."@B[5,Age]".."@B[6,EXP]".."@B[7,Skill]".."@B[8,Name]".."@B[9,Appearance]"
		local res = MsgBox("boss",nil,panel,"Role","")
		-- 50方格内增加友好度
		if res == 1 then
			local lcc_charisma = GetSkillValue("","CHARISMA")
			local OwnReligion = SimGetReligion("")                
			local count = Find("", "__F((Object.GetObjectsByRadius(Sim)==5000)AND)","Sim", -1)
			if lcc_charisma > 0 then
				MsgQuick("boss","@L_Measure_CharEdit_INF5000_+0")
				for i=0,count-1 do 
					chr_ModifyFavor("Sim"..i,"",lcc_charisma)
				end
			else
			MsgQuick("boss","OK.")
		end
		Sleep(0.5)
		-- 生命 < 相信春哥|生命全满|去邪气 >
		elseif res == 2 then
			local panel = "@B[1,Believe brother chun]".."@B[2,Max health]".."@B[3,Remove disease]"
			local res = MsgBox("boss",nil,panel,"Health","")
			if res == 1 then
				ModifyHP("", GetMaxHP(""),false)
				diseases_Sprain("","false") --Sprain
				diseases_Cold("","false") --Cold
				diseases_Influenza("","false") --Influenza
				diseases_BurnWound("","false") --BurnWound
				diseases_Pox("","false") --Pox
				diseases_Pneumonia("","false") --Pneumonia
				diseases_Blackdeath("","false") --Blackdeath
				diseases_Caries("","false") --Caries
				diseases_Fracture("","false") --Fracture
				MoveSetActivity("")
				Sleep(0.5)
				StopAction("sickness","")
				RemoveOverheadSymbols("")
				MsgQuick("boss","Oh,yes!!!")
			elseif res == 2 then
				ModifyHP("", GetMaxHP(""),false)
				MsgQuick("boss","OK.The health max changed.")
			elseif res == 3 then
				diseases_Sprain("","false") --Sprain
				diseases_Cold("","false") --Cold
				diseases_Influenza("","false") --Influenza
				diseases_BurnWound("","false") --BurnWound
				diseases_Pox("","false") --Pox
				diseases_Pneumonia("","false") --Pneumonia
				diseases_Blackdeath("","false") --Blackdeath
				diseases_Caries("","false") --Caries
				diseases_Fracture("","false") --Fracture
				MoveSetActivity("")
				Sleep(0.5)
				StopAction("sickness","")
				RemoveOverheadSymbols("")
				MsgQuick("boss","OK.You're not sick.")
			end
		-- 职业 < 民生供应者|工艺师|学者|战士 >
		elseif res == 3 then
			local panel = "@B[1,@LPatron_+0]".."@B[2,@LArtisan_+0]".."@B[3,@LScholar_+0]".."@B[4,@LFighter_+0]"
			local res = MsgBox("boss",nil,panel,"Uccopation","")
			if (res >= 1) and (res <= 4) then
				SimSetClass("",res)
				MsgQuick("boss", "OK.The occupation changed.")
			end
		-- 宗教 < 罗马天主教|新教 >
		elseif res == 4 then
			local panel = "@B[1,@Lcatholic]".."@B[2,@Levangelic]"
			local res = MsgBox("boss",nil,panel,"Faith","")
			if (res == 1) or (res == 2) then
				SimSetReligion("",0)
				MsgQuick("boss", "OK.The Faith changed.")
			end
		-- 年龄 < 修改为18岁|基本老不死 >
		elseif res == 5 then
			local panel = "@B[1,18 Age]".."@B[2,loops]"
			local res = MsgBox("boss",nil,panel,"Age","")
			if res == 1 then
				SimSetAge("",18)
			elseif res == 2 then
				AddImpact("","LifeExpanding",254,-1)
			end
			MsgQuick("boss","OK.The Age changed.")
		-- 经验 < 最大化经验|获得10000经验|获得5000经验|获得1000经验|获得500经验 >
		elseif res == 6 then
			local panel = "@B[1,MAX]".."@B[2,10000]".."@B[3,5000]".."@B[4,1000]".."@B[5,500]"
			local res = MsgBox("boss",nil,panel,"EXP","")
			if res == 1 then
				chr_GainXP("",60000)
				MsgQuick("boss","OK.The EXP: 60,000 changed.")
			elseif res == 2 then
				chr_GainXP("",10000)
				MsgQuick("boss","OK.The EXP: 10000 changed.")
			elseif res == 3 then
				chr_GainXP("",5000)
				MsgQuick("boss","OK.The EXP: 5000 changed.")
			elseif res == 4 then
				chr_GainXP("",1000)
				MsgQuick("boss","OK.The EXP: 1000 changed.")
			elseif res == 5 then
				chr_GainXP("",500)
				MsgQuick("boss","OK.The EXP: 500 changed.")
			end
		-- 技能 < 获得所有技能|技能还原到1 >
		elseif res == 7 then
			local panel = "@B[1,Max]".."@B[2,Return 1]"
			local res = MsgBox("boss",nil,panel,"EXP","")
			if res == 1 then
				AddImpact("","dexterity",10,-1)
				AddImpact("","charisma",10,-1)
				AddImpact("","constitution",10,-1)
				AddImpact("","fighting",10,-1)
				AddImpact("","craftsmanship",10,-1)
				AddImpact("","shadow_arts",10,-1)
				AddImpact("","rhetoric",10,-1)
	    			AddImpact("","empathy",10,-1)
	    			AddImpact("","bargaining",10,-1)
	    			AddImpact("","secret_knowledge",10,-1)
				AddImpact("","RattleTheChains",1,-1)
				AddImpact("","HaveImmunity",1,-1)
				AddImpact("","BeVenerability",1,-1)
				AddImpact("","CommandInquisitor",1,-1)
				AddImpact("","AimForInquisitionalProceeding",1,-1)
				AddImpact("","WorkWonders",1,-1)
				AddImpact("","PoliticalAttention",1,-1)
				AddImpact("","AbsolveSinner",1,-1)
				AddImpact("","UncannyGlare",1,-1)
				AddImpact("","BeFromNobleBlood",1,-1)
				AddImpact("","InquisitionalProceeding",1,-1)
				AddImpact("","RepealImmunity",1,-1)
				AddImpact("","RoyalGuard",1,-1)
				AddImpact("","FlamingSpeech",1,-1)
				AddImpact("","LeadCrusade",1,-1)
				AddImpact("","Disappropriate",1,-1)
				AddImpact("","ConfiscateGoods",1,-1)
				AddImpact("","CanApplyForEpicOffice",1,-1)
				AddImpact("","CommandStructure",1,-1)
				AddImpact("","MilitaryTraining",1,-1)
				AddImpact("","Rage",1,-1)
				AddImpact("","staffofaesculap",1,-1)
				AddImpact("","MoveSpeed",1.4,-1)
				AddImpact("","WalkingStick",1,-1)
				AddImpact("","Productivity",200,-1)
				AddImpact("","FightCrit",200,-1)
				AddImpact("","FightArmor",200,-1)
				AddImpact("","MarketSellBonus",200,-1)
				AddImpact("","Camouflage",200,-1)
	    			AddImpact("","Resist",1,-1)
				AddImpact("","perfume",1,-1)
				SetState("",STATE_CONTAMINATED,true)
				AddImpact("","moschusduft",1,-1)
				AddImpact("","schaerpe",1,-1)
				AddImpact("","kamm",1,-1)
				Sleep(0.5)
				MsgQuick("boss","OK.The skill changed.")
			elseif res == 2 then
				RemoveImpact("","dexterity")
	    			RemoveImpact("","charisma")
	    			RemoveImpact("","constitution")
	    			RemoveImpact("","fighting")
	    			RemoveImpact("","craftsmanship")
	    			RemoveImpact("","shadow_arts")
	    			RemoveImpact("","rhetoric")
	    			RemoveImpact("","empathy")
	    			RemoveImpact("","bargaining")
	    			RemoveImpact("","secret_knowledge")
				RemoveImpact("","RattleTheChains")
				RemoveImpact("","HaveImmunity")
				RemoveImpact("","BeVenerability")
				RemoveImpact("","CommandInquisitor")
				RemoveImpact("","AimForInquisitionalProceeding")
				RemoveImpact("","WorkWonders")
				RemoveImpact("","PoliticalAttention")
				RemoveImpact("","AbsolveSinner")
				RemoveImpact("","UncannyGlare")
				RemoveImpact("","BeFromNobleBlood")
				RemoveImpact("","InquisitionalProceeding")
				RemoveImpact("","RepealImmunity")
				RemoveImpact("","RoyalGuard")
				RemoveImpact("","FlamingSpeech")
				RemoveImpact("","LeadCrusade")
				RemoveImpact("","Disappropriate")
				RemoveImpact("","ConfiscateGoods")
				RemoveImpact("","CanApplyForEpicOffice")
				RemoveImpact("","CommandStructure")
				RemoveImpact("","MilitaryTraining")
				RemoveImpact("","Rage")
				RemoveImpact("","staffofaesculap")
				RemoveImpact("","MoveSpeed")
				RemoveImpact("","WalkingStick")
				RemoveImpact("","Productivity")
				RemoveImpact("","FightCrit")
				RemoveImpact("","FightArmor")
				RemoveImpact("","MarketSellBonus")
				RemoveImpact("","Camouflage")
	    			RemoveImpact("","Resist")
				RemoveImpact("","perfume")
				SetState("",STATE_CONTAMINATED,false)
				RemoveImpact("","moschusduft")
				RemoveImpact("","schaerpe")
				RemoveImpact("","kamm")
				Sleep(0.5)
	    			MsgQuick("boss","OK.The skill changed.")
			end
		-- 姓名
		elseif res == 8 then
			local success = MsgBox("boss", nil, "@N".."@B[1,@L_GENERAL_BUTTONS_OK_+0]", "@LName:_+0".." "..nom, "")
		-- 外观
		elseif res == 9 then
			local success = true
			ChangeAppearance("")
		end
	-- 家族 < 结婚|添加成员|创造小孩 >
	elseif res == 2 then
		local panel = "@B[1,Married]".."@B[2,Add]".."@B[3,New child]"
		local res = MsgBox("boss",nil,panel,"@L_IMPORTANTPERSONS_TOPICS_+0", "")
		if res == 1 then
			InitAlias("spouse",MEASUREINIT_SELECTION, "__F((Object.Type == Sim)OR(Object.Type == Building))","@L_Measure_CharEdit_INFO311", AIInit)
			if IsType("spouse","Building") then
				GetAliasByID(0,"spouse")
			end
			local success = SimMarry("","spouse")
			MsgQuick("boss","OK.Married.")
		elseif res == 2 then
			InitAlias("papa",MEASUREINIT_SELECTION, "__F((Object.Type == Sim)OR(Object.Type == Building))","@L_Measure_CharEdit_INFO321", AIInit)
			InitAlias("mama",MEASUREINIT_SELECTION, "__F((Object.Type == Sim)OR(Object.Type == Building))","@L_Measure_CharEdit_INFO322", AIInit)
			if IsType("papa","Building") then
				GetAliasByID(0,"papa")
			end
			if IsType("mama","Building") then
				GetAliasByID(0,"mama")
			end
			local success = SimSetParents("","papa","mama")
			MsgQuick("boss","OK.Add new family.")
		elseif res == 3 then
			GetInsideBuilding("", "Residence")
			SimGetSpouse("", "spouse")
			if (sex == GL_GENDER_MALE) then
				chr_CreateChild("Residence", "spouse", "", 0, "NewBorn")
				MeasureRun("NewBorn","","SetChildName")
			else
				chr_CreateChild("Residence", "", "spouse", 0, "NewBorn")
				MeasureRun("NewBorn","","SetChildName")
			end
			StartHighPriorMusic(MUSIC_BIRTH)
			MsgQuick("boss","OK.New child.")
		end
	-- 建筑 < 强制占领|悄悄占领|购买|分派|雇佣|分配住宅 >
	elseif res == 3 then
		local panel = "@B[1,Mandatory occupation]".."@B[2,Quietly occupation]".."@B[3,Purchase]".."@B[4,Assigned]".."@B[5,Hiring]".."@B[6,Distribution residential]"
		local res = MsgBox("boss",nil,panel,"@L_MESSAGE_CLASSES_building_+0", "")
		if res == 1 then
			InitAlias("bld",MEASUREINIT_SELECTION, "__F((Object.Type == Building))","@L_Measure_CharEdit_INFO451", AIInit)
			local success = BuildingBuy("bld","",BM_CAPTURE)
			MsgQuick("boss","OK.")
		elseif res == 2 then
			InitAlias("bld",MEASUREINIT_SELECTION, "__F((Object.Type == Building))","@L_Measure_CharEdit_INFO461", AIInit)
			local success = BuildingBuy("bld","",BM_STARTUP)
			MsgQuick("boss","OK.")
		elseif res == 3 then
			InitAlias("bld",MEASUREINIT_SELECTION, "__F((Object.Type == Building))","@L_Measure_CharEdit_INFO441", AIInit)
			local success = BuildingBuy("bld","",BM_NORMAL)
			MsgQuick("boss","OK.")
		elseif res == 4 then
			InitAlias("bld",MEASUREINIT_SELECTION, "__F((Object.Type == Building)AND(Object.BelongsToMe()))","@L_Measure_CharEdit_INFO421", AIInit)
			local success = BuildingSetOwner("bld","")
			MsgQuick("boss","OK.")
		elseif res == 5 then
			InitAlias("bld",MEASUREINIT_SELECTION, "__F((Object.Type == Building)AND(Object.BelongsToMe()))","@L_Measure_CharEdit_INFO431", AIInit)
			MsgQuick("boss",SimHire("","bld"))
		elseif res == 6 then
			InitAlias("bld",MEASUREINIT_SELECTION, "__F((Object.Type == Building))","@L_Measure_CharEdit_INFO413", AIInit)
			local success = ChangeResidence("","bld")
			MsgQuick("boss","OK.")
		end
	-- 选项 < 毁灭|金钱|官员 >
	elseif res == 4 then
		local panel = "@B[1,Delete]".."@B[2,Money]".."@B[3,Officer]"
		local res = MsgBox("boss",nil,panel,"@LOptions_+0","")
		if res == 1 then
			InitAlias("vict",MEASUREINIT_SELECTION, "__F((Object.Type == Sim)OR(Object.Type == Building))","@L_Measure_CharEdit_INFO531", AIInit)
			if IsType("vict","Building") then
				GetAliasByID(0,"vict")
			end
			--success = diseases_Blackdeath("vict",true)
			local success = Kill("vict")
			MsgQuick("boss","OK.")
		elseif res == 2 then
			local panel = "@B[1,500]".."@B[2,1000]".."@B[3,50000]".."@B[4,110000]".."@B[5,5010000]".."@B[6,15020000]"
			local res = MsgBox("boss",nil,panel,"Money","")
			if res == 1 then
				chr_RecieveMoney("",500,"IncomeOther")
				MsgQuick("boss","OK.Money: 500")
			elseif res == 2 then
				chr_RecieveMoney("",1000,"IncomeOther")
				MsgQuick("boss","OK.Money: 1000")
			elseif res == 3 then
				chr_RecieveMoney("",50000,"IncomeOther")
				MsgQuick("boss","OK.Money: 50000")
			elseif res == 4 then
				chr_RecieveMoney("",100000,"IncomeOther")
				MsgQuick("boss","OK.Money: 110000")
			elseif res == 5 then
				chr_RecieveMoney("",5000000,"IncomeOther")
				MsgQuick("boss","OK.Money: 5010000")
			elseif res == 6 then
				chr_RecieveMoney("",15020000,"IncomeOther")
				MsgQuick("boss","OK.Money: 15020000")
			end
		elseif res == 3 then
			local panel = "@B[1,Fired]".."@B[2,Replace]"
			local res = MsgBox("boss",nil,panel,"Officer","")
			if res == 1 then
				InitAlias("vict",MEASUREINIT_SELECTION, "__F((Object.Type == Sim))","@L_Measure_CharEdit_INFO561", AIInit)
				GetSettlement("vict", "Settlement")
				CityRemoveFromOffice("Settlement","vict")
				MsgQuick("boss","OK.Fired.")
			elseif res == 2 then
				InitAlias("vict",MEASUREINIT_SELECTION, "__F((Object.Type == Sim))","@L_Measure_CharEdit_INFO571", AIInit)
				MsgQuick("boss","@L_Measure_CharEdit_INFO572_+0")
				InitAlias("boss",MEASUREINIT_SELECTION, "__F((Object.Type == Sim))","@L_Measure_CharEdit_INFO573", AIInit)
				SimGetOffice("vict","HisOffice")
				GetSettlement("vict", "Settlement")
				CityRemoveFromOffice("Settlement","vict")
				SimSetOffice("boss","HisOffice")
				MsgQuick("boss","OK.Replace.")
			end
		end
	-- 物品 < 超级武器|杂物 >
	elseif res == 5 then
		local panel = "@B[1,Super weapon]".."@B[2,Other]"
		local res = MsgBox("boss",nil,panel,"Item", "")
		-- 超级武器 < 信仰臂铠|信仰之盔|哀怜斧头|信仰之剑|信仰胸甲|获取全部 >
		if res == 1 then
			local panel = "@B[1,@L_ITEM_EpicBracers_NAME_+0]".."@B[2,@L_ITEM_EpicHelmet_NAME_+0]".."@B[3,@L_ITEM_EpicAxe_NAME_+0]".."@B[4,@L_ITEM_Excalibur_NAME_+0]".."@B[5,@L_ITEM_WarCuirass_NAME_+0]".."@B[6,All]"
			local res = MsgBox("boss",nil,panel,"Item","")
			if res == 1 then
				local success = AddItems("","EpicBracers",1)
			elseif res == 2 then
				local success = AddItems("","EpicHelmet",1)
			elseif res == 3 then
				local success = AddItems("","EpicAxe",1)
			elseif res == 4 then
				local success = AddItems("","Excalibur",1)
			elseif res == 5 then
				local success = AddItems("","WarCuirass",1)
			elseif res == 6 then
                                local success = AddItems("","EpicAxe",1)
				local success = AddItems("","EpicBracers",1)
				local success = AddItems("","EpicHelmet",1)
				local success = AddItems("","WarCuirass",1)
                                local success = AddItems("","Excalibur",1)
			end
		-- 杂物 < 香水|拐杖|蛋糕|罗马信件|急救包|有毒蛋糕|药品|诗集|止痛药|大炮|炮弹  >
		elseif res == 2 then
			local panel = "@B[1,@L_ITEM_Perfume_NAME_+0]".."@B[2,@L_ITEM_WalkingStick_NAME_+0]".."@B[3,@L_ITEM_Cake_NAME_+0]".."@B[4,@L_ITEM_LetterFromRome_NAME_+0]".."@B[5,@L_ITEM_MediPack_NAME_+0]".."@B[6,@L_ITEM_PoisonedCake_NAME_+0]".."@B[7,@L_ITEM_Medicine_NAME_+0]".."@B[8,@L_ITEM_Poem_NAME_+0]".."@B[9,@L_ITEM_PainKiller_NAME_+0]".."@B[10,@L_ITEM_Cannon_NAME_+0]".."@B[11,@L_ITEM_Cannonball_NAME_+0]"
			local res = MsgBox("boss",nil,panel,"Item","")
			if res == 1 then
				local success = AddItems("","Perfume",3)
			elseif res == 2 then
				local success = AddItems("","WalkingStick",1)
			elseif res == 3 then
				local success = AddItems("","Cake",3)
			elseif res == 4 then
				--local success = AddItems("","LetterFromRome",10)
				local success = AddItems("","ThesisPaper",10)
			elseif res == 5 then
				local success = AddItems("","MediPack",3)
			elseif res == 6 then
				local success = AddItems("","PoisonedCake",1)
			elseif res == 7 then
				local success = AddItems("","Medicine",40)
			elseif res == 8 then
				local success = AddItems("","Poem",10)
			elseif res == 9 then
				local success = AddItems("","PainKiller",40)
                        elseif res == 4 then
				local success = AddItems("","Cannon",10)
                        elseif res == 11 then
				local success = AddItems("","Cannonball",90)
			end
		end
		MsgQuick("boss","OK.")
	end
	StartSingleShotParticle("particles/healthglow.nif", "")
end