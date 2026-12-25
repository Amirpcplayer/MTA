local accSys = exports["[4L]Accounts"]
local miscSys = exports["[4L]Core"]
local adminSys = exports["[4L]Staff"]
local notfSys = exports["[4L]Notification"]

rentedby = {}
needrv = {}
function sendPlayerMessage(Str,player)
	outputChatBox(tostring(Str),player,255,255,255,true)
end

settings = {
	["rentprice"] = 2000,
}

function outputRentalLog(Message)
	local time = getRealTime()
	local year = time.year
	local month = time.month + 1
	local monthday = time.monthday
	Tarikh = nil
	if month < 10 then
		if monthday <= 9 then
			Tarikh = ""..(tonumber(year)+1900).."/0"..(tonumber(month)).."/0"..(tonumber(monthday)).."" 
		else
			Tarikh = ""..(tonumber(year)+1900).."/0"..(tonumber(month)).."/"..(tonumber(monthday)).."" 
		end
	else
		if monthday <= 9 then
			Tarikh = ""..(tonumber(year)+1900).."/"..(tonumber(month)).."/0"..(tonumber(monthday)).."" 
		else
			Tarikh = ""..(tonumber(year)+1900).."/"..(tonumber(month)).."/"..(tonumber(monthday)).."" 
		end
	end
	local Hour = time.hour
	local Minute = time.minute
	local Second = time.second
	if Hour < 10 then
		Hour = "0"..Hour
	end
	if Minute < 10 then
		Minute = "0"..Minute
	end
	if Second < 10 then
		Second = "0"..Second
	end
	local Times = ""..Hour..":"..Minute..":"..Second..""
	local loadedXML = xmlLoadFile("rent.xml")
	local createdChildForLog2 = xmlCreateChild ( loadedXML, "rent" )
	xmlNodeSetAttribute ( createdChildForLog2, "Message", tostring(Message))
	xmlNodeSetAttribute ( createdChildForLog2, "Date", tostring(Tarikh))
	xmlNodeSetAttribute ( createdChildForLog2, "Time", tostring(Times))
	xmlSaveFile(loadedXML)
	xmlUnloadFile(loadedXML)
end

addEventHandler("onVehicleStartEnter",getRootElement(),function(thePlayer)
	local vehid = getElementID(source)
	if rentedby[vehid] then
		
	end
end)

rvTimer = {}

addEventHandler("onVehicleExit",getRootElement(),function(thePlayer)
	local vehid = getElementID(source)
	if needrv[vehid] then
		if not rvTimer[source] then
			rvTimer[source] = setTimer(function(veh)
				respawnVehicle(veh)
				setElementData(veh,"locked",false)
				setVehicleLocked ( veh, false )
				setVehicleEngineState(veh,false)
			end,2000,1,source)
		end
		needrv[vehid] = nil
	end
end)

addEventHandler("onVehicleEnter",getRootElement(),function(thePlayer,seat)
	local vehid = getElementID(source)
	if string.find(vehid,"rentalveh") then
		if seat == 0 then
			setVehicleEngineState(source,false)
		end
	end
	
	if rvTimer[source] then
		cancelEvent()
	end
	
	if rentedby[vehid] then
		sendPlayerMessage("#00FF00[Rental]:#FFFFFF In Khodro Tavasote #00FF00"..getPlayerName(rentedby[vehid]).."#FFFFFF Ejare Shode.",thePlayer)
		return
	end
	
	if string.find(vehid,"rentalveh") then
		sendPlayerMessage("#00FF00[Rental]:#FFFFFF Baraye Ejare Khodro Bezan: #00ff00/rentveh",thePlayer)
	end
end)


