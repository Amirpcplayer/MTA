---------- Staff ----------
---------- Thunderking Always Is Here ----------
accSys = exports["[4L]Accounts"]
adminSys = exports["[4L]Staff"]
miscSys = exports["[4L]Core"]
notfSys = exports["[4L]Notification"]


-- Defines ...

HelperThemeHex = "#75DEAB"
HelperVehicleLimit = 1
Red = "#FC3600"


-- Tables

helperBackLocations = {}
myHelpID = {}
helps = {}
myConversation = {}
helperDuty = {}
helperVeh = {}
IsHelperVeh = {}
vehOwner = {}
destroyTimer = {}
spawnTimer = {}
dvTimer = {}
dutyTimer = {}


helperRanks = {}
helperRanks[1] = "Beta Helper"
helperRanks[2] = "Helper"
helperRanks[3] = "Head Helper"


-- Functions

function RegisterCommand(Command,Function)
	addCommandHandler(Command,Function,false,false)
end

function sendHelperWarn(Message)
	for index,allpl in ipairs(getElementsByType("player")) do
		if ( getElementData(allpl,"loggedIn") ) then
			if ( getElementData(allpl,"loggedIn") == true ) then
				if ( tonumber(accSys:GetPlayerData(allpl,"pHelper")) >= 1 ) then
					sendPlayerMessage("#FF0000[Helper-Warn]:#FFFFFF "..Message.."",allpl)
				end
			end 
		end
	end
end

-- Events

addEvent("helper:SubmitHelpme",true)
addEvent("helper:RequestShowHelperPanel",true)
addEvent("helper:toggleDuty",true)
addEvent("helper:acceptHelp",true)

-- Scripting

RegisterCommand("helpme",function(thePlayer,cmd)
	if tonumber(accSys:GetPlayerData(thePlayer,"pHelper")) == 0 then
	if myHelpID[thePlayer] then
		sendPlayerMessage(""..Red.."[Error]#FFFFFF Shoma Yek Help Me Sabt Karde Id!",thePlayer)
	else
		triggerClientEvent("helper:showHelpmePanel",thePlayer,thePlayer)
	end
	else
		sendPlayerMessage("#FF0000[Error]:#FFFFFF Helper Ha Nemitavand Helpme Bedahand!",thePlayer)
	end
end)


addEventHandler("helper:SubmitHelpme",getRootElement(),function(thePlayer,HelpText)
	if myHelpID[thePlayer] then
		sendPlayerMessage(""..Red.."[Error]#FFFFFF Shoma Yek Darkhaste Komak Sabt Karde Boodid!",thePlayer)
		triggerClientEvent("helper:hideHelpmePanel",thePlayer,thePlayer)
	else
		for i=1,500 do
			if not helps[i] then
				helps[i] = {i,thePlayer,HelpText,false}
				triggerClientEvent("helper:playSubmit",thePlayer,thePlayer)
				triggerClientEvent("helper:hideHelpmePanel",thePlayer,thePlayer)
				myHelpID[thePlayer] = i
				sendPlayerMessage(""..HelperThemeHex.."[Helpme#"..i.."]:#FFFFFF Darkhaste Helpe Shoma Sabt Shod!",thePlayer)
				
				sendHelperWarn("Helpme Jadid Ersal Shode Az "..getPlayerName(thePlayer).."")
				return
			end
		end
	end
end)

addEventHandler("onPlayerQuit",getRootElement(),function(quitType)
	if myHelpID[source] then
		local id = tonumber(myHelpID[source])
		if helps[id] then
			if myConversation[source] then
				myConversation[source] = nil
			end
			if helps[id][4] then
				if myConversation[helps[id][4]] then
					sendPlayerMessage(""..HelperThemeHex.."[Helper]:#FFFFFF Taraf Az Server Raft Va Conversation Baste Shod!",helps[id][4])
					myConversation[helps[id][4]] = nil
				end
			end
			helps[id] = nil
			myHelpID[source] = nil
		end
	end
end)

