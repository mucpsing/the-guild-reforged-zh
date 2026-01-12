function Run()

	if BuildingGetOwner("", "BuildOwner") then
		MsgBoxNoWait("dynasty","BuildOwner",
				"@L_SHOWOWNER_HEAD_+0",
				"@L_SHOWOWNER_BODY_+0",
				GetID("BuildOwner"))
	else
		MsgBoxNoWait("dynasty","",
				"@L_SHOWOWNER_HEAD_+0",
				"@L_SHOWOWNER_BODY_+1")
	end
end
