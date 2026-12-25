local accSys = exports["[4L]Accounts"]
local adminSys = exports["[4L]Staff"]

function Interior(hitElement,matchingDimension)
	if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		if getElementDimension ( source ) == getElementDimension ( hitElement ) then
			if getElementData(source,"Faction") == 0 then
				local X = getElementData(source, "X")
				local Y = getElementData(source, "Y")
				local Z = getElementData(source, "Z")
				local RotX = getElementData(source, "RotX")
				local RotY = getElementData(source, "RotY")
				local RotZ = getElementData(source, "RotZ")
				local Int = getElementData(source, "Int")
				local Dim = getElementData(source, "Dim")
				SendPlayerLocation( hitElement, X, Y, Z, RotX, RotY, RotZ, Int, Dim)
			else
				if accSys:GetPlayerData(hitElement,"pFaction") > 0 and accSys:GetPlayerData(hitElement,"pFaction") < 4 or getElementData(source,"Faction") == accSys:GetPlayerData(hitElement,"pFaction") then
					local X = getElementData(source, "X")
					local Y = getElementData(source, "Y")
					local Z = getElementData(source, "Z")
					local RotX = getElementData(source, "RotX")
					local RotY = getElementData(source, "RotY")
					local RotZ = getElementData(source, "RotZ")
					local Int = getElementData(source, "Int")
					local Dim = getElementData(source, "Dim")
					SendPlayerLocation( hitElement, X, Y, Z, RotX, RotY, RotZ, Int, Dim)
				else
					OutPutFactionError( hitElement, getElementData(source,"Faction"))
				end
			end
		end
	end
end

function SendPlayerLocation( ThePlayer, X, Y, Z, RotX, RotY, RotZ, Int, Dim)
	triggerClientEvent("EnterSound", ThePlayer, ThePlayer)
	fadeCamera ( ThePlayer, false, 0.4 )  
	setTimer ( FullSend, 700, 1, ThePlayer , X, Y, Z, RotX, RotY, RotZ, Int, Dim) 
end

function FullSend ( ThePlayer, X, Y, Z, RotX, RotY, RotZ, Int, Dim)
	setElementPosition (ThePlayer,  X, Y, Z)
	setElementInterior ( ThePlayer, Int )
	setElementDimension ( ThePlayer, Dim )
	setElementRotation( ThePlayer, RotX, RotY, RotZ, "default", true)
	fadeCamera ( ThePlayer, true, 0.3 )  
end

local factions = {
{"Edare Police","#507dde",80,125,222, 281},-- 1
{"Police Federal","#2f64e1",47,100,225, 265},-- 2
{"Gard Meli","#1953e6",25,83,230, 282},-- 3
{"Pezeshk","#ff7700",255,119,0, 70},-- 4
{"Hitman Agency","#7a0707",122,7,7, 117},-- 5
{"Edare Amoozesh","#2fa1d6",47,161,214, 172},-- 6
{"KhabarNegar","#cd5c5c",205,92,92, 295},-- 7
{"Shahrdar","#ef179d",191, 24, 189, 153},-- 8
{"Mechanic","#649c9e",100,156,158, 50},-- 9

}
function OutPutFactionError( ThePlayer, FacID)
	if factions[FacID] then
		outputChatBox("#fc3600Shoma Nemitavanid Vared HQ In Faction Shavid!",ThePlayer,255,255,255,true)
	end
	triggerClientEvent("LockedSound", ThePlayer, ThePlayer)
end

