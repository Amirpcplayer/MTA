

local accSys = exports["[4L]Accounts"]
local miscSys = exports["[4L]Core"]

local BikeMarker = createMarker(-2032.6486816406,-115.97499847412,1058.4 , "cylinder", 1.0,0,246,255,255)
local CarMarker = createMarker(-2032.6740722656,-117.99745941162,1058.4 , "cylinder", 1.0,0,246,255,255)
setElementInterior ( BikeMarker, 3 )	
setElementInterior ( CarMarker, 3 )



addEventHandler("onMarkerHit",resourceRoot,
function(hitElement,matchingDimension)
	if hitElement and getElementType(hitElement) == "player" then
		if source == BikeMarker then
			if tonumber(accSys:GetPlayerData(hitElement, "pBikeLic")) < 20 then 
				triggerClientEvent( hitElement , "StartExam" , hitElement , 2 )
			else
				outputChatBox("#ff0000[Exam-System]: #ffffffShoma Khodeton Govahiname Motor Savari Darid!", hitElement, 255, 255, 255, true)
			end
		elseif source == CarMarker then
			if tonumber(accSys:GetPlayerData(hitElement, "pCarLic")) < 20 then 
				triggerClientEvent( hitElement , "StartExam" , hitElement , 1 )
			else
				outputChatBox("#ff0000[Exam-System]: #ffffffShoma Khodeton Govahiname Mashin Savari Darid!", hitElement, 255, 255, 255, true)
			end
		end
	end
end)

------------------------------
----- Start Driving Exam -----
------------------------------

local DriveMarker = {}
local DriveMarkerID = {}
local DriveBlip = {}
local IsPlayerDrivingBike = {}
local IsPlayerDrivingCar = {}
local DriveLocations = {
	{1729.892578125,-1855.482421875,13.4140625},
	{1820.4130859375,-1847.1015625,13.4140625},
	{1824.978515625,-1760.1650390625,13.3828125},
	{1931.2548828125,-1752.2353515625,13.3828125},
	{1961.734375,-1770.3701171875,13.3828125},
	{1973.87890625,-1811.57421875,13.3828125},
	{2080.5673828125,-1807.84765625,13.3828125},
	{2090.166015625,-1758.3671875,13.404863357544},
	{2014.611328125,-1752.162109375,13.3828125},
	{1941.8291015625,-1739.7099609375,13.3828125},
	{1940.705078125,-1620.4169921875,13.3828125},
	{1871.3671875,-1612.173828125,13.3828125},
	{1821.8056640625,-1624.4814453125,13.3828125},
	{1821.076171875,-1750.080078125,13.3828125},
	{1782.5546875,-1855.3935546875,13.4140625},
	{1723.275390625,-1865.853515625,13.572124481201},
}

addEvent("StartExamAmali",true)
addEventHandler("StartExamAmali", root, 
function ( root , ExamType )
	if root and ExamType then
		if ExamType == 1 then
			outputChatBox("#00ff00Shoma Ba Mofaghiat Azmone Ranandegi Mashin Ra Ghabol Shodid!", root, 255, 255, 255, true)
			outputChatBox("#00ff00Baraye Test Amali Be Biron Beravid Va Savar Mashin Shid!", root, 255, 255, 255, true)
			IsPlayerDrivingCar[root] = true
		elseif ExamType == 2 then
			outputChatBox("#00ff00Shoma Ba Mofaghiat Azmone Motor Savari Ra Ghabol Shodid!", root, 255, 255, 255, true)
			outputChatBox("#00ff00Baraye Test Amali Be Biron Beravid Va Savar Motor Shid!", root, 255, 255, 255, true)
			IsPlayerDrivingBike[root] = true
		end
	end
end)


addEventHandler("onVehicleEnter",getRootElement(),
function( thePlayer, seat, jacked )
	local vehid = getElementID ( source )
	if (type(string.find(vehid,"SfExamCar")) == "number") or (type(string.find(vehid,"SfExamBike")) == "number") then
		if seat == 0 then
			outputChatBox("#00ff00Baraye Gereftan Govahiname Marker Haro Donbal Konid!", thePlayer, 255, 255, 0,true)
			outputChatBox("#ffff00Baraye Roshan Kardan Engine Az Dokme ( 1 ) Estefade Konid!", thePlayer, 255, 255, 0,true)
			outputChatBox("#ffff00Baraye Estefade Az HandBrake Az Dokme ( 3 ) Estefade Konid!", thePlayer, 255, 255, 0,true)
			outputChatBox("#ffff00Baraye Roshan Va Khamosh Kardan Cheragh Ha Az Dokme ( 5 ) Estefade Konid!", thePlayer, 255, 255, 0,true)
			if IsPlayerDrivingCar[thePlayer] then
				outputChatBox("#ffff00Baraye Bastan Kamarband Imeni Az Dokme ( N ) Estefade Konid!", thePlayer, 255, 255, 0,true)
			elseif IsPlayerDrivingBike[thePlayer] then
				outputChatBox("#ffff00Baraye Gozashtan Kolah Imeni Az Dokme ( N ) Estefade Konid!", thePlayer, 255, 255, 0,true)
			end
			setVehicleHandling(source, "maxVelocity", 110.0)
			DriveMarkerID[thePlayer] = 1
			DriveMarker[thePlayer] = createMarker( DriveLocations[1][1] , DriveLocations[1][2] , DriveLocations[1][3] ,"checkpoint",3,255, 255, 0,200, thePlayer)
			DriveBlip[thePlayer] = createBlipAttachedTo(DriveMarker[thePlayer], 56, 2, 255, 0, 0, 255,  0 , 65535,thePlayer)
		end
	end
end)

