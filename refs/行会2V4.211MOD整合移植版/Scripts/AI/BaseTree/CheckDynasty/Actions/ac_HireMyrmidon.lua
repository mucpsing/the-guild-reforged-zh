function Weight()
	if GetMoney("dynasty") < 750 then
		return 0
	end
	
	-- if not GetHomeBuilding("SIM", "myrm_home") then
		-- return 0
	-- end
	
	--随机找一个自家房子
	if not DynastyGetRandomBuilding("dynasty", nil, GL_BUILDING_TYPE_RESIDENCE, "myrm_home") then
		return 0
	end

	if not (BuildingGetType("myrm_home") == GL_BUILDING_TYPE_RESIDENCE) then
		return 0
	end	
	--随机找一个自家房子
	if not BuildingCanHireNewWorker("myrm_home") then
		return 0
	end
	
	local Value	= DynastyGetRanking("dynasty")
	local	Wanted= 1 + (Value / 25000)
	local Have	= DynastyGetWorkerCount("dynasty", GL_PROFESSION_MYRMIDON)
	if Have >= Wanted or Have >= 20 then
		return 0
	end
	
	return 100
end

function Execute()
	-- EnhanceMOD
	local SimClass="AI"
	if DynastyIsShadow("dynasty") then
		SimClass="Shadow"
	end

	if HireWorker("myrm_home", "my_worker") then
		GetSettlement("myrm_home", "City")
		LogMessage("HireMyrmidon: test "..SimClass.." Dynasty "..GetName("dynasty").." -- Sim "..GetName("SIM").." Hired Thug "..GetName("my_worker").." At "..GetName("myrm_home").." City "..GetName("City"))
	end
end

-- function Execute()
	-- HireWorker("myrm_home")
-- end

