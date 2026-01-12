function Init()
-- set some options

	if not GetSettlement("", "City") then
		return
	end

	LogMessage("AdvBldSet: Dynasty "..GetName("dynasty").." Building "..GetName("").." City "..GetName("City"));

	-- get the need data of the building
	local needs= {}
	local neednum = 0
	needs, neednum = ms_helpcoding_advbldset_GetBldNeeds("")

	if needs==nil or neednum==nil then
		-- not a valid working place for auto-trading, exit
		--return
		neednum = 0
	end

	local BldId = GetID("")

	local panel =""

	--Debug Switch
	local DEBUG_CheckWorker = GetSettingNumber("DEBUG", "DEBUG_CheckWorker", 0)
	if DEBUG_CheckWorker == 1 then
		panel = panel.."@B[1,@LView Worker's Job,]"
		panel = panel.."@B[2,@LShow Chinese Fonts,]"
	end

	
	if neednum > 0 then
		panel = panel.."@B[V,@L_ADVBLDSET_NEEDS_+0]".."@B[A,@L_ADVBLDSET_NEEDS_+1]"
	end
	
	if BuildingGetType("")==GL_BUILDING_TYPE_CHURCH_EV or BuildingGetType("")==GL_BUILDING_TYPE_CHURCH_CATH then
		panel = panel.."@B[X,@L_ADVBLDSET_WORSHIP_+0]".."@B[W,@L_ADVBLDSET_WORSHIP_+1]"
	end
	panel = panel.."@B[-1,@LCancel,]"
	local result = MsgBox("", nil, "@P"..panel, "@L_ADVBLDSET_HEAD_+0","")
	
	if result=="V" then
		-- view or delete
		-- LogMessage("AdvBldSet: view list")
		-- view the list
		local panel = ""
		local label
		local LowArray={0,0,0,0,0,0,0,0,0,0,0,0,0,0}
		local LoadArray={0,0,0,0,0,0,0,0,0,0,0,0,0,0}
		local LabelArray={"","","","","","","","","","","","","",""}
		for l=1,14 do
			if HasProperty("", "AutoTrade_"..l.."_itemid" ) then
				local tempid = GetProperty("", "AutoTrade_"..l.."_itemid")
				local templow = GetProperty("", "AutoTrade_"..l.."_itemlow")
				local tempload = GetProperty("", "AutoTrade_"..l.."_itemload")
				--local itembtn = "@B["..l..",@L"..ItemGetLabel(tempid)..", @L_ADVBLDSET_NEEDS_+6] below "..templow.." buy "..tempload.." - DELETE,]"
				local itembtn = "@B["..l..",@L_ADVBLDSET_NEEDS_ITEM_+"..(l-1).."]"
				LabelArray[l] = ItemGetLabel(tempid)
				LowArray[l] = templow
				LoadArray[l] = tempload
				panel = panel..itembtn
			end
		end

		panel = panel.."@B[-1,@LCancel,]"
		local deleteindex = MsgBox("", nil, "@P"..panel, "@L_ADVBLDSET_NEEDS_+2","", 
				LabelArray[1],LowArray[1], LoadArray[1], LabelArray[2],LowArray[2], LoadArray[2],
				LabelArray[3],LowArray[3], LoadArray[3], LabelArray[4],LowArray[4], LoadArray[4],
				LabelArray[5],LowArray[5], LoadArray[5], LabelArray[6],LowArray[6], LoadArray[6],
				LabelArray[7],LowArray[7], LoadArray[7], LabelArray[8],LowArray[8], LoadArray[8],
				LabelArray[9],LowArray[9], LoadArray[9], LabelArray[10],LowArray[10], LoadArray[10],
				LabelArray[11],LowArray[11], LoadArray[11], LabelArray[12],LowArray[12], LoadArray[12],
				LabelArray[13],LowArray[13], LoadArray[13], LabelArray[14],LowArray[14], LoadArray[14])

		if deleteindex == -1 then
			StopMeasure()
			return
		end
		
		-- delete the needs
		RemoveProperty("", "AutoTrade_"..deleteindex.."_itemid")
		RemoveProperty("", "AutoTrade_"..deleteindex.."_itemlow")
		RemoveProperty("", "AutoTrade_"..deleteindex.."_itemload")

	elseif result=="A" then
		-- select item
		-- create the panel
		local panel = ""
		for i=1, neednum do
			local itembtn = "@B["..ItemGetID(needs[i])..",@L"..ItemGetLabel(needs[i])..",]"
			panel = panel..itembtn
		end
		panel = panel.."@B[-1,@LCancel,]"
		local itemid = MsgBox("",nil, "@P"..panel, "@L_ADVBLDSET_NEEDS_+3","")
		if itemid == -1 then
			return
		end
		-- set lower amount
		panel = "@B[1,@L1,]".."@B[5,@L5,]".."@B[10,@L10,]".."@B[20,@L20,]".."@B[40,@L40,]".."@B[80,@L80,]".."@B[-1,@LCancel_+0]"
		local itemlow = MsgBox("",nil, "@P"..panel, "@L_ADVBLDSET_NEEDS_+4","")
		if itemlow == -1 then
			return
		end
		-- set load amount
		panel = "@B[1,@L1,]".."@B[5,@L5,]".."@B[10,@L10,]".."@B[20,@L20,]".."@B[40,@L40,]".."@B[80,@L80,]".."@B[-1,@LCancel_+0]"
		local itemload = MsgBox("",nil, "@P"..panel, "@L_ADVBLDSET_NEEDS_+5","")
		if itemload==-1 then
			return
		end
		
		-- record the selection
		-- firstly delete the same itemid in the needs list
		for l=1,14 do
			if HasProperty("", "AutoTrade_"..l.."_itemid" ) then
				if GetProperty("", "AutoTrade_"..l.."_itemid") == itemid then
					RemoveProperty("", "AutoTrade_"..l.."_itemid")
					RemoveProperty("", "AutoTrade_"..l.."_itemlow")
					RemoveProperty("", "AutoTrade_"..l.."_itemload")
					break
				end
			end
		end

		local addindex = -1
		for l=1,14 do
			local temp = "AutoTrade_"..l.."_itemid"
			if not HasProperty("", temp ) then
				addindex = l
				break
			end
		end
		
		if addindex ==  -1 then
			StopMeasure()
			return
		end
		-- found an empty property slot
		SetProperty("","AutoTrade_"..addindex.."_itemid", itemid)
		SetProperty("","AutoTrade_"..addindex.."_itemlow", itemlow)
		SetProperty("","AutoTrade_"..addindex.."_itemload", itemload)

	elseif result=="X" then
		-- view church worship time
		local morninghour
		local nighthour
		local panel = ""
		if HasProperty("","Worship_Morning_Time") then
			morninghour = GetProperty("","Worship_Morning_Time")
			panel = panel.."@B[M,@L_ADVBLDSET_WORSHIP_+5]"
		end
		if HasProperty("","Worship_Night_Time") then
			nighthour = GetProperty("","Worship_Night_Time")
			panel = panel.."@B[N,@L_ADVBLDSET_WORSHIP_+6]"
		end
		panel = panel.."@B[-1,@LCancel_+0]"
		local section = MsgBox("", nil, "@P"..panel, "@L_ADVBLDSET_WORSHIP_+2","",morninghour, nighthour)
		if section=="M" then
			RemoveProperty("", "Worship_Morning_Time")
		elseif section=="N" then
			RemoveProperty("", "Worship_Night_Time")
		end

	elseif result=="W" then
		-- set church worship time
		local panel = "@B[M,@L_ADVBLDSET_WORSHIP_+7]".."@B[N,@L_ADVBLDSET_WORSHIP_+8]".."@B[-1,@LCancel_+0]"
		local section = MsgBox("", nil, "@P"..panel, "@L_ADVBLDSET_WORSHIP_+3","")
		if section=="M" then
			local panel = "@B[9,@L09:00,]".."@B[10,@L10:00,]".."@B[11,@L11:00,]".."@B[12,@L12:00,]".."@B[-1,@LCancel_+0]"
			local worshiphour = MsgBox("", nil, "@P"..panel, "@L_ADVBLDSET_WORSHIP_+4","")
			if worshiphour ~= -1 then
				SetProperty("", "Worship_Morning_Time", worshiphour)
			end
		elseif section=="N" then
			local panel = "@B[20,@L20:00,]".."@B[21,@L21:00,]".."@B[22,@L22:00,]".."@B[23,@L23:00,]".."@B[-1,@LCancel_+0]"
			local worshiphour = MsgBox("", nil, "@P"..panel, "@L_ADVBLDSET_WORSHIP_+4","")
			if worshiphour ~= -1 then
				SetProperty("", "Worship_Night_Time", worshiphour)
			end
		end
	
	elseif result==1 then
		-- view worker's job
		local panel=""
		for i=1,5 do
			if HasProperty("", "ProdId_"..i) then
				local tempid = GetProperty("", "ProdId_"..i)
				if tempid > 0 then
					panel = panel.."@B[0,@L"..ItemGetName(tempid)..",]"
				elseif tempid < 0 then
					panel = panel.."@B[0,@L"..tempid..",]"
				end
			end
		end
		panel = panel.."@B[-1,@LCancel_+0]"
		MsgBox("", nil , "@P"..panel, "Worker's Job", "")

	elseif result==2 then
