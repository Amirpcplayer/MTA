adminSys = exports["[4L]Staff"]
notfSys = exports["[4L]Notification"]
coreSys = exports["[4L]Core"]
miscSys = exports["[4L]Core"]
facSys = exports["[4L]Faction"]
tempElement = {}
addEvent("onPlayerLoggedIn",true)

-- Tables
Database = {"localhost","root","","mysv",80}
MultiAccountSerials = {}
AccountsTable = {}
loggedIn = {}
loginSpamTimer = {}
playerID = {}
playerName = {}
wrongpass = {}
spamkick = {}

-- Defines
joinAllowed = false

addEventHandler("onResourceStart",resourceRoot,function(defaultResource)
	if defaultResource == getThisResource() then
		Connection = dbConnect("mysql", "dbname=" .. Database[4] .. ";host=" .. Database[1], Database[2], Database[3])
		if Connection then
			joinAllowed = true
			print("(( Database Connect Shod ))")
		else
			joinAllowed = false
			cancelEvent(true,"<< Database Can Not Connect >>")
		end
	end
end)

addEventHandler("onPlayerConnect",getRootElement(),function()
	if joinAllowed == false then
		cancelEvent(true,"Server is Loading!")
	end
end)


function getMySQLC()
	if Connection then
		return Connection
	end
end


function OnPlayerLogin(thePlayer,username, password, checkbox)
	if not loginSpamTimer[thePlayer] then
		if #username >= 1 then
			if #password >= 1 then
				dbQuery(onLoginStepTwo, {username, password, checkbox, thePlayer}, getMySQLC(), "SELECT * FROM `accounts` WHERE `pName` = ? LIMIT 1", username)
				loginSpamTimer[thePlayer] = setTimer(function(thePlayer)
					loginSpamTimer[thePlayer] = nil
				end,2000,1,thePlayer)
			else
				notfSys:addNotification(thePlayer,"Lotfan Password Ra Vared Konid","info")
			end
		else
			notfSys:addNotification(thePlayer,"Lotfan Username Ra Vared Konid","info")
		end
	end
end
addEvent("accounts:onLogin",true)
addEventHandler("accounts:onLogin",getRootElement(),OnPlayerLogin)


function isValidMail( mail )
    assert( type( mail ) == "string", "Bad argument @ isValidMail [string expected, got " .. tostring( mail ) .. "]" )
    return mail:match( "[A-Za-z0-9%.%%%+%-]+@[A-Za-z0-9%.%%%+%-]+%.%w%w%w?%w?" ) ~= nil
end

function OnPlayerRegister(thePlayer,username, password, email)
	if not string.find(string.lower(username)," ") then
		if #username >= 1 then
			if #password >= 1 and not string.find(string.lower(password)," ") then
				if #email >= 1 and isValidMail(email) then
					if not IsMultiMail(email) then
						if IsMultiAccount(getPlayerSerial(thePlayer)) then
							if MultiAccountSerials[getPlayerSerial(thePlayer)] then
								dbQuery(function (qh)
									local res = dbPoll(qh, 0)
									if type(res[1]) ~= "nil" then
										exports["[4L]Notification"]:addNotification(thePlayer, "In Account Dar Server Vojood Darad" , 'error')
										return
									else
										local RegQuery = dbQuery( getMySQLC(), "INSERT INTO `accounts` SET `pName` = ?, `pPassword` = ?, `pEmail` = ?, `pSkin` = ?, `pRegisterDate` = NOW(), `pLevel` = ?, `pSpawn` = ?, `pSerial` = ?, `pTemp` = ?, `pMoney` = ? ",username,password,email,309,1,1,getPlayerSerial(thePlayer),0,50000 )
										dbFree(RegQuery)
										notfSys:addNotification(thePlayer,"Accounte Shoma Sakhte Shod!","success")
									end
								end, getMySQLC(), "SELECT `pID` FROM `accounts` WHERE `pName`=?", username)
							else
								exports["[4L]Notification"]:addNotification(thePlayer, "Bishtar Az 1 Account Nemitavanid Besazid!" , 'error')
							end
						else
							dbQuery(function (qh)
								local res = dbPoll(qh, 0)
								if type(res[1]) ~= "nil" then
									exports["[4L]Notification"]:addNotification(thePlayer, "In Account Dar Server Vojood Darad" , 'error')
									return
								else
									local RegQuery = dbQuery( getMySQLC(), "INSERT INTO `accounts` SET `pName` = ?, `pPassword` = ?, `pEmail` = ?, `pSkin` = ?, `pRegisterDate` = NOW(), `pLevel` = ?, `pSpawn` = ?, `pSerial` = ?, `pTemp` = ?, `pMoney` = ? ",username,password,email,309,1,1,getPlayerSerial(thePlayer),0,50000 )
									dbFree(RegQuery)
									notfSys:addNotification(thePlayer,"Account Shoma Ba Movafaghiat Sakhte Shod!","success")
								end
							end, getMySQLC(), "SELECT `pID` FROM `accounts` WHERE `pName`=?", username)
						end
					else
						notfSys:addNotification(thePlayer,"In Email Az Ghabl Dar Server Vojood Darad!","success")
					end
				else
					exports["[4L]Notification"]:addNotification(client, "Lotfan Email Khod Ra Vared Konid!" , 'error')
				end
			else
				exports["[4L]Notification"]:addNotification(client, "Lotfan Yek Passworde Sahih Vared Konid" , 'error')
			end
		else
			exports["[4L]Notification"]:addNotification(client, "Username Ra Vared Konid" , 'error')
		end
	else
		exports["[4L]Notification"]:addNotification(client, "Lotfan Yek Username Sahih Vared Konid" , 'error')
	end
