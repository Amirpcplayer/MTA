addEvent("onClientHouseSystemGUIStart", true)
addEvent("onClientHouseSystemMenueOpen", true)
addEvent("onClientHouseSystemMenueUpdate", true)
addEvent("onClientHouseSystemColshapeAdd", true)
addEvent("onClientHouseSystemInfoMenueOpen", true)

-- SOME SETTINGS --
function convertNumber( number )  
	local formatted = number  
	while true do      
		formatted, k = string.gsub( formatted, "^(-?%d+)(%d%d%d)", '%1,%2' )    
		if ( k==0 ) then      
			break   
		end  
	end  
	return formatted
end

local gMe = getLocalPlayer()

local houseInteriors = { -- I don't really use tables
	[1] = "223.0538482666, 1287.3552246094, 1082.140625, 1, Shitty house 1",
	[2] = "2233.6594238281, -1114.9837646484, 1050.8828125, 5, Hotel room 1",
	[3] = "2365.22265625, -1135.5612792969, 1050.8825683594, 8, Modern house 1",
	[4] = "2282.9401855469, -1140.1246337891, 1050.8984375, 11, Hotel room 2",
	[5] = "2196.7075195313, -1204.3569335938, 1049.0234375, 6, Modern house 2",
	[6] = "2270.0834960938, -1210.4854736328, 1047.5625, 10, Modern house 3",
	[7] = "2308.755859375, -1212.5498046875, 1049.0234375, 6, Shitty house 2",
	[8] = "2217.7729492188, -1076.2110595703, 1050.484375, 1, Hotel room 3",
	[9] = "2237.5009765625, -1080.9367675781, 1049.0234375, 2, Good house 1",
	[10] = "2317.7609863281, -1026.4268798828, 1050.2177734375, 9, Good Stair house 1",
	[11] = "261.05038452148, 1284.7646484375, 1080.2578125, 4, Goood house 2",
	[12] = "140.18000793457, 1366.7183837891, 1083.859375, 5, Modern house 4(Rich)",
	[13] = "83.037002563477, 1322.6156005859, 1083.8662109375, 9, Good Stair house 2",
	[14] = "-283.92623901367, 1471.0096435547, 1084.375, 15, Good Stair house 3",
	[15] = "-261.03778076172, 1456.6539306641, 1084.3671875, 4, Good Stair house 4",
	[16] = "-42.609268188477, 1405.8033447266, 1084.4296875, 8, Shitty house 3",
	[17] = "-68.839866638184, 1351.4775390625, 1080.2109375, 6, Shitty house 4",
	[18] = "2333.068359375, -1077.0648193359, 1049.0234375, 6, Shitty house 5",
	[19] = "1261.1168212891, -785.38037109375, 1091.90625, 5, Mad Doggs Mansion",
	[20] = "2215.1145019531, -1150.4993896484, 1025.796875, 15, Jefferson Motel",
	[21] = "2352.4575195313, -1180.9454345703, 1027.9765625, 5, Burning desire house(Buggy)",
	[22] = "421.94845581055, 2536.5021972656, 10, 10, Abandoned Tower",
	[23] = "2495.9753417969, -1692.4174804688, 1014.7421875, 3, Johnson house",
	[24] = "-2158.7209472656, 642.83074951172, 1052.375, 1, Bet Interior",
	[25] = "1701.1682128906, -1667.759765625, 20.21875, 18, Atrium lobby",
	[26] = "2324.451171875,-1149.2294921875,1050.7100830078, 12, Modern House 5(Rich)",
	[27] = "244.411987,305.032989,999.148437, 1, 1 Room house",
	[28] = "271.884979,306.631988,999.148437, 2, 1 Room house",
	[29] = "302.180999,300.722991,999.148437, 4, 1 Room house",
}

local Guivar = 0 -- createhouse Menue
local Guivar2 = 0 -- MENUE
local Guivar3 = 0

local Fenster = {}
local Knopf = {}
local Label = {}
local Edit = {}
local Grid = {}
local Bild = {}

local Fenster2 = {}
local Knopf2 = {}
local Label2 = {}
local Edit2 = {}
local Radio2 = {}
local Checkbox2 = {}
local Grid2 = {}

local Fenster3 = {}
local Knopf3 = {}
local Label3 = {}
--------------------
-- EVENT HANDLERS --
--------------------



-- MENUE UPDATE --