--[[
		-- test fonts
		local charlabel = "_CHINESE_CHAR_"
		local charindex = "42665"
		templabel = templabel..charindex
		local panel = "@N".."@B[0,@L_FAMILY_2_COHABITATION_BIRTH_BAPTISM_BTN_+1]"
		MsgBox("", nil , panel, "Input Name", GetID(""))
		local name = GetName("")
		LogMessage("AdvBldSet: label "..templabel.." name "..name)
		-- convert from #number to chinese char
		local namelen = string.len(name)
		local newname=""
		for i=1, namelen do
			if name[i]=="#" then
				local y,z = string.find(name, ";",i)
				local code = string.sub(name, i+1 , y)
				LogMessage("AdvBldSet: code "..code)
			else
				newname = newname..name[i]
			end
		end
		MsgNews("",0,"MB_OK","","default",-1,"@L_NAMES_CHINESE_TITLE_+0","@L_CHINESE_CHAR_0")
		SetName("", "@L"..templabel)
--]]
		BuildingGetOwner("", "BuildOwner") 
		MsgNews("",0,"MB_OK","","default",-1,"@L_NAMES_CHINESE_TITLE_+0","@L_TEST_PARAMETER", GetID("BuildOwner"), 234)
	end
end


function Run()
end

function CleanUp()
end