addEventHandler("helper:RequestShowHelperPanel",getRootElement(),function(thePlayer)
	if getElementData(thePlayer,"loggedIn") and getElementData(thePlayer,"loggedIn") == true then
		local HelperLevel = tonumber(accSys:GetPlayerData(thePlayer,"pHelper"))
		if HelperLevel >= 1 then
			triggerClientEvent("helper:ShowHelperPanel",thePlayer,thePlayer,helperRanks[HelperLevel])
			for i=1,500 do
				if helps[i] then
					triggerClientEvent("helper:AddHelpOnHelpsGridList",thePlayer,thePlayer,i,getPlayerName(helps[i][2]),helps[i][3])
				end
			end
			
			for index,allpl in ipairs(getElementsByType("player")) do
				if getElementData(allpl,"loggedIn") == true then
					if tonumber(accSys:GetPlayerData(allpl,"pHelper")) >= 1 then
						triggerClientEvent("helper:AddHelperOnList",thePlayer,thePlayer,getElementData(allpl,"ID"),getPlayerName(allpl),helperRanks[tonumber(accSys:GetPlayerData(allpl,"pHelper"))])
					end
				end
			end
		end
	end
end)



RegisterCommand("makehelper",function(thePlayer,cmd,target,Rank)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 9 or accSys:GetPlayerData(thePlayer,"pHelper") >= 3 then 
	if target and tonumber(Rank) then
		local HelperRank = tonumber(Rank)
		local taraf = miscSys:findPlayer(thePlayer,target)
		if taraf then
			if HelperRank >= 1 and HelperRank <= 3 then
				local RankName = helperRanks[HelperRank]
				sendPlayerMessage("#00ff00Shoma #ffffff"..getPlayerName(taraf).."#00ff00 ro Be Ranke #ffffff"..RankName.."#00ff00 Promote Kardid!",thePlayer,255,255,255,true)
				sendPlayerMessage("#00ff00Shoma Tavasote #ffffff"..getPlayerName(thePlayer).."#00ff00 Be Ranke #ffffff"..RankName.."#00ff00 Promote Shodid!",taraf,255,255,255,true)
				accSys:SetPlayerData(taraf,"pHelper",HelperRank)
			elseif HelperRank == 0 then
				sendPlayerMessage("#00ff00Shoma #FFFFFF"..getPlayerName(taraf).."#00ff00 ro Az Team Helperi #ff0000Demote#00ff00 Kardid!",thePlayer,255,255,255,true)
				sendPlayerMessage("#00ff00Shoma Tavasote #ffffff"..getPlayerName(thePlayer).."#00ff00 Az Teame Helperi #ff0000Demote#00FF00 Shodid!",taraf,255,255,255,true)
				accSys:SetPlayerData(taraf,"pHelper",0)
			else
				sendPlayerMessage("#ff0000[Error]:#ffffffID Haye mojaz: Az 1 Ta 3",thePlayer,255,255,255,true)
			end
		end
	else
		sendPlayerMessage("Synatx: /"..cmd.." <Partofname/ID> <Rank-ID>",thePlayer,205,205,205,true)
	end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end,false,false)

