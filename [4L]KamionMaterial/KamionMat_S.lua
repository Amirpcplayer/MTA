local accSys = exports["[4L]Accounts"]
local mafiaSys = exports["[4L]Mafia"]

function SendMafia(Str)
	for index,allMafia in ipairs(getElementsByType("player")) do
		if getElementData(allMafia,"loggedIn") == true then
			local mafia = tonumber(accSys:GetPlayerData(allMafia, "pMafia"))
			if mafia >= 1 then
				outputChatBox(tostring(Str),allMafia,255,255,255,true)
			end
		end
	end
end

function getMafiaData(mafiaID,data)
	local data = tostring(data)
	local CheckQuery = dbQuery(accSys:getMySQLC(), "SELECT * FROM mafia;" )
	local result, numrows = dbPoll(CheckQuery, 500)
	if (result and numrows > 0) then
		for index, row in pairs(result) do
			if tonumber(row["mID"]) == tonumber(mafiaID) then
				if row[data] then
					return row[data]
				end
			end
		end
	end
	dbFree(CheckQuery)
	return false
end

function setMafiaData(mafiaID,data,value)
	local data = tostring(data)
	local myQH = dbQuery(accSys:getMySQLC(), "UPDATE `mafia` SET `"..data.."` = '"..value.."' WHERE `mID` = '"..mafiaID.."'")
	if myQH then
		dbFree(myQH)
		return true
	else
		return false
	end
	return false
end

scoreGets = {}

SpawnLoc = {
	--{2295.9140625,-1707.478515625,13.476148605347,359.5}, -- Jelo HQ Tokyo Gang
	{2390.8759765625,-2285.5009765625,5.984037399,359.5}, -- Pizza Boy --1 
	{2137.85546875,-86.4970703125,2.8045210838318,0.12}, -- Rosta 2 Bi --2
	{2368.8984375,-651.36328125,127.6318740844,1}, -- Kolbe Sina Zipo --3
	{873.0751953125,-35.125,63.115566253662,359.58}, -- Bala HQ Offroader --4
	{635.423828125,-513.41015625,16.257425308228,359.58}, -- Rosta Paeen HQ Offroader --5
	{-1670.8154296875,66.6923828125,-11.312867164612,359.58}, -- Godal SF --6
	{-375.6533203125,-1421.103515625,25.64813232421958,359.5}, -- Farmer --7
	{486.1943359375,-1529.095703125,19.574899673462,356.5}, -- Jewlery --8
	{1670.1728515625,-2666.94140625,13.468342781067,359.5}, -- Air LS --9
	{2279.1875,-814.599609375,31.722843170166,4.5}, -- To Reil Nazdik Hotel Narenji --10
	{2796.4638671875,-2557.1044921875,13.553074836731,359.5}, -- Ocean Docks --11
	{1225.3642578125,-1653.0595703125,11.71833896637,359.5}, -- DS Sv RP --12
	{1287.564453125,-1214.3876953125,13.601154327393,359.5}, -- Medic --13
	{1044.9580078125,-302.99609375,73.9145507812,359.5}, -- Hilltop Farm --14
	{-1573.2734375,312.3740234375,7.1875,90}, -- H Sefid --15
	{1763.7578125,616.6767578125,10.8203125,180}, -- Zir Pol 4Rah LV --16
	{1961.568359375,1765.86328125,18.933877944946,180}, -- Khone Arlixx --17
	{1678.619140625,1311.173828125,10.8203125,270}, -- Parking Air LV --18
	{651.0283203125,818.353515625,-42.9609375,331}, -- Madan --19
	{131.740234375,1374.509765625,10.592546463013,90}, -- Palayeshgah LV --20
	{ 272.185546875,1945.0234375,17.640625,71}, -- Mantaghe Nezami Sole 1 --21
	{ -1650.912109375,1305.673828125,7.0310001373291,129}, -- Namayesh Gah SF --22
	{ -1821.1923828125,-157.7568359375,9.4056148529053,180}, -- Kharabe SF --23
	{ -1391.61328125,-484.2470703125,14.17760848999,201}, -- Kharabe SF --24
	{ -1337.62109375,-242.9375,6,357}, -- Parking Air SF Avali Dast Rast --25
}

