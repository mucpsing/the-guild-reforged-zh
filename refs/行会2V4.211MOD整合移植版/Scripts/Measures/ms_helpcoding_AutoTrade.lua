function Init()
-- set some options

end


function Run()
	-- get the working place of the cart
	
	if not GetHomeBuilding("", "Workplace") then
		return
	end

	if not GetSettlement("Workplace", "City") then
		return
	end

	if not CityGetRandomBuilding("City",GL_BUILDING_CLASS_MARKET,GL_BUILDING_TYPE_MARKET,-1,-1,FILTER_IGNORE,"Market") then
		return
	end

	LogMessage("AutoTrade: Dynasty "..GetName("dynasty").." Cart of "..GetName("Workplace").." City "..GetName("City").." Market "..GetName("Market"));


	-- set products according to working place
	local products = {}
	local productnum = 0
	products,productnum = ms_helpcoding_autotrade_GetBldProduction("Workplace")

--	if products==nil or productnum==nil then
		-- not a valid working place for auto-trading, exit
--		return
--	end
	
	local CartType = CartGetType("")
	local CartSlotCount = 3
	local CartSlotLoad = 40
	local CartMaxLoad = 60
	if CartType == 0 then
		CartSlotCount = 1
		CartSlotLoad = 20
		CartMaxLoad = 20
	elseif CartType == 1 then
		CartSlotCount = 2
		CartSlotLoad = 20
		CartMaxLoad = 40
	elseif CartType == 2 then
		CartSlotCount = 3
		CartSlotLoad = 40
		CartMaxLoad = 120
	elseif CartType == 3 then
		CartSlotCount = 3
		CartSlotLoad = 20
		CartMaxLoad = 60
	else
		-- not a valid cart
		return
	end