end
addEvent("accounts:onRegister",true)
addEventHandler("accounts:onRegister",getRootElement(),OnPlayerRegister)


function IsMultiName(Name)
	for index,allplayers in ipairs(getElementsByType("player")) do
		if string.lower(Name) == string.lower(getPlayerName(allplayers)) then
			return true
		end
	end
	return false
end

function IsAccountSerialLocked(AccountName)
	local CheckSerialQuery = dbQuery(getMySQLC(), "SELECT * FROM accounts;")
	local result, numrows = dbPoll(CheckSerialQuery, 500)
	if (result and numrows > 0) then
		for index, row in pairs(result) do
			if string.lower(row["pName"]) == string.lower(AccountName) then
				if tonumber(row["pSerialLock"]) == 1 then
					return true
				end
			end
		end
	end
	dbFree(CheckSerialQuery)
	return false
end


function IsMultiMail(Mail)
	local CheckSerialQuery = dbQuery(getMySQLC(), "SELECT * FROM accounts;")
	local result, numrows = dbPoll(CheckSerialQuery, 500)
	if (result and numrows > 0) then
		for index, row in pairs(result) do
			if string.lower(row["pEmail"]) == string.lower(Mail) then
				return true
			end
		end
	end
	dbFree(CheckSerialQuery)
	return false
end

function getAccountSerialFromName(AccountName)
	local CheckSerialQuery = dbQuery(getMySQLC(), "SELECT * FROM accounts;")
	local result, numrows = dbPoll(CheckSerialQuery, 500)
	if (result and numrows > 0) then
		for index, row in pairs(result) do
			if string.lower(row["pName"]) == string.lower(AccountName) then
				return row["pSerial"]
			end
		end
	end
	dbFree(CheckSerialQuery)
	return false
end


function IsMultiAccount(DefinedSerial)
	local CheckSerialQuery = dbQuery(getMySQLC(), "SELECT * FROM accounts;")
	local result, numrows = dbPoll(CheckSerialQuery, 500)
	if (result and numrows > 0) then
		for index, row in pairs(result) do
			if string.lower(row["pSerial"]) == string.lower(DefinedSerial) then
				return true
			end
		end
	end
	dbFree(CheckSerialQuery)
	return false
end


function onLoginStepTwo(qh,Username,Password,Checkbox,thePlayer)
	local res = dbPoll(qh, 0)
	if type(res[1]) ~= "nil" then
		if not IsMultiName(Username) then
			if IsAccountSerialLocked(Username) then
				if getAccountSerialFromName(Username) == getPlayerSerial(thePlayer) then
					onLoginStepThree(res,Username,Password,Checkbox,thePlayer)
				else
					notfSys:addNotification(thePlayer,"In Account Serial Lock Shode va Seriale Shoma Ba Account Motabeghat Nadarad","error")
				end
			else
				onLoginStepThree(res,Username,Password,Checkbox,thePlayer)
			end
		else
			notfSys:addNotification(thePlayer,"In Account Online Mibashad","error")
		end
	else
		notfSys:addNotification(thePlayer,"In Account Dar Server Vojood Nadarad!","error")
	end
