function Run()

	local DesiredLevel = 1
	
	    local arbeiter = FindWorker("", "RandWorker",DesiredLevel)
	    if arbeiter~="" then
		    chr_OutputHireError("RandWorker", "", arbeiter)
		    return
	    end
	    local Level		= SimGetLevel("RandWorker")
		SetData("Lvl",Level)
	    
		ms_0481_hireemployeebuildingrandom_DecideYou()

end
		
function DecideYou()
	if BuildingType == 23 or BuildingType == 15 or BuildingType == 22 or BuildingType == 21 or BuildingType == 2 or BuildingType == 111 then
		if HasProperty("RandWorker", "SchuldenGeb") then
			return
		end
	end
	Error = SimHire("RandWorker", "")
	chr_OutputHireError("RandWorker", "", Error)
	if Error == "" then
		PlaySound("Effects/moneybag_to_hand+0.wav",1)
		SetData("Entscheid",1)
		if DynastyIsShadow("") == true or DynastyIsAI("") == true then
		    if BuildingGetLevel("") == 1 then
			end
		end
	end

	MoveSetActivity("","")
	SimGetWorkingPlace("RandWorker", "workbuilding")
	chr_CalculateBuildingBonus("RandWorker","","hire")

end

function Decide()
	return "O"
end