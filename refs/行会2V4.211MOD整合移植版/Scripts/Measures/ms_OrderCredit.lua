-- ******** THANKS TO KINVER ********
function aidecide()
	SimGetWorkingPlace("", "BuildingPointer")
	BuildingGetOwner("BuildingPointer", "BankChief")

	local cash = GetMoney("BankChief")

	local DecideValue

	if not HasProperty("BuildingPointer","KreditKonto") then
		if cash > 10000 then
			DecideValue = 3
		elseif cash > 5000 then
			DecideValue = 2
		else
			DecideValue = 1
		end
	else
		local Lmoney = GetProperty("BuildingPointer","KreditKonto")
		local Random = Rand(100)
		DecideValue = "C"
		if cash > 10000 then
			if (Lmoney < 4000) and (Random > 85) then
				DecideValue = 3
			elseif (Lmoney < 4000) and (Random > 75) then
				DecideValue = 2
			elseif (Lmoney < 4000) and (Random > 65) then
				DecideValue = 1
			end
		elseif cash > 6500 then
			if (Lmoney < 2100) and (Random > 75) then
				DecideValue = 2
			elseif (Lmoney < 2100) and (Random > 65) then
				DecideValue = 1
			end
		elseif cash > 2000 then		
			if (Lmoney < 800) and (Random > 75) then
				DecideValue = 2
			elseif (Lmoney < 800) and (Random > 65) then
				DecideValue = 1
			end
		elseif cash < 1000 then
			DecideValue = 4
		end
	end
	return DecideValue
end