end

function onLoginStepThree(res,user,pass,checkbox,thePlayer)
	if pass == res[1]["pPassword"] then
		if not getElementData(thePlayer,"loggedIn") then
			local dbName = res[1]["pName"]
			local NameCheck = tostring(res[1]["pName"])
			local ID = tonumber(res[1]["pID"])
			setPlayerName(thePlayer, dbName)
			setPlayerNametagText(thePlayer,""..getPlayerName(thePlayer).. "("..getElementData(thePlayer,"ID")..")")
			playerID[thePlayer] = tonumber(ID)
			playerName[thePlayer] = tostring(NameCheck)
			AccountsTable[tonumber(ID)] = {}
			for column, value in pairs(res[1]) do
				AccountsTable[tonumber(ID)][column] = value
			end
			
			local isPlayerAnAdmin = nil
			local account = getAccount ( dbName, pass )
			if ( account ~= false ) then 
				logIn ( thePlayer, account, pass )
				local clientAccountName = getAccountName( getPlayerAccount( thePlayer ) )
				if not isObjectInACLGroup ( "user." .. clientAccountName, aclGetGroup ( "Admin" ) ) then
					logOut(thePlayer)
				end
			end
			loggedIn[thePlayer] = true
			AccountsTable[tonumber(ID)]["Player"] = thePlayer
			setPlayerWantedLevel(thePlayer, AccountsTable[tonumber(ID)]["pWanted"])
			setPlayerMoney(thePlayer, AccountsTable[tonumber(ID)]["pMoney"])
			setPedStat (thePlayer, 78, tonumber(res[1]["pSkill31"]))
			setPedStat (thePlayer, 77, tonumber(res[1]["pSkill30"]))
			setPedStat (thePlayer, 71, tonumber(res[1]["pSkill24"]))
			setPedStat (thePlayer, 72, tonumber(res[1]["pSkill25"]))
			--setPedStat (thePlayer, 74, tonumber(res[1]["pSpasSkill"]))
			setPedStat (thePlayer, 69, tonumber(res[1]["pSkill22"]))
			--setPedStat (thePlayer, 70, tonumber(res[1]["pSpistolSkill"]))
			setPedStat (thePlayer, 79, tonumber(res[1]["pSkill33"]))
			setPedStat (thePlayer, 73, tonumber(res[1]["pSkill26"]))
			setPedStat (thePlayer, 75, tonumber(res[1]["pSkill32"]))
			setPedStat (thePlayer, 76, tonumber(res[1]["pSkill29"]))
			
			-- Spawning
			setElementData(thePlayer, "levelPlayer", tonumber(AccountsTable[tonumber(ID)]["pLevel"])) 
			dbExec(getMySQLC(), "UPDATE `accounts` SET `pLastLogin` = NOW(), `pIp` = ? WHERE `pName` = ?", getPlayerIP(thePlayer), dbName)
			
			triggerClientEvent(thePlayer, "onClientPlayerLoginX", resourceRoot)
			if checkbox and checkbox == "1" then
				triggerClientEvent(thePlayer,"useLoginFile",resourceRoot,"set",user,pass)
			else
				triggerClientEvent(thePlayer,"useLoginFile",resourceRoot,"remove",user,pass)
			end
			
			setElementData(thePlayer,"loggedIn",true)
			
			for i=1,20 do
				outputChatBox(" ",thePlayer)
			end

			if tonumber(GetPlayerData(thePlayer,"pInfo")) >= 1 then
				if tonumber(GetPlayerData(thePlayer,"pAdmin")) >= 1 then 
					outputChatBox("#8068c1** Admin #ffffff(( "..getPlayerName(thePlayer).." ))#00ff00 , Be Game Server MySv - Staff Khosh Omadi! **",thePlayer,255,255,255,true)
				elseif tonumber(GetPlayerData(thePlayer,"pHelper")) >= 1 then
					outputChatBox("##0a7761** Helper #ffffff(( "..getPlayerName(thePlayer).." ))#00ff00 , Be Game Server MySv - Staff Khosh Omadi! **",thePlayer,255,255,255,true)
				else
					outputChatBox("#ff0000** Playere Aziz #ffffff(( "..getPlayerName(thePlayer).." ))#00ff00 , Be Game Server MySv - Staff Khosh Omadi! **",thePlayer,255,255,255,true)
				end
				local Hour = getRealTime().hour
				if Hour >= 6 and Hour <= 18 then
					outputChatBox("#00ff00** Roze Khobi Dashte Bashid! **",thePlayer,255,255,255,true)
				else
					outputChatBox("#00ff00** Shabe Khobi Dashte Bashid! **",thePlayer,255,255,255,true)
				end
				if tonumber(GetPlayerData(thePlayer, "pColorDays")) <= 0 then
		            SetPlayerData(thePlayer, "pColor", "#FFFFFF")
	           end
				
			else
				fadeCamera(thePlayer,false,1.00)
				exports["[4L]Register"]:OpenRegisterMenu(thePlayer)
				exports["[4L]Notification"]:addNotification(thePlayer,"Lotfan Etela'ate Khod ra Vared Konid!","info")
			end
			
			CheckInventory(thePlayer)
			triggerEvent("onPlayerLoggedIn",thePlayer,thePlayer)
			
			exports["[4L]Core"]:SpawnThatPlayer(thePlayer)
			
			tempElement[thePlayer] = createColSphere( Vector3(getElementPosition(thePlayer)), 20)
			attachElements(tempElement[thePlayer],thePlayer)
			setElementData(thePlayer,"chatCol",tempElement[thePlayer])
			
			triggerClientEvent("showWelcomeScreen",thePlayer)
		end
	else
		if not spamkick[thePlayer] then
			wrongpass[thePlayer] = wrongpass[thePlayer] + 1
			
			
			notfSys:addNotification(thePlayer,"Passworde Eshtebah, Ekhtar: "..wrongpass[thePlayer].."/5","error")
			
			if wrongpass[thePlayer] >= 5 then
				kickPlayer(thePlayer,"Tanya","Vared Kardane Passworde Eshtebah Bish Az Hade Mojaz (5/5)")
			end
			
			spamkick[thePlayer] = setTimer(function(thePlayer)
				spamkick[thePlayer] = nil
			end,1000,1,thePlayer)
		end
	end