--[[
-- check special item id
	for s = CartSlotCount-1,0,-1 do
		local ItemId
		local ItemCount
		ItemId, ItemCount = InventoryGetSlotInfo("", s, INVENTORY_STD)
		if ItemId ~= nil then
			LogMessage("AutoTrade: cart slot item "..ItemId..ItemGetName(ItemId))
		end
	end
--]]
	local panel = "@B[0,@L_AUTOTRADE_CART_+1]".."@B[3,@L3_+0]".."@B[5,@L5_+0]".."@B[10,@L10_+0]".."@B[20,@L20_+0]".."@B[40,@L40_+0]".."@B[-1,@LCancel_+0]"
	local result = CartSlotLoad
	BuildingGetOwner("Workplace", "Employer") 
	result = MsgBox("Employer",nil,panel,"@L_AUTOTRADE_CART_+0", "")
	if result == -1 then
		return
	end
	if result < CartSlotLoad then
		CartSlotLoad = result
	end

	--LogMessage("AutoTrade: Maximum CartSlotLoad "..CartSlotLoad)

	while true do
		-- get products
		local loaded=false;
		-- enumerate the working place inventory slots
		if productnum ~= nil and CartSlotLoad>0 then
			for i=1, productnum do
				--AddItems("Workplace", products, 13, INVENTORY_STD); -- test code
				local itemcount = GetItemCount("Workplace", products[i], INVENTORY_STD)
				--LogMessage("AutoTrade: Item "..itemcount.." "..products[i]);
				if itemcount > 0 then
					if f_MoveTo("","Workplace") then
						itemcount = GetItemCount("Workplace", products[i], INVENTORY_STD)
						if itemcount > CartSlotLoad then
							itemcount = CartSlotLoad
						end
						if itemcount > 0 and Transfer("", "", INVENTORY_STD, "Workplace", INVENTORY_STD, products[i], itemcount) then
							loaded=true
							Sleep(1)
						end
					end
				end
			end -- for productnum


			-- sell to market
			if loaded then
				if f_MoveTo("","Market") then
					Sleep(1)
					for s = CartSlotCount-1,0,-1 do
						local ItemId
						local ItemCount
						ItemId, ItemCount = InventoryGetSlotInfo("", s, INVENTORY_STD)
						if ItemId and ItemCount and Transfer("", "Market", INVENTORY_STD, "", INVENTORY_STD, ItemId, ItemCount) then
							Sleep(1)
						end
					end
				end
			end
		end
		
		-- try to get materials for production
		local ids={}
		local lows={}
		local loads={}
		local loaded={}
		local buycount = 0
		for l=1,14 do
			if HasProperty("Workplace", "AutoTrade_"..l.."_itemid" ) then
				local tempid = GetProperty("Workplace", "AutoTrade_"..l.."_itemid")
				local templow = GetProperty("Workplace", "AutoTrade_"..l.."_itemlow")
				local tempload = GetProperty("Workplace", "AutoTrade_"..l.."_itemload")
				local stockamount = GetItemCount("Workplace", tempid, INVENTORY_STD)
				if stockamount < templow then
					buycount = buycount + 1
					ids[buycount] = tempid
					lows[buycount] = templow
					loads[buycount] = tempload
					loaded[buycount] = GetItemCount("", tempid, INVENTORY_STD)
					--LogMessage("AutoTrade: check purchasing list "..ItemGetName(tempid).." low "..templow.." load "..tempload) -- test
				end
			end
		end
		-- send everything to working place
		if ms_helpcoding_autotrade_HaveUsedSlot(CartSlotCount) then
			if f_MoveTo("","Workplace") then
				Sleep(1)
				for s = CartSlotCount-1,0,-1 do
					local ItemId
					local ItemCount
					ItemId, ItemCount = InventoryGetSlotInfo("", s, INVENTORY_STD)
					if ItemId and ItemCount and Transfer("", "Workplace", INVENTORY_STD, "", INVENTORY_STD, ItemId, ItemCount) then
						Sleep(1)
					end
				end
			end
		end

		if buycount > 0 and ms_helpcoding_autotrade_HaveEmptySlot(CartSlotCount) then
			--LogMessage("AutoTrade: buy materials")
			-- buy materials
			-- check own building
			DynBldCount = DynastyGetBuildingCount2("dynasty")
			for b=0, DynBldCount-1 do
				DynastyGetBuilding2("dynasty", b, "tempBld")
				GetSettlement("tempBld", "tempCity")
				if GetID("City") == GetID("tempCity") then
					for i=1,buycount do
						if loaded[i] < loads[i] then
							-- check building type
							if GetID("tempBld") ~= GetID("Workplace") and
							    BuildingGetType("tempBld") == ms_helpcoding_autotrade_GetItemProducer(ids[i]) then
								
								--LogMessage("AutoTrade: buy materials check building "..GetName("tempBld")) -- test

								local itemcount = GetItemCount("tempBld", ids[i], INVENTORY_STD)
								if itemcount > 0 then
									if f_MoveTo("","tempBld") then
										itemcount = GetItemCount("tempBld", ids[i], INVENTORY_STD)
										if itemcount > loads[i]-loaded[i] then
											itemcount = loads[i]-loaded[i]
										end
										if itemcount > 0 then
											if Transfer("", "", INVENTORY_STD, "tempBld", INVENTORY_STD, ids[i], itemcount) then
												loaded[i]=GetItemCount("", ids[i])
												Sleep(1)
											end
										end
									end
								end
							end
						end
						if not ms_helpcoding_autotrade_HaveEmptySlot(CartSlotCount) then
							break
						end
					end -- for buycount
				end -- if GetID("City")
				if not ms_helpcoding_autotrade_HaveEmptySlot(CartSlotCount) then
					break
				end
			end -- for DynBldCount

			-- check market
			if ms_helpcoding_autotrade_HaveEmptySlot(CartSlotCount) then
				for i=1,buycount do
					if loaded[i] < loads[i] then
						local itemcount = GetItemCount("Market", ids[i], INVENTORY_STD)
						if itemcount > 0 then
							if f_MoveTo("","Market") then
								itemcount = GetItemCount("Market", ids[i], INVENTORY_STD)
								if itemcount > loads[i]-loaded[i] then
									itemcount = loads[i]-loaded[i]
								end
								if itemcount > 0 then
									if Transfer("", "", INVENTORY_STD, "Market", INVENTORY_STD, ids[i], itemcount) then
										loaded[i]=GetItemCount("", ids[i])
										Sleep(1)
									end
								end
							end
						end
					end
					if not ms_helpcoding_autotrade_HaveEmptySlot(CartSlotCount) then
						break
					end
				end -- for buycount
			end -- if HaveEmptySlot

			-- send materials back to working place
			if ms_helpcoding_autotrade_HaveUsedSlot(CartSlotCount) then
				if f_MoveTo("","Workplace") then
					Sleep(1)
					for s = CartSlotCount-1,0,-1 do
						local ItemId
						local ItemCount
						ItemId, ItemCount = InventoryGetSlotInfo("", s, INVENTORY_STD)
						if ItemId and ItemCount and Transfer("", "Workplace", INVENTORY_STD, "", INVENTORY_STD, ItemId, ItemCount) then
							Sleep(1)
						end
						-- consider the situation if the workplace slots are full
					end
				end
			end
		end -- buycount

		-- clear the arrays
		ids=nil
		lows=nil
		loads=nil

		Sleep(4)


	end -- while

	StopMeasure()
