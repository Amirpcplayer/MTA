-- Code By Thunderking Always Is Here
local accSys = exports["[4L]Accounts"]
local Marker = createMarker(2451.85986, -1787.6, 12.5468,"cylinder",1.1,255,255,255,25)
local Ped = createPed(29,2450.32397, -1787.65198, 13.55423, 270)
setElementData(Ped,"PedGM",true)
setElementFrozen(Ped,true)

addEventHandler("onMarkerHit",Marker,
function(hitElement,matchingDimension)
	if (hitElement and getElementType(hitElement)) == "player" then
		if isPlayerInVehicle(hitElement) then
		else
		triggerClientEvent ( hitElement, "BiadPanelShooti", hitElement)
		end
	else
	    exports["[4L]Notification]"]:addNotification(hitElement, "Error" , 'info')
	end
end)
local VehicleShooti = {}
local MarkerShooti = {}
local BlipShooti = {}

MaghsadLoc = {
	{-1633.5693359375,-2251.2197265625,31.391376495361}, -- Jangal SF
	{-388.654296875,-1150.197265625,69.438140869141}, -- Bala Farmer
	{-378.8076171875,-1426.376953125,25.7265625}, -- Farmer
	{2358.4345703125,-655.916015625,128.17613220215}, -- Kolbe Sina Zipo
	{2156.3642578125,-106.2802734375,2.6766519546509}, -- Rosta 2 Biz
}

