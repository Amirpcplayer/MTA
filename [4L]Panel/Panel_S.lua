local accSys = exports["[4L]Accounts"]

addEvent("[Stats]buyLevel",true)
addEventHandler("[Stats]buyLevel",root,function(player)
	executeCommandHandler("buylevel",player)
end)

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

StatsData = {}
allowedGuns = {}
allowedGuns[24] = true
allowedGuns[25] = true
allowedGuns[26] = true
allowedGuns[29] = true
allowedGuns[30] = true
allowedGuns[31] = true
allowedGuns[32] = true
allowedGuns[33] = true

addEvent("requestDataFromServer", true)
addEventHandler("requestDataFromServer", root, function()
    local thePlayer = client
    if not isElement(thePlayer) then return end

    StatsData[thePlayer] = {}
    local data = StatsData[thePlayer]
    local function getData(key)
        local value = accSys:GetPlayerData(thePlayer, key)
        return value == nil and 0 or value
    end

    data[1] = getData("pName")
    data[2] = "$" .. convertNumber(getData("pMoney"))
    data[3] = "$" .. convertNumber(getData("pBank"))
    data[4] = getData("pID")
    data[5] = getData("pLevel")
    data[6] = getData("pGold")

    local membership = tonumber(getData("pEpic")) or 0
    data[7] = membership > 0 and (membership .. " Days") or "No"
    data[8] = getData("pRespect")
    data[9] = getData("pNumber")
    data[10] = tostring(getData("pWarns")) .. "/3"
    data[11] = getData("pCarSlot")

    triggerClientEvent(thePlayer, "SendDataToClientForStats", thePlayer, thePlayer, StatsData)
    triggerClientEvent(thePlayer, "F1SetSpawn", thePlayer, tonumber(getData("pSpawn")) or 0)

    for weaponID in pairs(allowedGuns) do
        triggerClientEvent(thePlayer, "LoadSkillGuns", thePlayer, thePlayer, getData("pSkill" .. weaponID), weaponID)
    end
end)

addEvent("CarSlot",true)
addEventHandler("CarSlot",getRootElement(),function(thePlayer)
	if accSys:GetPlayerData(thePlayer,"pGold") >= 1600 then
		accSys:SetPlayerData(thePlayer,"pGold",tonumber(accSys:GetPlayerData(thePlayer,"pGold"))-1600)
		exports["[4L]Notification"]:addNotification(thePlayer,"Shoma Ba Movafaghiat 1 Slot Car Kharidari Kardid","success")
		accSys:SetPlayerData(thePlayer,"pCarSlot",tonumber(accSys:GetPlayerData(thePlayer,"pCarSlot"))+1)
	else
		exports["[4L]Notification"]:addNotification(thePlayer,"Shoma Gold Kafi Nadarid!","error")
	end
end)

--Change Name 
local houseSys = exports["[4L]House"]
local dbpTime = 500
function IsNameAvailabe( NewName )
	local query = dbQuery(accSys:getMySQLC(), "SELECT * FROM accounts;" )
	local result, numrows = dbPoll(query, dbpTime)
	if (result and numrows > 0) then
		for index, row in pairs(result) do
			local NowName = row['pName']
			if string.lower(NowName) == string.lower(NewName) then
				dbFree(query)
				return false
			end
		end
		dbFree(query)
	end
	return true
