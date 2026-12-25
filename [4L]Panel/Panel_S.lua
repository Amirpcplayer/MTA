local accSys = exports["[4L]Accounts"]
-- Forward declarations: spawn handlers above the reward section use these helpers.
local f1db, f1id, f1SaveLastLocation, f1ApplyLastLocation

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
    local factionNames = {
        [0]="Civilian", [1]="PD", [2]="FBI", [3]="NG", [4]="Medic",
        [5]="ICA", [6]="Training", [7]="Khabar Negari", [9]="Mechanic"
    }
    local factionID = tonumber(getData("pFaction")) or 0
    data.factionID = factionID
    data.factionName = factionNames[factionID] or (factionID == 0 and "Civilian" or ("Faction "..factionID))
    data.factionRank = factionID == 0 and "-" or tostring(getData("pFactionRank"))
    data.fp = tonumber(getData("pFactionPunish")) or 0
    data.fw = tonumber(getData("pFactionWarn")) or 0
    data.playtime = getData("pPlayTime")
    data.register = getData("pRegisterDate")
    data.lastlogin = getData("pLastLogin")
    data.age = getData("pAge")
    data.phone = getData("pNumber")
    data.warns = getData("pWarns")
    data.carSlots = getData("pCarSlot")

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
addEventHandler("House",root,function()
    local thePlayer = client
    if not isElement(thePlayer) then return end
    accSys:SetPlayerData(thePlayer,"pSpawn",2)
    triggerClientEvent(thePlayer,"F1SetSpawn",thePlayer,2)
    exports["[4L]Notification"]:addNotification(thePlayer,"Spawn shoma be House set shod.","success")
end)
addEvent("Civilian",true)
addEventHandler("Civilian",root,function()
    local thePlayer = client
    if not isElement(thePlayer) then return end
    accSys:SetPlayerData(thePlayer,"pSpawn",0)
    triggerClientEvent(thePlayer,"F1SetSpawn",thePlayer,0)
    exports["[4L]Notification"]:addNotification(thePlayer,"Spawn shoma be Civilian set shod.","success")
end)
addEvent("Faction",true)
addEventHandler("Faction",root,function()
    local thePlayer = client
    if not isElement(thePlayer) then return end
    accSys:SetPlayerData(thePlayer,"pSpawn",1)
    triggerClientEvent(thePlayer,"F1SetSpawn",thePlayer,1)
    exports["[4L]Notification"]:addNotification(thePlayer,"Spawn shoma be Faction set shod.","success")
end)