addEventHandler("helper:toggleDuty",getRootElement(),function(thePlayer)
	if ( getElementData(thePlayer,"loggedIn") ) then
		if ( getElementData(thePlayer,"loggedIn") == true ) then
			if dutyTimer[thePlayer] then
				return
			end
			local helperLevel = tonumber(accSys:GetPlayerData(thePlayer,"pHelper"))
			dutyTimer[thePlayer] = setTimer(function(thePlayer)
				dutyTimer[thePlayer] = nil
			end,3000,1,thePlayer)
			if not helperDuty[thePlayer] then
				helperDuty[thePlayer] = true
				exports["[4L]Notification"]:addNotification(thePlayer,"Shoma On-Duty Shodi!","info")
				sendHelperWarn("#FFFFFF"..helperRanks[helperLevel].." "..HelperThemeHex..""..getPlayerName(thePlayer).."#ffffff #00ff00On-Duty#FFFFFF Shod!")
				triggerClientEvent("helper:sendLog",thePlayer,thePlayer,""..helperRanks[helperLevel].." "..getPlayerName(thePlayer).." On-Duty Shod!")
				setPlayerNametagColor(thePlayer,0,255,255)
				local Gender = accSys:GetPlayerData(thePlayer,"pGender")
				if Gender >= 2 then
					setElementModel(thePlayer,152)
				else
					setElementModel(thePlayer,177)
				end
			else
				helperDuty[thePlayer] = nil
				exports["[4L]Notification"]:addNotification(thePlayer,"Shoma Off-Duty Shodi!","info")
				sendHelperWarn("#FFFFFF"..helperRanks[helperLevel].." "..HelperThemeHex..""..getPlayerName(thePlayer).."#ffffff #FF0000Off-Duty#FFFFFF Shod!")
				triggerClientEvent("helper:sendLog",thePlayer,thePlayer,""..helperRanks[helperLevel].." "..getPlayerName(thePlayer).." Off-Duty Shod!")
				setPlayerNametagColor(thePlayer,false)
				local SkinReal = accSys:GetPlayerData(thePlayer,"pSkin")
				setElementModel(thePlayer,SkinReal)
			end
		end
	end
end)

addEventHandler("helper:acceptHelp",getRootElement(),function(thePlayer,HelpID)
	if myConversation[thePlayer] then
		return
	end
	if not helperDuty[thePlayer] then
		exports["[4L]Notification"]:addNotification(thePlayer,"Shoma Duty Nistid!","error")
		return
	end
	local ID = tonumber(HelpID)
	if helps[ID] then
		if helps[ID][4] == false then
			helps[ID][4] = thePlayer
			myConversation[thePlayer] = helps[ID][2]
			myConversation[helps[ID][2]] = thePlayer
			
			exports["[4L]Notification"]:addNotification(thePlayer,"Shoma Dar Hale Residegie Help-ID "..ID.." Hasti!","succes")
			
			sendHelperWarn("Help-ID "..ID.." Tavasote "..HelperThemeHex..""..getPlayerName(thePlayer).."#FFFFFF Darhale Barresi Ast!")
			sendPlayerMessage("#00FF00Darkhaste Helpe Shoma Tavasote #FFFFFF"..getPlayerName(thePlayer).."#00ff00 Dar Hale barresi Ast!",helps[ID][2])
			sendPlayerMessage("#00FF00Baraye Chat Ba Helper: #FFFFFF[/hr]",helps[ID][2])

			triggerClientEvent("helper:sendLog",thePlayer,thePlayer,"Report ID "..ID.." Tavasote "..getPlayerName(thePlayer).." Accept Shod!")
		else
			exports["[4L]Notification"]:addNotification(thePlayer,"In Helpme Tavasote "..getPlayerName(helps[ID][4]).." Darhale Barresi Ast!","error")
		end
	else
		triggerClientEvent("helper:clearHelps",thePlayer,thePlayer)
		for i=1,500 do
			if helps[i] then
				triggerClientEvent("helper:AddHelpOnHelpsGridList",thePlayer,thePlayer,i,getPlayerName(helps[i][2]),helps[i][3])
			end
		end
	end
end)


RegisterCommand("hr",function(thePlayer,cmd,...)
	if myConversation[thePlayer] then
		if ... then
			local Text = table.concat({...}," ")
			if accSys:GetPlayerData(thePlayer,"pHelper") >= 1 then
				sendPlayerMessage("#ffa700<[Helper] "..getPlayerName(thePlayer)..":#FFFFFF "..Text.."#ffa700>",myConversation[thePlayer])
				sendPlayerMessage("#ffa700<[You] "..getPlayerName(thePlayer)..":#FFFFFF "..Text.."#ffa700>",thePlayer)
			else
				sendPlayerMessage("#ffa700<[Player] "..getPlayerName(thePlayer)..":#FFFFFF "..Text.."#ffa700>",myConversation[thePlayer])
				sendPlayerMessage("#ffa700<[You] "..getPlayerName(thePlayer)..":#FFFFFF "..Text.."#ffa700>",thePlayer)
			end
		else
			sendPlayerMessage("#CDCDCDSyntax: /hr <Text>",thePlayer)
		end
	end
end,false,false)