end	
function UpdateMyNameForHouses( MyNowName , NewName )	
	local query = dbQuery(accSys:getMySQLC(), "SELECT * FROM houses;" )
	local result, numrows = dbPoll(query, dbpTime)
	if (result and numrows > 0) then
           for index, row in pairs(result) do
			local owner = row['OWNER']
			local rent1 = row['RENT1']
			local rent2 = row['RENT2']
			local rent3 = row['RENT3']
			local rent4 = row['RENT4']
			local rent5 = row['RENT5']
			local rent6 = row['RENT6']
			local rent7 = row['RENT7']
			local rent8 = row['RENT8']
			local rent9 = row['RENT9']
			local rent10 = row['RENT10']
			local rent11 = row['RENT11']
			local rent12 = row['RENT12']
			local rent13 = row['RENT13']
			local rent14 = row['RENT14']
			local rent15 = row['RENT15']
			local rent16 = row['RENT16']
			local rent17 = row['RENT17']
			local rent18 = row['RENT18']
			local rent19 = row['RENT19']
			local rent20 = row['RENT20']
			local id = row['ID']
			if owner == MyNowName then
				houseSys:setHouseData(id, "OWNER", NewName)
			elseif rent1 == MyNowName then
				houseSys:setHouseData(id, "RENT1", NewName)
			elseif rent2 == MyNowName then
				houseSys:setHouseData(id, "RENT2", NewName)
			elseif rent3 == MyNowName then
				houseSys:setHouseData(id, "RENT3", NewName)
			elseif rent4 == MyNowName then
				houseSys:setHouseData(id, "RENT4", NewName)
			elseif rent5 == MyNowName then
				houseSys:setHouseData(id, "RENT5", NewName)
			elseif rent6 == MyNowName then
				houseSys:setHouseData(id, "RENT6", NewName)
			elseif rent7 == MyNowName then
				houseSys:setHouseData(id, "RENT7", NewName)
			elseif rent8 == MyNowName then
				houseSys:setHouseData(id, "RENT8", NewName)
			elseif rent9 == MyNowName then
				houseSys:setHouseData(id, "RENT9", NewName)
			elseif rent10 == MyNowName then
				houseSys:setHouseData(id, "RENT10", NewName)
			elseif rent11 == MyNowName then
				houseSys:setHouseData(id, "RENT11", NewName)
			elseif rent12 == MyNowName then
				houseSys:setHouseData(id, "RENT12", NewName)
			elseif rent13 == MyNowName then
				houseSys:setHouseData(id, "RENT13", NewName)
			elseif rent14 == MyNowName then
				houseSys:setHouseData(id, "RENT14", NewName)
			elseif rent15 == MyNowName then
				houseSys:setHouseData(id, "RENT15", NewName)
			elseif rent16 == MyNowName then
				houseSys:setHouseData(id, "RENT16", NewName)
			elseif rent17 == MyNowName then
				houseSys:setHouseData(id, "RENT17", NewName)
			elseif rent18 == MyNowName then
				houseSys:setHouseData(id, "RENT18", NewName)
			elseif rent19 == MyNowName then
				houseSys:setHouseData(id, "RENT19", NewName)
			elseif rent20 == MyNowName then
				houseSys:setHouseData(id, "RENT20", NewName)
			end
		end
		dbFree(query)
	end
end
vehSys = exports["[4L]DS"]


function UpdateMyNameForDsCars( MyNowName , NewName )	
	local query = dbQuery(accSys:getMySQLC(), "SELECT * FROM vehicles;" )
	local result, numrows = dbPoll(query, dbpTime)
	if (result and numrows > 0) then
		for index, row in pairs(result) do
			local vOwner = row['vOwner']
			local vID = row['vID']
			if MyNowName == vOwner then 
				local ChangeVehOwnerQuery = dbQuery(accSys:getMySQLC(), "UPDATE `vehicles` SET `vOwner` = '"..NewName.."' WHERE `vID` = '"..vID.."'")
				dbFree(ChangeVehOwnerQuery)
			end
		end
		dbFree(query)
	end
	for _, vehs in ipairs(getElementsByType("vehicle")) do
		if vehs then
			if vehSys:getVehicleData(vehs,"vOwner") and vehSys:getVehicleData(vehs,"vOwner") == MyNowName then
				vehSys:setVehicleData(vehs,"vOwner",NewName)
			end
		end
	end
end

addEvent("RequestCheckName",true)
addEventHandler("RequestCheckName", root,
function ( NewName )
	if NewName then
		if IsNameAvailabe( NewName ) then
			exports["[4L]Notification"]:addNotification(client, "*"..NewName.."* Motabar Ast!" , 'success')
		else
			exports["[4L]Notification"]:addNotification(client, "*"..NewName.."* Dar Dastress Nist!" , 'error')
		end
	end
end)

addEvent("RequestChangeName",true)
addEventHandler("RequestChangeName", root,
function ( NewName )
	pGold = exports["[4L]Gold-System"]:getPlayerGold(client)
	if pGold < 500 then
		exports["[4L]Notification"]:addNotification(client, "Shoma Baraye inkar Be "..(500-tonumber(pGold)).." Gold Digar Niyaz Darid! " , 'error')
		return
	end
	if NewName then
		if IsNameAvailabe( NewName ) then
			exports["[4L]Gold-System"]:takePlayerGold( client , 500 )
			local MyNowName = getPlayerName(client)
			UpdateMyNameForHouses( MyNowName , NewName )
			UpdateMyNameForDsCars( MyNowName , NewName )
			accSys:SetPlayerData(client, "pName", NewName)
			setPlayerName(client,NewName)
			setPlayerNametagText(client,""..getPlayerName(client).."("..getElementData(client,"ID")..")")
			exports["[4L]Notification"]:addNotification(client, "Shoma Ba Movafaghiat Name Khod Ra Be *"..NewName.."* Taghiir Dadid!" , 'success')
		else
			exports["[4L]Notification"]:addNotification(client, "*"..NewName.."* Dar Dastress Nist!" , 'error')
		end
	end
end)