addEventHandler("onClientHouseSystemMenueUpdate", getRootElement(), function(string, value, int)
	if(Guivar2 == 0) then return end
	if(string == "LOCKED") then
		if(value == 0) then
			guiSetText(Knopf2[6], "Ghofl Kardan Khane")
		else
			guiSetText(Knopf2[6], "Baz Kardan Khane")
		end
	elseif(string == "MONEY") then
		guiSetText(Label2[3], "Current Money:\n"..convertNumber(value).."$")
	elseif(string == "WEAPON") then
		if(value == 1) then
			if(type(int) == "string") then
				guiSetText(Label2[6], "Slot 1: "..getWeaponNameFromID(gettok(int, 1, ",")).."\nAmmo: "..gettok(int, 2, ","))
			else
				guiSetText(Label2[6], "Slot 1: -\nAmmo: -")
			end
		elseif(value == 2) then
			if(type(int) == "string") then
				guiSetText(Label2[7], "Slot 2: "..getWeaponNameFromID(gettok(int, 1, ",")).."\nAmmo: "..gettok(int, 2, ","))
			else
				guiSetText(Label2[7], "Slot 2: -\nAmmo: -")
			end
		elseif(value == 3) then
			if(type(int) == "string") then
				guiSetText(Label2[9], "Slot 3: "..getWeaponNameFromID(gettok(int, 1, ",")).."\nAmmo: "..gettok(int, 2, ","))
			else
				guiSetText(Label2[9], "Slot 3: -\nAmmo: -")
			end
		end
	elseif(string == "RENTABLE") then
		if(value == true) then
			guiSetText(Knopf2[9], "Bastan Ejare")
		else
			guiSetText(Knopf2[9], "Baz Kardan Ejare")
		end
	elseif(string == "RENTALPRICE") then
		guiSetText(Label2[15], "Gheymat Ejare: $"..convertNumber(value))
	elseif(string == "TENANDS") then
		guiGridListClear(Grid2[1])
		for index, player in pairs(value) do
			if(player ~= "no-one") then
				local row = guiGridListAddRow(Grid2[1])
				guiGridListSetItemText(Grid2[1], row, 1, player, false, false)
			end
		end
	end
end)




-- INFO MENUE --
local x, y = guiGetScreenSize()

addEventHandler("onClientHouseSystemInfoMenueOpen", gMe, function(owner, x, y, z, price, locked, rentable, rentalprice, id, doingrent, isrentedin, canadd)
	if(Guivar3 == 1) then
		destroyElement(Fenster3[1])
		showCursor(false)
		Guivar3 = 0
		return
	end
	Guivar3 = 1
	showCursor(true)
	guiSetInputMode("no_binds_when_editing")

	-- Make the variables --
	
	local lockedstate = "Baz"
	if(tonumber(locked) == 1) then lockedstate = "Ghofl" end
	local rentstate = "Nemishe"
	if(tonumber(rentable) == 1) then rentstate = "Mishe" end
	local x, y = guiGetScreenSize()
	local X, Y, Width, Height = getMiddleGuiPosition(270,251)
	local font1 = guiCreateFont("IRANSans.ttf",17)
	local font2 = guiCreateFont("IRANSans.ttf",30) 
	Fenster3[1] = guiCreateStaticImage((x - 800) / 2,(y - 400)/ 2,900,350,"Kadr.png",false)
	Label3[1] = guiCreateLabel(0.05,0.05,0.5,0.3,"Pelak: "..id,true,Fenster3[1])
	guiLabelSetHorizontalAlign(Label3[1],"center",true)
	guiSetFont(Label3[1],font2)
	guiLabelSetColor(Label3[1], 185, 124, 39  )
	
	Label3[4] = guiCreateLabel(0.19,0.25,0.6,0.4,"Esme Mahale: "..getZoneName(x, y, z, false),true,Fenster3[1])
	guiLabelSetHorizontalAlign(Label3[4],"center",true)
	guiSetFont(Label3[4], font1)
	guiLabelSetColor(Label3[4], 185, 124, 39  )

	Label3[5] = guiCreateLabel(0.3,0.35,0.4,0.2,"Esme Saheb Khone: "..owner,true,Fenster3[1])
	guiLabelSetHorizontalAlign(Label3[5],"center",false)
	guiSetFont(Label3[5], font1)
	guiLabelSetColor(Label3[5], 185, 124, 39  )
	Label3[6] = guiCreateLabel(0.3,0.45,0.4,0.2,"Gheymat: $"..convertNumber(price),true,Fenster3[1])
	guiLabelSetHorizontalAlign(Label3[6],"center",false)
	guiSetFont(Label3[6],font1)
	guiLabelSetColor(Label3[6], 185, 124, 39  )
	if(owner ~= "no-one") then
		Label3[7] = guiCreateLabel(0.3,0.55,0.4,0.2,"In Khone Ro Nemishe Kharid!",true,Fenster3[1])
		guiLabelSetHorizontalAlign(Label3[7],"center",false)
		guiSetFont(Label3[7],font1)
		guiLabelSetColor(Label3[7], 185, 124, 39  )
	else 
		Label3[7] = guiCreateLabel(0.22,0.55,0.6,0.4,"In Khone Baraye Forosh Mibashad ! (/buyhouse)",true,Fenster3[1])
		guiLabelSetHorizontalAlign(Label3[7],"center",false)
		guiSetFont(Label3[7],font1)
		guiLabelSetColor(Label3[7], 185, 124, 39  )
	end
	if rentable == 1 then 
		Label3[8] = guiCreateLabel(0.25,0.65,0.5,0.3,"In Khone Ro Mishe Ba: $"..convertNumber(rentalprice).." Ejare Kard!",true,Fenster3[1])
		guiLabelSetHorizontalAlign(Label3[8],"center",false)
		guiSetFont(Label3[8],font1)
		guiLabelSetColor(Label3[8], 185, 124, 39  )
	else 
		Label3[12] = guiCreateLabel(0.25,0.65,0.5,0.3,"In Khone Ro Nemishe Ejare Kard!",true,Fenster3[1])
		guiLabelSetHorizontalAlign(Label3[12],"center",false)
		guiSetFont(Label3[12],font1)
		guiLabelSetColor(Label3[12], 185, 124, 39  )
	end
	Label3[9] = guiCreateLabel(0.3,0.75,0.4,0.2,"Dar In Khone "..lockedstate.." Mibashad",true,Fenster3[1])
	guiLabelSetHorizontalAlign(Label3[9],"center",false)
	guiSetFont(Label3[9],font1)
	guiLabelSetColor(Label3[9], 185, 124, 39  )
	Knopf3[3] = guiCreateButton(0.87,0.05,0.1,0.085,"X",true,Fenster3[1])
	local font2 = guiCreateFont("IRANSans.ttf",12)
	guiSetFont(Knopf3[3],font2)
	guiSetProperty(Knopf3[3], "NormalTextColour", "FFFF0000")
	
	
	

	addEventHandler("onClientPlayerWasted", getLocalPlayer(), function()
		Guivar2 = 0
		showCursor(false)
		if isElement (Fenster3[1]) then
		guiSetVisible(Fenster3[1],false)
		destroyElement(Fenster3[1])
		end
	end)
	
	--------------
	-- SETTINGS --
	--------------
	
	-- ENTER BUTTON --
	if(getPlayerName(gMe) ~= owner) then
		if(isrentedin == true) then
		
		else
			if(tonumber(locked) == 1) then
				--guiSetEnabled(Knopf3[4], false)
			end
		end
	end
	
	-- RENT HOUSE BUTTON --
	
	
	-- BUYHOUSE BUTTON --
	if(owner ~= "no-one") then
		--guiSetEnabled(Knopf3[1], false)
		if(owner == getPlayerName(gMe)) then
		--	guiSetEnabled(Knopf3[1], true)
		--	guiSetText(Knopf3[1], "Sell house")
		end
	end
	-- EVENT HANDLERS --
	
	-- RENT --
	
	
	
	
	
	-- CANCEL --
	addEventHandler("onClientGUIClick", Knopf3[3], function()
		Guivar3 = 0
		showCursor(false)
		destroyElement(Fenster3[1])
	end, false)
end)