function Run()

	if IsAIDriven() then
		SimGetWorkingPlace("", "BuildingPointer")
		BuildingGetOwner("BuildingPointer", "BankChief")

		CopyAlias("","Actorpointer")
		if HasProperty("Actorpointer", "SpecialMeasureDestination") then
			RemoveProperty("Actorpointer", "SpecialMeasureDestination")
		end
		if HasProperty("Actorpointer", "SpecialMeasureId") then
			RemoveProperty("Actorpointer", "SpecialMeasureId")
		end

		if IsDynastySim("Actorpointer") then
			StopMeasure()			
		end

	else
		BuildingGetOwner("","BankChief")
		CopyAlias("","BuildingPointer")
	end

	local cash = GetMoney("BankChief")
	cash = math.floor(cash)
	
	if cash < 0 and not HasProperty("BuildingPointer","KreditKonto") then
		MsgQuick("","@L_MEASURE_ORDERCREDIT_FAIL_+0")
		StopMeasure()
	end

	local MinMoney
	local MedMoney
	local BigMoney

	if cash > 0 then
		MinMoney = math.max((cash / 100) * 10 , 1)
		MedMoney = math.max((cash / 100) * 25 , 1)
		BigMoney = math.max((cash / 100) * 75 , 1)	
	else
		MinMoney = 0
		MedMoney = 0
		BigMoney = 0	
	end
		

	local kreditR
	local xtra = ""
	local xtrb = ""
	local KontoStand = 0	
	
	if HasProperty("BuildingPointer","KreditKonto") then
		xtra = "@B[4,@L_MEASURE_ORDERCREDIT_STUFF_+3]@B[5,@L_MEASURE_ORDERCREDIT_STUFF_+5]"
		xtrb = "@L_MEASURE_ORDERCREDIT_BODY_+1"
		KontoStand = GetProperty("BuildingPointer","KreditKonto")
	else
		xtrb = "@L_MEASURE_ORDERCREDIT_BODY_+0"
		KontoStand = 0
	end

	local WithdrawMoney
	if KontoStand > 0 then
		WithdrawMoney = math.max((KontoStand / 100) * 20 , 1)
	else
		WithdrawMoney = 0
	end
	local WithdrawB = "@B[6,@LWithdraw Money: %7t]"
	
	local SimAlias
	local TakeLoanSimCount = 0
	local RentMoney = 0
	local BankName = GetID("")
	local TotalSimCount = ScenarioGetObjects("cl_Sim", 9999, "SimAr")
	for i=0, TotalSimCount-1 do
		SimAlias = "SimAr"..i
		local GBankName = GetProperty(SimAlias, "SchuldenGeb")
		if BankName == GBankName then
			TakeLoanSimCount = TakeLoanSimCount + 1
			local GBankMoney = GetProperty(SimAlias, "SchuldenMeng")
			RentMoney = RentMoney + GBankMoney
		end
	end
	local Comment = "@B[7,@LDebtors: %5n Person and Total Money: %6t]"

	local layCred = ""
	layCred = layCred.."@B[1,@L_MEASURE_ORDERCREDIT_STUFF_+0]"
	layCred = layCred.."@B[2,@L_MEASURE_ORDERCREDIT_STUFF_+1]"
	layCred = layCred.."@B[3,@L_MEASURE_ORDERCREDIT_STUFF_+2]"

	
	kreditR = MsgNews(
		"",
		"",
		"@P"..layCred..xtra..WithdrawB..Comment,
		ms_ordercredit_aidecide,
		"intrigue",
		3,
		"@L_MEASURE_ORDERCREDIT_HEAD_+0",
		xtrb,
		MinMoney,MedMoney,BigMoney, KontoStand, TakeLoanSimCount, RentMoney, WithdrawMoney)

	if kreditR=="C" then
		StopMeasure()
	end	

	local invest = 0
	if kreditR == 1 then
	    invest = MinMoney
	elseif kreditR == 2 then
	    invest = MedMoney
	elseif kreditR == 3 then
	    invest = BigMoney
	elseif kreditR == 4 then
		invest = GetProperty("BuildingPointer","KreditKonto")
		CreditMoney("BankChief",invest,"Credit")
		SetProperty("BuildingPointer","KreditKonto",0)
		StopMeasure()
	elseif kreditR == 5 then
		invest = GetProperty("BuildingPointer","KreditKonto")
		CreditMoney("BankChief",invest,"Credit")
		RemoveProperty("BuildingPointer","KreditKonto")
		StopMeasure()
	elseif kreditR == 6 then
		invest = -WithdrawMoney	
	elseif kreditR == 7 then
		-------------------------------------------------
		local BodyText = ""
		local SimAlias =""
		local BTR=""
    simID = {} 
		local TakeLoanSimCount = 0
		local BankName = GetID("")
		local TotalSimCount = ScenarioGetObjects("cl_Sim", 9999, "SimAr")
		for i=0, TotalSimCount-1 do
			SimAlias = "SimAr"..i
			local GBankName = GetProperty(SimAlias, "SchuldenGeb")
			if BankName == GBankName then
				TakeLoanSimCount = TakeLoanSimCount + 1
				local GBankMoney = GetProperty(SimAlias, "SchuldenMeng")
				local BkTime = GetGametime() - GetProperty(SimAlias, "TimeBank")
				local simMoney = GetMoney(SimAlias)
				simID[TakeLoanSimCount] =  GetID(SimAlias)
				local simName= string.format("%%%dSN",TakeLoanSimCount)
				BodyText =string.format("%sNo.%d   %s      %d h      %d\n",BodyText,TakeLoanSimCount,simName,BkTime,GBankMoney)
			end
		end	

 		BodyText =string.format("@L%s",BodyText) 

		BTR = MsgNewsNoWait("",-1,"@P@B[O,@L_GENERAL_BUTTONS_CLOSE_+0]","default",
		-1,
		"@L_MEASURE_ShowCreditsSheet_NAME_+0",
		BodyText,simID[1],simID[2],simID[3],simID[4],simID[5],simID[6],simID[7],simID[8],simID[9],simID[10],
		simID[11],simID[12],simID[13],simID[14],simID[15],simID[16],simID[17],simID[18],simID[19],simID[20],
		simID[21],simID[22],simID[23],simID[24],simID[25],simID[26],simID[27],simID[28],simID[29],simID[30],
		simID[31],simID[32],simID[33],simID[34],simID[25],simID[36],simID[37],simID[28],simID[39],simID[40],
		simID[41],simID[42],simID[43],simID[44],simID[45],simID[46],simID[47],simID[48],simID[49],simID[50])
		---------------------------------------------
	end
		
	SpendMoney("BankChief",invest,"Credit")

	if HasProperty("BuildingPointer","KreditKonto") then
		local habKonto = GetProperty("BuildingPointer","KreditKonto")
		invest = invest + habKonto
	end

	SetProperty("BuildingPointer","KreditKonto",invest)

	StopMeasure()
end



function CleanUp()
	if AliasExists("Actorpointer") then
		if HasProperty("Actorpointer", "SpecialMeasureDestination") then
			RemoveProperty("Actorpointer", "SpecialMeasureDestination")
		end
		if HasProperty("Actorpointer", "SpecialMeasureId") then
			RemoveProperty("Actorpointer", "SpecialMeasureId")
		end
		if HasProperty("Actorpointer", "AIDecideNow") then
			RemoveProperty("Actorpointer", "AIDecideNow")
		end
		RemoveAlias("Actorpointer")
	end
end