addEvent("VIP7",true)
addEventHandler("VIP7",getRootElement(),function(thePlayer)
	if accSys:GetPlayerData(thePlayer,"pGold") >= 500 then
		accSys:SetPlayerData(thePlayer,"pGold",tonumber(accSys:GetPlayerData(thePlayer,"pGold"))-500)
		exports["[4L]Notification"]:addNotification(thePlayer,"Shoma Ba Movafaghiat 7 Rooz VIP Kharidari Kardid","success")
		accSys:SetPlayerData(thePlayer,"pEpic",tonumber(accSys:GetPlayerData(thePlayer,"pEpic"))+7)
	else
		exports["[4L]Notification"]:addNotification(thePlayer,"Shoma Gold Kafi Nadarid!","error")
	end
end)

addEvent("VIP30",true)
addEventHandler("VIP30",getRootElement(),function(thePlayer)
	if accSys:GetPlayerData(thePlayer,"pGold") >= 1200 then
		accSys:SetPlayerData(thePlayer,"pGold",tonumber(accSys:GetPlayerData(thePlayer,"pGold"))-1200)
		exports["[4L]Notification"]:addNotification(thePlayer,"Shoma Ba Movafaghiat 30 Rooz VIP Kharidari Kardid","success")
		accSys:SetPlayerData(thePlayer,"pEpic",tonumber(accSys:GetPlayerData(thePlayer,"pEpic"))+30)
	else
		exports["[4L]Notification"]:addNotification(thePlayer,"Shoma Gold Kafi Nadarid!","error")
	end
end)

addEvent("ColorName",true)
addEventHandler("ColorName",getRootElement(),function(thePlayer)
	pGold = exports["[4L]Gold-System"]:getPlayerGold(client)
	if pGold < 500 then
				exports["[4L]Notification"]:addNotification(client, "Shoma Baraye inkar Be "..(500-tonumber(pGold)).." Gold Digar Niyaz Darid! " , 'error')
				return false
			end
			--exports["[4L]Gold-System"]:takePlayerGold(client,500)
		   exports["[4L]Notification"]:addNotification(client, "Rang Mored Nazar Kod Ra Entekhab Konid!" , 'success')
			function TestColorName (root,hex)
	     if getElementData(root,"colornamep") ~= false then
		 local coloresh = getElementData(root,"colornamep")
		outputChatBox(""..coloresh..""..getPlayerName(root)..": #ffffffSalam Man Dar Hale Entekhabe Esm Hastam!", root, 255, 255, 255, true)
	end
end
addCommandHandler("testcolorname", TestColorName)
-- Set Color Name
function setNahayColorName(root,hex)
	if getElementData(root,"colornamep") ~= false then
	if pGold < 500 then
	return false
	end
	local coloresh = getElementData(root,"colornamep")
	exports["[4L]Gold-System"]:takePlayerGold(root,500)
	accSys:SetPlayerData(root, "pColor", coloresh)
	accSys:SetPlayerData(root, "pColorDays", 720)
	setElementData(root,"colornamep", false)
	outputChatBox("#ffffffRange Mored Nazar Shoma Set Shod!", root, 255, 255, 255, true)
	else
	setElementData(root,"colornamep", false)
	end
end
addCommandHandler("setcolorname", setNahayColorName)
end)
function setColorName(root,hex)
	setElementData(root,"colornamep",hex)
	exports["[4L]Notification"]:addNotification(root, "Baraye Test Va Kharid Nahai Be Chat Deghat Konid." , 'info')
	outputChatBox("#ffff00[Tavajoh]: #e9ffa2Range Esme Shoma Entekhab Shod Baraye Sabte Nahai Va Kharid Az Dastor #83f23f/setcolorname #e9ffa2Va Baraye Teste Rang Az Dastor #ebe63a/testcolorname #e9ffa2Estefade Konid.", root, 255, 255, 255, true)