-- OPEN MENUE --

addEvent("ShowPage",true)
addEventHandler("ShowPage",root,function()
	guiSetVisible(Fenster3[1],true)
end)
addEventHandler("onClientHouseSystemMenueOpen", gMe, function(owner, locked, money, weap1, weap2, weap3, id, rentable, rent, tenands)
	if(locked == nil) then
		
	else
		if(Guivar2 == 1) then return end
		Guivar2 = 1
		guiSetInputMode("no_binds_when_editing")
		showCursor(true)
		
		local X, Y, Width, Height = getMiddleGuiPosition(752,218)
		Fenster2[1] = guiCreateWindow(X, Y, Width, Height, "House Menu",false)
		Label2[1] = guiCreateLabel(149,23,81,14,"Aslahe Ha",false,Fenster2[1])
		guiSetFont(Label2[1],"default-bold-small")
		Label2[2] = guiCreateLabel(144,24,92,14,"__________",false,Fenster2[1])
		guiLabelSetColor(Label2[2],0, 255, 0)
		Label2[3] = guiCreateLabel(17,40,106,32,"Vared Kardan Pool:\n0$",false,Fenster2[1])
		guiSetFont(Label2[3],"default-bold-small")
		Edit2[1] = guiCreateEdit(16,75,109,24,"",false,Fenster2[1])
		Knopf2[1] = guiCreateButton(16,105,110,29,"Gozashtan",false,Fenster2[1])
		Knopf2[2] = guiCreateButton(16,136,110,29,"Bardashtan",false,Fenster2[1])
		guiSetEnabled(Knopf2[1], false)
		guiSetEnabled(Knopf2[2], false)
		Knopf2[3] = guiCreateButton(15,175,110,29,"Bastan",false,Fenster2[1])
		Label2[4] = guiCreateLabel(18,23,47,15,"Pool",false,Fenster2[1])
		guiSetFont(Label2[4],"default-bold-small")
		Label2[5] = guiCreateLabel(13,24,92,14,"__________",false,Fenster2[1])
		guiLabelSetColor(Label2[5],0,255,0)
		Label2[6] = guiCreateLabel(142,50,139,33,"Slot 1: -\nAmmo: -",false,Fenster2[1])
		guiLabelSetVerticalAlign(Label2[6],"center")
		guiLabelSetHorizontalAlign(Label2[6],"center",false)
		guiSetFont(Label2[6],"default-bold-small")
		Label2[7] = guiCreateLabel(139,95,139,33,"Slot 2: -\nAmmo: -",false,Fenster2[1])
		guiLabelSetVerticalAlign(Label2[7],"center")
		guiLabelSetHorizontalAlign(Label2[7],"center",false)
		guiSetFont(Label2[7],"default-bold-small")
		Label2[8] = guiCreateLabel(141,76,139,15,"_________________________",false,Fenster2[1])
		guiLabelSetColor(Label2[8],0,255,0)
		guiSetFont(Label2[8],"default-bold-small")
		Label2[9] = guiCreateLabel(137,138,139,33,"Slot 3: -\nAmmo: -",false,Fenster2[1])
		guiLabelSetVerticalAlign(Label2[9],"center")
		guiLabelSetHorizontalAlign(Label2[9],"center",false)
		guiSetFont(Label2[9],"default-bold-small")
		Label2[10] = guiCreateLabel(138,121,139,15,"_________________________",false,Fenster2[1])
		guiLabelSetColor(Label2[10],0,255,0)
		guiSetFont(Label2[10],"default-bold-small")
		Label2[11] = guiCreateLabel(130,188,164,14,"_______________________________________________",false,Fenster2[1])
		guiLabelSetColor(Label2[11],0,255,0)
		guiSetFont(Label2[11],"default-bold-small")
		Radio2[1] = guiCreateRadioButton(303,27,108,21,"Slot Aslahe 1",false,Fenster2[1])
		guiSetFont(Radio2[1],"default-bold-small")
		Radio2[2] = guiCreateRadioButton(303,47,108,21,"Slot Aslahe 2",false,Fenster2[1])
		guiSetFont(Radio2[2],"default-bold-small")
		Radio2[3] = guiCreateRadioButton(303,67,108,21,"Slot Aslahe 3",false,Fenster2[1])
		guiRadioButtonSetSelected(Radio2[3],true)
		guiSetFont(Radio2[3],"default-bold-small")
		Knopf2[4] = guiCreateButton(301,104,107,30,"Gozashtan Aslahe",false,Fenster2[1])
		Knopf2[5] = guiCreateButton(301,142,107,30,"Bardashtan Aslahe",false,Fenster2[1])
		Knopf2[6] = guiCreateButton(301,175,107,29,"Ghofl Kardan Khane",false,Fenster2[1])
		Label2[12] = guiCreateLabel(412,22,10,189,"|\n|\n|\n|\n|\n|\n|\n|\n|\n|\n|\n|\n|\n|\n|\n|\n|\n|\n|\n|\n|\n",false,Fenster2[1])
		guiLabelSetColor(Label2[12],0, 255, 0)
		guiSetFont(Label2[12],"default-small")
		Label2[13] = guiCreateLabel(424,24,137,15,"Ejare",false,Fenster2[1])
		guiSetFont(Label2[13],"default-bold-small")
		Label2[14] = guiCreateLabel(424,24,92,14,"__________",false,Fenster2[1])
		guiLabelSetColor(Label2[14],0,255,0)
		Label2[15] = guiCreateLabel(424,41,137,15,"Gheymat Ejare: $0",false,Fenster2[1])
		guiSetFont(Label2[15],"default-bold-small")
		Edit2[2] = guiCreateEdit(441,58,75,24,"",false,Fenster2[1])
		Knopf2[7] = guiCreateButton(424,88,114,27,"Gozashtan Gheymat",false,Fenster2[1])
		Label2[16] = guiCreateLabel(425,60,20,22,"$",false,Fenster2[1])
		guiSetFont(Label2[16],"default-bold-small")
		Grid2[1] = guiCreateGridList(559,34,184,175,false,Fenster2[1])
		guiGridListSetSelectionMode(Grid2[1],1)

		guiGridListAddColumn(Grid2[1],"Tenant",0.8)
		Knopf2[8] = guiCreateButton(422,171,115,30,"Pak Kardan Ejare",false,Fenster2[1])
		Checkbox2[1] = guiCreateCheckBox(425,116,111,17,"Aya Motmaeni?",false,false,Fenster2[1])
		guiSetFont(Checkbox2[1],"default-bold-small")
		Knopf2[9] = guiCreateButton(423,137,115,30,"Gozashtan Ejare",false,Fenster2[1])
		-- SET THE SETTINGS --
		-- TENANDS --
		guiGridListClear(Grid2[1])
		for index, player in pairs(tenands) do
			if(player ~= "no-one") then
				local row = guiGridListAddRow(Grid2[1])
				guiGridListSetItemText(Grid2[1], row, 1, player, false, false)
			end
		end
		-- RENTABLE --
		rentable = tonumber(rentable)
		if(rentable == 1) then
			guiSetText(Knopf2[9], "Gozashtan Bedon Ejare")
		end
		-- RENTALPRICE
		guiSetText(Label2[15], "Gheymat Ejare: $"..convertNumber(rent))
		
		-- LOCKED --
		locked = tonumber(locked)
		if(locked == 1) then
			guiSetText(Knopf2[6], "Baz Kardan Khane")
		end
		
		-- MONEY --
		guiSetText(Label2[3], "Vared Kardan Pool:\n"..convertNumber(money).."$")
		
		
		-- WEAPONS --
	
		if(tonumber(weap1) == nil) then
			local weapon, ammo = gettok(weap1, 1, ","), gettok(weap1, 2, ",")
			if(weapon) and (ammo) then
				guiSetText(Label2[6], "Slot 1: "..getWeaponNameFromID(weapon).."\nAmmo: "..ammo)
			end
		end
		if(tonumber(weap2) == nil) then
			local weapon, ammo = gettok(weap2, 1, ","), gettok(weap2, 2, ",")
			if(weapon) and (ammo) then
				guiSetText(Label2[7], "Slot 2: "..getWeaponNameFromID(weapon).."\nAmmo: "..ammo)
			end
		end
		if(tonumber(weap3) == nil) then
			local weapon, ammo = gettok(weap3, 1, ","), gettok(weap3, 2, ",")
			if(weapon) and (ammo) then
				guiSetText(Label2[9], "Slot 3: "..getWeaponNameFromID(weapon).."\nAmmo: "..ammo)
			end
		end
		-- EVENT HANDLERS --
		
		-- REMOVE TENANDS --
		
		addEventHandler("onClientGUIClick", Knopf2[8], function()
			if(owner == false) then outputChatBox("Shoma Saheb Khane Nistid!", 255, 0, 0) return end
			local user = guiGridListGetItemText(Grid2[1], guiGridListGetSelectedItem(Grid2[1]), 1)
			if(user == "") or (user == " ") then return end
			if(guiCheckBoxGetSelected(Checkbox2[1]) == false) then outputChatBox("Shoma Motmaenid!", 255, 0, 0) return end
			triggerServerEvent("onHouseSystemTenandRemove", gMe, id, user)
		end, false)
		
		-- SET RENTALPRICE --
		addEventHandler("onClientGUIClick", Knopf2[7], function()
			if(owner == false) then outputChatBox("Shoma Saheb Khane Nisti!", 255, 0, 0) return end
			local value = tonumber(guiGetText(Edit2[2]))
			if(value == nil) or(value < 1) or (value > 10000) then outputChatBox("Bad input!", 255, 0, 0) return end
			value = math.floor(value)
			triggerServerEvent("onHouseSystemRentalprice", gMe, id, value)
		end, false)
		
		-- SET RENTABLE --
		addEventHandler("onClientGUIClick", Knopf2[9], function()
			if(owner == false) then outputChatBox("Shoma Saheb Khane Nisti!", 255, 0, 0) return end
			triggerServerEvent("onHouseSystemRentableSwitch", gMe, id)
		end, false)
		
		-- WEAPON DEPOSIT --
		addEventHandler("onClientGUIClick", Knopf2[4], function()
			if(owner == false) then outputChatBox("Shoma Saheb Khane Nisti!", 255, 0, 0) return end
			local radio = {}
			for i = 1, #Radio2, 1 do 
				radio[i] = guiRadioButtonGetSelected(Radio2[i])
			end
			if(radio[1] == true) then
				triggerServerEvent("onHouseSystemWeaponDeposit", gMe, id, 1)
			elseif(radio[2] == true) then
				triggerServerEvent("onHouseSystemWeaponDeposit", gMe, id, 2)
			else
				triggerServerEvent("onHouseSystemWeaponDeposit", gMe, id, 3)
			end
		end, false)
		
		-- WEAPON WITHDRAW--
		addEventHandler("onClientGUIClick", Knopf2[5], function()
			if(owner == false) then outputChatBox("Shoma Saheb Khane Nisti!", 255, 0, 0) return end
			local radio = {}
			for i = 1, #Radio2, 1 do 
				radio[i] = guiRadioButtonGetSelected(Radio2[i])
			end
			if(radio[1] == true) then
				triggerServerEvent("onHouseSystemWeaponWithdraw", gMe, id, 1)
			elseif(radio[2] == true) then
				triggerServerEvent("onHouseSystemWeaponWithdraw", gMe, id, 2)
			else
				triggerServerEvent("onHouseSystemWeaponWithdraw", gMe, id, 3)
			end
		end, false)
		-- MONEY WITHDRAW --
		addEventHandler("onClientGUIClick", Knopf2[2], function()
			if(owner == false) then outputChatBox("Shoma Saheb Khane Nisti!", 255, 0, 0) return end
			local value = guiGetText(Edit2[1])
			if(value == "") then return end
			value = tonumber(value)
			if(value < 0)  then outputChatBox("Bad money input!", 255, 0, 0) return end
			value = math.floor(value)
			triggerServerEvent("onHouseSystemHouseWithdraw", gMe, id, value)
		end, false)
		
		-- MONEY DEPOSIT --
		addEventHandler("onClientGUIClick", Knopf2[1], function()
			if(owner == false) then outputChatBox("Shoma Saheb Khane Nisti!", 255, 0, 0) return end
			local value = guiGetText(Edit2[1])
			if(value == "") then return end
			value = tonumber(value)
			if(value < 0) or (value > getPlayerMoney(gMe)-1) then outputChatBox("Bad money input!", 255, 0, 0) return end
			value = math.floor(value)
			triggerServerEvent("onHouseSystemHouseDeposit", gMe, id, value)
		end, false)
		
		-- LOCK HOUSE --
		addEventHandler("onClientGUIClick", Knopf2[6], function()
			if(owner == false) then outputChatBox("Shoma Saheb Khane Nisti!", 255, 0, 0) return end
			triggerServerEvent("onHouseSystemHouseLock", gMe, id)
		end, false)
		
		-- CANCEL --
		addEventHandler("onClientGUIClick", Knopf2[3], function()
			Guivar2 = 0
			showCursor(false)
			destroyElement(Fenster2[1])
		end, false)
		
		
		addEventHandler("onClientPlayerWasted", getLocalPlayer(), function()
			Guivar2 = 0
			showCursor(false)
			guiSetVisible(Fenster2[1],false)
			destroyElement(Fenster2[1])
		end)
	end
end)


