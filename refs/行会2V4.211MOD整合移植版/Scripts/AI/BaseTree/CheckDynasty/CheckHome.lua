function Weight()

	if not ReadyToRepeat("SIM", "AI_CheckHome") then
		return 0
	end	

	--if GetHomeBuilding("SIM", "Home") then
	--	if BuildingGetType("Home")==GL_BUILDING_TYPE_Residence then
	--		return 0
	--	end
	--end
	
		-- 根据财产来判断房子数
	local DynHomeCount = DynastyGetBuildingCount("dynasty", GL_BUILDING_CLASS_LIVINGROOM, GL_BUILDING_TYPE_Residence)
	local DynWealth = DynastyGetRanking("dynasty")

	if DynHomeCount >= DynWealth/50000 then
		return 0
	end

	-- 家族最多4栋
	if DynHomeCount >= 4 then
		return 0
	end

-- Shadow Dynasty 只有三级以上官员才能买房
	if DynastyIsShadow("SIM") then
		if SimGetOfficeLevel("SIM")<0 then
			return 0
		end
		if DynHomeCount >= 1 then
			return 0
		end
	end

	return -99
end

-- function Execute()
	-- -- EnhanceMOD
	-- local SimClass="AI"
	-- if DynastyIsShadow("dynasty") then
		-- SimClass="Shadow"
	-- end
	-- GetSettlement("SIM", "City")
	-- LogMessage("CheckHome: test "..SimClass.." Dynasty "..GetName("dynasty").." -- Sim "..GetName("SIM").." City "..GetName("City"))

	-- SetRepeatTimer("SIM", "AI_CheckHome", 0.5)

	-- if not GetHomeBuilding("SIM", "Residence") then
		-- if DynastyGetRandomBuilding("SIM", nil, GL_BUILDING_TYPE_Residence, "Residence") then
			-- ChangeResidence("SIM", "Residence")
			-- LogMessage("CheckHome: Find a home")
			-- return
		-- end
	-- end

	-- RemoveAlias("Residence")

	-- --有官职的AI在自己城市买房，没有官职的随机选一个城市买房
	-- if not SimGetCityOfOffice("SIM", "City") then
		-- if DynastyIsShadow("dynasty") then
			-- GetSettlement("SIM", "City")
		-- elseif not ScenarioGetRandomObject("Settlement", "City") then
			-- return
		-- end
	-- end
	
	-- if not CityGetRandomBuilding("City", GL_BUILDING_CLASS_LIVINGROOM, GL_BUILDING_TYPE_Residence, 1, -1, FILTER_IS_BUYABLE, "Residence") then
		-- CityGetRandomBuilding("City", GL_BUILDING_CLASS_LIVINGROOM, GL_BUILDING_TYPE_Residence, -1, -1, FILTER_IS_BUYABLE, "Residence")
	-- end
	
	-- if AliasExists("Residence") then
		-- LogMessage("CheckHome: Buy home at City "..GetName("City"))
		-- MeasureRun("Residence", "SIM", "BuyBuilding")
	-- else
		-- local Proto = ScenarioFindBuildingProto(GL_BUILDING_CLASS_LIVINGROOM, GL_BUILDING_TYPE_Residence, 1, -1)
		-- if Proto and Proto ~= -1 then
			-- if not CityBuildNewBuilding("City", Proto, "SIM", "Residence") then
				-- return
			-- end
			-- LogMessage("CheckHome: Construct home at City "..GetName("City"))
		-- end
	-- end
	
	-- -- Add homeless AI sims to the new Residence
	-- if DynastyIsAI("dynasty") then
		-- local MemCount = DynastyGetFamilyMemberCount("dynasty")
		-- for i=0, MemCount-1 do
			-- DynastyGetFamilyMember("dynasty",i,"thesim")
			-- if not GetHomeBuilding("thesim", "home") then
				-- ChangeResidence("thesim", "Residence")
				-- LogMessage("CheckHome: Add a homeless sim "..GetName("thesim"));
			-- elseif BuildingGetType("home")~=GL_BUILDING_TYPE_Residence then
				-- ChangeResidence("thesim", "Residence")
				-- LogMessage("CheckHome: Add a homeless sim "..GetName("thesim"));
			-- end
		-- end
	-- end
	
-- end



function Execute()

	SetRepeatTimer("SIM", "AI_CheckHome", 0.5)

	if DynastyGetRandomBuilding("SIM", nil, GL_BUILDING_TYPE_Residence, "Workshops") then
		MeasureRun("SIM", "Workshops", "AssignCharacterToHome")
		return
	end
	
	if not SimGetCityOfOffice("SIM", "City") then
		if not ScenarioGetRandomObject("Settlement", "City") then
			return
		end
	end
	
	if not CityGetRandomBuilding("City", nil, GL_BUILDING_TYPE_Residence, 1, -1, FILTER_IS_BUYABLE, "Workshops") then
		CityGetRandomBuilding("City", nil, GL_BUILDING_TYPE_Residence, -1, -1, FILTER_IS_BUYABLE, "Workshops")
	end
	
	if AliasExists("Workshops") then
		MeasureRun("Workshops", "SIM", "BuyBuilding")
		return
	end
	
	local	Proto = ScenarioFindBuildingProto(nil, GL_BUILDING_TYPE_Residence, 1, -1)
	if Proto ~= -1 then
		if not CityBuildNewBuilding("City", Proto, "SIM", "Workshops") then
			return
		end
	end
	
end


