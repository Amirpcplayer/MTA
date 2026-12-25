local accSys = exports["[4L]Accounts"]
TankLoc = {
	{2390.8759765625,-2285.5009765625,5.984037399,359.5}, -- Pizza Boy --1 
	{2137.85546875,-86.4970703125,2.8045210838318,0.12}, -- Rosta 2 Biz --2
	{2368.8984375,-651.36328125,127.6318740844,1}, -- Kolbe Sina Zipo --3
	{873.0751953125,-35.125,63.115566253662,359.58}, -- Bala HQ Offroader --4
	{635.423828125,-513.41015625,16.257425308228,359.58}, -- Rosta Paeen HQ Offroader --5
	{-375.6533203125,-1421.103515625,25.64813232421958,359.5}, -- Farmer --6
	{486.1943359375,-1529.095703125,19.574899673462,356.5}, -- Jewlery --7
	{1670.1728515625,-2666.94140625,13.468342781067,359.5}, -- Air LS --8
	{2279.1875,-814.599609375,31.722843170166,4.5}, -- To Reil Nazdik Hotel Narenji --9
	{2796.4638671875,-2557.1044921875,13.553074836731,359.5}, -- Ocean Docks --10
	{1225.3642578125,-1653.0595703125,11.71833896637,359.5}, -- DS Sv RP --11
	{1287.564453125,-1214.3876953125,13.601154327393,359.5}, -- Medic --12
}