-- ON GUI START --

addEventHandler("onClientHouseSystemGUIStart", gMe, function()
	if(Guivar == 1) then return end
	Guivar = 1
	guiSetInputMode("no_binds_when_editing")
	
	showCursor(true)
	
	local X, Y, Width, Height = getMiddleGuiPosition(787,269) -- I'm too lazy :D
	Fenster[1] = guiCreateWindow(X, Y, Width, Height, "House Creation[House System by Thunderking]",false)
	Label[1] = guiCreateLabel(495,24,107,17,"Interior preview:",false,Fenster[1])
	guiSetFont(Label[1],"default-bold-small")
	Label[2] = guiCreateLabel(490,27,124,15,"___________________",false,Fenster[1])
	guiLabelSetColor(Label[2],0, 255, 0)
	Edit[1] = guiCreateEdit(159,84,33,27,"",false,Fenster[1]) -- X INT
	Label[3] = guiCreateLabel(161,52,135,30,"X, Y, Z and INT\nof the House(Inside):",false,Fenster[1])
	guiSetFont(Label[3],"default-bold-small")
	Edit[2] = guiCreateEdit(196,84,33,27,"",false,Fenster[1]) -- Y INT
	Edit[3] = guiCreateEdit(234,84,33,27,"",false,Fenster[1]) -- Z INT
	Knopf[1] = guiCreateButton(156,116,112,32,"Set ----->",false,Fenster[1])
	Edit[4] = guiCreateEdit(17,177,80,27,"",false,Fenster[1]) -- PRICE 
	Label[4] = guiCreateLabel(103,183,19,22,"$",false,Fenster[1])
	guiSetFont(Label[4],"default-bold-small")
	Knopf[2] = guiCreateButton(13,221,112,32,"Cancel",false,Fenster[1])
	Knopf[3] = guiCreateButton(132,221,107,31,"Create House",false,Fenster[1])
	Label[5] = guiCreateLabel(15,22,107,17,"Creation settings:",false,Fenster[1])
	guiSetFont(Label[5],"default-bold-small")
	Label[6] = guiCreateLabel(10,25,124,15,"___________________",false,Fenster[1])
	guiLabelSetColor(Label[6],0,255,0)
	Knopf[4] = guiCreateButton(15,114,112,32,"My Position",false,Fenster[1])
	Label[7] = guiCreateLabel(20,50,135,30,"X, Y, Z Position\nof the House(Outside):",false,Fenster[1])
	guiSetFont(Label[7],"default-bold-small")
	Label[8] = guiCreateLabel(18,157,46,19,"Price:",false,Fenster[1])
	guiSetFont(Label[8],"default-bold-small")
	Edit[5] = guiCreateEdit(18,82,33,27,"",false,Fenster[1]) -- X House
	Edit[6] = guiCreateEdit(55,82,33,27,"",false,Fenster[1]) -- Y ""
	Edit[7] = guiCreateEdit(93,82,33,27,"",false,Fenster[1]) -- Z ""
	Grid[1] = guiCreateGridList(314,23,162,237,false,Fenster[1])
	guiGridListSetSelectionMode(Grid[1],1)

	guiGridListAddColumn(Grid[1],"ID",0.2)

	guiGridListAddColumn(Grid[1],"Description",1)
	
	Edit[8] = guiCreateEdit(272,84,33,27,"",false,Fenster[1]) -- INT INT
	Bild[1] = guiCreateStaticImage(486,51,290,204,"data/images/choose.jpg",false,Fenster[1])
	Label[9] = guiCreateLabel(164,22,107,17,"Interior:",false,Fenster[1])
	guiSetFont(Label[9],"default-bold-small")
	Label[10] = guiCreateLabel(159,25,124,15,"___________________",false,Fenster[1])
	guiLabelSetColor(Label[10],0,255,0)
	
	-- FILL THE LIST --
	for i = 1, #houseInteriors, 1 do
		local row = guiGridListAddRow(Grid[1])
		guiGridListSetItemText(Grid[1], row, 1, i, false, false)
		guiGridListSetItemText(Grid[1], row, 2, gettok(houseInteriors[i], 5, string.byte(",")), false, false)
	end
	-- GRIDLIST EVENT --
	addEventHandler("onClientGUIClick", Grid[1], function()
		local text = guiGridListGetItemText(Grid[1], guiGridListGetSelectedItem(Grid[1]), 1)
		if(text == "") or (text == " ") then
			guiStaticImageLoadImage(Bild[1], "data/images/choose.jpg")
		else
			if(fileExists("data/images/"..text..".jpg")) then
				guiStaticImageLoadImage(Bild[1], "data/images/"..text..".jpg")
			else
				guiStaticImageLoadImage(Bild[1], "data/images/choose.jpg")
			end
		end
	end, false)
	---------------------------
	-- BUTTON EVENT HANDLERS --
	---------------------------
	
	-- CREATE HOUSE BUTTON --
	addEventHandler("onClientGUIClick", Knopf[3], function()
		local x, y, z, intx, inty, intz, int, price = guiGetText(Edit[5]), guiGetText(Edit[6]), guiGetText(Edit[7]), guiGetText(Edit[1]), guiGetText(Edit[2]), guiGetText(Edit[3]), guiGetText(Edit[8]), guiGetText(Edit[4])
		if(x == "") or (y == "") or (z == "") or (intx == "") or (inty == "") or (intz == "") then outputChatBox("You must insert a value in all text fields!", 255, 0, 0) return end
		price = tonumber(price)
		if(price < 0) or (price > 50000000) then outputChatBox("Bad Price!", 255, 0, 0) return end
		triggerServerEvent("onHouseSystemHouseCreate", gMe, x, y, z, int, intx, inty, intz, price)
	end, false)
	
	-- INTERIOR BUTTON --
	addEventHandler("onClientGUIClick", Knopf[1], function()
		local id = tonumber(guiGridListGetItemText(Grid[1], guiGridListGetSelectedItem(Grid[1]), 1))
		if(id == nil) then outputChatBox("You must select a house interior!", 255, 0, 0) return end
		local text = houseInteriors[id]
		local x, y, z, int = gettok(text, 1, string.byte(",")), gettok(text, 2, string.byte(",")), gettok(text, 3, string.byte(",")), gettok(text, 4, string.byte(","))
		guiSetText(Edit[1], x)
		guiSetText(Edit[2], y)
		guiSetText(Edit[3], z)
		guiSetText(Edit[8], int)
	end, false)
	
	-- MY POSITION BUTTON --
	addEventHandler("onClientGUIClick", Knopf[4], function()
		local x, y, z = getElementPosition(gMe)
		guiSetText(Edit[5], x)
		guiSetText(Edit[6], y)
		guiSetText(Edit[7], z)
	end, false)
	
	-- CANCEL BUTTON --
	addEventHandler("onClientGUIClick", Knopf[2], function()
		Guivar = 0
		showCursor(false)
		destroyElement(Fenster[1])
	end, false)
end)

