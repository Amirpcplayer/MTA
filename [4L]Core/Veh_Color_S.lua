Marker1 = createMarker(849.5546875 ,-2092.88671875 ,12.93781185150,"cylinder",6,0,0,0,0)
Marker2 = createMarker(848.517578125 ,-2083.35546875 ,12.93791103363,"cylinder",6,0,0,0,0)
Marker3 = createMarker(848.4853515625 ,-2103.708984375 ,12.93791389465,"cylinder",6,0,0,0,0)
Marker4 = createMarker(837.23028564453 ,-2087.2458496094 ,33.51270294189,"cylinder",6,0,0,0,0)
local vehSys = exports["[4L]DS"]
local miscSys = exports["[4L]Core"]
local accSys = exports["[4L]Accounts"]
local dbpTime = 500
local PriceVehColor1 = 10000
local PriceVehColor2 = 6000
local PriceVehLightColor = 4000
function shownotf( yaru )
	if getElementType ( yaru ) == "player" then
		if isPedInVehicle (yaru) then
			exports["[4L]Notification"]:addNotification(yaru,"Baraye Taghir Rang Mashin Khod Az /vehcolor Estefade Konid!", 'info')
		end
	end
end
addEventHandler("onMarkerHit",Marker1,shownotf)
addEventHandler("onMarkerHit",Marker2,shownotf)
addEventHandler("onMarkerHit",Marker3,shownotf)
addEventHandler("onMarkerHit",Marker4,shownotf)

addCommandHandler("vehcolor",
function ( thePlayer, command,seat)
	local seat = getPedOccupiedVehicleSeat(thePlayer)
	if isPedInVehicle (thePlayer) then
	if seat == 0 then
		local x,y,z = getElementPosition(thePlayer)
		if tonumber(getDistanceBetweenPoints3D(x,y,z,914.7822265625,-1191.181640625,16.9765625)) < 5 or tonumber(getDistanceBetweenPoints3D(x,y,z,915.88671875,-1182.720703125,16.9765625)) < 5 or tonumber(getDistanceBetweenPoints3D(x,y,z,915.9619140625,-1174.4951171875,16.9765625)) < 5 or tonumber(getDistanceBetweenPoints3D(x,y,z,876.23828125,-1173.16796875,34.755367279053)) < 5 then
			local theVehicle = getPedOccupiedVehicle ( thePlayer )
			if getPlayerName(thePlayer) == getElementData(theVehicle, "owner") then
				triggerClientEvent ( thePlayer, "BiadCPickerForCar", thePlayer)
				setElementData(thePlayer ,"VaziatCpickerForCar", 1)
			else
				exports["[4L]Notification"]:addNotification(thePlayer,"Baraye Inkar Bayad Malek Mashin Bashid!", 'error')
			end
		else
			outputChatBox("#ff0000Baraye Inkar Bayad Dar Garage Bashid!", thePlayer, 255, 255, 255, true)
		end
	else
		outputChatBox("#00ff00Baraye Inkar Bayad Savar Mashin Bashid!", thePlayer, 255, 255, 255, true)
	end
	end
end)

--[[function ResetCarColor(thePlayer, Color1R, Color1G, Color1B, Color2R, Color2G, Color2B, Color3R, Color3G, Color3B, Color4R, Color4G, Color4B, LightR, LightG, LightB)
	local theVehicle = getPedOccupiedVehicle ( thePlayer )
	setVehicleColor( theVehicle, Color1R, Color1G , Color1B , Color2R , Color2G , Color2B)
	setVehicleHeadLightColor ( theVehicle, LightR, LightG, LightB )
end
addEvent("ResetCarColor",true)
addEventHandler("ResetCarColor", root, ResetCarColor)]]