addEventHandler("onMarkerHit", resourceRoot,
function (hitElement,matchingDimension)
	if getElementType(hitElement) == "player" and isPedInVehicle(hitElement) then
		if DriveMarker[hitElement] and DriveMarker[hitElement] == source then
			if DriveMarkerID[hitElement] == 16 then
				if IsPlayerDrivingCar[hitElement] then
					accSys:SetPlayerData(hitElement, "pCarLic", 200)
					outputChatBox("#ffff00[Exam-System]: #ffffffShoma Ba Movafaghiat Emtehan Ranandegi Mashin Ro Ghabol Shodid! Govahiname Ranadegi Mashin Shoma Baraye 200 Saat Tamdid Shod!", hitElement, 255, 255, 0,true)
				elseif IsPlayerDrivingBike[hitElement] then
					accSys:SetPlayerData(hitElement, "pBikeLic", 200)
					outputChatBox("#ffff00[Exam-System]: #ffffffShoma Ba Movafaghiat Emtehan Motor Savari Ro Ghabol Shodid! Govahiname Motor Savari Shoma Baraye 200 Saat Tamdid Shod!", hitElement, 255, 255, 0,true)
				end
				destroyElement(source)
				destroyElement(DriveBlip[hitElement])
				local theVehicle = getPedOccupiedVehicle( hitElement )
				removePedFromVehicle ( hitElement )
				if IsPlayerDrivingCar[hitElement] then
					IsPlayerDrivingCar[hitElement] = nil
				elseif IsPlayerDrivingBike[hitElement] then
					IsPlayerDrivingBike[hitElement] = nil
				end
				DriveMarkerID[hitElement] = nil
				DriveMarker[hitElement] = nil
				DriveBlip[hitElement] = nil
				setVehicleEngineState(theVehicle, false)
				respawnVehicle(theVehicle)
				setVehicleLocked(theVehicle, false)
				fixVehicle(theVehicle)
			else
				destroyElement(source)
				destroyElement(DriveBlip[hitElement])
				DriveMarkerID[hitElement] = DriveMarkerID[hitElement] + 1
				DriveMarker[hitElement] = createMarker( DriveLocations[DriveMarkerID[hitElement]][1] , DriveLocations[DriveMarkerID[hitElement]][2] , DriveLocations[DriveMarkerID[hitElement]][3] ,"checkpoint",3,255, 255, 0,200, hitElement)
				DriveBlip[hitElement] = createBlipAttachedTo(DriveMarker[hitElement], 56, 2, 255, 0, 0, 255,  0 , 65535,hitElement)
			end
		end
	end
end)

addEventHandler("onVehicleExit", getRootElement(),
function (thePlayer, seat, jacked)
	if DriveMarker[thePlayer] then
		destroyElement( DriveMarker[thePlayer] )
		destroyElement( DriveBlip[thePlayer] )
		if IsPlayerDrivingCar[thePlayer] then
			IsPlayerDrivingCar[thePlayer] = nil
		elseif IsPlayerDrivingBike[thePlayer] then
			IsPlayerDrivingBike[thePlayer] = nil
		end
		DriveMarkerID[thePlayer] = nil
		DriveMarker[thePlayer] = nil
		DriveBlip[thePlayer] = nil
		outputChatBox("#ff0000[Exam-System]: #ffffffShoma Piade Shodid Va Exam Ro Rad Shodid!", thePlayer, 255, 255, 255, true)
	end
end)

addEventHandler( "onPlayerWasted", getRootElement( ),
function()
	if DriveMarker[source] then
		destroyElement( DriveMarker[source] )
		destroyElement( DriveBlip[source] )
		if IsPlayerDrivingCar[source] then
			IsPlayerDrivingCar[source] = nil
		elseif IsPlayerDrivingBike[source] then
			IsPlayerDrivingBike[source] = nil
		end
		DriveMarkerID[source] = nil
		DriveMarker[source] = nil
		DriveBlip[source] = nil
	end
end)

