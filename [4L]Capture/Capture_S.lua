-- -- -- -- -- -- -- -- -- -- -- -- [Thunderking] -- -- -- -- -- -- -- -- -- -- -- --

local accSys = exports["[4L]Accounts"]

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

CaptureCol = {}
CaptureRadar = {}
CaptureMarker = {}
CaptureOwner = {}

CaptureSpawns = {
	{2105,-1200,500,90}, -- Gelen Park
}

IDMafia = {}
addEventHandler("onPlayerLoggedIn",getRootElement(),function()
	IDMafia[source] = accSys:GetPlayerData(source,"pMafia")
end)
addEventHandler("onResourceStart",getRootElement(),function()
	for index,allplayers in ipairs(getElementsByType("player")) do
		IDMafia[allplayers] = accSys:GetPlayerData(allplayers,"pMafia")
		setElementData(allplayers,"inCapture",0)
		setElementData(allplayers,"joinCapture",false)
	end
end)

function CaptureStarted()
	CaptureCol[1] = createColRectangle(1862.1,-1252,195.3,110)
	CaptureRadar[1] = createRadarArea(1862.1,-1252,195.3,110)
	CaptureMarker[1] = createMarker(1969.85,-1195.5,24.75,"checkpoint",2,0,0,0,25)
	CaptureOwner[1] = 0
	setElementDimension(CaptureCol[1],5)
	setRadarAreaColor(CaptureRadar[1],0,0,0,100)
	setElementDimension(CaptureMarker[1],5)
	setElementDimension(CaptureRadar[1],5)
	SendMafia("#ffff00(Capture-System): #ffffffCapture #00ff00Shoro #ffffffShod")
	for index,allpl in ipairs(getElementsByType("player")) do
		if IDMafia[allpl] >= 1 then
			setElementData(allpl,"inCapture",0)
			setElementData(allpl,"joinCapture",false)
			triggerClientEvent("CaptureStartedC",allpl,allpl,allpl)
		end
	end

function CaptureKardan(thePlayer)
	if IDMafia[thePlayer] >= 1 then
		if CaptureOwner[tonumber(getElementData(thePlayer,"inCapture"))] == IDMafia[thePlayer] then
			exports["[4L]Notification"]:addNotification(thePlayer,"In Capture Baraye Mafia Shomast","error")
		else
			if getElementDimension(thePlayer) == 5 then
				CaptureOwner[tonumber(getElementData(thePlayer,"inCapture"))] = IDMafia[thePlayer]
				SendMafia("#ffff00(Capture-System): #ffffffPlayer #c1c1c1"..getPlayerName(thePlayer).." Capture ["..tonumber(getElementData(thePlayer,"inCapture")).."] Ra Baraye Mafia Khod Gereft")
			end
		end
	else
		exports["[4L]Notification"]:addNotification(thePlayer,"Shoma Ozv Mafia Nistid","error")
	end