function UpdateCarColor(thePlayer, Color1R, Color1G, Color1B, Color2R, Color2G, Color2B, Color3R, Color3G, Color3B, Color4R, Color4G, Color4B, LightR, LightG, LightB , R, G, B , ColorID)
	if getElementData(thePlayer, "loggedIn") == true then
		local theVehicle = getPedOccupiedVehicle ( thePlayer )
		if theVehicle then
			vLightsR = vehSys:getVehicleData(theVehicle,"vLightsR")
			vLightsG = vehSys:getVehicleData(theVehicle,"vLightsG")
			vLightsB = vehSys:getVehicleData(theVehicle,"vLightsB")
			vColor1R = vehSys:getVehicleData(theVehicle,"vColor1R")
			vColor1G = vehSys:getVehicleData(theVehicle,"vColor1G")
			vColor1B = vehSys:getVehicleData(theVehicle,"vColor1B")
			vColor2R = vehSys:getVehicleData(theVehicle,"vColor2R")
			vColor2G = vehSys:getVehicleData(theVehicle,"vColor2G")
			vColor2B = vehSys:getVehicleData(theVehicle,"vColor2B")
			if getElementData(thePlayer ,"VaziatCpickerForCar") == 1 then
				setVehicleColor( theVehicle, R , G , B , vColor2R , vColor2G , vColor2B)
				setVehicleHeadLightColor ( theVehicle, vLightsR, vLightsG, vLightsB )
			 elseif getElementData(thePlayer ,"VaziatCpickerForCar") == 2 then
				setVehicleColor( theVehicle, vColor1R, vColor1G , vColor1B , R , G , B)
				setVehicleHeadLightColor ( theVehicle, vLightsR, vLightsG, vLightsB )
			 elseif getElementData(thePlayer ,"VaziatCpickerForCar") == 3 then
				setVehicleColor( theVehicle, vColor1R, vColor1G , vColor1B , vColor2R , vColor2G , vColor2B)
				setVehicleHeadLightColor ( theVehicle, R, G, B )
			end
		end
	end
end
addEvent("UpdateCarColor",true)
addEventHandler("UpdateCarColor", root, UpdateCarColor)

function SetCarColor(thePlayer, Color1R, Color1G, Color1B, Color2R, Color2G, Color2B, Color3R, Color3G, Color3B, Color4R, Color4G, Color4B, LightR, LightG, LightB , R, G, B , ColorID)
	if getElementData(thePlayer, "loggedIn") == true then
		local theVehicle = getPedOccupiedVehicle ( thePlayer )
		if theVehicle then
			local theVehicle = getPedOccupiedVehicle ( thePlayer )
			local vehicleID = getElementData(theVehicle,"vehicleID")
			local pName = getPlayerName(thePlayer)
			vLightsR = vehSys:getVehicleData(theVehicle,"vLightsR")
			vLightsG = vehSys:getVehicleData(theVehicle,"vLightsG")
			vLightsB = vehSys:getVehicleData(theVehicle,"vLightsB")
			vColor1R = vehSys:getVehicleData(theVehicle,"vColor1R")
			vColor1G = vehSys:getVehicleData(theVehicle,"vColor1G")
			vColor1B = vehSys:getVehicleData(theVehicle,"vColor1B")
			vColor2R = vehSys:getVehicleData(theVehicle,"vColor2R")
			vColor2G = vehSys:getVehicleData(theVehicle,"vColor2G")
			vColor2B = vehSys:getVehicleData(theVehicle,"vColor2B")
			if getElementData(thePlayer ,"VaziatCpickerForCar") == 1 then
				if getPlayerMoney( thePlayer ) >= tonumber(PriceVehColor1) then
					setVehicleColor( theVehicle, R , G , B , vColor2R , vColor2G , vColor2B)
					setVehicleHeadLightColor ( theVehicle, vLightsR, vLightsG, vLightsB )
					vehSys:setVehicleData(theVehicle, "vColor1R", R)
					vehSys:setVehicleData(theVehicle, "vColor1G", G)
					vehSys:setVehicleData(theVehicle, "vColor1B", B)
					exports["[4L]Notification"]:addNotification(thePlayer, "Range Mashin Shoma Ba Hazine $"..tonumber(PriceVehColor1).." Avaz Shod." , 'success')
					takePlayerMoney ( thePlayer, tonumber(PriceVehColor1) )
					playSoundFrontEnd ( thePlayer, 46 )
				else
					exports["[4L]Notification"]:addNotification(thePlayer, "Shoma Baraye Avaz Kardan Range Mashin Be $"..tonumber(PriceVehColor1).." Niaz Darid!" , 'error')
				end
			elseif getElementData(thePlayer ,"VaziatCpickerForCar") == 2 then
				if getPlayerMoney( thePlayer ) >= tonumber(PriceVehColor2) then
					setVehicleColor( theVehicle, vColor1R, vColor1G , vColor1B , R , G , B)
					setVehicleHeadLightColor ( theVehicle, vLightsR, vLightsG, vLightsB )
					vehSys:setVehicleData(theVehicle, "vColor2R", R)
					vehSys:setVehicleData(theVehicle, "vColor2G", G)
					vehSys:setVehicleData(theVehicle, "vColor2B", B)
					exports["[4L]Notification"]:addNotification(thePlayer, "Range 2 Mashin Shoma Ba Hazine $"..tonumber(PriceVehColor2).." Avaz Shod." , 'success')
					takePlayerMoney ( thePlayer, tonumber(PriceVehColor2) )
					playSoundFrontEnd ( thePlayer, 46 )
				else
					exports["[4L]Notification"]:addNotification(thePlayer, "Shoma Baraye Avaz Kardan Range 2 Mashin Be $"..tonumber(PriceVehColor2).." Niaz Darid!" , 'error')
				end
			elseif getElementData(thePlayer ,"VaziatCpickerForCar") == 3 then
				if getPlayerMoney( thePlayer ) >= tonumber(PriceVehLightColor) then
					setVehicleColor( theVehicle, vColor1R, vColor1G , vColor1B , vColor2R , vColor2G , vColor2B)
					setVehicleHeadLightColor ( theVehicle, R, G, B )
					vehSys:setVehicleData(theVehicle, "vLightsR", R)
					vehSys:setVehicleData(theVehicle, "vLightsG", G)
					vehSys:setVehicleData(theVehicle, "vLightsB", B)
					exports["[4L]Notification"]:addNotification(thePlayer, "Range Cheragh Mashin Shoma Ba Hazine $"..tonumber(PriceVehLightColor).." Avaz Shod." , 'success')
					takePlayerMoney ( thePlayer, tonumber(PriceVehLightColor) )
					playSoundFrontEnd ( thePlayer, 46 )
				else
					exports["[4L]Notification"]:addNotification(thePlayer, "Shoma Baraye Avaz Kardan Range Cheragh Mashin Be $"..tonumber(PriceVehLightColor).." Niaz Darid!" , 'error')
				end	
			end	
		end
	end