------------
-- RENDER --
------------

-- Streamed in Houses --
local streamedHouses = {}

addEventHandler("onClientElementStreamIn", getRootElement(), function()
	if(getElementType(source) == "colshape") and (getElementData(source, "house") == true) then
		streamedHouses[source] = source
	end
end)

addEventHandler("onClientElementStreamOut", getRootElement(), function()
	if(getElementType(source) == "colshape") and (getElementData(source, "house") == true) then
		if(streamedHouses[source] == true) then
			streamedHouses[source] = nil
		end
	end
end)

for index, shit in pairs(getElementsByType("colshape", getRootElement(), true)) do
	if(getElementType(shit) == "colshape") and (getElementData(shit, "house") == true) then
		streamedHouses[shit] = shit
	end
end

-- COLSHAPE ADD --

addEventHandler("onClientHouseSystemColshapeAdd", getRootElement(), function(shit)
	streamedHouses[shit] = shit
end)
--[[
addEventHandler("onClientRender", getRootElement(), function()
	for index, house in pairs(streamedHouses) do
		if(house ~= false) and (house ~= nil) then
			if(isElement(house)) then
				local x, y, z = getElementPosition(house)
				local x2, y2, z2 = getElementPosition(gMe)
				if tonumber(getDistanceBetweenPoints3D(x,y,z, x2, y2, z2)) < 15 then
					if(isLineOfSightClear(x, y, z, x2, y2, z2, true, true, false, true)) then
						z = z+0.5
						local sx, sy = getScreenFromWorldPosition(x, y, z)
						if(sx) and (sy) then
							local distance = getDistanceBetweenElements(house, gMe)
							if(distance < 20) then
								local fontbig = 2-(distance/10)
								-- DRAW --
								local owner = getElementData(house, "OWNER")
								local price = getElementData(house, "PRICE")
								local locked = getElementData(house, "LOCKED")
								local houseid = getElementData(house, "ID")
								local lockedstate = "unlocked"
								if(tonumber(locked) == 1) then lockedstate = "locked" end
								local zone = getZoneName(x, y, z, false)
								if(owner) and (price) and (locked) and (houseid) then
									if(owner ~= "no-one") then
										local rentable, rentalprice = tonumber(getElementData(house, "RENTABLE")), getElementData(house, "RENTALPRICE")
										if(rentable == 1) then
											--dxDrawText("House: "..houseid.." \nOwner: "..owner.."\nPrice: $"..convertNumber(price).."\nThis house is rentable. Rentalprice: $"..rentalprice.."\nThis House is "..lockedstate..".", sx+2, sy+2, sx, sy, tocolor(0, 0, 0, 200), fontbig, "default-bold", "center")
											--dxDrawText("House: "..houseid.." \nOwner: "..owner.."\nPrice: $"..convertNumber(price).."\nThis house is rentable. Rentalprice: $"..rentalprice.."\nThis House is "..lockedstate..".", sx+2, sy+2, sx, sy, tocolor(255, 255, 255, 200), fontbig, "default-bold", "center")
										else
											--dxDrawText("House: "..houseid.." \nOwner: "..owner.."\nPrice: $"..convertNumber(price).."\nNot rentable\nThis house is "..lockedstate..".", sx+2, sy+2, sx, sy, tocolor(0, 0, 0, 200), fontbig, "default-bold", "center")
											--dxDrawText("House: "..houseid.." \nOwner: "..owner.."\nPrice: $"..convertNumber(price).."\nNot rentable\nThis house is "..lockedstate..".", sx, sy, sx, sy, tocolor(255, 255, 255, 200), fontbig, "default-bold", "center")
										end
									else
										--dxDrawText("House: "..houseid.." \nOwner: "..owner.."\nPrice: $"..convertNumber(price).."\nTo buy this house, use /buyhouse\nThis house is "..lockedstate..".", sx+2, sy+2, sx, sy, tocolor(0, 0, 0, 200), fontbig, "default-bold", "center")
										--dxDrawText("House: "..houseid.." \nOwner: "..owner.."\nPrice: $"..convertNumber(price).."\nTo buy this house, use /buyhouse\nThis house is "..lockedstate..".", sx, sy, sx, sy, tocolor(255, 255, 255, 200), fontbig, "default-bold", "center")
									end
								end
							end
						end
					end
				end
			else
				house = nil
			end
		end
	end
end)--]]

------------------------
-- SETTINGS FUNCTIONS --
------------------------

function getMiddleGuiPosition(lol, lol2)

	local sWidth, sHeight = guiGetScreenSize()
 
    local Width,Height = lol, lol2
    local X = (sWidth/2) - (Width/2)
    local Y = (sHeight/2) - (Height/2)
	
	return X, Y, Width, Height
end

function getDistanceBetweenElements(element1, element2)
	local x, y, z = getElementPosition(element1)
	local x1, y1, z1 = getElementPosition(element2)
	return getDistanceBetweenPoints3D(x, y, z, x1, y1, z1)
end



--------------------

function isEventHandlerAdded( sEventName, pElementAttachedTo, func )
    if type( sEventName ) == 'string' and isElement( pElementAttachedTo ) and type( func ) == 'function' then
        local aAttachedFunctions = getEventHandlers( sEventName, pElementAttachedTo )
        if type( aAttachedFunctions ) == 'table' and #aAttachedFunctions > 0 then
            for i, v in ipairs( aAttachedFunctions ) do
                if v == func then
                    return true
                end
            end
        end
    end
    return false
end