-- Last Location is persisted per account. Death temporarily uses Civilian spawn.
addEvent("LastLocation",true)
addEventHandler("LastLocation",root,function()
    local p = client
    if not isElement(p) then return end
    f1SaveLastLocation(p)
    local id = f1id(p)
    if id < 1 then return end
    dbQuery(function(qh,player)
        if not isElement(player) then dbFree(qh); return end
        local rows = dbPoll(qh,0) or {}
        if #rows == 0 then
            accSys:SetPlayerData(player,"pSpawn",0)
            triggerClientEvent(player,"F1SetSpawn",player,0)
            exports["[4L]Notification"]:addNotification(player,"Hanooz Last Locationi baraye hesab shoma sabt نشده؛ Civilian entekhab shod.","error")
        else
            accSys:SetPlayerData(player,"pSpawn",3)
            triggerClientEvent(player,"F1SetSpawn",player,3)
            exports["[4L]Notification"]:addNotification(player,"Last Location baraye spawn baadi entekhab shod.","success")
        end
        dbFree(qh)
    end,{p},f1db(),"SELECT player_id FROM f1_last_locations WHERE player_id=? LIMIT 1",id)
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
-- F1 reward and referral database (referral code = accounts.pID).
local F1RewardConfig = {
 {level=15,money=300000,gold=350},
 {level=20,money=350000,gold=400},
 {level=25,money=1000000,gold=1000},
 {level=30,money=1200000,gold=1200},
 {level=35,money=1500000,gold=1500},
 {level=40,money=2000000,gold=2000},
 {level=45,money=2500000,gold=2500},
 {level=50,money=3000000,gold=3000},
 {level=55,money=3200000,gold=3500}
}
f1db = function() return accSys:getMySQLC() end
f1id = function(p) return tonumber(accSys:GetPlayerData(p,"pID")) or 0 end
addEventHandler("onResourceStart",resourceRoot,function()
 dbExec(f1db(),"CREATE TABLE IF NOT EXISTS f1_level_reward_claims (player_id INT NOT NULL,reward_level INT NOT NULL,claimed_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,PRIMARY KEY(player_id,reward_level)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4")
 dbExec(f1db(),"CREATE TABLE IF NOT EXISTS f1_referrals (referred_id INT NOT NULL,referrer_id INT NOT NULL,created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,PRIMARY KEY(referred_id),KEY(referrer_id)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4")
 dbExec(f1db(),"CREATE TABLE IF NOT EXISTS f1_last_locations (player_id INT NOT NULL PRIMARY KEY,x DOUBLE NOT NULL,y DOUBLE NOT NULL,z DOUBLE NOT NULL,interior INT NOT NULL DEFAULT 0,dimension INT NOT NULL DEFAULT 0,rotation FLOAT NOT NULL DEFAULT 0,updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4")
end)

f1SaveLastLocation = function(p)
    if not isElement(p) or getElementData(p,"loggedIn") ~= true then return end
    local id = f1id(p)
    if id < 1 or isPedDead(p) then return end
    local x,y,z = getElementPosition(p)
    local _,_,rz = getElementRotation(p)
    dbExec(f1db(),"INSERT INTO f1_last_locations (player_id,x,y,z,interior,dimension,rotation) VALUES (?,?,?,?,?,?,?) ON DUPLICATE KEY UPDATE x=VALUES(x),y=VALUES(y),z=VALUES(z),interior=VALUES(interior),dimension=VALUES(dimension),rotation=VALUES(rotation)",id,x,y,z,getElementInterior(p),getElementDimension(p),rz)
end

f1ApplyLastLocation = function(p)
    if not isElement(p) or getElementData(p,"loggedIn") ~= true or isPedDead(p) then return end
    local id = f1id(p)
    if id < 1 then return end
    dbQuery(function(qh,player)
        if not isElement(player) then dbFree(qh); return end
        local rows = dbPoll(qh,0) or {}
        local row = rows[1]
        if row and tonumber(accSys:GetPlayerData(player,"pSpawn")) == 3 then
            setElementInterior(player,tonumber(row.interior) or 0)
            setElementDimension(player,tonumber(row.dimension) or 0)
            setElementPosition(player,tonumber(row.x),tonumber(row.y),tonumber(row.z))
            setPedRotation(player,tonumber(row.rotation) or 0)
        end
        dbFree(qh)
    end,{p},f1db(),"SELECT x,y,z,interior,dimension,rotation FROM f1_last_locations WHERE player_id=? LIMIT 1",id)
end

addEventHandler("onPlayerQuit",root,function() f1SaveLastLocation(source) end)
addEventHandler("onElementDataChange",root,function(key,oldValue)
    if getElementType(source) ~= "player" or key ~= "loggedIn" then return end
    if getElementData(source,"loggedIn") ~= true then return end
    local p = source
    setTimer(function() f1ApplyLastLocation(p) end,1800,1)
end)
addEventHandler("onResourceStart",resourceRoot,function()
    for _,p in ipairs(getElementsByType("player")) do
        if getElementData(p,"loggedIn") == true then
            setTimer(function() f1ApplyLastLocation(p) end,1800,1)
        end
    end
end)
addEventHandler("onPlayerWasted",root,function()
    local p = source
    local selected = tonumber(accSys:GetPlayerData(p,"pSpawn")) or 0
    setElementData(p,"f1SavedSpawnChoice",selected,false)
    accSys:SetPlayerData(p,"pSpawn",0)
end)
addEventHandler("onPlayerSpawn",root,function()
    local p = source
    local selected = getElementData(p,"f1SavedSpawnChoice")
    if selected ~= false and selected ~= nil then
        setElementData(p,"f1SavedSpawnChoice",false,false)
        setTimer(function()
            if isElement(p) and getElementData(p,"loggedIn") == true then
                accSys:SetPlayerData(p,"pSpawn",tonumber(selected) or 0)
            end
        end,1200,1)
    else
        -- Apply saved location after the spawn manager finishes its initial spawn.
        setTimer(function()
            if isElement(p) then f1ApplyLastLocation(p) end
        end,1800,1)
    end
end)

local function f1SendRewards(p)
 if not isElement(p) then return end
 local id=f1id(p); local level=tonumber(accSys:GetPlayerData(p,"pLevel")) or 1
 dbQuery(function(qh,player,current)
  if not isElement(player) then dbFree(qh); return end
  local found=dbPoll(qh,0) or {}; local claimed={}
  for _,r in ipairs(found) do claimed[tonumber(r.reward_level)]=true end
  local rows={}
  for _,r in ipairs(F1RewardConfig) do rows[#rows+1]={level=r.level,money=r.money,gold=r.gold,claimed=claimed[r.level] or false} end
  triggerClientEvent(player,"F1:receiveRewards",resourceRoot,current,rows); dbFree(qh)
 end,{p,level},f1db(),"SELECT reward_level FROM f1_level_reward_claims WHERE player_id=?",id)
end
addEvent("F1:requestRewards",true)
addEventHandler("F1:requestRewards",root,function() if client and isElement(client) then f1SendRewards(client) end end)
addEvent("F1:claimReward",true)
addEventHandler("F1:claimReward",root,function(wanted)
 local p=client; if not isElement(p) then return end
 local reward; for _,r in ipairs(F1RewardConfig) do if r.level==tonumber(wanted) then reward=r break end end
 if not reward then return end
 local id=f1id(p); local level=tonumber(accSys:GetPlayerData(p,"pLevel")) or 1
 if level<reward.level then return end
 dbQuery(function(qh,player,r,pid)
  if not isElement(player) then dbFree(qh); return end
  local rows=dbPoll(qh,0) or {}
  if #rows>0 then exports["[4L]Notification"]:addNotification(player,"In reward ghablan daryaft shode ast.","error")
  else
   local ok=dbExec(f1db(),"INSERT IGNORE INTO f1_level_reward_claims (player_id,reward_level) VALUES (?,?)",pid,r.level)
   if ok then
    accSys:SetPlayerData(player,"pMoney",(tonumber(accSys:GetPlayerData(player,"pMoney")) or 0)+r.money)
    accSys:SetPlayerData(player,"pGold",(tonumber(accSys:GetPlayerData(player,"pGold")) or 0)+r.gold)
    exports["[4L]Notification"]:addNotification(player,"Level reward received: $"..r.money.." + "..r.gold.." Gold","success")
   end
  end
  f1SendRewards(player); dbFree(qh)
 end,{p,reward,id},f1db(),"SELECT reward_level FROM f1_level_reward_claims WHERE player_id=? AND reward_level=?",id,reward.level)
end)
addEvent("F1:requestReferrals",true)
addEventHandler("F1:requestReferrals",root,function()
 local p=client; if not isElement(p) then return end
 dbQuery(function(qh,player)
  if not isElement(player) then dbFree(qh); return end
  local rows=dbPoll(qh,0) or {}; local out={}
  for _,r in ipairs(rows) do out[#out+1]={id=tonumber(r.pID),name=tostring(r.pName or "Unknown"),level=tonumber(r.pLevel) or 1} end
  triggerClientEvent(player,"F1:receiveReferrals",resourceRoot,out); dbFree(qh)
 end,{p},f1db(),"SELECT a.pID,a.pName,a.pLevel FROM f1_referrals f INNER JOIN accounts a ON a.pID=f.referred_id WHERE f.referrer_id=? ORDER BY f.created_at DESC",f1id(p))
end)
addCommandHandler("ref",function(p,_,idText)
 if not isElement(p) or getElementData(p,"loggedIn")~=true then return end
 local ref=tonumber(idText); local own=f1id(p)
 if not ref or ref<1 or ref==own then exports["[4L]Notification"]:addNotification(p,"Usage: /ref [Player ID] - self referral is not allowed","error"); return end
 dbQuery(function(qh,player,refID,ownID)
  if not isElement(player) then dbFree(qh); return end
  local exists=dbPoll(qh,0) or {}
  if #exists==0 then exports["[4L]Notification"]:addNotification(player,"Referral ID not found.","error"); dbFree(qh); return end
  dbQuery(function(ch,p2,rid,oid)
   if not isElement(p2) then dbFree(ch); return end
   local linked=dbPoll(ch,0) or {}
   if #linked>0 then exports["[4L]Notification"]:addNotification(p2,"You have already linked a referral ID.","error")
   else dbExec(f1db(),"INSERT IGNORE INTO f1_referrals (referred_id,referrer_id) VALUES (?,?)",oid,rid); exports["[4L]Notification"]:addNotification(p2,"Referral linked successfully.","success") end
   dbFree(ch)
  end,{player,refID,ownID},f1db(),"SELECT referred_id FROM f1_referrals WHERE referred_id=?",ownID)
  dbFree(qh)
 end,{p,ref,own},f1db(),"SELECT pID FROM accounts WHERE pID=? LIMIT 1",ref)
end)