end
addEvent("setColorName",true)
addEventHandler("setColorName", root, setColorName)

addEvent("ClearFP",true)
addEventHandler("ClearFP",getRootElement(),function(thePlayer)
	if accSys:GetPlayerData(thePlayer,"pGold") >= 400 then
		accSys:SetPlayerData(thePlayer,"pGold",tonumber(accSys:GetPlayerData(thePlayer,"pGold"))-400)
        local currentFP = tonumber(accSys:GetPlayerData(thePlayer,"pFactionPunish")) or 0
        local clearedFP = math.min(30, math.max(0, currentFP))
        accSys:SetPlayerData(thePlayer,"pFactionPunish", math.max(0, currentFP - 30))
        exports["[4L]Notification"]:addNotification(thePlayer,"Shoma Ba Movafaghiat "..clearedFP.." FP Khod Ra Pak Kardid","success")
	else
		exports["[4L]Notification"]:addNotification(thePlayer,"Shoma Gold Kafi Nadarid!","error")
	end
end)

addEvent("Money",true)
addEventHandler("Money",getRootElement(),function(thePlayer)
	if accSys:GetPlayerData(thePlayer,"pGold") >= 1700 then
		accSys:SetPlayerData(thePlayer,"pGold",tonumber(accSys:GetPlayerData(thePlayer,"pGold"))-1700)
		exports["[4L]Notification"]:addNotification(thePlayer,"Shoma Ba Movafaghiat 1,000,000 Kharidari Kardid","success")
		givePlayerMoney(thePlayer,1000000)
	else
		exports["[4L]Notification"]:addNotification(thePlayer,"Shoma Gold Kafi Nadarid!","error")
	end
end)

addEvent("House",true)
addEventHandler("House",getRootElement(),function(thePlayer)
	accSys:SetPlayerData(thePlayer,"pSpawn",2)
    triggerClientEvent(thePlayer, "F1SetSpawn", thePlayer, 2)
	exports["[4L]Notification"]:addNotification(thePlayer,"Shoma Ba Spawn Khod Ra Be House Kardid","success")
end)
addEvent("Civilian",true)
addEventHandler("Civilian",getRootElement(),function(thePlayer)
	accSys:SetPlayerData(thePlayer,"pSpawn",0)
    triggerClientEvent(thePlayer, "F1SetSpawn", thePlayer, 0)
	exports["[4L]Notification"]:addNotification(thePlayer,"Shoma Ba Spawn Khod Ra Be Civilian Kardid","success")
end)
addEvent("Faction",true)
addEventHandler("Faction",getRootElement(),function(thePlayer)
	accSys:SetPlayerData(thePlayer,"pSpawn",1)
    triggerClientEvent(thePlayer, "F1SetSpawn", thePlayer, 1)
	exports["[4L]Notification"]:addNotification(thePlayer,"Shoma Ba Spawn Khod Ra Be Faction Kardid","success")
end)

-- Legacy /maket command and old VIP maket purchase handlers removed.

addEvent("SpeakerMonth",true)
addEventHandler("SpeakerMonth",getRootElement(),function(thePlayer)
	if accSys:GetPlayerData(thePlayer,"pGold") >= 5000 then
		accSys:SetPlayerData(thePlayer,"pGold",tonumber(accSys:GetPlayerData(thePlayer,"pGold"))-5000)
		accSys:SetPlayerData(thePlayer,"pSpeaker",30)
		outputChatBox("#00ff00(Macket): #ffffffShoma Yek Speaker #00ff001 Mahe #ffffffKharidid",thePlayer,255,255,255,true)
	else
		outputChatBox("#ff0000(Error): Shoma 5000 Gold Nadarid!",thePlayer,255,255,255,true)
	end
end)

addEvent("SpeakerYear",true)
addEventHandler("SpeakerYear",getRootElement(),function(thePlayer)
	if accSys:GetPlayerData(thePlayer,"pGold") >= 35000 then
		accSys:SetPlayerData(thePlayer,"pGold",tonumber(accSys:GetPlayerData(thePlayer,"pGold"))-35000)
		accSys:SetPlayerData(thePlayer,"pSpeaker",365)
		outputChatBox("#00ff00(Macket): #ffffffShoma Yek Speaker #00ff001 Sale #ffffffKharidid",thePlayer,255,255,255,true)
	else
		outputChatBox("#ff0000(Error): Shoma 5000 Gold Nadarid!",thePlayer,255,255,255,true)
	end
end)