local InteriorsTable = {
  --{ X, Y, Z, X2, Y2, Z2, RotX, RotY, RotZ, Int, Dim, Int2, Dim2, Faction, Clan},
    
	--1719.12805, -1657.61157, 20.06250
	--1718.12805, -1657.61157, 20.06250
	--1752.9365234375,-1894.1630859375,13.599926948547
  
  -------------------------------------------------------------------------------------------------------------------------------------
  
  { -1955.1848144531,-902.5771484375,-95.5625, -1963.220703125,-860.619140625,32.0234375, 0, 0, 0, 0, 0, 0, 0, 0},--Parking Sina
  { 254.78828430176,-1386.0933837891,-95.5625,  239.353515625,-1368.1015625,53.109375, 0, 0, 0, 0, 0, 0, 0, 0},--Parking Mamad IVAR
  
  { 1262.01171875,-772.798828125,1091.90625,  2164.41796875,1679.69921875,20.390625, 0, 0, 0, 5, 1219, 0, 0, 0},--Asansor Baby
  
  
 -- { 2421.546875,-1219.3935546875,25.487295150757,  1204.8251953125,-12.6474609375,1000.921875, 0, 0, 0, 0, 0, 2, 0, 0},--Sex In
  
  --{ 1204.8251953125,-13.6474609375,1000.921875,   2421.546875,-1221.3935546875,25.487295150757, 0, 0, 0, 2, 0, 0, 0, 0},--Sex Out
  
  --{ 2622.083984375,2345.6298828125,10.8203125,  2616.8154296875,2339.1728515625,17.8203125, 0, 0, 0, 0, 0, 0, 0, 0},--Asansor Hossein
  
  -------------------------------------------------------------------------------------------------------------------------------------
	{ 1733.513671875,-1912.0966796875,13.562038421631, -2030.1652832031,-116.91152191162,1059.21875, 0, 0, 0, 0, 0, 3, 0, 0},--Exam In
	{ -2030.2053222656,-118.99452972412,1059.21875, 1732.513671875,-1912.0966796875,13.562038421631, 0, 0, 88.762634277344, 3, 0, 0, 0, 0},--Exam Out
	{ 1555.31640625, -1675.6318359375, 16.1953125, 246.7626953125, 63.2734375, 1003.640625, 0, 0, 0, 0, 0, 6, 0, 0, 0},--PD LS In
	{ 246.8330078125, 62.400390625, 1003.640625, 1554.26171875, -1675.66796875, 16.1953125, 0, 0, 88.762634277344, 6, 0, 0, 0, 0},--PD LS Out
	{ 246.4384765625, 87.96875, 1003.640625, 1565.1953125, -1685.1162109375, 28.395587921143, 0, 0, 180, 6, 0, 0, 0, 1},--PD LS Up
	{ 1564.853515625, -1684.1484375, 28.395587921143, 246.3974609375, 86.6708984375, 1003.640625, 0, 0, 180, 0, 0, 6, 0, },--PD LS Down
	{ 242.2490234375,66.3427734375,1003.640625, 1568.6298828125,-1692.09375,5.890625, 0, 0, 180, 6, 0, 0, 0, 1},--PD LS Up
	{ 1568.6083984375,-1689.9736328125,6.21875, 243.5732421875,66.3701171875,1003.640625, 0, 0, 270, 0, 0, 6, 0, 1},--PD LS Down
	
	{ 914.162109375,-1004.2705078125,37.986621856689, 246.4642578125 ,107.2998046875 ,1003.21875, 0, 0, 0, 0, 0, 10, 0, 2},--Fbi LS In
	{ 246.4642578125 ,107.2998046875 ,1003.21875, 913.990234375,-1003.154296875,38.008975982666, 0, 0, 180, 10, 0, 0, 0, 0},--Fbi LS Out
	
	{ 1719.12805, -1657.61157, 20.06250, 1753.9365234375,-1894.1630859375,13.599926948547, 0, 0, 0, 1, 0, 0, 0, 9},--Mechanic LS In
	{ 1752.9365234375,-1894.1630859375,13.599926948547, 1718.12805, -1657.61157, 20.06250, 0, 0, 0, 0, 0, 1, 0, 9},--Mechanic LS Out

    { 648.6721, -1357.3390, 13.5694, 2324.4556, -1148.8612, 1050.7101, 0, 0, 0, 0, 0, 12, 84, 7, 0 }, -- KhabarNegar LS In
    { 2324.4556, -1148.8612, 1050.7101, 648.6721, -1357.3390, 13.5694, 0, 0, 0, 12, 84, 0, 0, 7, 0 }, -- KhabarNegar LS Out

	--{ X, Y, Z, X2, Y2, Z2, RotX, RotY, RotZ, Int, Dim, Int2, Dim2, Faction, Clan},

    { 734.0950, -1362.7874, 25.6922, 2316.2644, -1144.2177, 1054.3047, 0, 0, 0, 0, 0, 12, 84, 7, 0 }, -- KhabarNegar LS In
    { 2316.2644, -1144.2177, 1054.3047, 734.0950, -1362.7874, 25.6922, 0, 0, 0, 12, 84, 0, 0, 7, 0 }, -- KhabarNegar LS Out

     --{ X, Y, Z, X2, Y2, Z2, RotX, RotY, RotZ, Int, Dim, Int2, Dim2, Faction, Clan},

    { -2624.7014, 1412.7219, 7.0938, 390.7407, 173.8107, 1008.3828, 0, 0, 0, 0, 0, 3, 0, 5, 0 }, -- ICA HQ In
    { 390.7407, 173.8107, 1008.3828, -2624.7014, 1412.7219, 7.0938, 0, 0, 0, 3, 0, 0, 0, 5, 0 }, -- ICA HQ Out

    { 1546.4043, -1097.6320, 25.0625, 2324.3899, -1149.5475, 1050.7101, 0, 0, 0, 0, 0, 12, 45, 6, 0 }, -- Faction 6 In Amozesh
    { 2324.3899, -1149.5475, 1050.7101, 1546.4043, -1097.6320, 25.0625, 0, 0, 0, 12, 45, 0, 0, 6, 0 }, -- Faction 6 Out Amozrsh
	
	{ 909.0478515625,-1028.41015625,107.578125, 914.2265625,-1038.9716796875,31.8984375, 0, 0, 90, 0, 0, 0, 0, 2},--Fbi LS UP
	{ 914.2265625,-1037.9716796875,31.8984375, 908.0478515625,-1028.41015625,107.578125, 0, 0, 180, 0, 0, 0, 0, 2},--Fbi LS DOWN
	
	{ 569.220703125,-2598.966796875,6.317177772522, 115.91250610352,221.63917541504,985.26593017578, 0, 0, 180, 0, 0, 3, 0, 0},--CentralJail In
	{ 115.92324829102,223.87648010254,985.26593017578, 569.220703125,-2598.966796875,6.317177772522, 0, 0, 280, 3, 0, 0, 0, 0},--CentralJail Out
	
	{ 2041.3505859375,-1408.9580078125,17.1640625, 238.7431640625,139.01953125,1003.0234375, 0, 0, 180, 0, 0, 3, 0, 0, 0},--Medic LS In
	{ 238.7431640625,139.01953125,1003.0234375, 2041.3505859375,-1408.9580078125,17.1640625, 0, 0, 0, 3, 0, 0, 0, 0},--Medic LS Out
	
	{ 3408.7763671875,67.536140441895,20.643749237061, 246.322265625, 108.970703125, 1003.21875, 0, 0, 0, 0, 0, 10, 2, 3},--NG In
	{ 246.3447265625, 107.5, 1003.21875,  3407.7763671875,67.536140441895,20.643749237061, 0, 0, 90, 10, 2, 0, 0, 0},--NG Out
	
	{ -2770.7646484375,381.7919921875,27.325939178467,  -2770.7646484375,382.7919921875,27.325939178467, 0, 0, 0, 0, 2, 0, 0, 0},--Parking In
	{ -2770.7646484375,381.7919921875,27.325939178467,  -2770.7646484375,382.7919921875,27.325939178467, 0, 0, 0, 0, 0, 0, 2, 0},--Parking Out
	
	{ 1282.12109375,-808.2685546875,1086.6953125,  -1624.9853515625,860.3505859375,7.6875, 0, 0, 0, 5, 1219, 0, 2, 0},--Boni In
	{ -1624.9853515625,862.3505859375,7.6875,  1281.7333984375,-810.4326171875,1086.7016601562, 0, 0, 0, 0, 2, 5, 1219, 0},--Boni Out
	
	
	--{ 2233.9912109375,1714.3525390625,1012.3828125, 2020.3173828125,1007.8173828125,10.8203125, 0, 0, 0, 1, 0, 0, 0, 0},--Casino In
	--{ 2019.3173828125,1007.8173828125,10.8203125,  2233.9912109375,1713.3525390625,1012.3828125, 0, 0, 0, 0, 0, 1, 0, 0},--Casino Out
	
	

	{ 513.130859375,-2604.6689453125,2.6024899482727, 149.3193359375,223.16015625,985.26727294922, 0, 0, 90, 0, 0, 3, 0, 0},--Jail Back In
	{ 150.3193359375,223.16015625,985.26727294922, 513.130859375,-2604.6689453125,2.6024899482727, 0, 0, 220, 3, 0, 0, 0, 0},--Jail Back Out

	--[[{1211.166015625,-1095.66015625,25.534349441528, 2324.2841796875 ,-1148.2685546875 ,1050.7100830078, 0, 0, 0, 0, 0, 12, 45, 6},--School Ls In
	{ 2324.412109375 ,-1149.5380859375 ,1050.7100830078,  1211.166015625,-1093.66015625,25.534349441528, 0, 0, 0, 12, 45, 0, 0, 0},--School Ls Out

	{ 649.2705078125,-1357.3662109375,13.567534446716, 2324.2841796875 ,-1148.2685546875 ,1050.7100830078, 0, 0, 0, 0, 0, 12, 84, 7},--News Reporter In
	{ 2324.412109375 ,-1149.5380859375 ,1050.7100830078,  647.7529296875,-1357.2666015625,13.572189331055, 0, 0, 90, 12, 84, 0, 0, 0},--News Reporter Out
	
	{ 1122.7080078125 ,-2037.0146484375 ,69.894248962402, 141.71817016602 ,-106.53926086426 ,1218.5999755859, 0, 0, 180, 0, 0, 3, 0, 12},--Virus In
	{ 141.71817016602 ,-106.53926086426 ,1218.5999755859, 1122.7080078125 ,-2037.0146484375 ,69.894248962402, 0, 0, 180, 3, 0, 0, 0, 12},--Virus out
	
	{ 2745.544921875 ,-2089.4404296875 ,12.445066452026, 83.246101379395 ,-65.1376953125 ,1047.3000488281, 0, 0, 180, 0, 0, 6, 0, 14},--Silver In
	{ 83.246101379395 ,-65.1376953125 ,1047.3000488281,  2745.544921875 ,-2089.4404296875 ,12.445066452026, 0, 0, 180, 6, 0, 0, 0, 14},--Silver Out
	
	{ 738.56640625 ,-1261.5205078125 ,13.557945251465, 2519.1396484375 ,-1674.8560791016 ,1019.9879760742, 0, 0, 180, 0, 0, 3, 0, 15},--Grove In
	{ 2519.1396484375 ,-1674.8560791016 ,1019.9879760742,  738.56640625 ,-1261.5205078125 ,13.557945251465, 0, 0, 180, 3, 0, 0, 0, 15},--Grove Out
	
	{ 2336.572265625 ,-1789.6875 ,13.546875, 1002.264831543 ,2.4154295921326 ,1270.0554199219, 0, 0, 180, 0, 0, 3, 0, 10},--Tokyo In
	
	{ 1002.264831543 ,2.4154295921326 ,1270.0554199219,  2336.572265625 ,-1789.6875 ,13.546875, 0, 0, 180, 3, 0, 0, 0, 10},--Tokyo Out
	
	
	{ 987.498046875 ,-1624.5205078125 ,14.9296875, 965.33203125 ,-53.208984375 ,1001.1245727539, 0, 0, 180, 0, 0, 3, 0, 11},--Piky In
	{ 965.33203125 ,-53.208984375 ,1001.1245727539,  987.498046875 ,-1624.5205078125 ,14.9296875, 0, 0, 180, 3, 0, 0, 0, 11},--Piky Out]]
	
	
	{ 2085.1189, 2074.0269, 11.0547, 206.4627, -137.7076, 1003.0938, 0, 0, 180, 0, 0, 3, 0, 0, 0 }, -- Maket Shop In
	{ 207.0496, -139.9443, 1003.5078, 2085.1189, 2074.0269, 11.0547, 0, 0, 180, 3, 0, 0, 0, 0, 0 }, -- Maket Shop Out

	{ 326.99237060547 ,161.625 ,1101.4094238281,1426.9375 ,-968.240234375 ,37.426254272461, 0, 0, 180, 3, 0, 0, 0, 0},--Rob-Bank
}