function DMT (thePlayer)
	local Time = 30 -- Daghighe
	local Tank1 = createVehicle(433,TankLoc[1][1],TankLoc[1][2],TankLoc[1][3],0,0,TankLoc[1][4])
	local Tank2 = createVehicle(433,TankLoc[2][1],TankLoc[2][2],TankLoc[2][3],0,0,TankLoc[2][4])
	local Tank3 = createVehicle(433,TankLoc[3][1],TankLoc[3][2],TankLoc[3][3],0,0,TankLoc[3][4])
	local Tank4 = createVehicle(433,TankLoc[4][1],TankLoc[4][2],TankLoc[4][3],0,0,TankLoc[4][4])
	local Tank5 = createVehicle(433,TankLoc[5][1],TankLoc[5][2],TankLoc[5][3],0,0,TankLoc[5][4])
	local Tank6 = createVehicle(433,TankLoc[6][1],TankLoc[6][2],TankLoc[6][3],0,0,TankLoc[6][4])
	local Tank7 = createVehicle(433,TankLoc[7][1],TankLoc[7][2],TankLoc[7][3],0,0,TankLoc[7][4])
	local Tank8 = createVehicle(433,TankLoc[8][1],TankLoc[8][2],TankLoc[8][3],0,0,TankLoc[8][4])
	local Tank9 = createVehicle(433,TankLoc[9][1],TankLoc[9][2],TankLoc[9][3],0,0,TankLoc[9][4])
	local Tank10 = createVehicle(433,TankLoc[10][1],TankLoc[10][2],TankLoc[10][3],0,0,TankLoc[10][4])
	local Tank11 = createVehicle(433,TankLoc[11][1],TankLoc[11][2],TankLoc[11][3],0,0,TankLoc[11][4])
	local Tank12 = createVehicle(433,TankLoc[12][1],TankLoc[12][2],TankLoc[12][3],0,0,TankLoc[12][4])
	setVehicleHandling(Tank1,"collisionDamageMultiplier",0.01)
	setVehicleHandling(Tank2,"collisionDamageMultiplier",0.01)
	setVehicleHandling(Tank3,"collisionDamageMultiplier",0.01)
	setVehicleHandling(Tank4,"collisionDamageMultiplier",0.01)
	setVehicleHandling(Tank5,"collisionDamageMultiplier",0.01)
	setVehicleHandling(Tank6,"collisionDamageMultiplier",0.01)
	setVehicleHandling(Tank7,"collisionDamageMultiplier",0.01)
	setVehicleHandling(Tank8,"collisionDamageMultiplier",0.01)
	setVehicleHandling(Tank9,"collisionDamageMultiplier",0.01)
	setVehicleHandling(Tank10,"collisionDamageMultiplier",0.01)
	setVehicleHandling(Tank11,"collisionDamageMultiplier",0.01)
	setVehicleHandling(Tank12,"collisionDamageMultiplier",0.01)
	setVehicleColor(Tank1,0,0,0,0,0,0)
	setVehicleColor(Tank2,0,0,0,0,0,0)
	setVehicleColor(Tank3,0,0,0,0,0,0)
	setVehicleColor(Tank4,0,0,0,0,0,0)
	setVehicleColor(Tank5,0,0,0,0,0,0)
	setVehicleColor(Tank6,0,0,0,0,0,0)
	setVehicleColor(Tank7,0,0,0,0,0,0)
	setVehicleColor(Tank8,0,0,0,0,0,0)
	setVehicleColor(Tank9,0,0,0,0,0,0)
	setVehicleColor(Tank10,0,0,0,0,0,0)
	setVehicleColor(Tank11,0,0,0,0,0,0)
	setVehicleColor(Tank12,0,0,0,0,0,0)
	setElementData(Tank1,"fuel",10000)
	setElementData(Tank2,"fuel",10000)
	setElementData(Tank3,"fuel",10000)
	setElementData(Tank4,"fuel",10000)
	setElementData(Tank5,"fuel",10000)
	setElementData(Tank6,"fuel",10000)
	setElementData(Tank7,"fuel",10000)
	setElementData(Tank8,"fuel",10000)
	setElementData(Tank9,"fuel",10000)
	setElementData(Tank10,"fuel",10000)
	setElementData(Tank11,"fuel",10000)
	setElementData(Tank12,"fuel",10000)
	outputChatBox("#ff0000(DMT): #ffffffDeath Match Time Shoro Shod, Zaman DMT #ff0000"..Time.." Daghighe #ffffffAst",root,0,255,0,true)
	outputChatBox("#ff0000(DMT): #ffffffBaraye Didan Pos Tank Ha Az CMD #ff0000/tankpos #ffffffEstefade Konid",root,0,255,0,true)
	for i,AllPlayers in ipairs(getElementsByType("player")) do
		if getElementData(AllPlayers,"loggedIn") == true then
			setElementData(AllPlayers,"inDeathMatchTime",true)
		end
	end
	addCommandHandler("tankpos",function(thePlayer)
		outputChatBox("#ff0000(Pos): #ffffff"..TankLoc[1][1].."#ff0000,#ffffff"..TankLoc[1][2].."#ff0000,#ffffff"..TankLoc[1][3].."",thePlayer,255,255,255,true)
		outputChatBox("#ff0000(Pos): #ffffff"..TankLoc[2][1].."#ff0000,#ffffff"..TankLoc[2][2].."#ff0000,#ffffff"..TankLoc[2][3].."",thePlayer,255,255,255,true)
		outputChatBox("#ff0000(Pos): #ffffff"..TankLoc[3][1].."#ff0000,#ffffff"..TankLoc[3][2].."#ff0000,#ffffff"..TankLoc[3][3].."",thePlayer,255,255,255,true)
		outputChatBox("#ff0000(Pos): #ffffff"..TankLoc[4][1].."#ff0000,#ffffff"..TankLoc[4][2].."#ff0000,#ffffff"..TankLoc[4][3].."",thePlayer,255,255,255,true)
		outputChatBox("#ff0000(Pos): #ffffff"..TankLoc[5][1].."#ff0000,#ffffff"..TankLoc[5][2].."#ff0000,#ffffff"..TankLoc[5][3].."",thePlayer,255,255,255,true)
		outputChatBox("#ff0000(Pos): #ffffff"..TankLoc[6][1].."#ff0000,#ffffff"..TankLoc[6][2].."#ff0000,#ffffff"..TankLoc[6][3].."",thePlayer,255,255,255,true)
		outputChatBox("#ff0000(Pos): #ffffff"..TankLoc[7][1].."#ff0000,#ffffff"..TankLoc[7][2].."#ff0000,#ffffff"..TankLoc[7][3].."",thePlayer,255,255,255,true)
		outputChatBox("#ff0000(Pos): #ffffff"..TankLoc[8][1].."#ff0000,#ffffff"..TankLoc[8][2].."#ff0000,#ffffff"..TankLoc[8][3].."",thePlayer,255,255,255,true)
		outputChatBox("#ff0000(Pos): #ffffff"..TankLoc[9][1].."#ff0000,#ffffff"..TankLoc[9][2].."#ff0000,#ffffff"..TankLoc[9][3].."",thePlayer,255,255,255,true)
		outputChatBox("#ff0000(Pos): #ffffff"..TankLoc[10][1].."#ff0000,#ffffff"..TankLoc[10][2].."#ff0000,#ffffff"..TankLoc[10][3].."",thePlayer,255,255,255,true)
		outputChatBox("#ff0000(Pos): #ffffff"..TankLoc[11][1].."#ff0000,#ffffff"..TankLoc[11][2].."#ff0000,#ffffff"..TankLoc[11][3].."",thePlayer,255,255,255,true)
		outputChatBox("#ff0000(Pos): #ffffff"..TankLoc[12][1].."#ff0000,#ffffff"..TankLoc[12][2].."#ff0000,#ffffff"..TankLoc[12][3].."",thePlayer,255,255,255,true)
	end)
	setTimer(function()
		outputChatBox("#ff0000(DMT): #ffffffDeath Match Time Be Payan Resid",root,0,255,0,true)
		destroyElement(Tank1)
		destroyElement(Tank2)
		destroyElement(Tank3)
		destroyElement(Tank4)
		destroyElement(Tank5)
		destroyElement(Tank6)
		destroyElement(Tank7)
		destroyElement(Tank8)
		destroyElement(Tank9)
		destroyElement(Tank10)
		destroyElement(Tank11)
		destroyElement(Tank12)
		for i,AllPlayers in ipairs(getElementsByType("player")) do
			if getElementData(AllPlayers,"loggedIn") == true then
				setElementData(AllPlayers,"inDeathMatchTime",false)
			end
		end
	end,Time*60000,1)