function SpawnBedeKamion (thePlayer,cmd,times,scores)
	local times = 0.1
	local scores = 10
	if times and scores  then
		local TimeCreate = tonumber(times)
		local ScoreCreate = tonumber(scores)
		scoreGets = {ScoreCreate}
		local SpawnShans = math.random(1,25)
		Van = createVehicle (588, SpawnLoc[SpawnShans][1], SpawnLoc[SpawnShans][2], SpawnLoc[SpawnShans][3], 0, 0, SpawnLoc[SpawnShans][4])	
		VanBlip = createBlipAttachedTo(Van,39,2,255,0,0,255,0,99999.0,root)
		setElementData(VanBlip,"exclusiveBlip",true)
		setVehicleColor(Van,0,0,0,0,0,0)
		setVehicleDamageProof(Van, true)
		setElementID(Van,"ReadyForPut")
		setElementFrozen(Van,true)
		setTimer( function()
			setElementID(Van,"VanMafia")
			setVehicleHandling(Van, "mass", 3000) --Jerm
			setVehicleHandling(Van, "turnMass", 3000) --Jerm Trans
			setVehicleHandling(Van, "maxVelocity", 240.0)
			setVehicleHandling(Van, "engineAcceleration", 30 )
			setVehicleHandling(Van, "dragCoeff", 2 )
			setVehicleHandling(Van, "tractionMultiplier", 1.7)
			setVehicleHandling(Van, "tractionLoss", 1.6)
			setElementData(Van,"fuel",10000)
			setElementFrozen(Van,false)
			setTimer(function()
				destroyElement(Van)
				destroyElement(VanBlip)
				destroyElement(TahvilVanGang)
				destroyElement(TahvilVanGangBlip)
			end,3200000,1)
			function OftadToAb (thePlayer)
				if IsCreate2 == true and isElement(Van) and getElementType(Van) == "vehicle" then
					if isElementInWater(Van) then
						destroyElement(Van)
						destroyElement(VanBlip)
						destroyElement(TahvilVanGang)
						destroyElement(TahvilVanGangBlip)
						SendMafia("#ff0000[Kamion-Alarm] #ffffffKamion Hamele Material Daroon Ab Oftad, Yek Kamion Digar Spawn Mishavad!")
						SpawnBedeKamion()
					end
				end
				setTimer( OftadToAb, math.random( 1000, 1000 ), 1 )
			end
			OftadToAb()
			SendMafia("#ff0000[Kamion-Alarm] #ffffffKamion Amade Baraye Haml Material Mibashad!")
		end, TimeCreate*60000, 1) 
		IsCreate2 = true
		SendMafia("#ff0000[Kamion-Alarm] #ffffffKamion Material Ta #ff0000"..times.." Daghighe #ffffffDigar Amade Mishavad!")
	end
end

addCommandHandler("spawnbedekamion",function(thePlayer)
	if getPlayerName(thePlayer) == "Thunderking" then
		SpawnBedeKamion()
		outputChatBox("#ff0000[Kamion-Alarm]: #ffffffSpawn Shod Honey!",thePlayer,255,255,255,true)
	end
end)

addEvent("onSpawnKamionTimer")
addEventHandler("onResourceStart", getResourceRootElement(), function(rs)
	setTimer(function ()
		triggerEvent("onSpawnKamionTimer", root)
	end, 1000, 0)
end)

local SpawnSaat23 = 23
local SpawnMinute = 0
local SpawnSecond = 1
addEventHandler("onSpawnKamionTimer", root, function ()
	if tonumber(getRealTime().hour) == tonumber(SpawnSaat23) and tonumber(getRealTime().minute) == tonumber(SpawnMinute) and tonumber(getRealTime().second) == tonumber(SpawnSecond) then
		SpawnSaat23 = getRealTime().hour
		SpawnMinute = getRealTime().minute
		SpawnSecond = getRealTime().second
		if SpawnSaat23 == 23 and SpawnMinute == 0 and SpawnSecond == 1 then
			SpawnBedeKamion()
		end
	end
end)

local SpawnSaat18 = 18
local SpawnMinute = 0
local SpawnSecond = 1
addEventHandler("onSpawnKamionTimer", root, function ()
	if tonumber(getRealTime().hour) == tonumber(SpawnSaat18) and tonumber(getRealTime().minute) == tonumber(SpawnMinute) and tonumber(getRealTime().second) == tonumber(SpawnSecond) then
		SpawnSaat18 = getRealTime().hour
		SpawnMinute = getRealTime().minute
		SpawnSecond = getRealTime().second
		if SpawnSaat18 == 18 and SpawnMinute == 0 and SpawnSecond == 1 then
			SpawnBedeKamion()
		end
	end
end)
	
addEventHandler("onVehicleStartEnter",getRootElement(),function(thePlayer,seat,jacked) 
	local mafia = tonumber(accSys:GetPlayerData(thePlayer, "pMafia"))
	if mafia >= 1 then	
	else
		if jacked then
			local theVehicle = getPedOccupiedVehicle (jacked)
			local vehid = getElementID ( theVehicle )
			if vehid == "VanMafia" then
				cancelEvent()
				outputChatBox ( "#ff0000[Kamion-Alarm]  #ffffffShoma Nemitavanid Savar In Khodro Shavid!", thePlayer, 230,0,0 ,true)
			elseif vehid == "ReadyForPut" then
				cancelEvent()
				outputChatBox ( "#ff0000[Kamion-Alarm] Dar Hal Hazer Nemitavanid Savar Beshin!", thePlayer, 230,0,0 ,true) 
			end
		else
			local theVehicle = getPedOccupiedVehicle (thePlayer)
			local vehid = getElementID ( theVehicle )
			if vehid == "VanMafia" then
				cancelEvent()
				outputChatBox ( "#ff0000[Kamion-Alarm] #ffffffShoma Nemitavanid Savar In Khodro Shavid!", thePlayer, 230,0,0 ,true) 
			elseif vehid == "ReadyForPut" then
				cancelEvent()
				outputChatBox ( "#ff0000[Kamion-Alarm] Dar Hal Hazer Nemitavanid Savar Beshin!", thePlayer, 230,0,0 ,true) 
			end
		end
	end
end)