function BoroShooti (thePlayer)
	if accSys:GetPlayerData(thePlayer,"pWanted") == 0 then
		VehicleShooti[thePlayer] = createVehicle(467,math.random(2445,2455), -1761.44543, 13.17672,0,0,180)
		setElementID(VehicleShooti[thePlayer],"ShootiCar")
		local RandomMaghsad = math.random(1,5)
		MarkerShooti[thePlayer] = createMarker(MaghsadLoc[RandomMaghsad][1],MaghsadLoc[RandomMaghsad][2],MaghsadLoc[RandomMaghsad][3],"checkpoint",1.5,0,255,0,25,thePlayer)
		BlipShooti[thePlayer] = createBlipAttachedTo(MarkerShooti[thePlayer],0,2,0,255,0,255,0,99999.0,thePlayer)
		outputChatBox("#00ff00[Shooti]: #ffffffShoma Yek Mahmole Mavad Bar Zadid, Lotfan Mahmole Ra Be Maghsad Beresanid.",thePlayer,255,255,255,true)
		setElementData(thePlayer,"inShooti",true)
		setPlayerWantedLevel(thePlayer,3)
		warpPlayerIntoVehicle(thePlayer,VehicleShooti[thePlayer])
		setVehicleColor(VehicleShooti[thePlayer],255,255,255,255,255,255)
		setVehicleHandling(VehicleShooti[thePlayer], "mass", 1500)
        setVehicleHandling(VehicleShooti[thePlayer], "turnMass", 900)
        setVehicleHandling(VehicleShooti[thePlayer], "dragCoeff", 1.5)
        setVehicleHandling(VehicleShooti[thePlayer], "centerOfMass", { 0,0.2,-0.6} )
        setVehicleHandling(VehicleShooti[thePlayer], "percentSubmerged", 70)
        setVehicleHandling(VehicleShooti[thePlayer], "tractionMultiplier", 1.4 )
        setVehicleHandling(VehicleShooti[thePlayer], "tractionLoss", 1.3)
        setVehicleHandling(VehicleShooti[thePlayer], "tractionBias", 0.52)
        setVehicleHandling(VehicleShooti[thePlayer], "numberOfGears", 5)
        setVehicleHandling(VehicleShooti[thePlayer], "maxVelocity", 270)
        setVehicleHandling(VehicleShooti[thePlayer], "engineAcceleration", 30 )
        setVehicleHandling(VehicleShooti[thePlayer], "engineInertia", 1)
        setVehicleHandling(VehicleShooti[thePlayer], "driveType", "awd")
        setVehicleHandling(VehicleShooti[thePlayer], "engineType", "petrol")
        setVehicleHandling(VehicleShooti[thePlayer], "brakeDeceleration", 85)
        setVehicleHandling(VehicleShooti[thePlayer], "brakeBias", 2.5)
        setVehicleHandling(VehicleShooti[thePlayer], "steeringLock",  35)
        setVehicleHandling(VehicleShooti[thePlayer], "suspensionForceLevel", 1.2)
        setVehicleHandling(VehicleShooti[thePlayer], "suspensionDamping", 0.3)
        setVehicleHandling(VehicleShooti[thePlayer], "suspensionHighSpeedDamping", 0)
        setVehicleHandling(VehicleShooti[thePlayer], "suspensionUpperLimit", 0.35)
        setVehicleHandling(VehicleShooti[thePlayer], "suspensionLowerLimit", -0.17)
        setVehicleHandling(VehicleShooti[thePlayer], "suspensionFrontRearBias", 0.5)
        setVehicleHandling(VehicleShooti[thePlayer], "suspensionAntiDiveMultiplier", 0)
        setVehicleHandling(VehicleShooti[thePlayer], "seatOffsetDistance", 0.25)
        setVehicleHandling(VehicleShooti[thePlayer], "collisionDamageMultiplier", 0.37)
		addEventHandler("onMarkerHit",MarkerShooti[thePlayer],function(player)
			if getElementData(player,"inShooti") == true then
				destroyElement(VehicleShooti[player])
				destroyElement(BlipShooti[player])
				destroyElement(MarkerShooti[player])
				local Pool = math.random(100000,300000)
				givePlayerMoney(player,Pool)
				removeElementData(player,"inShooti")
				outputChatBox("#00ff00[Shooti]: #ffffffShoma Ba Movafaghiat Be Maghsad Residid Va Meghdar #00ff00$"..Pool.." #ffffffPool Gereftid.",player,255,255,255,true)
			end
		end)
		addEventHandler("onVehicleExit",getRootElement(),function(thePlayer,seat,jacked)
			if seat == 0 then
				if getElementData(thePlayer,"inShooti") == true then
					if source == VehicleShooti[thePlayer] then
						destroyElement(VehicleShooti[thePlayer])
						destroyElement(BlipShooti[thePlayer])
						destroyElement(MarkerShooti[thePlayer])
						outputChatBox("#ff0000[Shooti]: #ffffffShoma Az Mashin Piade Shodid Va Mamoriat Shoma Be Payan Resid!",thePlayer,230,0,0,true)
					end
				end
			end
		end)
		addEventHandler("onVehicleStartEnter",getRootElement(),function(thePlayer,seat,jacked)
			if getElementData(thePlayer,"inShooti") == false then	
				if jacked then
					local theVehicle = getPedOccupiedVehicle(jacked)
					local VehElement = getElementID(theVehicle)
					if VehElement == "ShootiCar" then
						cancelEvent()
						outputChatBox("#ff0000[Shooti]: #ffffffShoma Nemitavanid Savar In Khodro Shavid!",thePlayer,230,0,0,true)
					end						
				else
					local theVehicle = getPedOccupiedVehicle(thePlayer)
					local VehElement = getElementID(theVehicle)
					if VehElement == "ShootiCar" then
						cancelEvent()
						outputChatBox("#ff0000[Shooti]: #ffffffShoma Nemitavanid Savar In Khodro Shavid!",thePlayer,230,0,0,true) 
					end
				end
			end
		end)
		addEventHandler("onPlayerWasted",root,function()
			if getElementData(source,"inShooti") == true then
				destroyElement(VehicleShooti[source])
				destroyElement(BlipShooti[source])
				destroyElement(MarkerShooti[source])
				outputChatBox("#ff0000[Shooti]: #ffffffShoma Koshte Shodid Va Mamoriat Shoma Be Payan Resid!",thePlayer,230,0,0,true)
			end
		end)
	else
		outputChatBox("#ff0000(Error): Shoma Wanted Darid!",thePlayer,255,255,255,true)
	end
end
addEvent("BoroShooti",true)
addEventHandler("BoroShooti", root, BoroShooti)