end


function SetPlayerDataOffline(IDPlayer,data,value)
	local data = tostring(data)
	local myQH = dbQuery(accSys:getMySQLC(), "UPDATE `accounts` SET `"..data.."` = '"..value.."' WHERE `pID` = '"..IDPlayer.."'")
	if myQH then
		dbFree(myQH)
		return true
	else
		return false
	end
	return false
end

function GetPlayerDataOffline(pID,data)
	local data = tostring(data)
	local CheckQuery = dbQuery(accSys:getMySQLC(), "SELECT * FROM accounts;" )
	local result, numrows = dbPoll(CheckQuery, 500)
	if (result and numrows > 0) then
		for index, row in pairs(result) do
			if tonumber(row["pID"]) == tonumber(pID) then
				if row[data] then
					return row[data]
				end
			end
		end
	end
	dbFree(CheckQuery)
	return false
end

function GetPlayerData(Player,Data)
	if Player and isElement(Player) and getElementType(Player) == "player" then
		if getElementData(Player,"loggedIn") == true then
			local tempID = tonumber(playerID[Player])
			if AccountsTable[tempID] then
				if AccountsTable[tempID][Data] then
					return AccountsTable[tempID][Data]
				end
			end
		end
	end
	return false
end

function SetPlayerData(Player,Data,Value)
	if getElementData(Player,"loggedIn") == true then
		local tempID = tonumber(playerID[Player])
		if AccountsTable[tempID][Data] then
			AccountsTable[tempID][Data] = Value
			dbExec(getMySQLC(),"UPDATE `accounts` SET `"..Data.."` = '"..Value.."' WHERE `pID` = '"..tonumber(AccountsTable[tempID]["pID"]).."'")
			return true
		end
	end
	return false
end

-- Guest System

LastID = 5

function changeNickIsNotAllowed(o,nnn)
	if nnn then
		exports["[4L]Log"]:newLog("Player "..getPlayerName(source).." Attempted To Change Nickname (Serial: "..getPlayerSerial(source)..") (Nick: "..nnn..")","change_nick")
	end
	cancelEvent()