addCommandHandler("closehelp",function(thePlayer,cmd)
	if accSys:GetPlayerData(thePlayer,"pHelper") >= 1 then
		if myConversation[thePlayer] then
			local taraf = myConversation[thePlayer]
			if taraf then
				local tarafHelpID = myHelpID[taraf]
				helps[tarafHelpID] = nil
				myHelpID[taraf] = nil
				myConversation[taraf] = nil
				myConversation[thePlayer] = nil
				
				sendPlayerMessage(""..HelperThemeHex.."[Helper-System]:#FFffFFShoma Help ro Close Kardid!",thePlayer)
				sendPlayerMessage(""..HelperThemeHex.."[Helper-System]:#FFffFFHelpe Shoma Tavasote "..HelperThemeHex..""..getPlayerName(thePlayer).." #FFFFFFClose Shod!",taraf)
				
				triggerClientEvent("helper:sendLog",thePlayer,thePlayer,"Report ID "..tarafHelpID.." Tavasote "..getPlayerName(thePlayer).." Close Shod!")
			end
		else
			sendPlayerMessage("#ff0000Shoma Darhale Residegi Be Help Nisti!",thePlayer,205,205,205,true)
		end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end,false,false)


function GetOnlineLeaders()
	helpersTable = {}
	for i,v in ipairs(getElementsByType("player")) do
		if getElementData(v,"loggedIn") == true then
		if accSys:GetPlayerData(v,"pHelper") >= 1 and accSys:GetPlayerData(v,"pAdmin") == 0 then
			table.insert(helpersTable,{player = getPlayerName(v), HelperLevel = accSys:GetPlayerData(v,"pHelper")});
		end
		end
	end
	table.sort(helpersTable, function (a, b) return a.HelperLevel > b.HelperLevel end);
	return helpersTable
end