end
addEventHandler("onColShapeHit",getRootElement(),function(thePlayer)
	if source == CaptureCol[1] then
		if getElementDimension(thePlayer) == 5 then
			if IDMafia[thePlayer] >= 1 then
				exports["[4L]Notification"]:addNotification(thePlayer,"Shoma Vared Capture [1] Shodid","info")
				setElementData(thePlayer,"inCapture",1)
				giveWeapon(thePlayer,24,1000,true)
				giveWeapon(thePlayer,31,1000,true)
			end
		end
	end
end)
addEventHandler("onColShapeLeave",getRootElement(),function(thePlayer)
	if source == CaptureCol[1] then
		if getElementDimension(thePlayer) == 5 then
			if IDMafia[thePlayer] >= 1 then
				exports["[4L]Notification"]:addNotification(thePlayer,"Shoma Az Capture [1] Kharej Shodid","info")
				setElementHealth(thePlayer,0)
				setTimer(function()
					setElementData(thePlayer,"inCapture",0)
					setElementData(thePlayer,"joinCapture",false)
				end,500,1)
			end
		end
	end
end)
addEventHandler("onPlayerWasted",getRootElement(),function()
	if getElementDimension(source) == 5 then
		if IDMafia[source] >= 1 then
			sources = source
			setTimer(function()
				setElementData(sources,"inCapture",0)
				setElementData(sources,"joinCapture",false)
			end,500,1)
		end
	end
end)
addEventHandler("onMarkerHit",getRootElement(),function(thePlayer)
	if source == CaptureMarker[1] then
		if IDMafia[thePlayer] >= 1 then
			if getElementDimension(thePlayer) == 5 then
				exports["[4L]Notification"]:addNotification(thePlayer,"Baraye Gereftan Capture Az Dokme [E] Estefade Konid","info")
				bindKey(thePlayer,"E","down",CaptureKardan)
			end
		end
	end
end)
addEventHandler("onMarkerLeave",getRootElement(),function(thePlayer)
	if source == CaptureMarker[1] then
		if IDMafia[thePlayer] >= 1 then
			if getElementDimension(thePlayer) == 5 then
				unbindKey(thePlayer,"E","down",CaptureKardan)
			end
		end
	end
end)
addCommandHandler("capture",function(thePlayer,cmd,IDCapture)
	if IDMafia[thePlayer] >= 1 then
		if IDCapture then
			if getElementData(thePlayer,"inCapture") == 0 and getElementData(thePlayer,"joinCapture") == false then
			if getElementData(thePlayer,"inCapture") == nil or getElementData(thePlayer,"joinCapture") == nil then
				exports["[4L]Notification"]:addNotification(thePlayer,"Alan Time Capture Nist","error")
			else
				if getElementData(thePlayer,"inDie") == false then
					if isPedInVehicle(thePlayer) == false then
						if getPlayerWantedLevel(thePlayer) == 0 and accSys:GetPlayerData(thePlayer,"pJail") == 0 then
							setTimer(function()
								setElementData(thePlayer,"joinCapture",true)
								takeAllWeapons(thePlayer)
								setElementPosition(thePlayer,CaptureSpawns[tonumber(IDCapture)][1],CaptureSpawns[tonumber(IDCapture)][2],CaptureSpawns[tonumber(IDCapture)][3])
								setElementRotation(thePlayer,0,0,CaptureSpawns[tonumber(IDCapture)][4])
								giveWeapon(thePlayer,46,1,true)
								setElementDimension(thePlayer,5)
								setElementInterior(thePlayer,0)
								exports["[4L]Notification"]:addNotification(thePlayer,"Shoma Be Capture ["..IDCapture.."] Raftid","info")
							end,500,1)
						else
							exports["[4L]Notification"]:addNotification(thePlayer,"Shoma Wanted Darid Ya Dar Jail Hastid","error")
						end
					else
						exports["[4L]Notification"]:addNotification(thePlayer,"Shoma Dar Mashin Hastid","error")
					end
				else
					exports["[4L]Notification"]:addNotification(thePlayer,"Shoma Mordid","error")
				end
			end
			end
		else
			outputChatBox("Bezan: /"..cmd.." <IDCapture>",thePlayer,255,255,255,true)
		end
	else
		exports["[4L]Notification"]:addNotification(thePlayer,"Shoma Ozv Mafia Nistid","error")
	end
end)

end

addEvent("onCaptureTimer")
addEventHandler("onResourceStart", getResourceRootElement(), function(rs)
	setTimer(function ()
		triggerEvent("onCaptureTimer", root)
	end, 1000, 0)
end)
local SpawnSaat16 = 16
local SpawnMinute = 0
local SpawnSecond = 1
addEventHandler("onCaptureTimer", root, function ()
	if tonumber(getRealTime().hour) == tonumber(SpawnSaat16) and tonumber(getRealTime().minute) == tonumber(SpawnMinute) and tonumber(getRealTime().second) == tonumber(SpawnSecond) then
		SpawnSaat16 = getRealTime().hour
		SpawnMinute = getRealTime().minute
		SpawnSecond = getRealTime().second
		if SpawnSaat16 == 16 and SpawnMinute == 0 and SpawnSecond == 1 then
			CaptureStarted()
		end
	end
end)

addCommandHandler("startkoncapture",function(thePlayer)
	if getPlayerName(thePlayer) == "Thunderking" then
		CaptureStarted()
	end
end)

addEvent("CaptureFinished",true)
addEventHandler("CaptureFinished",getRootElement(),function()
	SendMafia("#ffff00(Capture-System): #ffffffCapture #ff0000Tamam #ffffffShod")
	for index,allpl in ipairs(getElementsByType("player")) do
		if IDMafia[allpl] >= 1 then
			setElementData(allpl,"inCapture",0)
			setElementData(allpl,"joinCapture",false)
			setElementDimension(allpl,0)
		end
	end
	for i = 1,#CaptureOwner do
		if CaptureOwner[i] >= 1 then
			SendMafia("#ffff00(Capture-System): #ffffffMafia "..getMafiaData(tonumber(CaptureOwner[i]),"mName").." Barande Capture ["..i.."] Shod, 100 Score Be In Mafia Dade Shod")
			setMafiaData(tonumber(CaptureOwner[i]),"mScore",tonumber(getMafiaData(tonumber(CaptureOwner[i]),"mScore"))+100)
			destroyElement(CaptureCol[i])
			destroyElement(CaptureRadar[i])
			destroyElement(CaptureMarker[i])
			CaptureOwner[i] = 0
		else
			SendMafia("#ffff00(Capture-System): #ffffffCapture ["..i.."] Barande Nadarad")
		end
	end
	--[[setTimer(function() 
		restartResource(getThisResource()) -- Reastart Resource
	end,5000,1)]]
end)

-- -- -- -- -- -- -- -- -- -- -- -- [Thunderking] -- -- -- -- -- -- -- -- -- -- -- --