end
addEventHandler("onPlayerChangeNick",getRootElement(),changeNickIsNotAllowed)

local ids = {}

addEventHandler("onPlayerJoin", root, function()
	SyncGuestForPlayer(source)
	--[[for i=1,50 do
		outputChatBox(" ",source)
	end]]
	--triggerClientEvent ( source, "SteSheSkillGunHa2", source )
	exports["[4L]Notification"]:addNotification(source,"Welcome To MySv iAmirMM - MTA !","info")
	outputChatBox("Welcome To MySv iAmirMM : Iranian RPG Server",source,255,255,255)
	outputChatBox("#5c071aLoading Game, Please Wait ...",source,255,255,255,true) 
	
	wrongpass[source] = 0
end)

function SyncGuestForPlayer(player)
	for i=1,10000 do 
        if not ids[i] then 
			ids[i] = player
            setPlayerName(player,"4LMPlayer-"..i.."")
			setElementData(player, "levelPlayer", "N/A")
            break 
        end
    end 
end
-- Functions


quittimer = {}

addEventHandler("onPlayerQuit",getRootElement(),function(quitType)
	if getElementData(source,"loggedIn") == true then
		if tonumber(GetPlayerData(source,"pJail")) >= 1 then
			local jailtime = getElementData(source,"jtime")
			if jailtime and tonumber(jailtime) then
				SetPlayerData(source,"pJailTime",tonumber(jailtime))
			end
		end
	end
	
	if getElementData(source,"loggedIn") == true then
		for index,allveh in ipairs(getElementsByType("vehicle")) do
			if getElementData(allveh,"owner") and tonumber(getElementData(allveh,"owner")) == tonumber(GetPlayerData(source,"pID")) then
				destroyElement(allveh)
			end
		end
		
		quittimer[tonumber(GetPlayerData(source,"pID"))] = setTimer(function(referralID)
			for index,ppl in ipairs(getElementsByType("player")) do
				if playerID[ppl] and tonumber(playerID[ppl]) == tonumber(referralID) then
					kickPlayer(ppl,"Account-Defender","Lotfan Dobare Vared Shavid!")
				end
			end
			if AccountsTable[tonumber(referralID)] then
				AccountsTable[tonumber(referralID)] = nil
			end
			
			-- outputServerLog("Accounte "..referralID.." Nil Shod!")
		end,3000,1,tonumber(GetPlayerData(source,"pID")))
	end
end)


function CheckInventory(thePlayer)
	local InventoryQuery = dbQuery(getMySQLC(), "SELECT * FROM inventory;")
	local result, numrows = dbPoll(InventoryQuery, 500)
	if (result and numrows > 0) then
		for index, row in pairs(result) do
			if tonumber(row["InvOwner"]) == tonumber(GetPlayerData(thePlayer,"pID")) then
				dbFree(InventoryQuery)
				return true
			end
		end
	end
	dbFree(InventoryQuery)
	local InventoryCreation = dbQuery(getMySQLC(), "INSERT INTO `inventory` SET `InvOwner` = ?", GetPlayerData(thePlayer,"pID"))
	dbFree(InventoryCreation)
end