addCommandHandler("rentveh",function(thePlayer,cmd)
	if isPedInVehicle(thePlayer) then
		local veh = getPedOccupiedVehicle(thePlayer)
		local vehid = getElementID(veh)
		if string.find(vehid,"rentalveh") then
			if not rentedby[vehid] then
				if tonumber(getPlayerMoney(thePlayer)) >= tonumber(settings["rentprice"]) then
					takePlayerMoney(thePlayer,tonumber(settings["rentprice"]))
					
					rentedby[vehid] = thePlayer
					
					sendPlayerMessage("#00FF00[Rental]:#FFFFFF Shoma In Khodro ra Ejare Kardid!",thePlayer)
					sendPlayerMessage("#FF0000- $"..tonumber(settings["rentprice"]).."",thePlayer)
					
					outputRentalLog("Player "..getPlayerName(thePlayer).." Yek Khodro Be Gheymate $"..tonumber(settings["rentprice"]).." Ejare Kard! (Khodro: "..vehid..")")
				else
					sendPlayerMessage("#FF0000Shoma Poole Kafi Baraye Rent Kardane Khodro Nadarid!",thePlayer)
				end
			else
				sendPlayerMessage("#FF0000In Khodro Az Ghabl Ejare Shode Bood!",thePlayer)
			end
		else
			sendPlayerMessage("#FF0000In Khodro Ghabele Rent Nemibashad!",thePlayer)
		end
	else
		sendPlayerMessage("#FF0000Bayad Dakhele Khodro Haye Rental Bashid!",thePlayer)
	end
end,false,false)

addCommandHandler("unrentveh",function(thePlayer,cmd)
	if isPedInVehicle(thePlayer) then
		local veh = getPedOccupiedVehicle(thePlayer)
		local vehid = getElementID(veh)
		if rentedby[vehid] and rentedby[vehid] == thePlayer then			
			rentedby[vehid] = nil
			needrv[vehid] = true
			setElementData(veh,"locked",false)
			setVehicleLocked ( veh, false )
			sendPlayerMessage("#00FF00[Rental]:#FFFFFF Shoma In Khodro ra Tahvil Dadid!",thePlayer)
			
			outputRentalLog("Player "..getPlayerName(thePlayer).." Mashini Ke Rent Karde Bood ra Pas Dad! (Khodro: "..vehid..")")
			
			for index,allpl in ipairs(getElementsByType("player")) do
				if getPedOccupiedVehicle(allpl) and getPedOccupiedVehicle(allpl) == veh then
					triggerClientEvent("ejectPlayerFromVeh",allpl,allpl)
				end
			end
		else
			sendPlayerMessage("#FF0000Shoma in Khodro ra Rent Nakardid!",thePlayer)
		end
	else
		sendPlayerMessage("#FF0000Bayad Dakhele Khodro Haye Rental Bashid!",thePlayer)
	end
end,false,false)

addEventHandler("onPlayerQuit",getRootElement(),function(quittype)
	for i,v in ipairs(getElementsByType("vehicle")) do
		local vehid = getElementID(v)
		if rentedby[vehid] then
			if rentedby[vehid] == source then
				rentedby[vehid] = nil
				respawnVehicle(v)
				setElementData(v,"fuel",100)
				setElementData(v,"nowKm",0)
				setElementData(v,"locked",false)
				setVehicleLocked ( v, false )
				setVehicleEngineState(v,false)
				outputRentalLog("Player "..getPlayerName(source).." Az Server Raft Va Mashini Ke Rent Karde Bood Free Shod! (Reason: "..quittype..") (Khodro: "..vehid..")")
			end
		end
	end
end)


addEventHandler("onVehicleExplode",getRootElement(),function(quittype)
	local vehid = getElementID(source)
	if rentedby[vehid] then
		if rentedby[vehid] then
			outputRentalLog("Mashine Player "..getPlayerName(rentedby[vehid]).." Terekid Va Free Shod! (Khodro: "..vehid..")")
			sendPlayerMessage("#FF0000[Rental]:#FFFFFF Mashine Shoma Terekid Va Unrent Shod!",rentedby[vehid])
			rentedby[vehid] = nil
			respawnVehicle(source)
			setElementData(source,"fuel",100)
			setElementData(source,"locked",false)
			setVehicleLocked ( source, false )
			setVehicleEngineState(source,false)
		end
	end
end)

addEventHandler("onElementDestroy",getRootElement(),function(quittype)
	local vehid = getElementID(source)
	if rentedby[vehid] then
		if rentedby[vehid] then
			if source then
			outputRentalLog("Mashine Player "..getPlayerName(rentedby[vehid]).." Destroy Va Free Shod! (Khodro: "..vehid..")")
			rentedby[vehid] = nil
			respawnVehicle(source)
			setElementData(source,"fuel",100)
			setElementData(source,"locked",false)
			setVehicleLocked ( source, false )
			setVehicleEngineState(source,false)
			end
		end
	end
end)

-- functions

function isVehicleRented(vehicle)
	local id = getElementID(vehicle)
	if rentedby[id] then
		return true
	end
	return false
end

function getVehicleRentedBy(vehicle)
	local id = getElementID(vehicle)
	if rentedby[id] then
		return rentedby[id]
	end
	return false