end

function CleanUp()
end

function HaveEmptySlot(CartSlotCount)
	for s=0, CartSlotCount-1 do
		local itemid
		local amount
		itemid,amount = InventoryGetSlotInfo("", s, INVENTORY_STD)
		if itemid==nil or amount==nil then
			return true
		end
	end
	return false
end

function HaveUsedSlot(CartSlotCount)
	for s=0, CartSlotCount-1 do
		local itemid
		local amount
		itemid,amount = InventoryGetSlotInfo("", s, INVENTORY_STD)
		if itemid~=nil and amount ~= nil then
			return true
		end
	end

	return false
end


function GetBldProduction(bldalias)

	local products={}
	local productnum

	if BuildingGetType(bldalias)==GL_BUILDING_TYPE_SMITHY then
		products={"Tool", "Dagger", "Shortsword", "IronBrachelet","Longsword",
					"IronCap", "Chainmail","FullHelmet","Platemail", "IronBrachelet",
					"SilverRing", "GemRing", "GoldChain"}
		productnum = 13

	elseif BuildingGetType(bldalias)==GL_BUILDING_TYPE_JOINERY then
		products={"OakwoodRing", "BuildMaterial", "Torch", "WalkingStick", "Mace", "Axe"}
		productnum = 6

	elseif BuildingGetType(bldalias)==GL_BUILDING_TYPE_TAILORING then
		products={"MoneyBag", "Blanket", "FarmersClothes", "LeatherArmor", 
					"CitizensClothes", "NoblesClothes", "LeatherGloves"}
		productnum = 7

	elseif BuildingGetType(bldalias)==GL_BUILDING_TYPE_STONEMASON then
		products={"Grindingbrick", "vase", "bust", "statue"};
		productnum = 4;

	elseif BuildingGetType(bldalias)==GL_BUILDING_TYPE_MINE then
		products={"Iron", "Silver", "Gold", "Gemstone"};
		productnum = 4

	elseif BuildingGetType(bldalias)==GL_BUILDING_TYPE_RANGERHUT then
		products={"Pinewood", "Oakwood", "Charcoal", "Fungi"};
		productnum = 4

	elseif BuildingGetType(bldalias)==GL_BUILDING_TYPE_BAKERY then
		products={"Barleybread", "Wheatbread", "Cookie", "BreadRoll", "CreamPie", "Cake"}
		productnum = 6

	elseif BuildingGetType(bldalias)==GL_BUILDING_TYPE_TAVERN then
		products={"GrainPap", "SmallBeer", "SalmonFilet", "WheatBeer", "RoastBeef"}
		productnum = 5

	elseif BuildingGetType(bldalias)==GL_BUILDING_TYPE_FARM then
		products={"Wheat", "Barley", "Wool", "Beef", "Leather"}
		productnum = 5

	elseif BuildingGetType(bldalias)==GL_BUILDING_TYPE_FRUITFARM then
		products={"Honey", "Fruit"}
		productnum = 2

	elseif BuildingGetType(bldalias)==GL_BUILDING_TYPE_MILL then
		products={"BarleyFlour", "WheatFlour"}
		productnum = 2

	elseif BuildingGetType(bldalias)==GL_BUILDING_TYPE_FISHINGHUT then
		products={"FriedHerring", "Shellsoup", "SmokedSalmon", "Shellchain", "Pearlchain"}
		productnum = 5

	elseif BuildingGetType(bldalias)==GL_BUILDING_TYPE_HOSPITAL then
		products={"Soap"}
		productnum = 1

	elseif BuildingGetType(bldalias)==GL_BUILDING_TYPE_ALCHEMIST then
		products={"HerbTea", "Dye", "Perfume"}
		productnum = 3

	elseif BuildingGetType(bldalias)==GL_BUILDING_TYPE_CHURCH_EV or BuildingGetType(bldalias)==GL_BUILDING_TYPE_CHURCH_CATH then
		products={}
		productnum = 0
	else
		-- not a valid working place for auto-trading, exit
		return nil, nil
	end

	return products, productnum