addEventHandler ( "onPlayerQuit", getRootElement(),
function()
	if DriveMarker[source] then
		destroyElement( DriveMarker[source] )
		destroyElement( DriveBlip[source] )
		if IsPlayerDrivingCar[source] then
			IsPlayerDrivingCar[source] = nil
		elseif IsPlayerDrivingBike[source] then
			IsPlayerDrivingBike[source] = nil
		end
		DriveMarkerID[source] = nil
		DriveMarker[source] = nil
		DriveBlip[source] = nil
	end
end)

addEventHandler("onVehicleExplode", getRootElement(),
function ()
	local vehid = getElementID ( source )
	if (type(string.find(vehid,"SfExamCar")) == "number") or (type(string.find(vehid,"SfExamBike")) == "number") then
		local thePlayer = getVehicleController( source )
		if thePlayer then
			if DriveMarker[thePlayer] then
				destroyElement( DriveMarker[thePlayer] )
				destroyElement( DriveBlip[thePlayer] )
				if IsPlayerDrivingCar[thePlayer] then
					IsPlayerDrivingCar[thePlayer] = nil
				elseif IsPlayerDrivingBike[thePlayer] then
					IsPlayerDrivingBike[thePlayer] = nil
				end
				DriveMarkerID[thePlayer] = nil
				DriveMarker[thePlayer] = nil
				DriveBlip[thePlayer] = nil
				outputChatBox("#ff0000[Exam-System]: #ffffffVehicle Shoma Terekid Va Exam Ro Rad Shodid!", thePlayer, 255, 255, 255, true)
			end
		end
	end
end)


bikes = {} 
bikes[581] = true
bikes[521] = true
bikes[463] = true
bikes[522] = true
bikes[461] = true
bikes[448] = true
bikes[468] = true
bikes[586] = true
bikes[523] = true

vehSys = exports["[4L]DS"]

aircrafts = {}
aircrafts[548] = true
aircrafts[425] = true
aircrafts[417] = true
aircrafts[487] = true
aircrafts[488] = true
aircrafts[497] = true
aircrafts[563] = true
aircrafts[447] = true
aircrafts[469] = true
aircrafts[592] = true
aircrafts[577] = true
aircrafts[511] = true
aircrafts[512] = true
aircrafts[593] = true
aircrafts[520] = true
aircrafts[553] = true
aircrafts[476] = true
aircrafts[519] = true
aircrafts[460] = true
aircrafts[513] = true

boats = {}
boats[472] = true
boats[473] = true
boats[493] = true
boats[595] = true
boats[484] = true
boats[430] = true
boats[453] = true
boats[452] = true
boats[446] = true
boats[454] = true

docharkhe = {}
docharkhe[481] = true
docharkhe[509] = true
docharkhe[510] = true
docharkhe[462] = true
function sendPlayerMessage(Str,player)
	outputChatBox(tostring(Str),player,255,255,255,true)
end