end



left = {}
right = {}

timeleft = {}
timeright = {}

left1 = {}
left2 = {}

right1 = {}
right2 = {}

function lightingLeft(thePlayer)
	if isPedInVehicle(thePlayer) == true then
		local occupiedVehicle = getPedOccupiedVehicle(thePlayer)
		if not left[occupiedVehicle] then
			left[occupiedVehicle] = true
			local occupiedVehicle = getPedOccupiedVehicle(thePlayer)
			local x,y,z = getElementPosition(occupiedVehicle)
			left1[occupiedVehicle] = createMarker(x,y,z,"corona",0.3,236, 122, 0)
			left2[occupiedVehicle] = createMarker(x,y,z,"corona",0.3,236, 122, 0)
			attachElements(left1[occupiedVehicle],occupiedVehicle,-0.8,2.3)
			attachElements(left2[occupiedVehicle],occupiedVehicle,-0.8,-2.4)
			timeleft[occupiedVehicle] = setTimer(function(occupiedVehicle)
				if getElementAlpha(left1[occupiedVehicle]) == tonumber(255) and getElementAlpha(left2[occupiedVehicle]) == tonumber(255) then
					setElementAlpha(left1[occupiedVehicle],0)
					setElementAlpha(left2[occupiedVehicle],0)
				else
					setElementAlpha(left1[occupiedVehicle],255)
					setElementAlpha(left2[occupiedVehicle],255)
				end
			end,500,0,occupiedVehicle)
			
			setElementData(occupiedVehicle,"leftLight",true)
		else
			killTimer(timeleft[occupiedVehicle])
			destroyElement(left1[occupiedVehicle])
			destroyElement(left2[occupiedVehicle])
			left[occupiedVehicle] = nil
			setElementData(occupiedVehicle,"leftLight",nil)
		end
	end
end

function lightingRight(thePlayer)
	if isPedInVehicle(thePlayer) then
		local occupiedVehicle = getPedOccupiedVehicle(thePlayer)
		if not right[occupiedVehicle] then
			right[occupiedVehicle] = true
			local x,y,z = getElementPosition(occupiedVehicle)
			right1[occupiedVehicle] = createMarker(x,y,z,"corona",0.3,236, 122, 0)
			right2[occupiedVehicle] = createMarker(x,y,z,"corona",0.3,236, 122, 0)
			attachElements(right1[occupiedVehicle],occupiedVehicle,0.8,2.3)
			attachElements(right2[occupiedVehicle],occupiedVehicle,0.8,-2.4)
			timeright[occupiedVehicle] = setTimer(function(occupiedVehicle)
				if getElementAlpha(right1[occupiedVehicle]) == tonumber(255) and getElementAlpha(right2[occupiedVehicle]) == tonumber(255) then
					setElementAlpha(right1[occupiedVehicle],0)
					setElementAlpha(right2[occupiedVehicle],0)
				else
					setElementAlpha(right1[occupiedVehicle],255)
					setElementAlpha(right2[occupiedVehicle],255)
				end
			end,500,0,occupiedVehicle)
			
			setElementData(occupiedVehicle,"rightLight",true)
		else
			killTimer(timeright[occupiedVehicle])
			destroyElement(right1[occupiedVehicle])
			destroyElement(right2[occupiedVehicle])
			right[occupiedVehicle] = nil
			setElementData(occupiedVehicle,"rightLight",nil)
		end
	end
end

addEventHandler("onElementDestroy",getRootElement(),function()
	if right[source] then
		killTimer(timeright[source])
		destroyElement(right1[source])
		destroyElement(right2[source])
		right[source] = nil
	end
	if left[source] then
		killTimer(timeleft[source])
		destroyElement(left1[source])
		destroyElement(left2[source])
		left[source] = nil
	end
end)

addEvent("syncRahnama",true)
addEventHandler("syncRahnama",getRootElement(),function(thePlayer,whattosync)
	if whattosync then
		if whattosync == "left" then
			if getPedOccupiedVehicle(thePlayer) and getPedOccupiedVehicleSeat(thePlayer) == 0 then
				--lightingLeft(thePlayer)
			end
		elseif whattosync == "right" then
			if getPedOccupiedVehicle(thePlayer) and getPedOccupiedVehicleSeat(thePlayer) == 0 then
				--lightingRight(thePlayer)
			end
		end
	end
end)