local InteriorMarkers = {}
local InteriorPickups = {}

function CreateInteriors ()
    for i=1 , #InteriorsTable do
        InteriorMarkers[i] = createMarker ( InteriorsTable[i][1], InteriorsTable[i][2], InteriorsTable[i][3] +.8, "cylinder", 1.0, 0, 0, 0, 0 )
		InteriorPickups[i] = createPickup ( InteriorsTable[i][1], InteriorsTable[i][2], InteriorsTable[i][3] +.3, 3, 1318, 0)
        setElementInterior(InteriorMarkers[i], InteriorsTable[i][10])
		setElementDimension(InteriorMarkers[i], InteriorsTable[i][11])
		setElementInterior(InteriorPickups[i], InteriorsTable[i][10])
		setElementDimension(InteriorPickups[i], InteriorsTable[i][11])
		setElementData(InteriorMarkers[i], "X", InteriorsTable[i][4])
		setElementData(InteriorMarkers[i], "Y", InteriorsTable[i][5])
		setElementData(InteriorMarkers[i], "Z", InteriorsTable[i][6])
		setElementData(InteriorMarkers[i], "RotX", InteriorsTable[i][7])
		setElementData(InteriorMarkers[i], "RotY", InteriorsTable[i][8])
		setElementData(InteriorMarkers[i], "RotZ", InteriorsTable[i][9])
		setElementData(InteriorMarkers[i], "Int", InteriorsTable[i][12])
		setElementData(InteriorMarkers[i], "Dim", InteriorsTable[i][13])
		setElementData(InteriorMarkers[i], "Faction", InteriorsTable[i][14])
		addEventHandler("onMarkerHit", InteriorMarkers[i], Interior)
    end
end

CreateInteriors()