end


function GetItemProducer(itemid)
	local item = ItemGetName(itemid)

	if item=="Iron" or item=="Silver" or item=="Gold" or item=="Gemstone" then
		return GL_BUILDING_TYPE_MINE
	end

	if item=="Pinewood" or item=="Oakwood" or item=="Charcoal" or item=="Fungi" then
		return GL_BUILDING_TYPE_RANGERHUT
	end

	if item=="Wheat" or item=="Barley" or item=="Wool" or item=="Beef" or item=="Leather" then
		return GL_BUILDING_TYPE_FARM
	end

	if item=="BarleyFlour" or item=="WheatFlour" then
		return GL_BUILDING_TYPE_MILL
	end

	if item=="Honey" or item=="Fruit" then
		return GL_BUILDING_TYPE_FRUITFARM
	end

	if item=="Herring" or item=="Salmon" or item=="FriedHerring" or item=="Shellsoup" or 
			item=="SmokedSalmon" or item== "Shellchain" or item=="Pearlchain" then
		return GL_BUILDING_TYPE_FISHINGHUT
	end
	
	if item=="Alcohol" or item=="GhostlyFog" or item=="SmallBeer" or item=="WheatBeer" then
		return GL_BUILDING_TYPE_TAVERN
	end

	if item=="Lavender" or item=="Moonflower" or item=="Blackberry" 
		or item=="Dye" or item=="HerbTea" or item=="Perfume" or item=="ToadExcrements" or item=="Toadslime" then
		return GL_BUILDING_TYPE_ALCHEMIST
	end

	if item=="Beschlag" or item=="Tool" or item=="Longsword" or item=="IronBrachelet" or item=="FullHelmet" or item=="Platemail"then
		return GL_BUILDING_TYPE_SMITHY
	end

	if item=="Holzzapfen" or item=="Axe" then
		return GL_BUILDING_TYPE_JOINERY
	end
	
	if item=="Clay" or item=="Grindingbrick" or item=="Granite" then
		return GL_BUILDING_TYPE_STONEMASON
	end

	if item=="HolyWater" then
		return GL_BUILDING_TYPE_CHURCH_EV
	end

	return -1

end