end
addEvent("SetCarColor",true)
addEventHandler("SetCarColor", root, SetCarColor)






DarMarker = createMarker(820.96893310547 ,-2107.5864257812 ,12.9405488,"cylinder",7,0,0,0,0)
--DarClan3 = createObject ( 971, 820.968, -2107.5, 12.9, 0, 0, 358.9 )
--setObjectScale ( DarClan3, 1)
function OpenDragonsgate(thePlayer)
	if getElementData(thePlayer, "loggedIn") == true then
   	 	if tonumber(accSys:GetPlayerData(thePlayer, "pFaction")) == 1 or tonumber(accSys:GetPlayerData(thePlayer, "pFaction")) == 2 or tonumber(accSys:GetPlayerData(thePlayer, "pFaction")) == 3 or tonumber(accSys:GetPlayerData(thePlayer, "pFaction")) == 9 then
			moveObject(DarClan3,2000,820.968, -2107.5, 7)
			
			setTimer(
			function()
				moveObject(DarClan3,2000,820.968, -2107.5, 15.3)
				
			end, 20000, 1)
		end
	end
end
addEventHandler( "onMarkerHit", DarMarker, OpenDragonsgate )


function closeDragonsgate(thePlayer)
	if getElementData(thePlayer, "loggedIn") == true then
		if tonumber(accSys:GetPlayerData(thePlayer, "pFaction")) == 1 or tonumber(accSys:GetPlayerData(thePlayer, "pFaction")) == 2 or tonumber(accSys:GetPlayerData(thePlayer, "pFaction")) == 3 or tonumber(accSys:GetPlayerData(thePlayer, "pFaction")) == 9 then
			moveObject(DarClan3,2500,820.968, -2107.5, 15.3)
		end
	end
end
addEventHandler( "onMarkerLeave", DarMarker, closeDragonsgate )