addCommandHandler("helpers",function(thePlayer,cmd)
	GetOnlineLeaders()
	sendPlayerMessage("#00FF00* Helper Haye Online: "..#helpersTable.."",thePlayer,255,255,255,true)
	for i,v in ipairs(GetOnlineLeaders()) do
		if i >= 1 then
			sendPlayerMessage("#cdcdcd"..i.." - #00FF00Name: #FFFFFF"..(v.player).."#00FF00 Rank:#FFFFFF "..helperRanks[v.HelperLevel].."",thePlayer,255,255,255,true)
		end
	end
end,false,false)

TpTimer1 = {}

addCommandHandler("hgoto",function(thePlayer,cmd,target)
	if accSys:GetPlayerData(thePlayer,"pHelper") >= 1 then
		if target then
			local taraf = miscSys:findPlayer(thePlayer,target)
			if taraf then
				if myConversation[thePlayer] and myConversation[thePlayer] == taraf then
				if not TpTimer1[thePlayer] then
					local x,y,z = getElementPosition(thePlayer)
					local int = getElementInterior(thePlayer)
					local dim = getElementDimension(thePlayer)
					helperBackLocations[thePlayer] = {x,y,z,int,dim}
					sendPlayerMessage("#00FF00Shoma Be #FFFFFF"..getPlayerName(taraf).."#00FF00 Goto Shodid!",thePlayer,255,255,255,true)
					sendPlayerMessage("#00FF00Helper #FFFFFF"..getPlayerName(thePlayer).."#00FF00 Be Shoma Teleport Shod!",taraf,255,255,255,true)
					fadeCamera(thePlayer,false,0.1)
					sendHelperWarn("#ffffffHelper "..HelperThemeHex..""..getPlayerName(thePlayer).."#FFFFFF Be "..HelperThemeHex..""..getPlayerName(taraf).."#FFFFFF Goto Kard!",1)
					TpTimer1[thePlayer] = setTimer(function()
						if isPedInVehicle(thePlayer) then
							setElementPosition(getPedOccupiedVehicle(thePlayer),Vector3(getElementPosition(taraf)))
							setElementInterior(getPedOccupiedVehicle(thePlayer),getElementInterior(taraf))
							setElementDimension(getPedOccupiedVehicle(thePlayer),getElementDimension(taraf))
							setElementInterior(thePlayer,getElementInterior(taraf))
							setElementDimension(thePlayer,getElementDimension(taraf))
							
						else
							setElementPosition(thePlayer,Vector3(getElementPosition(taraf)))
							setElementInterior(thePlayer,getElementInterior(taraf))
							setElementDimension(thePlayer,getElementDimension(taraf))
						end
						fadeCamera(thePlayer,true,0.2)
						TpTimer1[thePlayer] = nil
					end,100,1)
				end
				else
					sendPlayerMessage("#ff0000Shoma Helpe In Player ra Baz Nakardid!",thePlayer,205,205,205,true)
				end
			end
		else
			sendPlayerMessage("Synatx: /hgoto <Partofname/ID>",thePlayer,205,205,205,true)
		end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end,false,false)

----------------------------------------
addCommandHandler("ngoto",function(thePlayer,cmd,target)
	if accSys:GetPlayerData(thePlayer,"pHelper") >= 1 then
		if target then
			local taraf = miscSys:findPlayer(thePlayer,target)
			if taraf then
				if not TpTimer1[thePlayer] then
				if accSys:GetPlayerData(taraf,"pLevel") >= 3 then
					sendPlayerMessage("#ff0000In Player New Nist",thePlayer,255,255,255,true)
				else
					local x,y,z = getElementPosition(thePlayer)
					local int = getElementInterior(thePlayer)
					local dim = getElementDimension(thePlayer)
					helperBackLocations[thePlayer] = {x,y,z,int,dim}
					sendPlayerMessage("#00FF00Shoma Be #FFFFFF"..getPlayerName(taraf).."#00FF00 Goto Shodid!",thePlayer,255,255,255,true)
					sendPlayerMessage("#00FF00Helper #FFFFFF"..getPlayerName(thePlayer).."#00FF00 Be Shoma Teleport Shod!",taraf,255,255,255,true)
					fadeCamera(thePlayer,false,0.1)
					sendHelperWarn("#ffffffHelper "..HelperThemeHex..""..getPlayerName(thePlayer).."#FFFFFF Be "..HelperThemeHex..""..getPlayerName(taraf).."#FFFFFF Goto Kard!",1)
					TpTimer1[thePlayer] = setTimer(function()
						if isPedInVehicle(thePlayer) then
							setElementPosition(getPedOccupiedVehicle(thePlayer),Vector3(getElementPosition(taraf)))
							setElementInterior(getPedOccupiedVehicle(thePlayer),getElementInterior(taraf))
							setElementDimension(getPedOccupiedVehicle(thePlayer),getElementDimension(taraf))
							setElementInterior(thePlayer,getElementInterior(taraf))
							setElementDimension(thePlayer,getElementDimension(taraf))
							
						else
							setElementPosition(thePlayer,Vector3(getElementPosition(taraf)))
							setElementInterior(thePlayer,getElementInterior(taraf))
							setElementDimension(thePlayer,getElementDimension(taraf))
						end
						fadeCamera(thePlayer,true,0.2)
						TpTimer1[thePlayer] = nil
					end,100,1)
				end
				end
			end
		else
			sendPlayerMessage("Synatx: /ngoto <Partofname/ID>",thePlayer,205,205,205,true)
		end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end,false,false)
----------------------------------------


addCommandHandler("hback",function(thePlayer,cmd)
	if accSys:GetPlayerData(thePlayer,"pHelper") >= 1 then
		if helperBackLocations[thePlayer] then
			if not TpTimer1[thePlayer] then
			local x,y,z = helperBackLocations[thePlayer][1],helperBackLocations[thePlayer][2],helperBackLocations[thePlayer][3]
			sendPlayerMessage("#00FF00Shoma Back Dadi!",thePlayer,255,255,255,true)
			fadeCamera(thePlayer,false,0.05)
			TpTimer1[thePlayer] = setTimer(function()
				if isPedInVehicle(thePlayer) then
					setElementPosition(getPedOccupiedVehicle(thePlayer),x,y,z)
					setElementInterior(getPedOccupiedVehicle(thePlayer),helperBackLocations[thePlayer][4])
					setElementDimension(getPedOccupiedVehicle(thePlayer),helperBackLocations[thePlayer][5])
				else
					setElementPosition(thePlayer,x,y,z)
					setElementInterior(thePlayer,helperBackLocations[thePlayer][4])
					setElementDimension(thePlayer,helperBackLocations[thePlayer][5])
				end
				
				helperBackLocations[thePlayer] = nil
				fadeCamera(thePlayer,true,0.2)
				TpTimer1[thePlayer] = nil
			end,100,1)
			end
		else
			sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Hanooz /hgoto Nazadi!",thePlayer,205,205,205,true)
		end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end,false,false)


addCommandHandler("hv",function(thePlayer,cmd)
	if accSys:GetPlayerData(thePlayer,"pHelper") >= 1 then
		if spawnTimer[thePlayer] then
			sendPlayerMessage("#FF0000[Error]:#FFFFFF Spam Nakon Azizam!",thePlayer)
			return
		end
		if not helperDuty[thePlayer] then
			sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Duty Nisti!",thePlayer)
			return
		end
		if not destroyTimer[thePlayer] then
			if helperVeh[thePlayer] then
				destroyTimer[helperVeh[thePlayer]] = setTimer(function(thePlayer)
					destroyTimer[thePlayer] = nil
				end,500,1,helperVeh[thePlayer])
				if isElement(helperVeh[thePlayer]) and getElementType(helperVeh[thePlayer]) == "vehicle" then
					destroyElement(helperVeh[thePlayer])
				end
				helperVeh[thePlayer] = nil
			end
			local x , y , z = getElementPosition(thePlayer)
			local r = getPedRotation ( thePlayer )
			local x = x - math.sin ( math.rad ( r ) ) * 3.5
			local y = y + math.cos ( math.rad ( r ) ) * 3.5
			helperVeh[thePlayer] = createVehicle(516,x,y,z)
			setElementRotation(helperVeh[thePlayer],0,0,r,"default",true)
			vehOwner[helperVeh[thePlayer]] = thePlayer
			IsHelperVeh[helperVeh[thePlayer]] = true
			setVehicleColor(helperVeh[thePlayer],0, 255, 255,0, 255, 255,0, 255, 255,0, 255, 255)
			setVehicleHeadLightColor(helperVeh[thePlayer],0, 255, 255)
			setVehicleDamageProof(helperVeh[thePlayer], true)
			setElementDimension(helperVeh[thePlayer],getElementDimension(thePlayer))
			setElementInterior(helperVeh[thePlayer],getElementInterior(thePlayer))
			
		
			spawnTimer[thePlayer] = setTimer(function(thePlayer)
				spawnTimer[thePlayer] = nil
			end,4000,1,thePlayer)
			sendPlayerMessage("#00FF00Shoma Khodro Spawn Kardi!",thePlayer,255,255,255,true)
			
			sendHelperWarn(""..helperRanks[tonumber(accSys:GetPlayerData(thePlayer,"pHelper"))].." "..HelperThemeHex..""..getPlayerName(thePlayer).."#FFFFFF Yek Khodro #00ff00Spawn#FFFFFF Kard!")
			
		end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end,false,false)


addCommandHandler("dhv",function(thePlayer,cmd)
	if accSys:GetPlayerData(thePlayer,"pHelper") >= 1 then
		if helperVeh[thePlayer] then
			if dvTimer[thePlayer] then
				sendPlayerMessage("#FF0000[Error]:#FFFFFF Spam Nakon Azizam!",thePlayer)
				return
			end
			if not destroyTimer[thePlayer] then
				destroyTimer[helperVeh[thePlayer]] = setTimer(function(thePlayer)
					destroyTimer[thePlayer] = nil
				end,500,1,helperVeh[thePlayer])
				if isElement(helperVeh[thePlayer]) and getElementType(helperVeh[thePlayer]) == "vehicle" then
					destroyElement(helperVeh[thePlayer])
				end
				vehOwner[helperVeh[thePlayer]] = nil
				helperVeh[thePlayer] = nil
				sendHelperWarn(""..helperRanks[tonumber(accSys:GetPlayerData(thePlayer,"pHelper"))].." "..HelperThemeHex..""..getPlayerName(thePlayer).."#FFFFFF Yek Khodro #FF0000Delete#FFFFFF Kard!")
				dvTimer[thePlayer] = setTimer(function(thePlayer)
					dvTimer[thePlayer] = nil
				end,4000,1,thePlayer)
			end
		else
			sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Khodro Spawn Nakardi!",thePlayer,255,255,255,true)
		end
		
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end,false,false)


addEventHandler("onElementDestroy", getRootElement(), function ()
	if getElementType(source) == "vehicle" then
		if not destroyTimer[source] then
			if vehOwner[source] then
				local taraf = vehOwner[source]
				helperVeh[taraf] = nil
				vehOwner[source] = nil
				sendPlayerMessage(""..HelperThemeHex.."[Helper-Vehicle]:#FFFFFF Khodro e Shoma #FF0000Delete#FFFFFF Shod!",taraf,255,255,255,true)
				
			end
		end
	end
end)

addEventHandler("onVehicleExplode", getRootElement(), function ()
	if getElementType(source) == "vehicle" then
		if vehOwner[source] then
			local taraf = vehOwner[source]
			helperVeh[taraf] = nil
			vehOwner[source] = nil
			destroyElement(source)
			sendPlayerMessage(""..HelperThemeHex.."[Helper-Vehicle]:#FFFFFF Khodro e Shoma #FF0000Explode#FFFFFF Shod!",taraf,255,255,255,true)
		end
	end
end)

addEventHandler("onVehicleStartEnter",getRootElement(),function(player,seat,jacked)
	if vehOwner[source] then
		if seat == 0 then
			if vehOwner[source] ~= player then
				cancelEvent()
				sendPlayerMessage("#FF0000Shoma Nemitavanid Savare Mashine Helperi Shavid!",player)
			end
		end
	end
end)


addEventHandler("onPlayerQuit",getRootElement(),function(quitType)
	if helperVeh[source] then
		local mycar = helperVeh[source]
		local me = vehOwner[mycar]
		destroyElement(mycar)
		helperVeh[source] = nil
		vehOwner[mycar] = nil
	end
end)


addCommandHandler("hc",function(thePlayer,cmd,...)
	if accSys:GetPlayerData(thePlayer,"pHelper") >= 1 then
		local help = tonumber(accSys:GetPlayerData(thePlayer,"pHelper"))
		if ... then
			local message = table.concat({...}," ")
			for index,leaders in ipairs(getElementsByType("player")) do
				if getElementData(leaders,"loggedIn") == true then
					if accSys:GetPlayerData(leaders,"pHelper") >= 1 then
						sendPlayerMessage(""..HelperThemeHex.."<[Helper-Chat] "..helperRanks[help].." "..getPlayerName(thePlayer)..": #FFFFFF"..message..""..HelperThemeHex..">",leaders)
					end
				end
			end
		else
			sendPlayerMessage("#CDCDCDSyntax: /hc <Text>",thePlayer)
		end
	else
		sendPlayerMessage("#fc3600[Error]:#FFFFFF Shoma Nemitooni Az In CMD Estefade Koni!",thePlayer)
	end
end)

----------------------------------------
addCommandHandler("hhelp",function(thePlayer,cmd,...)
	if accSys:GetPlayerData(thePlayer,"pHelper") >= 0 then
			sendPlayerMessage("#ff0000**[Staff] : #00ff00/hc <PartOfName/Id> #ffff00-- #ff0000Chat Kardan Ba Player **",thePlayer,255,255,255,true)
			sendPlayerMessage("#ff0000**[Staff] : #00ff00/dhv <PartOfName/Id> #ffff00-- #ff0000Delete Kardan Mashin Helperi **",thePlayer,255,255,255,true)
			sendPlayerMessage("#ff0000**[Staff] : #00ff00/hv <PartOfName/Id> #ffff00-- #ff0000Spawne Mashin Helperi **",thePlayer,255,255,255,true)
			sendPlayerMessage("#ff0000**[Staff] : #00ff00/hback #ffff00-- #ff0000Spawn Shodan Be Makan Ghabli **",thePlayer,255,255,255,true)
			sendPlayerMessage("#ff0000**[Staff] : #00ff00/hgoto <PartOfName/Id> #ffff00-- #ff0000Goto Kardan Be Player **",thePlayer,255,255,255,true)
			sendPlayerMessage("#ff0000**[Staff] : #00ff00/ngoto <PartOfName/Id> #ffff00-- #ff0000Goto Be NewPlayer **",thePlayer,255,255,255,true)
			sendPlayerMessage("#ff0000**[Staff] : #00ff00/newplayers <PartOfName/Id> #ffff00-- #ff0000Didan List NewPlayer Ha **",thePlayer,255,255,255,true)
			sendPlayerMessage("#ff0000**[Staff] : #00ff00/closehelp <PartOfName/Id> #ffff00-- #ff0000Basta Help Player **",thePlayer,255,255,255,true)
			sendPlayerMessage("#ff0000**[Staff] : #00ff00F7 #ffff00-- #ff0000Panel Duty Kardan Va Baz Kardan Help **",thePlayer,255,255,255,true)
		end
end)
----------------------------------------
function GetAllNewPlayers()
	playerTable = {}
	for i,v in ipairs(getElementsByType("player")) do
		if getElementData(v,"loggedIn") == true then
			if tonumber(accSys:GetPlayerData(v,"pLevel")) <= 2 then
				table.insert(playerTable,{player = accSys:GetPlayerData(v,"pName"), playerlevel = tonumber(accSys:GetPlayerData(v,"pAdmin"))})
			end
		end
	end
	table.sort(playerTable, function (a, b) return a.playerlevel > b.playerlevel end);
	return playerTable
end


addCommandHandler("newplayers",function(thePlayer,cmd)
	if accSys:GetPlayerData(thePlayer,"pHelper") >= 1 then
		local tedad = GetAllNewPlayers()
		sendPlayerMessage("#00ff00#ffffff Online NewPlayers: #00ff00"..#tedad.."",thePlayer,255,255,255,true)
		for i,v in ipairs(playerTable) do
			if i >= 1 then
				sendPlayerMessage("#00ff00[#00ff00"..i.."#00ff00] - #00ff00Name: #FFFFFF"..(v.player).."#00ff00 Level: #FFFFFF"..(v.playerlevel).."",thePlayer,255,255,255,true)
			end
		end
	else
		sendPlayerMessage("#ff0000Shoma Dastresi Be In CMD Nadarid!",thePlayer,255,255,255,true)
	end
end,false,false)
----------------------------------------
---------- Staff ----------
---------- Thunderking Always Is Here ----------