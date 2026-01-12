function Run()

	GetDynasty("", "simdyn")

	MsgBoxNoWait("dynasty","",
				"@L_SHOWWEALTH_HEAD_+0",
				"@L_SHOWWEALTH_BODY_+0",
				GetMoney(""), SimGetWealth(""),DynastyGetRanking("simdyn"))
end