addEventHandler("onVehicleEnter",getRootElement(),function(thePlayer,seat,jacked)
	if seat == 0 then
		local theVehicle = getPedOccupiedVehicle ( thePlayer )
		local vehid = getElementID ( theVehicle )
		if vehid == "VanMafia" then
			local IDMafia = accSys:GetPlayerData(thePlayer,"pMafia") 
			local x = getMafiaData(IDMafia,"mPutX")
			local y = getMafiaData(IDMafia,"mPutY")
			local z = getMafiaData(IDMafia,"mPutZ")
			local R = getMafiaData(IDMafia,"mR")
			local G = getMafiaData(IDMafia,"mG")
			local B = getMafiaData(IDMafia,"mB")
			setVehicleColor(theVehicle,R,G,B,R,G,B)
			TahvilVanGang = createMarker(x,y,z,"cylinder",3,0,0,0,0,thePlayer)
			TahvilVanGangBlip = createBlipAttachedTo(TahvilVanGang,0,2,255,0,0,255,0,99999.0,thePlayer)
			setElementData(thePlayer,"VanMafiaP",true)
		end
	end
end)

addEventHandler("onVehicleExit",getRootElement(),function(thePlayer,seat,jacked)
	if seat == 0 then
		if getElementData(thePlayer,"VanMafiaP",true) then
			if source == Van then
				removeElementData(thePlayer,"VanMafiaP")
				destroyElement(TahvilVanGang)
				destroyElement(TahvilVanGangBlip)
			end
		end
	end
end)

addEventHandler("onMarkerHit",root,function(thePlayer)
	if ( source == TahvilVanGang ) then
		if getElementType(thePlayer) == "player" then
			if isPedInVehicle ( thePlayer ) then
				if getElementData(thePlayer,"VanMafiaP") == true then
					if getPedOccupiedVehicle(thePlayer) == Van then
						if getPedOccupiedVehicleSeat ( thePlayer ) == 0 then
							exports["[4L]Notification"]:addNotification(thePlayer,"Baraye Put Kardan Kamion Dokme [E] Ra Bezanid","info")
							bindKey(thePlayer,"E","down",PutBesheKamion)
						end 
					end 
				end 
			end
		end
	end
end)
addEventHandler("onMarkerLeave",root,function(thePlayer)
	if ( source == TahvilVanGang ) then
		if getElementType(thePlayer) == "player" then
			unbindKey(thePlayer,"E","down",PutBesheKamion)
		end
	end
end)

function PutBesheKamion(thePlayer)
	local mafia = tonumber(accSys:GetPlayerData(thePlayer, "pMafia"))
	local hqAmount = tonumber(getMafiaData(mafia,"mMats"))
	local ScoreGet = tonumber(getMafiaData(mafia,"mScore"))	
	local NameMafia = getMafiaData(mafia,"mName")
	local randommat = math.random(40000,70000)
	setMafiaData(mafia,"mMats",hqAmount + randommat)
	setMafiaData(mafia,"mScore",ScoreGet + scoreGets[1])
	removeElementData(thePlayer,"VanMafiaP")
	removePedFromVehicle(thePlayer)
	if isElement( TahvilVanGang ) then
		destroyElement(Van)
		destroyElement(VanBlip)
		destroyElement(TahvilVanGang)
		destroyElement(TahvilVanGangBlip)
		IsCreate2 = false
		SendMafia("#ff0000[Kamion-Alarm] #ffffffMafia #ff0000"..NameMafia.."#ffffff Van Ra Tahvil Dad Va Meghdar : #ff0000"..randommat.." #ffffffMaterial Va Meghdar : #ff0000"..scoreGets[1].." #ffffff Score Daryaft Kard.")
	end 
end
  
addEventHandler("onPlayerQuit",root,function ()
	if getElementData(source,"VanMafiaP") and getElementData(source,"VanMafiaP") == true then
		if isElement(TahvilVanGang) and getElementType( TahvilVanGang ) == "marker" then
			destroyElement(TahvilVanGang)
			destroyElement(TahvilVanGangBlip)
		end
	end
end)

addEventHandler("onPlayerWasted",root,function ()
	if getElementData(source,"VanMafiaP") and getElementData(source,"VanMafiaP") == true then
		if isElement( TahvilVanGang ) and getElementType( TahvilVanGang ) == "marker" then
			destroyElement(TahvilVanGang)
			destroyElement(TahvilVanGangBlip)
		end
	end
end)