capsultimer = {}
bandagetimer = {}
approvaltimer = {}
repairtimer = {}
refilltimer = {}
--[[
addCommandHandler("capsul",function(thePlayer,cmd,target)
	if tonumber(GetPlayerData(thePlayer,"pFaction")) == 5 and tonumber(GetPlayerData(thePlayer,"pFactionRank")) >= 2 then
		if target then
			local taraf = miscSys:findPlayer(thePlayer,target)
			if taraf then
				local FreeSlot = exports["[4L]Inventory"]:GetPlayerFreeSlot(taraf,29)
				if FreeSlot >= 1 then
					if not capsultimer[tonumber(GetPlayerData(thePlayer,"pID"))] then
						exports["[4L]Inventory"]:GivePlayerItem(taraf,29,1,FreeSlot)
						outputChatBox("#00FF00Shoma 1 Adad Iteme Capsul Be "..getPlayerName(taraf).." Dadid!",thePlayer)
						outputChatBox("#00FF00Shoma 1 Adad Iteme Capsul Az "..getPlayerName(taraf).." Daryaft Kardid!",taraf)
						
					
						capsultimer[tonumber(GetPlayerData(thePlayer,"pID"))] = setTimer(function(Ref)
							capsultimer[Ref] = nil
						end,7500000,1,tonumber(GetPlayerData(thePlayer,"pID")))
					else
						outputChatBox("#FF0000[Error]:#FFFFFF Shoma Be Tazegi Capsul Dadid, Saboor Bashid!",thePlayer)
					end
				else
					outputChatBox("#FF0000In Player Fazaye Kafi Dar Inventory(F2) Nadare!",thePlayer)
				end
			end
		else
			outputChatBox("#cdcdcdSyntax: /capsul <PartOfName/ID>",thePlayer)
		end
	else
		outputChatBox("#FF0000Shoma Nemitooni Az In Cmd Estefade Koni!",thePlayer)
	end
end,false,false)

addCommandHandler("bandage",function(thePlayer,cmd,target)
	if tonumber(GetPlayerData(thePlayer,"pFaction")) == 4 and tonumber(GetPlayerData(thePlayer,"pFactionRank")) >= 1 then
		if target then
			local taraf = miscSys:findPlayer(thePlayer,target)
			if taraf then
				local FreeSlot = exports["[4L]Inventory"]:GetPlayerFreeSlot(taraf,1)
				if FreeSlot >= 1 then
					if not bandagetimer[tonumber(GetPlayerData(thePlayer,"pID"))] then
						exports["[4L]Inventory"]:GivePlayerItem(taraf,1,1,FreeSlot)
						outputChatBox("#00FF00Shoma 1 Adad Iteme Bandage Be "..getPlayerName(taraf).." Dadid!",thePlayer,255,255,255,true)
						outputChatBox("#00FF00Shoma 1 Adad Iteme Bandage Az "..getPlayerName(taraf).." Daryaft Kardid!",taraf,255,255,255,true)
						
					
						bandagetimer[tonumber(GetPlayerData(thePlayer,"pID"))] = setTimer(function(Ref)
							bandagetimer[Ref] = nil
						end,3600000,1,tonumber(GetPlayerData(thePlayer,"pID")))
					else
						outputChatBox("#FF0000[Error]:#FFFFFF Shoma Be Tazegi Bandage Dadid, Saboor Bashid!",thePlayer,255,255,255,true)
					end
				else
					outputChatBox("#FF0000In Player Fazaye Kafi Dar Inventory(F2) Nadare!",thePlayer,255,255,255,true)
				end
			end
		else
			outputChatBox("#cdcdcdSyntax: /Bandage <PartOfName/ID>",thePlayer,255,255,255,true)
		end
	else
		outputChatBox("#FF0000Shoma Nemitooni Az In Cmd Estefade Koni!",thePlayer,255,255,255,true)
	end
end,false,false)

addCommandHandler("approval",function(thePlayer,cmd,target)
	if tonumber(GetPlayerData(thePlayer,"pFaction")) == 3 and tonumber(GetPlayerData(thePlayer,"pFactionRank")) >= 3 then
		if target then
			local taraf = miscSys:findPlayer(thePlayer,target)
			if taraf then
				local FreeSlot = exports["[4L]Inventory"]:GetPlayerFreeSlot(taraf,8)
				if FreeSlot >= 1 then
					if not approvaltimer[tonumber(GetPlayerData(thePlayer,"pID"))] then
						exports["[4L]Inventory"]:GivePlayerItem(taraf,8,1,FreeSlot)
						outputChatBox("#00FF00Shoma 1 Adad Iteme Approval Be "..getPlayerName(taraf).." Dadid!",thePlayer,255,255,255,true)
						outputChatBox("#00FF00Shoma 1 Adad Iteme Approval Az "..getPlayerName(taraf).." Daryaft Kardid!",taraf,255,255,255,true)
						
					
						approvaltimer[tonumber(GetPlayerData(thePlayer,"pID"))] = setTimer(function(Ref)
							approvaltimer[Ref] = nil
						end,18300000,1,tonumber(GetPlayerData(thePlayer,"pID")))
					else
						outputChatBox("#FF0000[Error]:#FFFFFF Shoma Be Tazegi approval Dadid, Saboor Bashid!",thePlayer,255,255,255,true)
					end
				else
					outputChatBox("#FF0000In Player Fazaye Kafi Dar Inventory(F2) Nadare!",thePlayer,255,255,255,true)
				end
			end
		else
			outputChatBox("#cdcdcdSyntax: /approval <PartOfName/ID>",thePlayer,thePlayer,255,255,255,true)
		end
	else
		outputChatBox("#FF0000Shoma Nemitooni Az In Cmd Estefade Koni!",thePlayer,thePlayer,255,255,255,true)
	end
end,false,false)

addCommandHandler("refill",function(thePlayer,cmd,target)
	if tonumber(GetPlayerData(thePlayer,"pFaction")) == 11 and tonumber(GetPlayerData(thePlayer,"pFactionRank")) >= 1 then
		if target then
			local taraf = miscSys:findPlayer(thePlayer,target)
			if taraf then
				local FreeSlot = exports["[4L]Inventory"]:GetPlayerFreeSlot(taraf,6)
				if FreeSlot >= 1 then
					if not refilltimer[tonumber(GetPlayerData(thePlayer,"pID"))] then
						exports["[4L]Inventory"]:GivePlayerItem(taraf,6,1,FreeSlot)
						outputChatBox("#00FF00Shoma 1 Adad Iteme Refill Kit Be "..getPlayerName(taraf).." Dadid!",thePlayer)
						outputChatBox("#00FF00Shoma 1 Adad Iteme Refill Kit Az "..getPlayerName(taraf).." Daryaft Kardid!",taraf)
						
					
						refilltimer[tonumber(GetPlayerData(thePlayer,"pID"))] = setTimer(function(Ref)
							refilltimer[Ref] = nil
						end,18300000,1,tonumber(GetPlayerData(thePlayer,"pID")))
					else
						outputChatBox("#FF0000[Error]:#FFFFFF Shoma Be Tazegi Refill Kit Dadid, Saboor Bashid!",thePlayer,255,255,255,true)
					end
				else
					outputChatBox("#FF0000In Player Fazaye Kafi Dar Inventory(F2) Nadare!",thePlayer,255,255,255,true)
				end
			end
		else
			outputChatBox("#cdcdcdSyntax: /refill <PartOfName/ID>",thePlayer,255,255,255,true)
		end
	else
		outputChatBox("#FF0000Shoma Nemitooni Az In Cmd Estefade Koni!",thePlayer,255,255,255,true)
	end
end,false,false)

addCommandHandler("repair",function(thePlayer,cmd,target)
	if tonumber(GetPlayerData(thePlayer,"pFaction")) == 11 and tonumber(GetPlayerData(thePlayer,"pFactionRank")) >= 2 then
		if target then
			local taraf = miscSys:findPlayer(thePlayer,target)
			if taraf then
				local FreeSlot = exports["[4L]Inventory"]:GetPlayerFreeSlot(taraf,16)
				if FreeSlot >= 1 then
					if not repairtimer[tonumber(GetPlayerData(thePlayer,"pID"))] then
						exports["[4L]Inventory"]:GivePlayerItem(taraf,16,1,FreeSlot)
						outputChatBox("#00FF00Shoma 1 Adad Iteme Repair Kit Be "..getPlayerName(taraf).." Dadid!",thePlayer,255,255,255,true)
						outputChatBox("#00FF00Shoma 1 Adad Iteme Repair Kit Az "..getPlayerName(taraf).." Daryaft Kardid!",taraf,255,255,255,true)
						
					
						repairtimer[tonumber(GetPlayerData(thePlayer,"pID"))] = setTimer(function(Ref)
							repairtimer[Ref] = nil
						end,3600000,1,tonumber(GetPlayerData(thePlayer,"pID")))
					else
						outputChatBox("#FF0000[Error]:#FFFFFF Shoma Be Tazegi Repair Kit Dadid, Saboor Bashid!",thePlayer,255,255,255,true)
					end
				else
					outputChatBox("#FF0000In Player Fazaye Kafi Dar Inventory(F2) Nadare!",thePlayer,255,255,255,true)
				end
			end
		else
			outputChatBox("#cdcdcdSyntax: /repair <PartOfName/ID>",thePlayer,255,255,255,true)
		end
	else
		outputChatBox("#FF0000Shoma Nemitooni Az In Cmd Estefade Koni!",thePlayer,255,255,255,true)
	end
end,false,false)
--]]