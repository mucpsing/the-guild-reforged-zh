function Run()

	if not GetInsideBuilding("", "BankBuilding") then
		MsgDebugMeasure("@L_MEASURE_OFFERCREDIT_FAIL_+0")
		StopMeasure()
	end

	if not HasProperty("BankBuilding","KreditKonto") then
		MsgDebugMeasure("@L_MEASURE_OFFERCREDIT_FAIL_+0")
		StopMeasure()
	end	
	
	GetLocatorByName("BankBuilding","Work3","ChiefPos")
	f_BeginUseLocator("","ChiefPos",GL_STANCE_SIT,true)
	SetProperty("BankBuilding","OfferCreditNow",1)
	
	while true do
		
		if Rand(11) > 9 then
			CarryObject("","Handheld_Device/ANIM_beaker_sit_drink.nif",false)
			PlayAnimation("","sit_drink")
		    CarryObject("","",false)
		end
		
		if HasProperty("BankBuilding","BankKundschaft") then
		    if GetProperty("BankBuilding","BankKundschaft") > 0 then
				if SimGetGender("") == 1 then
				    PlaySound3DVariation("","CharacterFX/male_neutral",1)
				else
				    PlaySound3DVariation("","CharacterFX/female_neutral",1)
	            end	
	            local doWork = Rand(4)
		        if doWork == 0 then
		            PlayAnimation("","sit_talk")
		        elseif doWork == 1 then
		            PlayAnimation("","sit_talk_02")
		        elseif doWork == 2 then
		            PlayAnimation("","sit_yes")
		        else
                    PlayAnimation("","sit_no")
                end
			end
		end

	    if not HasProperty("BankBuilding","KreditKonto") then
	        break
	    end
		IncrementXPQuiet("",5)
	    Sleep(3)
	
	end
	
end

function CleanUp()

    RemoveProperty("BankBuilding","OfferCreditNow")
	StopAnimation("")
	CarryObject("","",false)
	CarryObject("","",true)
	MoveSetStance("",GL_STANCE_STAND)
	MoveSetActivity("","")
	f_EndUseLocator("","ChiefPos",GL_STACE_STAND)

end