end

addEventHandler ( "onPlayerWasted", getRootElement(),
function ( ammo, attacker, weapon, bodypart )
	if ( attacker ) then
		if getElementData(attacker,"inDeathMatchTime") == true then
			local fac = accSys:GetPlayerData(source,"pFaction")
			if fac == 0 then
				givePlayerMoney(attacker,5000)
				outputChatBox("#ff0000(DMT): #00ff00+5000",attacker,0,255,0,true)
			elseif fac == 1 or fac == 2 then
				givePlayerMoney(attacker,10000)
				outputChatBox("#ff0000(DMT): #00ff00+10000",attacker,0,255,0,true)
			elseif fac == 3 then
				givePlayerMoney(attacker,25000)
				outputChatBox("#ff0000(DMT): #00ff00+25000",attacker,0,255,0,true)
			elseif fac >= 4 then
				givePlayerMoney(attacker,7500)
				outputChatBox("#ff0000(DMT): #00ff00+7500",attacker,0,255,0,true)
			end
		end
	end
end)

addCommandHandler("dmt",function(thePlayer)
	if getPlayerName(thePlayer) == "Thunderking" then
		DMT()
		outputChatBox("#ff0000(DMT): #ffffffStart Shod Honey!",thePlayer,255,255,255,true)
	end
end)

addEvent("onDeathMatchTime")
addEventHandler("onResourceStart", getResourceRootElement(), function(rs)
	setTimer(function ()
		triggerEvent("onDeathMatchTime", root)
	end, 1000, 0)
end)
--[[
local SpawnSaat14 = 14
local SpawnMinute = 0
local SpawnSecond = 1
addEventHandler("onDeathMatchTime", root, function ()
	if tonumber(getRealTime().hour) == tonumber(SpawnSaat14) and tonumber(getRealTime().minute) == tonumber(SpawnMinute) and tonumber(getRealTime().second) == tonumber(SpawnSecond) then
		SpawnSaat14 = getRealTime().hour
		SpawnMinute = getRealTime().minute
		SpawnSecond = getRealTime().second
		if SpawnSaat14 == 14 and SpawnMinute == 0 and SpawnSecond == 1 then
			DMT()
		end
	end
end)]]