function GetBldNeeds(bldalias)
	local needs={}
	local neednum = 0

	if BuildingGetType(bldalias)==GL_BUILDING_TYPE_SMITHY then
		needs={ "Grindingbrick", "Leather", "Beschlag",
				"Pinewood", "Oakwood", "Charcoal", 
				"Iron", "Silver", "Gold", "Gemstone"}
		neednum = 10

	elseif BuildingGetType(bldalias)==GL_BUILDING_TYPE_JOINERY then
		needs={"Pinewood", "Oakwood", "Charcoal", "Grindingbrick", "Leather", "Holzzapfen", 
				"Iron", "Gold", "Gemstone"}
		neednum = 9

	elseif BuildingGetType(bldalias)==GL_BUILDING_TYPE_TAILORING then
		needs={"Wool", "Cloth", "Leather", "Beschlag", "Iron", "Silver"}
		neednum = 6

	elseif BuildingGetType(bldalias)==GL_BUILDING_TYPE_STONEMASON then
		needs={"Clay", "Granite", "Charcoal", "Iron", "Grindingbrick"};
		neednum = 5

	elseif BuildingGetType(bldalias)==GL_BUILDING_TYPE_BAKERY then
		needs={"BarleyFlour", "WheatFlour", "Honey", "Fruit", "Blackberry"}
		neednum = 5

	elseif BuildingGetType(bldalias)==GL_BUILDING_TYPE_TAVERN then
		needs={"Wheat", "Barley", "Fruit", "Fungi", "Herring", "Salmon", "Beef", "Alcohol"}
		neednum = 8

	elseif BuildingGetType(bldalias)==GL_BUILDING_TYPE_MILL then
		needs = {"Barley", "Wheat"}
		neednum = 2

	elseif BuildingGetType(bldalias)==GL_BUILDING_TYPE_FISHINGHUT then
		needs = {"Shell", "Herring", "Salmon", "Wheat", "Pinewood", "Gold", "Gemstone", "Perfume"}
		neednum = 8

	elseif BuildingGetType(bldalias)==GL_BUILDING_TYPE_HOSPITAL then
		needs = {"Lavender", "Wool", "Honey", "Fruit", 
				"Charcoal", "Fungi", "Oakwood", "Alcohol",
				"GhostlyFog","ToadExcrements","Toadslime",
				"Bandage","Medicine","PainKiller"}
		neednum = 14

	elseif BuildingGetType(bldalias)==GL_BUILDING_TYPE_ALCHEMIST then
		needs = {"Lavender", "Blackberry", "Moonflower", "Stonelily", 
				"Dye", "Frogeye", "Spiderleg", "Fruit", "Fungi", "Herring",
				"Barley", "Iron","Holzzapfen"}
		neednum = 13

	elseif BuildingGetType(bldalias)==GL_BUILDING_TYPE_CHURCH_EV or BuildingGetType(bldalias)==GL_BUILDING_TYPE_CHURCH_CATH then
		--needs = {"HolyWater", "Housel", "WheatFlour", "Pinewood", "Leather", "Gold", "Dye", "Parchment"}
		needs = {"HolyWater", "WheatFlour", "Pinewood", "Leather", "Gold", "Dye", "Parchment"}
		neednum = 7

	elseif BuildingGetType(bldalias)==GL_BUILDING_TYPE_BANKHOUSE then
		needs = {"Pinewood", "Oakwood", "Iron", "Silver", "Gold", "Pergament", "Dye"}
		neednum = 7

	elseif BuildingGetType(bldalias)==GL_BUILDING_TYPE_PIRATESNEST then
		needs = {"SmallBeer", "WheatBeer"}
		neednum = 2

	elseif BuildingGetType(bldalias)==GL_BUILDING_TYPE_RESIDENCE then
		needs = {"Longsword", "Axe", "FullHelmet", "Platemail", "IronBrachelet", 
				"MediPack", "Antidote", "Mead","Perfume", "DrFaustusElixir",
				"FlowerOfDiscord", "DartagnansFragrance", "FragranceOfHoliness", "BoobyTrap","PoisonedCake",
				"GhostlyFog", "Mixture", "ToadExcrements", "Toadslime",
				"WeaponPoison","ParalysisPoison","BlackWidowPoison"}
		neednum = 22

	else
		-- not a valid working place for auto-trading, exit
		return nil, nil
	end

	return needs, neednum

end