function syncLic ( player, seat, jacked ) 
    local govahinamecar = accSys:GetPlayerData(player,"pCarLic")
	local theVehicle = source
	local id = getElementModel(theVehicle)
	local vehid = getElementID ( theVehicle )
	
	if getElementData(source,"SchoolVeh") then
		return
	end
	
	if getElementData(source,"inWashing") then
		cancelEvent()
		return
	end
	
	
	
	if getElementData(source,"clanVehicle") then
		if clanSys:IsClanExpired(tonumber(getElementData(source,"clanVehicle"))) then
			if tonumber(getElementData(source,"clanVehicle")) ~= tonumber(accSys:GetPlayerData(player,"pClan")) then
				if seat == 0 then
					sendPlayerMessage("#FF0000Shoma Nemitavanid Savare In Khodro Shavid!",player)
					cancelEvent()
				end
			end
		else
			sendPlayerMessage("#FF0000[Error]:#FFFFFFIn Clan Gheyre Fa'al Shode!",player)
			cancelEvent()
		end
		return
	end
	
	if vehSys:getVehicleData(source,"vBime") then
		if tonumber(vehSys:getVehicleData(source,"vBime")) <= 0 then
			if seat == 0 then
				sendPlayerMessage("#FF0000[Error]:#FFFFFF In Khodro Kharab Shode , Baraye Tamir #FF0000G#ffffff Bezanid! [/tamirekhodro]",player)
				cancelEvent()
				return
			end
		end
	end
	
	if string.find(vehid,"SfExamCar") then
		setElementData(source,"fuel",100)
		if jacked then
			cancelEvent()
		end
		if IsPlayerDrivingCar[player] then
			if IsPlayerDrivingCar[player] ~= true then
				cancelEvent()
				sendPlayerMessage ( "#FF0000[Error]#FFFFFF Shoma Dar Emtehane Ranandegi Nistid!", player, 230,0,0 ,true)
			end
		else
			cancelEvent()
			sendPlayerMessage ( "#FF0000[Error]#FFFFFF Shoma Dar Emtehane Ranandegi Nistid!", player, 230,0,0 ,true) 
		end
		return
	elseif string.find(vehid,"SfExamBike") then
		setElementData(source,"fuel",100)
		if jacked then
			cancelEvent()
		end
		if IsPlayerDrivingBike[player] then
			if IsPlayerDrivingBike[player] ~= true then
				cancelEvent()
				sendPlayerMessage ( "#FF0000[Error]#FFFFFF Shoma Dar Emtehane Ranandegi Nistid!", player, 230,0,0 ,true) 
			end
		else
			cancelEvent()
			sendPlayerMessage ( "#FF0000[Error]#FFFFFF Shoma Dar Emtehane Ranandegi Nistid!", player, 230,0,0 ,true) 
		end
		return
	end
	
	
	
	if seat == 0 then
		if bikes[id] then
		    local govahinamemotor = accSys:GetPlayerData(player,"pBikeLic")
			if tonumber(govahinamemotor) == 0 then 
				cancelEvent()
				sendPlayerMessage("#fc3600Shoma Govahiname Motor Savari Nadarid!",player)
			end
		elseif aircrafts[id] then
			local govahinameparvaz = accSys:GetPlayerData(player,"pFlightLic")
		    if tonumber(govahinameparvaz) == 0 then 
				cancelEvent()
				sendPlayerMessage("#fc3600Shoma Govahiname Parvaz Nadarid!",player)
			end
		--Boat
	    elseif boats[id] then
			local govahinameghayegh = accSys:GetPlayerData(player, "pSailLic")
		    if tonumber(govahinameghayegh) == 0 then 
				cancelEvent()
				sendPlayerMessage("#fc3600Shoma Govahiname Ghayegh Raani Nadarid!",player)

		    end
		--Bike
		elseif docharkhe[id] then
			-- motora
		else
			local govahinameMashin = accSys:GetPlayerData(player, "pCarLic")
		    if tonumber(govahinameMashin) == 0 then 
				cancelEvent()
				sendPlayerMessage("#fc3600Shoma Govahiname Mashin Savari Nadarid!",player)
		    end
		end
		
	end
end
addEventHandler ( "onVehicleStartEnter", getRootElement(), syncLic )


-- Admin license grant command
-- Usage: /govahiname <type> <playerID/name>
-- 1 = Car, 2 = Motorcycle, 3 = Aircraft/Helicopter, 4 = Boat
addCommandHandler("govahiname", function(thePlayer, cmd, licenseType, targetName)
    local adminRank = tonumber(accSys:GetPlayerData(thePlayer, "pAdmin")) or 0
    if adminRank < 13 then
        outputChatBox("#ff0000[Govahiname] #ffffffShoma dastresi be in dastoor ra nadarid. (Rank 13+)", thePlayer, 255, 255, 255, true)
        return
    end

    local licenseFields = {
        [1] = { field = "pCarLic", name = "Govahiname Mashin" },
        [2] = { field = "pBikeLic", name = "Govahiname Motor" },
        [3] = { field = "pFlightLic", name = "Govahiname Parvaz (Helicopter/Aircraft)" },
        [4] = { field = "pSailLic", name = "Govahiname Ghayegh" }
    }

    local license = licenseFields[tonumber(licenseType)]
    if not license then
        outputChatBox("#ffff00Syntax: /govahiname <type> [ID/PartOfName]", thePlayer, 255, 255, 255, true)
        outputChatBox("#ffffffTypes: 1=Mashin | 2=Motor | 3=Helicopter/Aircraft | 4=Boat", thePlayer, 255, 255, 255, true)
        return
    end

    -- If no target is supplied, grant the license to the command user.
    local targetPlayer = thePlayer
    if targetName then
        targetPlayer = miscSys:findPlayer(thePlayer, targetName)
    end
    if not targetPlayer or not isElement(targetPlayer) then
        outputChatBox("#ff0000[Govahiname] #ffffffPlayer peyda nashod.", thePlayer, 255, 255, 255, true)
        return
    end

    -- The driving exam system uses 200 as the standard license duration/value.
    accSys:SetPlayerData(targetPlayer, license.field, 200)

    outputChatBox("#00ff00[Govahiname] #ffffff"..license.name.." baraye #00ff00"..getPlayerName(targetPlayer).." #ffffffba movafaghiat sabt shod.", thePlayer, 255, 255, 255, true)
    outputChatBox("#00ff00[Govahiname] #ffffffShoma Govahiname "..license.name.." ra az taraf Admin daryaft kardid.", targetPlayer, 255, 255, 255, true)
end, false, false)

