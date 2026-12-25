local accSys = exports["[4L]Accounts"]
local miscSys = exports["[4L]Core"]
local adminSys = exports["[4L]Staff"]
local notfSys = exports["[4L]Notification"]
unJailTImer = {}
addEventHandler("onPlayerWasted",root,function()
	if isTimer(unJailTImer[source]) then killTimer(unJailTImer[source]) end
end)
inColShaperFarar = {}
ColJail = createColRectangle( 625.0244140625,-2650.4125976563,204.3171873092651, 380 )
--createColPolygon ( 727.10546875,-2678.88671875, 0, 400, 400, 400, 400, 400 )

setElementRotation(ColJail,0,0,90)
local theWall = false


--createMarker(1413.9580078125,-1442.810546875,13.3828125-0.5,"cylinder",5,255,255,255)




function sendPlayerMessage(Str,player)
	outputChatBox(tostring(Str),player,255,255,255,true)
end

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

local factions = {
	{"Edare Police","#507dde",80,125,222, 281},-- 1
	{"Police Federal","#2f64e1",47,100,225, 265},-- 2
	{"Gard Meli","#1953e6",25,83,230, 282},-- 3
	{"Pezeshk","#ff7700",255,119,0, 70},-- 4
	{"Hitman Agency","#7a0707",122,7,7, 117},-- 5
	{"Edare Amoozesh","#2fa1d6",47,161,214, 172},-- 6
	{"KhabarNegar","#cd5c5c",205,92,92, 295},-- 7
	{"Shahrdar","#ef179d",191, 24, 189, 153},-- 8
	{"Mechanic","#649c9e",100,156,158, 50},-- 9
	--{ "#FF0000","Midas off", 0, 0, 0},--11
	
	-- { "#FF0000","Midas Family", 179, 14, 29},--11
	-- { "#00AA00","Daichi Family", 0, 70, 0},--12
	-- { "#6F00FF","Ernest Family", 82, 0, 179},--13
	-- { "#0000FF","NightMares Family", 0, 0, 179},--14
	-- { "#000000","Zeus Family", 0, 0, 0},--15
	
	{"Tokyo Gang","#cf9c0a",255, 255, 255, 108},-- 10
    {"Piky Gang","#00FFF7",255, 255, 255, 247},-- 11
    {"Virus Gang","#FF2D00",255,255,255, 255},-- 12
    {"Piky Gang ","#9400FF",255, 255, 255, 223},-- 13
    {"Silver Gang","#9400FF",255, 255, 255, 60},-- 14
    {"Grove Street","#008000",255, 255, 255, 270},-- 15
	
	{"Hackers","#686e9b",104,110,155, 210},-- 16
	}
mafiaColors = {[11] = {255,255,255},[12] = {255,255,255},[13] = {255,255,255}, [14] = {255, 255, 255}, [15] = {255, 255, 255}, [16] = {255, 255, 255}}

factionSkins = {}

factionSkins[1] = {280,288,284,281,169}
factionSkins[2] = {280,266,265,267,192}
factionSkins[3] = {3,4,157,5,7}
factionSkins[4] = {258,256,275,276,191}
factionSkins[5] = {6,279,144,294}
factionSkins[6] = {240,171,172,227}
factionSkins[7] = {187,147,295}
factionSkins[8] = {294,87,152,220}
factionSkins[9] = {268,310,69,305,50}
factionSkins[10] = {37,108,109,110}
factionSkins[11] = {68,49,247,248,79}
factionSkins[12] = {254,180}
factionSkins[13] = {102,103,104,137}
factionSkins[14] = {60,102,103,104,137}
factionSkins[15] = {106,107,270,300,269,263}
factionSkins[16] = {300}


function getAllLeaders()
	leadertables = {}
	for i,v in ipairs(getElementsByType("player")) do
		if getElementData(v,"loggedIn") == true then
			if tonumber(accSys:GetPlayerData(v,"pFactionRank")) >= 7 then
				table.insert(leadertables,{player = accSys:GetPlayerData(v,"pName"), adminlevel = tonumber(accSys:GetPlayerData(v,"pFaction"))})
			end
		end
	end
	table.sort(leadertables, function (a, b) return a.adminlevel < b.adminlevel end);
	return leadertables
end

FactionAdminA = ""
addCommandHandler("leaders",function(thePlayer,cmd)
	local tedad = getAllLeaders()
	sendPlayerMessage("#00FF00**Faction Leaders**",thePlayer,255,255,255,true)
	for i,v in ipairs(leadertables) do
		if i >= 1 then
			
			local id = tonumber(v.adminlevel)
			sendPlayerMessage(""..factions[id][2]..""..i.." - "..(v.player).." ("..factions[id][1].." ) ",thePlayer,255,255,255,true)
		end
	end
end,false,false)


addCommandHandler("makemember",function(thePlayer,cmd,target,facid)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 8 then
		if target and tonumber(facid) then
			local fID = tonumber(facid)
			local taraf = miscSys:findPlayer(thePlayer,target)
			if taraf then
				if fID >= 1 and fID <= #factions then
					if tonumber(accSys:GetPlayerData(taraf,"pFactionPunish")) == 0 then
					local hisHtmlCode = factions[fID][2]
					local facName = factions[fID][1]
					local x,y,z = factions[fID][3],factions[fID][4],factions[fID][5]
					local skin = factions[fID][6]
					
					sendPlayerMessage("#00FF00Shoma #FFFFFF"..getPlayerName(taraf).."#00FF00 Ra Be Member Faction "..hisHtmlCode..""..facName.."#00FF00 Promote Kardid!",thePlayer,255,255,255,true)
					
					if thePlayer ~= taraf then
						sendPlayerMessage("#00FF00Admin #FFFFFF"..getPlayerName(thePlayer).."#00FF00 Shoma Ra Be Member "..hisHtmlCode..""..facName.."#00FF00 Promote Kard!",taraf,255,255,255,true)
					end
					
					accSys:SetPlayerData(taraf,"pFaction",fID)
					accSys:SetPlayerData(taraf,"pFactionRank",1)
					accSys:SetPlayerData(taraf,"pFactionSkin",skin)
					
					
					setElementModel(taraf,accSys:GetPlayerData(taraf,"pFactionSkin"))
					setPlayerNametagColor(taraf,x,y,z)
					else
						sendPlayerMessage("#FF0000[Error]:#FFFFFF In Player Fp Dare!",thePlayer)
					end
				elseif fID == 0 then
					sendPlayerMessage("#00FF00Shoma #FFFFFF"..getPlayerName(taraf).."#00FF00 Ra Az Faction #FF0000Demote#00FF00 Kardid!",thePlayer,255,255,255,true)
					
					if thePlayer ~= taraf then
						sendPlayerMessage("#00FF00Admin #FFFFFF"..getPlayerName(thePlayer).."#00FF00 Shoma Ra Az Faction #FF0000Demote#00FF00 Kard!",taraf,255,255,255,true)
					end
					
					accSys:SetPlayerData(taraf,"pFaction",0)
					accSys:SetPlayerData(taraf,"pFactionRank",0)
					accSys:SetPlayerData(taraf,"pFactionSkin",0)
					setPlayerNametagColor(taraf,255,255,255)
					
					setElementModel(taraf,accSys:GetPlayerData(taraf,"pSkin"))
				else
					sendPlayerMessage("#ff0000[Error]:#ffffffFaction ID Haye Dorost Az 1 Ta "..#factions.." Hastand!",thePlayer,255,255,255,true)
				end
			end
		else
			sendPlayerMessage("Synatx: /makemember <Partofname/ID> <Fac-ID>",thePlayer,205,205,205,true)
		end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end)



function MakeTheLeaders(thePlayer,cmd,target,facid)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 3 then
		if target and tonumber(facid) then
			local fID = tonumber(facid)
			local taraf = miscSys:findPlayer(thePlayer,target)
			if taraf then
				if fID >= 1 and fID <= #factions then
					if tonumber(accSys:GetPlayerData(taraf,"pFactionPunish")) == 0 then
					local hisHtmlCode = factions[fID][2]
					local facName = factions[fID][1]
					local x,y,z = factions[fID][3],factions[fID][4],factions[fID][5]
					local skin = factions[fID][6]
					
					sendPlayerMessage("#00FF00Shoma #FFFFFF"..getPlayerName(taraf).."#00FF00 Ra Be Leader Faction "..hisHtmlCode..""..facName.."#00FF00 Promote Kardid!",thePlayer,255,255,255,true)
					
					if thePlayer ~= taraf then
						sendPlayerMessage("#00FF00Admin #FFFFFF"..getPlayerName(thePlayer).."#00FF00 Shoma Ra Be Leader "..hisHtmlCode..""..facName.."#00FF00 Promote Kard!",thePlayer,255,255,255,true)
					end
					
					accSys:SetPlayerData(taraf,"pFaction",fID)
					accSys:SetPlayerData(taraf,"pFactionRank",7)
					accSys:SetPlayerData(taraf,"pFactionSkin",skin)
					
					
					setElementModel(taraf,accSys:GetPlayerData(taraf,"pFactionSkin"))
					setPlayerNametagColor(taraf,x,y,z)
					else
						sendPlayerMessage("#ff0000[Error]:#FFFFFF In Player Fp Dare!",thePlayer)
					end
				elseif fID == 0 then
					sendPlayerMessage("#00FF00Shoma #FFFFFF"..getPlayerName(taraf).."#00FF00 Ra Az Faction #FF0000Demote#00FF00 Kardid!",thePlayer,255,255,255,true)
					
					if thePlayer ~= taraf then
						sendPlayerMessage("#00FF00Admin #FFFFFF"..getPlayerName(thePlayer).."#00FF00 Shoma Ra Az Faction #FF0000Demote#00FF00 Kard!",thePlayer,255,255,255,true)
					end
					
					accSys:SetPlayerData(taraf,"pFaction",0)
					accSys:SetPlayerData(taraf,"pFactionRank",0)
					accSys:SetPlayerData(taraf,"pFactionSkin",0)
					setPlayerNametagColor(taraf,255,255,255)
					
					setElementModel(taraf,accSys:GetPlayerData(taraf,"pSkin"))
				else
					sendPlayerMessage("#ff0000[Error]:#ffffffFaction ID Haye Dorost Az 1 Ta "..#factions.." Hastand!",thePlayer,255,255,255,true)
				end
			end
		else
			sendPlayerMessage("Synatx: /"..cmd.." <Partofname/ID> <Fac-ID>",thePlayer,205,205,205,true)
		end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end
addCommandHandler("makeleader",MakeTheLeaders,false,false)
addCommandHandler("ml",MakeTheLeaders,false,false)


local dbpTime = 500

function changeFactionColorSpawn()
	if tonumber(accSys:GetPlayerData(source,"pFaction")) == 0 then
		setPlayerNametagColor ( source, 255, 255, 255 )
	else
		local ID = tonumber(accSys:GetPlayerData(source,"pFaction"))
		if factions[ID] then
			setPlayerNametagColor ( source, factions[ID][3],factions[ID][4],factions[ID][5] )
		else
			setPlayerNametagColor ( source, 255, 255, 255 )
		end
	end
end
addEventHandler("onPlayerSpawn",getRootElement(), changeFactionColorSpawn)


--fskin
addCommandHandler("setfskin",
function (thePlayer, command, target, skinID)
	if accSys:GetPlayerData(thePlayer,"pFaction") > 0 then
		if accSys:GetPlayerData(thePlayer,"pFactionRank") >= 6 then
			if target and tonumber(skinID) then
				local find = miscSys:findPlayer(thePlayer,target)
				if find then
				local skinID = tonumber(skinID)
				if skinID then
					if accSys:GetPlayerData(thePlayer,"pFaction") == accSys:GetPlayerData(find,"pFaction")  then
						local myFac = accSys:GetPlayerData(thePlayer,"pFaction")
						if factionSkins[myFac] then
							if factionSkins[myFac][skinID] then
								setElementModel(find,factionSkins[myFac][skinID])
								accSys:SetPlayerData(find,"pFactionSkin",factionSkins[myFac][skinID])
								exports["[4L]Notification"]:addNotification(thePlayer,"Shoma Skine ("..getPlayerName(find)..") Ra Be ("..skinID..") Set Kardid!","success")
							else
								sendPlayerMessage("#ff0000[Error]:#ffffff Factione Shoma Faghat #ff0000"..#factionSkins[myFac].." Skin#ffffff Dare!",thePlayer,255,255,255,true)
							end
						else
							sendPlayerMessage("#ff0000[Error]:#ffffff Factione Shoma Skin Nadare!",thePlayer,255,255,255,true)
						end
					else
						sendPlayerMessage("#ff0000Error: In Player To Faction Shoma Nist!", thePlayer, 230, 0, 0, true)
					end
				else
					sendPlayerMessage("Bezan /fskin <PartOfName/ID> <Skin-ID>", thePlayer, 205, 205, 205, true)
				end
				end
			else
				sendPlayerMessage("Bezan /setfskin <PartOfName/ID> <Skin-ID>", thePlayer, 205, 205, 205, true)
			end
		else
			sendPlayerMessage("#ff0000[Error]:#ffffff Shoma Bayad Subleader/Leader Bashid!", thePlayer, 230, 0, 0, true)
		end
	else
		sendPlayerMessage("#ff0000[Error]:#ffffff Shoma Dar Faction Nistid!", thePlayer, 230, 0, 0, true)
	end
end)

haveRequest = {}
requestTimer = {}

addCommandHandler("invite",function(thePlayer,cmd,target)
	if accSys:GetPlayerData(thePlayer,"pFaction") >= 1 then
		if accSys:GetPlayerData(thePlayer,"pFactionRank") >= 6 then
			if target then
				local taraf = miscSys:findPlayer(thePlayer,target)
				if taraf then
					if thePlayer ~= taraf then
						if accSys:GetPlayerData(thePlayer,"pFaction") ~= accSys:GetPlayerData(taraf,"pFaction") then
							if accSys:GetPlayerData(taraf,"pFaction") == 0 then
								if not haveRequest[taraf] then
									if tonumber(accSys:GetPlayerData(taraf,"pFactionPunish")) == 0 then
									local x,y,z = getElementPosition(thePlayer)
									local x2,y2,z2 = getElementPosition(taraf)
									if getDistanceBetweenPoints3D(x,y,z,x2,y2,z2) <= 5 then
										haveRequest[taraf] = thePlayer
										sendPlayerMessage("#00ff00[Factions]:#ffffff Invited: "..getPlayerName(taraf).."",thePlayer,255,255,255,true)
										sendPlayerMessage("#00ff00[Factions]:#ffffff Shoma Tavasote #00ff00"..getPlayerName(thePlayer).."#ffffff Be Factione "..factions[accSys:GetPlayerData(thePlayer,"pFaction")][2]..""..factions[accSys:GetPlayerData(thePlayer,"pFaction")][1].."#ffffff Invite Shodid!",taraf,255,255,255,true)
										exports["[4L]Notification"]:addNotification(taraf,"Baraye Ghabool Kardan: /ainv","info")
										
										requestTimer[taraf] = setTimer(function()
											if haveRequest[taraf] then
												sendPlayerMessage("#ff0000[Invite-Expired]:#ffffff Shoma Darkhaste #00FF00"..getPlayerName(haveRequest[taraf]).."#ffffff ra Accept Nakardid va Zamane Vorood Be Payan Resid!",taraf,255,255,255,true)
												sendPlayerMessage("#ff0000[Invite-Expired]:#ffffff Darkhaste Invite'e Shoma Tavasote "..getPlayerName(taraf).." Accept Nashod Va Expire Shod!",haveRequest[taraf],255,255,255,true)
												haveRequest[taraf] = nil
												requestTimer[taraf] = nil
											end
										end,30000,1)
									else
										sendPlayerMessage("#ff0000[Error]:#FFFFFF In Player AZ Shoma Door Ast!",thePlayer,255,255,255,true)
									end
									else
										sendPlayerMessage("#ff0000[Error]:#FFFFFF In Player Fp Dare!",thePlayer)
									end
								else
									sendPlayerMessage("#ff0000[Error]:#FFFFFF In Player Yek Darkhaste Dige Dare!",thePlayer,255,255,255,true)
								end
							else
								sendPlayerMessage("#ff0000[Error]:#FFFFFF In Player Dar Yek Faction Fa'aliat Mikonad!",thePlayer,255,255,255,true)
							end
						else
							sendPlayerMessage("#ff0000[Error]:#FFFFFf In Player Dar Factione Shoma Ast!",thePlayer,255,255,255,true)
						end
					else
						sendPlayerMessage("#ff0000[Error]:#FFFFFF Khodet Ro Nemitavanid Invite Konid!",thePlayer,255,255,255,true)
					end
				end
			else
				sendPlayerMessage("Syntax: /invite <PartOfName/ID>",thePlayer,205,205,205,true)
			end
		else
			sendPlayerMessage("#ff0000[Error]:#FFFFFF Shoma Bayad Subleader/Leader bashid!",thePlayer,255,255,255,true)
		end
	else
		sendPlayerMessage("#ff0000[Error]:#FFFFFF Shoma Dar Faction Nistid!",thePlayer,255,255,255,true)
	end
end)


function getFactionData(facID,data)
	local data = tostring(data)
	local CheckQuery = dbQuery(accSys:getMySQLC(), "SELECT * FROM factions;" )
	local result, numrows = dbPoll(CheckQuery, 500)
	if (result and numrows > 0) then
		for index, row in pairs(result) do
			if tonumber(row["id"]) == tonumber(facID) then
				if row[data] then
					return row[data]
				end
			end
		end
	end
	dbFree(CheckQuery)
	return false
end

function setFactionData(facID,data,value)
	local data = tostring(data)
	local myQH = dbQuery(accSys:getMySQLC(), "UPDATE `factions` SET `"..data.."` = '"..value.."' WHERE `id` = '"..facID.."'")
	if myQH then
		dbFree(myQH)
		return true
	else
		return false
	end
	return false
end

minFP = 0
maxFP = 120

addCommandHandler("factionkick",function(thePlayer,cmd,target,FP)
	local fac = tonumber(accSys:GetPlayerData(thePlayer,"pFaction"))
	if fac >= 1 then
		local rank = tonumber(accSys:GetPlayerData(thePlayer,"pFactionRank"))
		if rank >= 7 then
			if target and FP then
				local taraf = miscSys:findPlayer(thePlayer,target)
				local fp = math.floor(tonumber(FP))
				if taraf then
					if fp >= minFP and fp <= maxFP then
						local taraffaction = tonumber(accSys:GetPlayerData(taraf,"pFaction"))
						local tarafrank = tonumber(accSys:GetPlayerData(taraf,"pFactionRank"))
						if fac == taraffaction then
							accSys:SetPlayerData(taraf,"pFaction",0)
							accSys:SetPlayerData(taraf,"pFactionRank",0)
							accSys:SetPlayerData(taraf,"pFactionSkin",0)
							accSys:SetPlayerData(taraf,"pFactionPunish",fp)
							setPlayerNametagColor(taraf,255,255,255)
							
							if tonumber(accSys:GetPlayerData(taraf,"pJail")) == 0 then
								setElementModel(taraf,accSys:GetPlayerData(taraf,"pSkin"))
							end
							
							sendPlayerMessage("#a40000Shoma "..getPlayerName(taraf).." ra Az Faction Kick Kardid ("..fp.." FP)",thePlayer)
							sendPlayerMessage("#a40000Shoma Tavasote "..getPlayerName(thePlayer).." ba "..fp.." FP Az "..factions[fac][1].." Kick Shodi!",taraf)
							
						else
							sendPlayerMessage("#fc3800[Error]:#FFFFFF In Player Dar Factione Shoma Nist!",thePlayer)
						end
					else
						sendPlayerMessage("#fc3800[Error]:#FFFFFF Meghdare FP Bayad beyne "..minFP.." ta "..maxFP.." Bashe!",thePlayer)
					end
				end
			else
				sendPlayerMessage("#cdcdcdSyntax: /"..cmd.." <PartofName/ID> <Fp>",thePlayer)
			end
		else
			sendPlayerMessage("#fc3800[Error]:#FFFFFF Faghat Leader Mitoone Kick Kone!",thePlayer)
		end
	else
		sendPlayerMessage("#fc3800[Error]:#FFFFFF Shoma Dar Faction Nisti!",thePlayer)
	end
end)

addCommandHandler("myfp",function(thePlayer,cmd)
	sendPlayerMessage("#a496a7[Faction-System]:#FFFFFF Shoma #a496a7"..accSys:GetPlayerData(thePlayer,"pFactionPunish").."#FFFFFF FP Darid!",thePlayer)
end)


function getOnDutyMembers(FactionID)
	nTedad = 0
	local FacID = math.floor(tonumber(FactionID))
	for index,Members in ipairs(getElementsByType("player")) do
		if getElementData(Members,"loggedIn") == true then
			if tonumber(accSys:GetPlayerData(Members,"pFaction")) == FacID then
				if getPlayerDutyStatus(Members) then
					nTedad = nTedad + 1
				end
			end
		end
	end
	return nTedad
end




addCommandHandler("ainv",function(thePlayer)
	if accSys:GetPlayerData(thePlayer,"pFaction") == 0 then
		if haveRequest[thePlayer] then
			local fID = accSys:GetPlayerData(haveRequest[thePlayer],"pFaction")
			accSys:SetPlayerData(thePlayer,"pFaction",fID)
			accSys:SetPlayerData(thePlayer,"pFactionRank",1)
			accSys:SetPlayerData(thePlayer,"pFactionSkin",factions[fID][6])
			setElementModel(thePlayer,factions[fID][6])
			setPlayerNametagColor(thePlayer,factions[fID][3],factions[fID][4],factions[fID][5])
			sendPlayerMessage("#00ff00[Accepted]:#FFFFFF Darkhaste Invite Shoma Tavasote #00ff00"..getPlayerName(thePlayer).."#FFFFFF Accept Shod!",haveRequest[thePlayer],2,2,2,true)
			exports["[4L]Notification"]:addNotification(thePlayer,"Welcome To "..factions[fID][1].."","success")
			haveRequest[thePlayer] = nil
		else
			sendPlayerMessage("#ff0000[Error]:#FFFFFF Kasi Shoma ra Invite Nakarde Ast!",thePlayer,2,2,2,true)
		end
	else
		sendPlayerMessage("#ff0000[Error]:#FFffff Shoma Dar yek Faction Hastid!",thePlayer,255,255,255,true)
	end
end)

addCommandHandler("setfrank",
function (thePlayer, command, target, skinID)
	if accSys:GetPlayerData(thePlayer,"pFaction") > 0 then
		if accSys:GetPlayerData(thePlayer,"pFactionRank") >= 7 then
			local rooz = tonumber(getRealTime().weekday)
				if target and tonumber(skinID) then
					local find = miscSys:findPlayer(thePlayer,target)
					if find then
					local skinID = tonumber(skinID)
					if skinID then
						if accSys:GetPlayerData(thePlayer,"pFaction") == accSys:GetPlayerData(find,"pFaction")  then
							if thePlayer ~= find then
							local myFac = accSys:GetPlayerData(thePlayer,"pFaction")
							accSys:SetPlayerData(find,"pFactionRank",skinID)
							exports["[4L]Notification"]:addNotification(thePlayer,"Shoma Ranke "..getPlayerName(find).." Ra Be "..skinID.." Set Kardid!","success")
							sendPlayerMessage(""..factions[myFac][2].."[Faction-Rank]:#FFFFFF Ranke Shoma Tavasote "..factions[myFac][2]..""..getPlayerName(thePlayer).."#ffffff Be "..skinID.." Set Shod!",find,25,2,2,true)
							else
								sendPlayerMessage("#ff0000[Error]:#FFFFFF Khodeto Nemitavanid Set Rank Konid!", thePlayer, 230, 0, 0, true)
							end
						else
							sendPlayerMessage("#ff0000Error: In Player To Faction Shoma Nist!", thePlayer, 230, 0, 0, true)
						end
					else
						sendPlayerMessage("Bezan /setfrank <PartOfName/ID> <Rank-ID>", thePlayer, 205, 205, 205, true)
					end
					end
			else
				sendPlayerMessage("#FF0000[Error]: #FFFFFFSet Rank Faghat Dar Akhare Hafte Anjam Mishe!", thePlayer, 205, 205, 205, true)
			end
		else
			sendPlayerMessage("#ff0000[Error]:#ffffff Shoma Bayad Leader Bashid!", thePlayer, 230, 0, 0, true)
		end
	else
		sendPlayerMessage("#ff0000[Error]:#ffffff Shoma Dar Faction Nistid!", thePlayer, 230, 0, 0, true)
	end
end)

rankNames = {}

rankNames[1] = "Rank 1"
rankNames[2] = "Rank 2"
rankNames[3] = "Rank 3"
rankNames[4] = "Rank 4"
rankNames[5] = "Rank 5"
rankNames[6] = "Sub Leader"
rankNames[7] = "Leader"

function factionchat(thePlayer,cmd,...)
	local fac = accSys:GetPlayerData(thePlayer,"pFaction")
	if fac >= 6 and fac <= #factions then
		if ... then
			local Text = table.concat({...}," ")
			if #Text <= 60 then
				for index,allplayers in ipairs(getElementsByType("player")) do
					if getElementData(allplayers,"loggedIn") == true then
						if tonumber(accSys:GetPlayerData(allplayers,"pFaction")) == fac or getElementData(allplayers,"inFZP") == true then
							sendPlayerMessage(""..factions[fac][2].."<<["..rankNames[accSys:GetPlayerData(thePlayer,"pFactionRank")].."] "..getPlayerName(thePlayer)..": #ffffff"..Text..""..factions[fac][2]..">>",allplayers)
						end
					end
				end
			else
				sendPlayerMessage("#ff0000[Error] Matne Shoma Boland Ast!",thePlayer)
			end
		else
			sendPlayerMessage("#cdcdcdSyntax: /"..cmd.." <Text>",thePlayer)
		end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Nemitavanid Az In Cmd Estefade Konid!",thePlayer)
	end
end
addCommandHandler("f",factionchat,false,false)

function depchat(thePlayer,cmd,...)
	local fac = accSys:GetPlayerData(thePlayer,"pFaction")
	if fac >= 1 and fac <= 4 then
		if ... then
			local Text = table.concat({...}," ")
			if #Text <= 60 then
				for index,allplayers in ipairs(getElementsByType("player")) do
					if getElementData(allplayers,"loggedIn") == true then
						if tonumber(accSys:GetPlayerData(allplayers,"pFaction")) >= 1 and tonumber(accSys:GetPlayerData(allplayers,"pFaction")) <= 4 or getElementData(allplayers,"inFZP") == true then
							sendPlayerMessage("#035ae3<<[Department] "..getPlayerName(thePlayer).." ( #ff0000"..rankNames[accSys:GetPlayerData(thePlayer,"pFactionRank")].." - "..factions[fac][1].."#035ae3 ): #ffffff"..Text.."#035ae3>>",allplayers)
						end
					end
				end
			else
				sendPlayerMessage("#ff0000[Error] Matne Shoma Boland Ast!",thePlayer)
			end
		else
			sendPlayerMessage("#cdcdcdSyntax: /"..cmd.." <Text>",thePlayer)
		end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Nemitavanid Az In Cmd Estefade Konid!",thePlayer)
	end
end
addCommandHandler("d",depchat,false,false)

function depchat(thePlayer,cmd,...)
	local fac = accSys:GetPlayerData(thePlayer,"pFaction")
	if fac >= 1 and fac <= 4 then
		if ... then
			local Text = table.concat({...}," ")
			if #Text <= 60 then
				for index,allplayers in ipairs(getElementsByType("player")) do
					if getElementData(allplayers,"loggedIn") == true then
						if tonumber(accSys:GetPlayerData(allplayers,"pFaction")) == fac or getElementData(allplayers,"inFZP") == true then
							sendPlayerMessage("#0964ce<<[Bisim] "..rankNames[accSys:GetPlayerData(thePlayer,"pFactionRank")].." "..getPlayerName(thePlayer).." : #ffffff"..Text.."#0964ce>>",allplayers)
						end
					end
				end
			else
				sendPlayerMessage("#ff0000[Error] Matne Shoma Boland Ast!",thePlayer)
			end
		else
			sendPlayerMessage("#cdcdcdSyntax: /"..cmd.." <Text>",thePlayer)
		end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Nemitavanid Az In Cmd Estefade Konid!",thePlayer)
	end
end
addCommandHandler("b",depchat,false,false)


factionHelps = {}

factionHelps[1] = "/duty ==> Baraye Raftan Be Halate Anjame Vazife\n/jarime ==> Baraye Jarime Kardan\n/order ==> Baraye Daryafte Gun\n/wanted ==> Baraye Wanted Dadan Be Afrad\n/cwanted ==> Baraye Pak Kardane Wantede Afrad\n/speedc ==> Baraye Faal Kardane Doorbine Controle Sorat\n/m ==> Baraye Sohbat Dar BolandGoo\n/b ==> Estefade Dar Bisim\n/d ==> Sohbat Dar Bisime Moshtareke Department\n/take ==> Baraye Gereftane Madareke ya Amvale Afrad\n/find ==> Baraye Peyda Kardane Afrad"
factionHelps[2] = "/duty ==> Baraye Raftan Be Halate Anjame Vazife\n/order ==> Baraye Daryafte Gun\n/wanted ==> Baraye Wanted Dadan Be Afrad\n/cwanted ==> Baraye Pak Kardane Wantede Afrad\n/m ==> Baraye Sohbat Dar BolandGoo\n/b ==> Estefade Dar Bisim\n/d ==> Sohbat Dar Bisime Moshtareke Department\n/take ==> Baraye Gereftane Madareke ya Amvale Afrad\n/frisk ==> Baraye Bazresie Badani\n/find ==> Baraye Peyda Kardane Afrad"
factionHelps[3] = "/duty ==> Baraye Raftan Be Halate Anjame Vazife\n/order ==> Baraye Daryafte Gun\n/wanted ==> Baraye Wanted Dadan Be Afrad\n/cwanted ==> Baraye Pak Kardane Wantede Afrad\n/m ==> Baraye Sohbat Dar BolandGoo\n/b ==> Estefade Dar Bisim\n/d ==> Sohbat Dar Bisime Moshtareke Department\n/take ==> Baraye Gereftane Madareke ya Amvale Afrad\n/find ==> Baraye Peyda Kardane Afrad\n/og ==> Baz kardane Gate haye Zendan\n/approval ==> Forooshe Approval be Afrad(Rank +3)"
factionHelps[4] = "/duty ==> Baraye Raftan Be Halate Anjame Vazife\n/lists ==> Baraye Didan List Emergency\n/b ==> Baraye harf Zadan Dar Bisim\n/d ==> Baraye Sohbat ba baghie Organ haye Dolati\n/find ==> Baraye Find Kardane Afrad\n/heal ==> Baraye Heal Dadan Be Afrad\n/bandage ==> Forooshe Bandage Be Afrad"
factionHelps[5] = "/duty ==> Baraye Raftan Be Halate Anjame Vazife"
factionHelps[6] = "/duty ==> Baraye Raftan Be Halate Anjame Vazife\n/gl ==> Baraye Dadane Mojavez Be Afrad\n/starttest ==> Baraye Shoroo Kardane Azmoone Mojavez\n/stoptest ==> Baraye Payane Azmoone Mojavez"
factionHelps[7] = "/duty ==> Baraye Raftan Be Halate Anjame Vazife\n/news ==> Baraye Ersale Akhbar\n/startlive ==> Baraye Shoroo Kardane Live\n/mh ==> Baraye Sohbat Dar Live\n/endlive ==> Baraye Payane Live"
factionHelps[8] = "/duty ==> Baraye Raftan Be Halate Anjame Vazife\n/sadaghe ==> Baraye Didane Boodjeye Shahrdari\n/givetax ==> Baraye Komak Be Playerha\n"
factionHelps[9] = "/duty ==> Baraye Raftan Be Halate Anjame Vazife\n/lists ==> Baraye Didan List Emergency\n/fixcar ==> Baraye fix kardan khodro\n/refill ==> Baraye por kardan benzin khodro\n/tune ==> Baraye Tuninge Khodro\n/refill ==> Baraye Dadane Iteme Refill\n/repair ==> Baraye Dadane Iteme Repair Kit\n/find ==> Baraye Find Kardane Afrad"
factionHelps[10] = "/hq ==> Baraye Estefade Az Emkanate HQ\n/attack ==> Baraye Attack dadan Be Turf(Rank +7)\n/baj ==> Baraye Daryafte Baj Az Turf"
factionHelps[11] = "/hq ==> Baraye Estefade Az Emkanate HQ\n/attack ==> Baraye Attack dadan Be Turf(Rank +7)\n/baj ==> Baraye Daryafte Baj Az Turf"
factionHelps[12] = "/hq ==> Baraye Estefade Az Emkanate HQ\n/attack ==> Baraye Attack dadan Be Turf(Rank +7)\n/baj ==> Baraye Daryafte Baj Az Turf"
factionHelps[13] = "/hq ==> Baraye Estefade Az Emkanate HQ\n/attack ==> Baraye Attack dadan Be Turf(Rank +7)\n/baj ==> Baraye Daryafte Baj Az Turf"
factionHelps[14] = "/hq ==> Baraye Estefade Az Emkanate HQ\n/attack ==> Baraye Attack dadan Be Turf(Rank +7)\n/baj ==> Baraye Daryafte Baj Az Turf"
factionHelps[15] = "/hq ==> Baraye Estefade Az Emkanate HQ\n/attack ==> Baraye Attack dadan Be Turf(Rank +7)\n/baj ==> Baraye Daryafte Baj Az Turf"
factionHelps[16] = "/duty ==> Baraye Raftan Be Halate Anjame Vazife"

addCommandHandler("fhelp",function(thePlayer,cmd)
	local fac = tonumber(accSys:GetPlayerData(thePlayer,"pFaction"))
	if factionHelps[fac] then
		triggerClientEvent("showFactionHelp",thePlayer,thePlayer,factionHelps[fac])
	else
		sendPlayerMessage("#fc3600[Error]:#FFFFFF Shoma Nemitavanid Az In Cmd Estefade Konid!",thePlayer)
	end
end,false,false)


leaderhelp = {}

leaderhelp[1] = "/lc ==> Baraye Chat Ba Leader Ha \n/rv ==> Baraye Respawn Mashin Ha Estefade Mishavad \n/invite ==> Baraye Invite Afrad Be Faction Khod Estefade Mishavad \n/factionkick ==> Baraye Kick Kardan Az Faction Mitavanid Estefade Konid \n/setfrank ==> Baraye Set Kardan Rank Memeber Ha Estefade Mishavad \n/gov"
leaderhelp[2] = "/lc ==> Baraye Chat Ba Leader Ha \n/rv ==> Baraye Respawn Mashin Ha Estefade Mishavad \n/invite ==> Baraye Invite Afrad Be Faction Khod Estefade Mishavad \n/factionkick ==> Baraye Kick Kardan Az Faction Mitavanid Estefade Konid \n/setfrank ==> Baraye Set Kardan Rank Memeber Ha Estefade Mishavad \n/gov"
leaderhelp[3] = "/lc ==> Baraye Chat Ba Leader Ha \n/rv ==> Baraye Respawn Mashin Ha Estefade Mishavad \n/invite ==> Baraye Invite Afrad Be Faction Khod Estefade Mishavad \n/factionkick ==> Baraye Kick Kardan Az Faction Mitavanid Estefade Konid \n/setfrank ==> Baraye Set Kardan Rank Memeber Ha Estefade Mishavad \n/gov"
leaderhelp[4] = "/lc ==> Baraye Chat Ba Leader Ha \n/rv ==> Baraye Respawn Mashin Ha Estefade Mishavad \n/invite ==> Baraye Invite Afrad Be Faction Khod Estefade Mishavad \n/factionkick ==> Baraye Kick Kardan Az Faction Mitavanid Estefade Konid \n/setfrank ==> Baraye Set Kardan Rank Memeber Ha Estefade Mishavad \n/gov"
leaderhelp[5] = "/lc ==> Baraye Chat Ba Leader Ha \n/rv ==> Baraye Respawn Mashin Ha Estefade Mishavad \n/invite ==> Baraye Invite Afrad Be Faction Khod Estefade Mishavad \n/factionkick ==> Baraye Kick Kardan Az Faction Mitavanid Estefade Konid \n/setfrank ==> Baraye Set Kardan Rank Memeber Ha Estefade Mishavad \n/gov"
leaderhelp[6] = "/lc ==> Baraye Chat Ba Leader Ha \n/rv ==> Baraye Respawn Mashin Ha Estefade Mishavad \n/invite ==> Baraye Invite Afrad Be Faction Khod Estefade Mishavad \n/factionkick ==> Baraye Kick Kardan Az Faction Mitavanid Estefade Konid \n/setfrank ==> Baraye Set Kardan Rank Memeber Ha Estefade Mishavad \n/gov"
leaderhelp[7] = "/lc ==> Baraye Chat Ba Leader Ha \n/rv ==> Baraye Respawn Mashin Ha Estefade Mishavad \n/invite ==> Baraye Invite Afrad Be Faction Khod Estefade Mishavad \n/factionkick ==> Baraye Kick Kardan Az Faction Mitavanid Estefade Konid \n/setfrank ==> Baraye Set Kardan Rank Memeber Ha Estefade Mishavad \n/gov"
leaderhelp[8] = "/lc ==> Baraye Chat Ba Leader Ha \n/rv ==> Baraye Respawn Mashin Ha Estefade Mishavad \n/invite ==> Baraye Invite Afrad Be Faction Khod Estefade Mishavad \n/factionkick ==> Baraye Kick Kardan Az Faction Mitavanid Estefade Konid \n/setfrank ==> Baraye Set Kardan Rank Memeber Ha Estefade Mishavad \n/gov"
leaderhelp[9] = "/lc ==> Baraye Chat Ba Leader Ha \n/rv ==> Baraye Respawn Mashin Ha Estefade Mishavad \n/invite ==> Baraye Invite Afrad Be Faction Khod Estefade Mishavad \n/factionkick ==> Baraye Kick Kardan Az Faction Mitavanid Estefade Konid \n/setfrank ==> Baraye Set Kardan Rank Memeber Ha Estefade Mishavad \n/gov"
leaderhelp[10] = "/lc ==> Baraye Chat Ba Leader Ha \n/rv ==> Baraye Respawn Mashin Ha Estefade Mishavad \n/invite ==> Baraye Invite Afrad Be Faction Khod Estefade Mishavad \n/factionkick ==> Baraye Kick Kardan Az Faction Mitavanid Estefade Konid \n/setfrank ==> Baraye Set Kardan Rank Memeber Ha Estefade Mishavad \n/gov"
leaderhelp[11] = "/lc ==> Baraye Chat Ba Leader Ha \n/rv ==> Baraye Respawn Mashin Ha Estefade Mishavad \n/invite ==> Baraye Invite Afrad Be Faction Khod Estefade Mishavad \n/factionkick ==> Baraye Kick Kardan Az Faction Mitavanid Estefade Konid \n/setfrank ==> Baraye Set Kardan Rank Memeber Ha Estefade Mishavad \n/gov"
leaderhelp[12] = "/lc ==> Baraye Chat Ba Leader Ha \n/rv ==> Baraye Respawn Mashin Ha Estefade Mishavad \n/invite ==> Baraye Invite Afrad Be Faction Khod Estefade Mishavad \n/factionkick ==> Baraye Kick Kardan Az Faction Mitavanid Estefade Konid \n/setfrank ==> Baraye Set Kardan Rank Memeber Ha Estefade Mishavad \n/gov"
leaderhelp[13] = "/lc ==> Baraye Chat Ba Leader Ha \n/rv ==> Baraye Respawn Mashin Ha Estefade Mishavad \n/invite ==> Baraye Invite Afrad Be Faction Khod Estefade Mishavad \n/factionkick ==> Baraye Kick Kardan Az Faction Mitavanid Estefade Konid \n/setfrank ==> Baraye Set Kardan Rank Memeber Ha Estefade Mishavad \n/gov"
leaderhelp[14] = "/lc ==> Baraye Chat Ba Leader Ha \n/rv ==> Baraye Respawn Mashin Ha Estefade Mishavad \n/invite ==> Baraye Invite Afrad Be Faction Khod Estefade Mishavad \n/factionkick ==> Baraye Kick Kardan Az Faction Mitavanid Estefade Konid \n/setfrank ==> Baraye Set Kardan Rank Memeber Ha Estefade Mishavad \n/gov"
leaderhelp[15] = "/lc ==> Baraye Chat Ba Leader Ha \n/rv ==> Baraye Respawn Mashin Ha Estefade Mishavad \n/invite ==> Baraye Invite Afrad Be Faction Khod Estefade Mishavad \n/factionkick ==> Baraye Kick Kardan Az Faction Mitavanid Estefade Konid \n/setfrank ==> Baraye Set Kardan Rank Memeber Ha Estefade Mishavad \n/gov"
leaderhelp[16] = "/lc ==> Baraye Chat Ba Leader Ha \n/rv ==> Baraye Respawn Mashin Ha Estefade Mishavad \n/invite ==> Baraye Invite Afrad Be Faction Khod Estefade Mishavad \n/factionkick ==> Baraye Kick Kardan Az Faction Mitavanid Estefade Konid \n/setfrank ==> Baraye Set Kardan Rank Memeber Ha Estefade Mishavad \n/gov"

addCommandHandler("lhelp",function(thePlayer,cmd)
	local fac = tonumber(accSys:GetPlayerData(thePlayer,"pFaction"))
	if leaderhelp[fac] then
		triggerClientEvent("showLeaderHelp",thePlayer,thePlayer,leaderhelp[fac])
	else
		sendPlayerMessage("#fc3600[Error]:#FFFFFF Shoma Nemitavanid Az In Cmd Estefade Konid!",thePlayer)
	end
end,false,false)

dutyStatus = {}
DutyFactions = {}
DutyFactions[1] = true -- Active PD
DutyFactions[2] = true -- Active F.B.I
DutyFactions[3] = true -- Active NG
DutyFactions[4] = false -- Active Medic
DutyFactions[5] = false -- Active Fire Fighter

dutyMarker = {}
dutyPickup = {}
canDuty = {}

dutyLocations = {
-- { X , Y , Z , Int , Dim , FacID },
{219.859375,68.630859375,1005.0390625,6,0,1},
{237.3837890625,111.6669921875,1003.21875,10,0,2},
{237.2978515625,111.50390625,1003.21875,10,2,3},
{1501.8818359375,-858.8564453125,1101.6484375,5,0,4},
{2533.0024414063,-1265.8948974609,1111.7796630859,2,0,5},
}
markOwner = {}

for i=1,#dutyLocations do
	for i=1,#dutyLocations do
		dutyMarker[i] = createMarker(dutyLocations[i][1],dutyLocations[i][2],dutyLocations[i][3],"cylinder",1.50,0,0,0,0)
		dutyPickup[i] = createPickup(dutyLocations[i][1],dutyLocations[i][2],dutyLocations[i][3],3, 1275, 0)
		setElementInterior(dutyMarker[i],dutyLocations[i][4])
		setElementInterior(dutyPickup[i],dutyLocations[i][4])
		setElementDimension(dutyMarker[i],dutyLocations[i][5])
		setElementDimension(dutyPickup[i],dutyLocations[i][5])
		markOwner[dutyMarker[i]] = dutyLocations[i][6]
		
		addEventHandler("onMarkerHit",dutyMarker[i],function(thePlayer,matchingDimension)
			if ( isElement(thePlayer) ) then
				if ( getElementType(thePlayer) == "player" ) then
					if ( matchingDimension ) then
						if markOwner[source] >= 1 and markOwner[source] <= 3 then
							if accSys:GetPlayerData(thePlayer,"pFaction") >= 1 and accSys:GetPlayerData(thePlayer,"pFaction") <= 3 then
								canDuty[thePlayer] = true
							end
						else
							if markOwner[source] == accSys:GetPlayerData(thePlayer,"pFaction") then
								canDuty[thePlayer] = true
							end
						end
					end
				end
			end
		end)
		
		addEventHandler("onMarkerLeave",dutyMarker[i],function(thePlayer,matchingDimension)
			if ( isElement(thePlayer) ) then
				if ( getElementType(thePlayer) == "player" ) then
					if canDuty[thePlayer] then
						canDuty[thePlayer] = nil
					end
				end
			end
		end)
	end
end

addCommandHandler("duty",function(thePlayer,cmd)
	local myFaction = tonumber(accSys:GetPlayerData(thePlayer,"pFaction"))
	if DutyFactions[myFaction] then
		if canDuty[thePlayer] then
			if myFaction >= 1 and myFaction <= 3 then -- Department Duty
				if dutyStatus[thePlayer] then
					dutyStatus[thePlayer] = nil
					takeAllWeapons(thePlayer)
					setPedArmor(thePlayer,0)
					sendPlayerMessage("#00ff00[Faction]:#FFFFFF Shoma Az Halate #ff0000Anjame Vazife#FFFFFF Dar Omadid!",thePlayer)
				else
					dutyStatus[thePlayer] = true
					setPedArmor(thePlayer,100)
					sendPlayerMessage("#00ff00[Faction]:#FFFFFF Shoma Ham Aknoon Darhale #00ff00Anjame Vazife#FFFFFF Hastid!",thePlayer)
				end
			elseif myFaction == 5 then
				if dutyStatus[thePlayer] then
					dutyStatus[thePlayer] = nil
					takeWeapon(thePlayer,42)
					sendPlayerMessage("#00ff00[Faction]:#FFFFFF Shoma Az Halate #ff0000Anjame Vazife#FFFFFF Dar Omadid!",thePlayer)
				else
					dutyStatus[thePlayer] = true
					giveWeapon(thePlayer,42,99999999,true)
					sendPlayerMessage("#00ff00[Faction]:#FFFFFF Shoma Ham Aknoon Darhale #00ff00Anjame Vazife#FFFFFF Hastid!",thePlayer)
				end
			else -- Duty For Other Factions
				if dutyStatus[thePlayer] then
					dutyStatus[thePlayer] = nil
					sendPlayerMessage("#00ff00[Faction]:#FFFFFF Shoma Az Halate #ff0000Anjame Vazife#FFFFFF Dar Omadid!",thePlayer)
				else
					dutyStatus[thePlayer] = true
					sendPlayerMessage("#00ff00[Faction]:#FFFFFF Shoma Ham Aknoon Darhale #00ff00Anjame Vazife#FFFFFF Hastid!",thePlayer)
				end
			end
		else
			sendPlayerMessage("#ff0000[Error]:#FFFFFF Inja Nemishe Az Duty Estefade Kard!",thePlayer)
		end
	else
		sendPlayerMessage("#ff0000[Error]:#FFFFFF Shoma Nemitavanid Az In Cmd Estefade Konid!",thePlayer)
	end
end,false,false)

function getPlayerDutyStatus(thePlayer)
	if dutyStatus[thePlayer] then
		return true
	else
		return false
	end
end

addEventHandler("onPlayerJoin",getRootElement(),function()
	dutyStatus[source] = true
end)

function syncAllPl()
	for i,p in ipairs(getElementsByType("player")) do
		dutyStatus[p] = true
	end
end
syncAllPl()

function sendDepartment(msg)
	if msg and tostring(msg) then
		for index,dp in ipairs(getElementsByType("player")) do
			if getElementData(dp,"loggedIn") then
				if tonumber(accSys:GetPlayerData(dp,"pFaction")) >= 1 and tonumber(accSys:GetPlayerData(dp,"pFaction")) <= 3 then
					sendPlayerMessage("#2E8D9E<[Department]:#2E8D9E "..msg.." #4286f4>",dp)
				end
			end
		end
	end
end
addCommandHandler("lc",function(thePlayer,cmd,...)
	if accSys:GetPlayerData(thePlayer,"pFaction") >= 1 then
		if accSys:GetPlayerData(thePlayer,"pFactionRank") >= 7 then
			local fac = tonumber(accSys:GetPlayerData(thePlayer,"pFaction"))
			if ... then
				local message = table.concat({...}," ")
				for index,leaders in ipairs(getElementsByType("player")) do
					if getElementData(leaders,"loggedIn") == true then
						if accSys:GetPlayerData(leaders,"pFaction") >= 1 then
							if accSys:GetPlayerData(leaders,"pFactionRank") >= 7 then
								sendPlayerMessage(""..factions[fac][2].."<[LC] "..factions[fac][1].." "..getPlayerName(thePlayer)..": #FFFFFF"..message..""..factions[fac][2]..">",leaders)
							end
						end
					end
				end
			else
				sendPlayerMessage("#CDCDCDSyntax: /lc <Text>",thePlayer)
			end
		else
			sendPlayerMessage("#ff0000[Error]:#FFFFFF Ranke Shoma Baraye Estefade Az In CMD Kafi Nist!",thePlayer)
		end
	else
		sendPlayerMessage("#ff0000[Error]:#FFFFFF Shoma Nemitavanid Az In CMD Estefade Konid!",thePlayer)
	end
end)

function RegisterCommand(Function,Cmd)
	addCommandHandler(Function,Cmd,false,false)
end

 local AutoPolice = createPed(280,258.53515625,88.0341796875,1002.4453125)
 setElementInterior(AutoPolice,6)
 setElementRotation(AutoPolice,0,0,90)	
 setElementFrozen(AutoPolice,true)	
 local automark = createMarker(258.53515625,88.0341796875,1002.4453125,"cylinder",5.00,255,255,255,0)
 setElementInterior(automark,6)
 setElementData(AutoPolice,"PedGM",true)

addEventHandler("onMarkerLeave",getRootElement(),function(hitElement)
	if source == automark then
		if getElementType(hitElement) == "player" then
			triggerClientEvent("bebandTaslimPage",hitElement,hitElement)
		end
	end
end)


function elementClicked(btn,sts,thePlayer)
	if source == AutoPolice then
		local x,y,z = getElementPosition(thePlayer)
		if getDistanceBetweenPoints3D(258.53515625,88.0341796875,1002.4453125,x,y,z) <= 5 then
			triggerClientEvent("showtaslimpage",thePlayer,thePlayer)
		end
	end
end
addEventHandler("onElementClicked",root,elementClicked)

function getOnlineCops()
	nowcops = 0
	for index,allcop in ipairs(getElementsByType("player")) do
		if getElementData(allcop,"loggedIn") == true then
			if tonumber(accSys:GetPlayerData(allcop,"pFaction")) >= 1 and tonumber(accSys:GetPlayerData(allcop,"pFaction")) <= 3 then
				if dutyStatus[allcop] then
					nowcops = nowcops + 1
				end
			end
		end
	end
	return nowcops
end


addEvent("mikhamtaslimshamdige",true)
addEventHandler("mikhamtaslimshamdige",getRootElement(),function(thePlayer)
	local wanted = tonumber(getPlayerWantedLevel(thePlayer))
	if wanted >= 1 and wanted <= 3 then
		if getOnlineCops() == 0 then
			JailPlayer(thePlayer,1,3,0,wanted,"Mojrem "..getPlayerName(thePlayer).." Ba "..wanted.." Wanted Taslim Shod!")
			sendPlayerMessage("#00FF00[Taslim]:#FFFFFF Afarin, Shoma Khodeto Taslim Kardi!",thePlayer)
			setPlayerWantedLevel(thePlayer,0)
			setElementData(thePlayer,"iscuff",nil)
		else
			sendPlayerMessage("#FF0000[Error]:#FFFFFF Dar hale Hazer #FF0000"..getOnlineCops().."#FFFFFF Police Dar Server Online Ast!",thePlayer)
		end
	elseif wanted == 0 then
		sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Wanted Nadarid!",thePlayer)
	else
		sendPlayerMessage("#FF0000[Error]:#FFFFFF Dash Jormet Sangine, Boro Ta Gozaresheto Nadadam!",thePlayer)
	end
end)




local ticketMarker = createMarker(249.5009765625,67.9423828125,1002.6,"cylinder",1.55,25,150,255,85)
setElementInterior(ticketMarker,6)

tickets = {}

addEventHandler("onMarkerHit",ticketMarker,function(thePlayer,matchingDimension)
	if matchingDimension then
		if getElementType(thePlayer) == "player" then
			triggerClientEvent("showTicketPage",thePlayer,thePlayer)
			reloadTickets(thePlayer)
		end
	end
end)

function reloadTickets(thePlayer)
	local CheckQuery = dbQuery(accSys:getMySQLC(), "SELECT * FROM tickets;" )
	local result, numrows = dbPoll(CheckQuery, 500)
	if (result and numrows > 0) then
		for index, row in pairs(result) do
			if tonumber(row["ticketTo"]) == tonumber(accSys:GetPlayerData(thePlayer,"pID")) then
				triggerClientEvent("addTicketToPanel",thePlayer,thePlayer,tonumber(row["ticketID"]),GetPlayerNameFromID(row["ticketBy"]),GetPlayerNameFromID(row["ticketTo"]),row["ticketDate"],row["ticketReason"],row["ticketStatus"],row["ticketAmount"])
			end
		end
	end
	dbFree(CheckQuery)
end

function GetPlayerNameFromID(ID)
	local CheckQuery = dbQuery(accSys:getMySQLC(), "SELECT * FROM accounts;" )
	local result, numrows = dbPoll(CheckQuery, 500)
	if (result and numrows > 0) then
		for index, row in pairs(result) do
			if tonumber(row["pID"]) == tonumber(ID) then
				return row["pName"]
			end
		end
	end
	dbFree(CheckQuery)
end

addEvent("submitThisTicket",true)
addEventHandler("submitThisTicket",getRootElement(),function(thePlayer,ticketID,qeymat)
	local tID = tonumber(ticketID)
	local qeymat = tonumber(qeymat)
	if getPlayerMoney(thePlayer) >= qeymat then
		takePlayerMoney(thePlayer,qeymat)
		local myQH = dbQuery(accSys:getMySQLC(), "UPDATE `tickets` SET `ticketStatus` = '1' WHERE `ticketID` = '"..tID.."'")
		dbFree(myQH)
		triggerClientEvent("showTicketPage",thePlayer,thePlayer)
		reloadTickets(thePlayer)
		sendPlayerMessage("#00FF00[Ticket-System]:#FFFFFF Shoma #00FF00Jarime ID "..tID.." #FFFFFF ra Pardakht Kardid!",thePlayer)
		sendPlayerMessage("#FF0000- $"..qeymat.."",thePlayer)
		
	else
		notfSys:addNotification(thePlayer,"Poole Shoma Baraye Pardakhte Jarime Kafi Nist!","error")
	end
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


orderLocations = {
-- { X , Y , Z , Int , Dim , FacID },
{254.92773437532525,77.2050523532578125,1003.640625952525,6,0,1},
{237.814453125,124.57421875,1003.21875,10,0,2},
{238.0029296875,124.5009765625,1003.21875,10,2,3},


}


orderMarker = {}
orderPickup = {}
canOrder = {}


Orders = {} -- Registering Order System
Orders[1] = {} -- PD Order
Orders[2] = {} -- PD Order
Orders[3] = {} -- PD Order
Orders[10] = {}

Orders[1][1] = {1,weapons = {3,30,24,29,32} }
Orders[1][2] = {2,weapons = {3,25,31,22,32} }
Orders[1][3] = {4,weapons = {3,27,24,31,17} }

Orders[2][1] = {1,weapons = {3,30,24,29,32} }
Orders[2][2] = {3,weapons = {3,25,31,22} }
Orders[2][3] = {4,weapons = {1,3,27,24,31,17} }

Orders[3][1] = {1,weapons = {4,30,24,29,} }
Orders[3][2] = {3,weapons = {1,32,25,31,22} }
Orders[3][3] = {5,weapons = {1,32,27,24,31,17} }

Orders[10][1] = {1,weapons = {4,31,28,24,33,17,46,} }
Orders[10][2] = {3,weapons = {1,32,25,31,22} }
Orders[10][3] = {5,weapons = {1,32,27,24,31,17} }

-- FBI Cover System
CoverX,CoverY,CoverZ = 233.37890625,124.0380859375,1003.21875
CoverInt,CoverDim = 10,0

CoverIcon = createPickup(CoverX,CoverY,CoverZ,3,1581,0)
setElementInterior(CoverIcon,CoverInt)
setElementDimension(CoverIcon,CoverDim)

IsCover = {}

CoverSkins = {
{2},
{45},
{90},
}

RegisterCommand("cover",function(thePlayer,cmd)
	local Fac = tonumber(accSys:GetPlayerData(thePlayer,"pFaction"))
	if Fac == 2 then
		if IsCover[thePlayer] then
			IsCover[thePlayer] = nil
			sendPlayerMessage("#ff0000[Cover]:#FFFFFF Shoma Hoviate Khod ra Pas Gerefti!",thePlayer)
			setElementModel(thePlayer,tonumber(accSys:GetPlayerData(thePlayer,"pFactionSkin")))
			setPlayerNametagColor(thePlayer,47,100,225)
			
		else
			IsCover[thePlayer] = true
			sendPlayerMessage("#00ff00[Cover]:#FFFFFF Shoma Ham Aknoon Na Mahsoos Shodid!",thePlayer)
			setElementModel(thePlayer,CoverSkins[math.random(1,#CoverSkins)][1])
			setPlayerNametagColor(thePlayer,255,255,255)
			
		end
	else
		sendPlayerMessage("#ff0000[Error]:#FFFFFF Shoma Nemitavanid AZ In Cmd Estefade Konid!",thePlayer)
	end
end)

addEventHandler("onPlayerWasted",getRootElement(),function()
	if IsCover[source] then
		IsCover[source] = nil
		sendPlayerMessage("#ff0000[Cover]:#FFFFFF Shoma Hoviate Khod ra Pas Gerefti!",source)
		setElementModel(source,tonumber(accSys:GetPlayerData(source,"pFactionSkin")))
		setPlayerNametagColor(thePlayer,47,100,225)
		
	end
end)


addEventHandler("onResourceStart",resourceRoot,function(res)
	if res == getThisResource() then
		for i=1,#orderLocations do
			orderMarker[i] = createMarker(orderLocations[i][1],orderLocations[i][2],orderLocations[i][3],"cylinder",1.50,0,0,0,0)
			orderPickup[i] = createPickup(orderLocations[i][1],orderLocations[i][2],orderLocations[i][3],3, 1242, 0)
			setElementInterior(orderMarker[i],orderLocations[i][4])
			setElementInterior(orderPickup[i],orderLocations[i][4])
			setElementDimension(orderMarker[i],orderLocations[i][5])
			setElementDimension(orderPickup[i],orderLocations[i][5])
			
			addEventHandler("onMarkerHit",orderMarker[i],function(thePlayer,matchingDimension)
				if ( isElement(thePlayer) ) then
					if ( getElementType(thePlayer) == "player" ) then
						if ( matchingDimension ) then
							canOrder[thePlayer] = true
						end
					end
				end
			end)
			
			addEventHandler("onMarkerLeave",orderMarker[i],function(thePlayer,matchingDimension)
				if ( isElement(thePlayer) ) then
					if ( getElementType(thePlayer) == "player" ) then
						if canOrder[thePlayer] then
							canOrder[thePlayer] = nil
						end
					end
				end
			end)
		end
	end
end)


RegisterCommand("order",function(thePlayer,cmd,orderID)
	local myFaction = tonumber(accSys:GetPlayerData(thePlayer,"pFaction"))
	if Orders[myFaction] then
		if canOrder[thePlayer] then
			if orderID then
				local finalOrderID = math.floor(tonumber(orderID))
				if Orders[myFaction][finalOrderID] then
					local requiredRank = Orders[myFaction][finalOrderID][1]
					local myFactionRank = tonumber(accSys:GetPlayerData(thePlayer,"pFactionRank"))
					if myFactionRank >= requiredRank then
						if getPlayerDutyStatus(thePlayer) then
							for i=1,#Orders[myFaction][finalOrderID].weapons do
								giveWeapon(thePlayer,Orders[myFaction][finalOrderID].weapons[i],5000,true)
							end
							
							sendPlayerMessage("#00ff00[Department]:#FFFFFF Shoma #00ff00Package Aslahe "..finalOrderID.."#FFFFFF Ra Daryaft Kardid!",thePlayer)
						else
							sendPlayerMessage("#ff0000[Error]:#FFFFFF Shoma Dar Hale Anjame Vazife Nistid!",thePlayer)
						end
					else
						sendPlayerMessage("#ff0000[Error]:#FFFFFF Ranke Shoma Baraye Daryafte In Package Kafi Nemibashad!",thePlayer)
					end
				else
					sendPlayerMessage("#ff0000[Error]:#FFFFFF Order-ID Haye Mojaz: Az #ff00001#FFFFFF Ta #ff0000"..#Orders[myFaction].."#FFFFFF",thePlayer)
				end
			else
				sendPlayerMessage("#CDCDCDSyntax: /"..cmd.." <Order-ID>",thePlayer)
			end
		else
			sendPlayerMessage("#ff0000[Error]:#FFFFFF Inja Nemishe Az Order Estefade Kard!",thePlayer)
		end
	else
		sendPlayerMessage("#ff0000[Error]:#FFFFFF Shoma Nemitavanid AZ In Cmd Estefade Konid!",thePlayer)
	end
end)


RegisterCommand("jarime",function(thePlayer,cmd,target,meghdar,...)
	local fac = tonumber(accSys:GetPlayerData(thePlayer,"pFaction")) 
	if fac == 1 then
		if target and meghdar and ... then
			local taraf = miscSys:findPlayer(thePlayer,target)
			local amount = math.floor(tonumber(meghdar))
			local text = table.concat({...}," ")
			if taraf then
				if amount >= 1000 then
					if amount <= 50000 then
						if thePlayer ~= taraf then
							if #text <= 70 then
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
								local tickerModifier = dbQuery(accSys:getMySQLC(), "INSERT INTO `tickets` SET `ticketTo` = ?, `ticketBy`= ?, `ticketAmount` = ?, `ticketDate` = ?, `ticketReason` = ?, `ticketStatus` = ?",tonumber(accSys:GetPlayerData(taraf,"pID")),tonumber(accSys:GetPlayerData(thePlayer,"pID")),tonumber(amount),Tarikh,text,0)
								dbFree(tickerModifier)
								sendPlayerMessage("#00ff00[Jarime]:#FFFFFF Shoma #00ff00"..getPlayerName(taraf).."#FFFFFF ra Be Meghdare #00ff00$"..convertNumber(amount).."#FFFFFF Jarime Kardid!",thePlayer)
								sendPlayerMessage("#00ff00[Punishment]:#FFFFFF Shoma Tavasote Cop #00ff00"..getPlayerName(thePlayer).."#FFFFFF Meghdare #00ff00$"..convertNumber(amount).."#FFFFFF Jarime Shodid!",taraf)
								sendPlayerMessage("#00ff00[Punishment]:#FFFFFF Baraye Pardakhte Jarime Be Edare Police Moraje'e Konid!",taraf)
								
								-- Reload Data
								--dbQuery(loadTickets,{taraf},getMySQLC(), "SELECT * FROM tickets WHERE `ticketTo` = ?",tonumber(accSys:GetPlayerData(taraf,"ID")))
							else
								sendPlayerMessage("#ff0000[Error]:#FFFFFF Matne Dalile Jarime Boland Ast!",thePlayer)
							end
						else
							sendPlayerMessage("#ff0000[Error]:#FFFFFF Shoma Khodeto Nemitavanid Jarime Konid!",thePlayer)
						end
					else
						sendPlayerMessage("#ff0000[Error]:#FFFFFF Saghfe Jarime #ff0000$50,000#ffffff Mibashad!",thePlayer)
					end
				else
					sendPlayerMessage("#ff0000[Error]:#FFFFFF Meghdare Jarime Bayad Hade Aghal #ff0000$1,000#ffffff Bashe!",thePlayer)
				end
			end
		else
			sendPlayerMessage("#CDCDCDSyntax: /jarime <PartofName/ID> <Meghdar> <Dalil>",thePlayer)
		end
	else
		sendPlayerMessage("#ff0000[Error]:#FFFFFF Shoma Dar Factione #507DDEEdare Police #FFFFFFNisti",thePlayer)
	end
end)


RegisterCommand("wanted",function(thePlayer,cmd,target,meghdar,...)
	local fac = tonumber(accSys:GetPlayerData(thePlayer,"pFaction")) 
	if fac >= 1 and fac <= 3 then
		if target and meghdar and ... then
			local taraf = miscSys:findPlayer(thePlayer,target)
			local amount = math.floor(tonumber(meghdar))
			local text = table.concat({...}," ")
			if taraf then
				if amount >= 1 and amount <= 6 then
					local tarafFac = tonumber(accSys:GetPlayerData(taraf,"pFaction"))
					if tarafFac == 0 or tarafFac >= 4 then
						if tonumber(accSys:GetPlayerData(taraf,"pJail")) == 0 then
							if thePlayer ~= taraf then
								if #text <= 40 then
									local wanteds = getPlayerWantedLevel(taraf)
									if wanteds ~= 6 then
										local totalW = wanteds + amount
										if totalW >= 6 then
											setPlayerWantedLevel(taraf,6)
										else
											setPlayerWantedLevel(taraf,totalW)
										end
										
										sendPlayerMessage("#EDFF61[Wanted]:#FFFFFF Shoma Tavasote Cop #004CFF"..getPlayerName(thePlayer).." #EDFF61 +(("..amount.."))	#ffffff Wanted Daryaft Kardid!",taraf)
										
										sendPlayerMessage("#EDFF61Dalil Wanted: #FFFFFF"..text.."",taraf)
										
										
										sendDepartment("Cop "..getPlayerName(thePlayer).." Be "..getPlayerName(taraf).." Meghdare "..amount.." Wanted Dad, Dalil: "..text)
									else
										sendPlayerMessage("#ff0000[Error]:#FFFFFF Wanted Haye In Player #ff00006/6#FFFFFF Ast!",thePlayer)
									end
								else
									sendPlayerMessage("#ff0000[Error]:#FFFFFF Dalile Wanted Boland Ast!",thePlayer)
								end
							else
								sendPlayerMessage("#ff0000[Error]:#FFFFFF Be Khodet Nemitavanid Wanted Bedi!",thePlayer)
							end
						else
							sendPlayerMessage("#ff0000[Error]:#FFFFFF In Player Dar Zendan Ast!",thePlayer)
						end
					else
						sendPlayerMessage("#ff0000[Error]:#FFFFFF In Player Police Ast!",thePlayer)
					end
				else
					sendPlayerMessage("#ff0000[Error]:#FFFFFF Tedad Wanted Bayad Beyn 1~6 Bashad!",thePlayer)
				end
			end
		else
			sendPlayerMessage("#CDCDCDSyntax: /wanted <PartofName/ID> <Wanted> <Dalil>",thePlayer)
		end
	else
		sendPlayerMessage("#ff0000[Error]:#FFFFFF Shoma Nemitavanid Az In CMD Estefade Konid!",thePlayer)
	end
end)

RegisterCommand("cwanted",function(thePlayer,cmd,target,meghdar,...)
	local fac = tonumber(accSys:GetPlayerData(thePlayer,"pFaction")) 
	if fac >= 1 and fac <= 3 then
		if target and meghdar and ... then
			local taraf = miscSys:findPlayer(thePlayer,target)
			local amount = math.floor(tonumber(meghdar))
			local text = table.concat({...}," ")
			if taraf then
				if amount >= 1 and amount <= 6 then
					if thePlayer ~= taraf then
						if #text <= 40 then
							local wanteds = getPlayerWantedLevel(taraf)
							if wanteds >= 1 then
								local totalW = wanteds - amount
								if totalW <= 0 then
									setPlayerWantedLevel(taraf,0)
								else
									setPlayerWantedLevel(taraf,totalW)
								end
								
								sendPlayerMessage("#EDFF61[Wanted]:#FFFFFF Cop #004CFF"..getPlayerName(thePlayer).." #00ff00(( "..amount.." ))#ffffff Adad Az Wanted Haye Shoma ra Clear Kard!",taraf)
								
								sendPlayerMessage("#EDFF61Dalil: #FFFFFF"..text.."",taraf)
								
								
								sendDepartment("Cop "..getPlayerName(thePlayer).." Az "..getPlayerName(taraf).." Meghdare "..amount.." Wanted Clear Kard, Dalil: "..text)
							else
								sendPlayerMessage("#ff0000[Error]:#FFFFFF In Player Wanted Nadare!",thePlayer)
							end
						else
							sendPlayerMessage("#ff0000[Error]:#FFFFFF Dalile Clear Wanted Boland Ast!",thePlayer)
						end
					else
						sendPlayerMessage("#ff0000[Error]:#FFFFFF Wanted Haye Khodeto Nemitavanid Clear Konid!",thePlayer)
					end
				else
					sendPlayerMessage("#ff0000[Error]:#FFFFFF Meghdare Mojaz Baraye Wanted: 1 ta 6",thePlayer)
				end
			end
		else
			sendPlayerMessage("#CDCDCDSyntax: /cwanted <PartofName/ID> <Wanted> <Dalil>",thePlayer)
		end
	else
		sendPlayerMessage("#ff0000[Error]:#FFFFFF Shoma Nemitavanid Az In CMD Estefade Konid!",thePlayer)
	end
end)

MegaPhoneRadius = 25
local MetrazhBolandgoo = 25


function findPlayerTavasoteID(ID)
	if ID then
		if tonumber(ID) then
			for _,v in pairs(getElementsByType("player") ) do 
				if getElementData(v,"loggedIn") == true and tonumber(getElementData(v,"ID")) == tonumber(ID) then 
					return v
				end 
			end
		end
	end
	return false
end

RegisterCommand("m",function(thePlayer,cmd,...)
	local fac = tonumber(accSys:GetPlayerData(thePlayer,"pFaction"))
	if fac >= 1 and fac <= 3 then
		if ... then
			if isPedInVehicle(thePlayer) then
				local car = getPedOccupiedVehicle(thePlayer)
				local vehid = getElementID(car)
				local Text = table.concat({...}," ")
				if string.find(vehid,FactionCars[1][1]) or string.find(vehid,FactionCars[2][1]) or string.find(vehid,FactionCars[3][1]) then
					local taraf = findPlayerTavasoteID(Text)
					if taraf then
						local w = tonumber(getPlayerWantedLevel(taraf))
						local name = getPlayerName(taraf).."("..getElementData(taraf,"ID")..")"
						if w == 0 then
							if isPedInVehicle(taraf) then
								for index,nears in ipairs(getElementsByType("player")) do
									if getDistanceBetweenPoints3D(Vector3(getElementPosition(thePlayer)),Vector3(getElementPosition(nears))) <= MegaPhoneRadius then
										sendPlayerMessage("#FF0000<<[MegaPhone] "..getPlayerName(thePlayer)..":#FFF000 Player #FF0000"..name.."#FFF000 , Bezan Baghal Vagarna Wanted Migiri! #FF0000>>",nears)
									end
								end
							else
								for index,nears in ipairs(getElementsByType("player")) do
									if getDistanceBetweenPoints3D(Vector3(getElementPosition(thePlayer)),Vector3(getElementPosition(nears))) <= MegaPhoneRadius then
										sendPlayerMessage("#FF0000<<[MegaPhone] "..getPlayerName(thePlayer)..":#FFF000 Player #FF0000"..name.."#FFF000 , Stop Konid Vagarna Wanted Migirid! #FF0000>>",nears)
									end
								end
							end
						else
							if isPedInVehicle(taraf) then
								for index,nears in ipairs(getElementsByType("player")) do
									if getDistanceBetweenPoints3D(Vector3(getElementPosition(thePlayer)),Vector3(getElementPosition(nears))) <= MegaPhoneRadius then
										sendPlayerMessage("#FF0000<<[MegaPhone] "..getPlayerName(thePlayer)..":#FFF000 Player #FF0000"..name.."#FFF000 , Bezan Baghal Va Savare Mashinam Sho Vagarna Wanted Migiri! #FF0000>>",nears)
									end
								end
							else
								for index,nears in ipairs(getElementsByType("player")) do
									if getDistanceBetweenPoints3D(Vector3(getElementPosition(thePlayer)),Vector3(getElementPosition(nears))) <= MegaPhoneRadius then
										sendPlayerMessage("#FF0000<<[MegaPhone] "..getPlayerName(thePlayer)..":#FFF000 Player #FF0000"..name.."#FFF000 , Savare Mashinam Sho Vagarna Wanted Migiri! #FF0000>>",nears)
									end
								end
							end
						end
					else
						local Text = table.concat({...}," ")
						for index,nears in ipairs(getElementsByType("player")) do
							if getDistanceBetweenPoints3D(Vector3(getElementPosition(thePlayer)),Vector3(getElementPosition(nears))) <= MegaPhoneRadius then
								sendPlayerMessage("#FF0000<<[MegaPhone] "..getPlayerName(thePlayer)..":#FFF000 "..Text.." #FF0000>>",nears)
							end
						end
					end
				else
					sendPlayerMessage("#FF0000[Error]:#FFFFFF Faghat dar Khodro haye Faction Mitoonid Megaphone Bedid!",thePlayer)
				end
			else
				sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Dar Mashine Police nistid!",thePlayer)
			end
		else
			sendPlayerMessage("#CDCDCDSyntax: /m <Player / Text> <PartOfName/ID / Matn>",thePlayer)
		end
	else
		sendPlayerMessage("#fc3600[Error]:#FFFFFF Shoma Nemitooni Az In CMD Estefade Koni!",thePlayer)
	end
end)

--/m1
addCommandHandler("m1",
function(thePlayer, cmd, player)
	if tonumber(accSys:GetPlayerData(thePlayer,"pFaction")) == 1 or tonumber(accSys:GetPlayerData(thePlayer,"pFaction")) == 2 or tonumber(accSys:GetPlayerData(thePlayer,"pFaction")) == 3 then
		local theVehicle = getPedOccupiedVehicle (thePlayer)
		local vehid = getElementID(theVehicle)
		if string.find(vehid,FactionCars[1][1]) or string.find(vehid,FactionCars[2][1]) or string.find(vehid,FactionCars[3][1]) then
			
			local posX, posY, posZ = getElementPosition( theVehicle )
			local chatSphere = createColSphere( posX, posY, posZ, MetrazhBolandgoo )
			local nearbyPlayers = getElementsWithinColShape( chatSphere, "player" ) 
			local target = table.concat({player}," ")
			local find = miscSys:findPlayer(thePlayer,target)
			destroyElement( chatSphere )
			for index, nearbyPlayer in ipairs( nearbyPlayers ) do 
			if getElementData(nearbyPlayer,"loggedIn") == true then
					outputChatBox("#DAA520[O] #ff0000<<Police " .. getPlayerName(thePlayer) .. ": #FFFF00"..getPlayerName(find).." Lotfan Beist, Va Agar Na Wanted Migiri! STOP!#ff0000>>", nearbyPlayer, 255, 255, 255, true)
			end
			end
	else
		outputChatBox("#ff0000Baraye Inkar Bayad Dar Mashin Police Bashid!", thePlayer, 255, 255, 255, true)
	end
	else
		outputChatBox("#ff0000Baraye Inkar Bayad Police Bashid!", thePlayer, 255, 255, 255, true)
	end
	end
)

--/m2
addCommandHandler("m2",
function(thePlayer, cmd, player)
	if tonumber(accSys:GetPlayerData(thePlayer,"pFaction")) == 1 or tonumber(accSys:GetPlayerData(thePlayer,"pFaction")) == 2 or tonumber(accSys:GetPlayerData(thePlayer,"pFaction")) == 3 then
		local theVehicle = getPedOccupiedVehicle (thePlayer)
		local vehid = getElementID(theVehicle)
		if string.find(vehid,FactionCars[1][1]) or string.find(vehid,FactionCars[2][1]) or string.find(vehid,FactionCars[3][1]) then
			local posX, posY, posZ = getElementPosition( theVehicle )
			local chatSphere = createColSphere( posX, posY, posZ, MetrazhBolandgoo )
			local nearbyPlayers = getElementsWithinColShape( chatSphere, "player" ) 
			local target = table.concat({player}," ")
			local find = miscSys:findPlayer(thePlayer,target)
			destroyElement( chatSphere )
			for index, nearbyPlayer in ipairs( nearbyPlayers ) do 
			if getElementData(nearbyPlayer,"loggedIn") == true then
					outputChatBox("#DAA520[O] #ff0000<<Police " .. getPlayerName(thePlayer) .. ": #FFFF00"..getPlayerName(find).." Lotfan Az Mashin Piade Sho!#ff0000>>", nearbyPlayer, 255, 255, 255, true)
			end
			end
	else
		outputChatBox("#ff0000Baraye Inkar Bayad Dar Mashin Police Bashid!", thePlayer, 255, 255, 255, true)
	end
	else
		outputChatBox("#ff0000Baraye Inkar Bayad Police Bashid!", thePlayer, 255, 255, 255, true)
	end
	end
)

--/m3
addCommandHandler("m3",
function(thePlayer, cmd, player)
	if tonumber(accSys:GetPlayerData(thePlayer,"pFaction")) == 1 or tonumber(accSys:GetPlayerData(thePlayer,"pFaction")) == 2 or tonumber(accSys:GetPlayerData(thePlayer,"pFaction")) == 3 then
		local theVehicle = getPedOccupiedVehicle (thePlayer)
		local vehid = getElementID(theVehicle)
		if string.find(vehid,FactionCars[1][1]) or string.find(vehid,FactionCars[2][1]) or string.find(vehid,FactionCars[3][1]) then
			local posX, posY, posZ = getElementPosition( theVehicle )
			local chatSphere = createColSphere( posX, posY, posZ, MetrazhBolandgoo )
			local nearbyPlayers = getElementsWithinColShape( chatSphere, "player" ) 
			local target = table.concat({player}," ")
			local find = miscSys:findPlayer(thePlayer,target)
			destroyElement( chatSphere )
			for index, nearbyPlayer in ipairs( nearbyPlayers ) do 
						if getElementData(nearbyPlayer,"loggedIn") == true then
					outputChatBox("#DAA520[O] #ff0000<<Police " .. getPlayerName(thePlayer) .. ": #FFFF00"..getPlayerName(find).." Lotfan Nakoob Be Mashin Va Agar Na Wanted Migiri!#ff0000>>", nearbyPlayer, 255, 255, 255, true)
			end
			end
	else
		outputChatBox("#ff0000Baraye Inkar Bayad Dar Mashin Police Bashid!", thePlayer, 255, 255, 255, true)
	end
	else
		outputChatBox("#ff0000Baraye Inkar Bayad Police Bashid!", thePlayer, 255, 255, 255, true)
	end
	end
)

--/m4
addCommandHandler("m4",
function(thePlayer, cmd, player)
	if tonumber(accSys:GetPlayerData(thePlayer,"pFaction")) == 1 or tonumber(accSys:GetPlayerData(thePlayer,"pFaction")) == 2 or tonumber(accSys:GetPlayerData(thePlayer,"pFaction")) == 3 then
		local theVehicle = getPedOccupiedVehicle (thePlayer)
		
		local vehid = getElementID(theVehicle)
		if string.find(vehid,FactionCars[1][1]) or string.find(vehid,FactionCars[2][1]) or string.find(vehid,FactionCars[3][1]) then
			local posX, posY, posZ = getElementPosition( theVehicle )
			local chatSphere = createColSphere( posX, posY, posZ, MetrazhBolandgoo )
			local nearbyPlayers = getElementsWithinColShape( chatSphere, "player" ) 
			local target = table.concat({player}," ")
			local find = miscSys:findPlayer(thePlayer,target)
			destroyElement( chatSphere )
			for index, nearbyPlayer in ipairs( nearbyPlayers ) do 
			if getElementData(nearbyPlayer,"loggedIn") == true then
					outputChatBox("#DAA520[O] #ff0000<<Police " .. getPlayerName(thePlayer) .. ": #FFFF00"..getPlayerName(find).." Lotfan g Bezan Va Savare Mashin Sho Va Agar Na Wanted Migiri!#ff0000>>", nearbyPlayer, 255, 255, 255, true)
			end
			end
	else
		outputChatBox("#ff0000Baraye Inkar Bayad Dar Mashin Police Bashid!", thePlayer, 255, 255, 255, true)
	end
	else
		outputChatBox("#ff0000Baraye Inkar Bayad Police Bashid!", thePlayer, 255, 255, 255, true)
	end
	end
)

function getPedWeapons(ped)
	local playerWeapons = {}
	if ped and isElement(ped) and getElementType(ped) == "ped" or getElementType(ped) == "player" then
		for i=2,9 do
			local wep = getPedWeapon(ped,i)
			if wep and wep ~= 0 then
				table.insert(playerWeapons,wep)
			end
		end
	else
		return false
	end
	return playerWeapons
end

RegisterCommand("take",function(thePlayer,cmd,target,whatToTake)
	local fac = tonumber(accSys:GetPlayerData(thePlayer,"pFaction"))
	if fac >= 1 and fac <= 3 then
		if target and whatToTake then
			local finalwhat = string.lower(tostring(whatToTake))
			local taraf = miscSys:findPlayer(thePlayer,target)
			if taraf then
				if finalwhat == "mat" then
					if fac == 2 then
						if tonumber(accSys:GetPlayerData(taraf,"pMats")) >= 1 then
							accSys:SetPlayerData(taraf,"pMats",0)
							
							--SendDiscordMessage("[Material] haye ["..getPlayerName(taraf).."] Tavasote ["..getPlayerName(thePlayer).."] Take Shod!","take")
							sendPlayerMessage("#717171[Take]:#FFFFFF Shoma Tamamie #FF0000Material#FFFFFF Haye #FF0000"..getPlayerName(taraf).."#FFFFFF ra #FF0000Take#ffffff Kardid!",thePlayer)
							sendPlayerMessage("#717171[Take]:#FFFFFF Officer #FF0000"..getPlayerName(thePlayer).."#FFFFFF Tamamie #FF0000Material#FFFFFF Haye Shoma ra #FF0000Take#ffffff Kard!",taraf)
						else
							sendPlayerMessage("#fc3600[Error]:#FFFFFF In Player Material Nadare!",thePlayer)
						end
					else
						sendPlayerMessage("#fc3600[Error]:#FFFFFF Shoma Nemitooni Material Begiri!",thePlayer)
					end
				elseif finalwhat == "drug" then
					if fac == 2 then
						if tonumber(accSys:GetPlayerData(taraf,"pDrugs")) >= 1 then
							accSys:SetPlayerData(taraf,"pDrugs",0)
							
							--SendDiscordMessage("[Drug] haye ["..getPlayerName(taraf).."] Tavasote ["..getPlayerName(thePlayer).."] Take Shod!","take")
							sendPlayerMessage("#717171[Take]:#FFFFFF Shoma Tamamie #FF0000Drug#FFFFFF Haye #FF0000"..getPlayerName(taraf).."#FFFFFF ra #FF0000Take#ffffff Kardid!",thePlayer)
							sendPlayerMessage("#717171[Take]:#FFFFFF Officer #FF0000"..getPlayerName(thePlayer).."#FFFFFF Tamamie #FF0000Drug#FFFFFF Haye Shoma ra #FF0000Take#ffffff Kard!",taraf)
						else
							sendPlayerMessage("#fc3600[Error]:#FFFFFF In Player Drug Nadare!",thePlayer)
						end
					else
						sendPlayerMessage("#fc3600[Error]:#FFFFFF Shoma Nemitooni Drug Begiri!",thePlayer)
					end
				elseif finalwhat == "gun" then
					if #getPedWeapons(taraf) >= 1 then
						takeAllWeapons(taraf)
						
					--	SendDiscordMessage("[Gun] haye ["..getPlayerName(taraf).."] Tavasote ["..getPlayerName(thePlayer).."] Take Shod!","take")
						sendPlayerMessage("#717171[Take]:#FFFFFF Shoma Tamamie #FF0000Gun#FFFFFF Haye #FF0000"..getPlayerName(taraf).."#FFFFFF ra #FF0000Take#ffffff Kardid!",thePlayer)
						sendPlayerMessage("#717171[Take]:#FFFFFF Officer #FF0000"..getPlayerName(thePlayer).."#FFFFFF Tamamie #FF0000Gun#FFFFFF Haye Shoma ra #FF0000Take#ffffff Kard!",taraf)
					else
						sendPlayerMessage("#fc3600[Error]:#FFFFFF In Player Gun Nadare!",thePlayer)
					end
				elseif finalwhat == "mashin" then
					if tonumber(accSys:GetPlayerData(taraf,"pCarLic")) >= 1 then
						accSys:SetPlayerData(taraf,"pCarLic",0)
						
						--SendDiscordMessage("[Driving License] haye ["..getPlayerName(taraf).."] Tavasote ["..getPlayerName(thePlayer).."] Take Shod!","take")
						sendPlayerMessage("#717171[Take]:#FFFFFF Shoma #FF0000Driving License#FFFFFF Player #FF0000"..getPlayerName(taraf).."#FFFFFF ra #FF0000Take#ffffff Kardid!",thePlayer)
						sendPlayerMessage("#717171[Take]:#FFFFFF Officer #FF0000"..getPlayerName(thePlayer).."#FFFFFF , #FF0000Driving License#FFFFFF Shoma ra #FF0000Take#ffffff Kard!",taraf)
					else
						sendPlayerMessage("#fc3600[Error]:#FFFFFF In Player Govahiname Mashin Savari Nadare!",thePlayer)
					end
				elseif finalwhat == "motor" then
					if tonumber(accSys:GetPlayerData(taraf,"pBikeLic")) >= 1 then
						accSys:SetPlayerData(taraf,"pBikeLic",0)
						
						--SendDiscordMessage("[Motor License] haye ["..getPlayerName(taraf).."] Tavasote ["..getPlayerName(thePlayer).."] Take Shod!","take")
						sendPlayerMessage("#717171[Take]:#FFFFFF Shoma #FF0000Motor License#FFFFFF Player #FF0000"..getPlayerName(taraf).."#FFFFFF ra #FF0000Take#ffffff Kardid!",thePlayer)
						sendPlayerMessage("#717171[Take]:#FFFFFF Officer #FF0000"..getPlayerName(thePlayer).."#FFFFFF , #FF0000Motor License#FFFFFF Shoma ra #FF0000Take#ffffff Kard!",taraf)
					else
						sendPlayerMessage("#fc3600[Error]:#FFFFFF In Player Govahiname Motor Savari Nadare!",thePlayer)
					end
				else
					sendPlayerMessage("#CDCDCDSyntax: /take <PartofName/ID> <mat-drug-gun-mashin-motor>",thePlayer)
				end
			end
		else
			sendPlayerMessage("#CDCDCDSyntax: /take <PartofName/ID> <mat-drug-gun-mashin-motor>",thePlayer)
		end
	else
		sendPlayerMessage("#fc3600[Error]:#FFFFFF Shoma Nemitooni Az In CMD Estefade Koni!",thePlayer)
	end
end)
lastPos = {}
InsidePlayer = {}

function posSyncForAll()
	for index,allpl in ipairs(getElementsByType("player")) do
		if getElementInterior(allpl) == 0 then
			local xxx,yyy,zzz = getElementPosition(allpl)
			lastPos[allpl] = {xxx,yyy,zzz}
		end
	end
end

setTimer(posSyncForAll,2000,0)

function positionUpdater(thePlayer)
	if thePlayer and isElement(thePlayer) then
		local taraf = getElementData(thePlayer,"inFind")
		local X,Y,Z = getElementPosition(taraf)
		local Interior = getElementInterior(taraf)
		if Interior == 0 then
			lastPos[taraf] = {X,Y,Z}
			
			if InsidePlayer[taraf] then
				local myBlip = getElementData(thePlayer,"inFindBlip")
				local myMarker = getElementData(thePlayer,"inFindMarker")
				destroyElement(myBlip)
				destroyElement(myMarker)
				
				local nowBlip = createBlipAttachedTo(taraf,28,2,255,0,0,255,0,16383,thePlayer)
				local nowMarker = createMarker(0,0,0,"checkpoint",1.50,90,20,85,120,thePlayer)
				attachElements(nowMarker,taraf)
				setElementData(thePlayer,"inFindBlip",nowBlip)
				setElementData(thePlayer,"inFindMarker",nowMarker)
				setElementData(nowBlip,"exclusiveBlip",true)
				InsidePlayer[taraf] = nil
				setElementData(nowBlip,"blipSize",10)
				setBlipColor(nowBlip,255,0,0,255)
			end
			
		else
			if not InsidePlayer[taraf] then
				local myBlip = getElementData(thePlayer,"inFindBlip")
				local myMarker = getElementData(thePlayer,"inFindMarker")
				destroyElement(myBlip)
				destroyElement(myMarker)
				local xx,yy,zz = lastPos[taraf][1],lastPos[taraf][2],lastPos[taraf][3]
				local nowBlip = createBlip(xx,yy,zz,28,2,255,0,0,255,0,16383,thePlayer)
				local nowMarker = createMarker(xx,yy,zz,"checkpoint",1.50,90,20,85,120,thePlayer)
				setElementData(thePlayer,"inFindBlip",nowBlip)
				setElementData(thePlayer,"inFindMarker",nowMarker)
				setElementData(nowBlip,"exclusiveBlip",true)
				InsidePlayer[taraf] = true
				setElementData(nowBlip,"blipSize",10)
				setBlipColor(nowBlip,255,0,0,255)
			end
		end
	end
end

findTimer = {}

salam = true
RegisterCommand("find",function(thePlayer,cmd,target)
	local fac = tonumber(accSys:GetPlayerData(thePlayer,"pFaction"))
	if fac >= 1 and fac <= 3 then
		if target then
			if string.lower(tostring(target)) == "cancel" then -- Cancel Find
				if getElementData(thePlayer,"inFind") then
					local myBlip = getElementData(thePlayer,"inFindBlip")
					local myMarker = getElementData(thePlayer,"inFindMarker")
					destroyElement(myBlip)
					destroyElement(myMarker)
					
					setElementData(thePlayer,"inFind",nil)
					setElementData(thePlayer,"inFindBlip",nil)
					setElementData(thePlayer,"inFindMarker",nil)
					sendPlayerMessage("#0cfc07[Department]:#FFFFFF Find Cancel Shod ...",thePlayer)
					triggerClientEvent("offFindTarget",thePlayer,thePlayer)
					
					if findTimer[thePlayer] then
						if isTimer(findTimer[thePlayer]) then
							killTimer(findTimer[thePlayer])
						end
						findTimer[thePlayer] = nil
					end
				else
					sendPlayerMessage("#ff0000[Error]:#FFFFFF Shoma Kasio Find Nakared Boodi!",thePlayer)
				end
			else
				local taraf = miscSys:findPlayer(thePlayer,target)
				if taraf then
					if not getElementData(thePlayer,"inFind") then
						if not getElementData(taraf,"NoFind") then
							local nowBlip = createBlipAttachedTo(taraf,28,2,255,0,0,255,0,16383,thePlayer)
							local nowMarker = createMarker(0,0,0,"checkpoint",1.50,90,20,85,120,thePlayer)
							setElementData(nowBlip,"blipSize",10)
							setBlipColor(nowBlip,255,0,0,255)
							attachElements(nowMarker,taraf)
							setElementData(thePlayer,"inFind",taraf)
							setElementData(thePlayer,"inFindBlip",nowBlip)
							setElementData(thePlayer,"inFindMarker",nowMarker)
							findTimer[thePlayer] = setTimer(positionUpdater,1000,0,thePlayer)
							setElementData(nowBlip,"exclusiveBlip",true)
							sendPlayerMessage("#0cfc07[Department]:#FFFFFF Player #0cfc07"..getPlayerName(taraf).."#FFFFFF Find Shod!",thePlayer)
							triggerClientEvent("syncFindTarget",thePlayer,thePlayer,taraf)
						else
							sendPlayerMessage("#ff0000[Error]:#FFFFFF In Fard Ro Nemitavanid Find Konid!",thePlayer)
						end
					else
						sendPlayerMessage("#ff0000[Error]:#FFFFFF Shoma Darhale Hazer Yek Nafar Ro Find kardid!",thePlayer)
					end
				end
			end
		else
			sendPlayerMessage("#CDCDCDSyntax: /find <PartofName/ID (or) cancel>",thePlayer)
		end
	elseif fac == 4 or fac == 5 or fac == 9 then
		if target then
			if string.lower(tostring(target)) == "cancel" then -- Cancel Find
				if getElementData(thePlayer,"inFind") then
					local myBlip = getElementData(thePlayer,"inFindBlip")
					local myMarker = getElementData(thePlayer,"inFindMarker")
					destroyElement(myBlip)
					destroyElement(myMarker)
					
					setElementData(thePlayer,"inFind",nil)
					setElementData(thePlayer,"inFindBlip",nil)
					setElementData(thePlayer,"inFindMarker",nil)
					sendPlayerMessage("#0cfc07[Find]:#FFFFFF Cancel Shod ...",thePlayer)
					triggerClientEvent("offFindTarget",thePlayer,thePlayer)
					
					if findTimer[thePlayer] then
						if isTimer(findTimer[thePlayer]) then
							killTimer(findTimer[thePlayer])
						end
						findTimer[thePlayer] = nil
					end
				else
					sendPlayerMessage("#ff0000[Error]:#FFFFFF Shoma Kasio Find Nakared Boodi!",thePlayer)
				end
			else
				local taraf = miscSys:findPlayer(thePlayer,target)
				if taraf then
					if not getElementData(thePlayer,"inFind") then
						--outputDebugString(getElementData(taraf,"emergencyCall"))
						if getElementData(taraf,"emergencyCall") and tonumber(getElementData(taraf,"emergencyCall")) == fac then
							if not getElementData(taraf,"NoFind") then
								local nowBlip = createBlipAttachedTo(taraf,28,2,255,0,0,255,0,16383,thePlayer)
								local nowMarker = createMarker(0,0,0,"checkpoint",1.50,90,20,85,120,thePlayer)
								setElementData(nowBlip,"blipSize",10)
								setBlipColor(nowBlip,255,0,0,255)
								attachElements(nowMarker,taraf)
								setElementData(thePlayer,"inFind",taraf)
								setElementData(thePlayer,"inFindBlip",nowBlip)
								setElementData(thePlayer,"inFindMarker",nowMarker)
								findTimer[thePlayer] = setTimer(positionUpdater,1000,0,thePlayer)
								setElementData(nowBlip,"exclusiveBlip",true)
								setElementData(taraf,"emergencyCall",0)
								sendPlayerMessage("#0cfc07[Find]:#FFFFFF Player #0cfc07"..getPlayerName(taraf).."#FFFFFF Find Shod!",thePlayer)
								sendPlayerMessage("#0cfc07[Emergency]:#FFFFFF Darkhaste Shoma Tavasote #0cfc07"..getPlayerName(thePlayer).."#FFFFFF Accept Shod!",taraf)
								
								triggerClientEvent("syncFindTarget",thePlayer,thePlayer,taraf)
							else
								sendPlayerMessage("#ff0000[Error]:#FFFFFF In Fard Ro Nemitavanid Find Konid!",thePlayer)
							end
						else
							sendPlayerMessage("#ff0000[Error]:#FFFFFF In Fard Ro Nemitavanid Find Konid",thePlayer)
						end
					else
						sendPlayerMessage("#ff0000[Error]:#FFFFFF Shoma Darhale Hazer Yek Nafar Ro Find kardid!",thePlayer)
					end
				end
			end
		else
			sendPlayerMessage("#CDCDCDSyntax: /find <PartofName/ID (or) cancel>",thePlayer)
		end 
	elseif tonumber(accSys:GetPlayerData(thePlayer,"pHelper")) >= 1 then
		if target then
			if string.lower(tostring(target)) == "cancel" then -- Cancel Find
				if getElementData(thePlayer,"inFind") then
					local myBlip = getElementData(thePlayer,"inFindBlip")
					local myMarker = getElementData(thePlayer,"inFindMarker")
					destroyElement(myBlip)
					destroyElement(myMarker)
					
					setElementData(thePlayer,"inFind",nil)
					setElementData(thePlayer,"inFindBlip",nil)
					setElementData(thePlayer,"inFindMarker",nil)
					sendPlayerMessage("#0cfc07[Helper-System]:#FFFFFF Find Cancel Shod ...",thePlayer)
					triggerClientEvent("offFindTarget",thePlayer,thePlayer)
					
					if findTimer[thePlayer] then
						if isTimer(findTimer[thePlayer]) then
							killTimer(findTimer[thePlayer])
						end
						findTimer[thePlayer] = nil
					end
				else
					sendPlayerMessage("#ff0000[Error]:#FFFFFF Shoma Kasio Find Nakared Boodi!",thePlayer)
				end
			else
				local taraf = miscSys:findPlayer(thePlayer,target)
				if taraf then
					if tonumber(accSys:GetPlayerData(taraf,"pLevel")) <= 5 then
						if not getElementData(thePlayer,"inFind") then
							local nowBlip = createBlipAttachedTo(taraf,28,2,255,0,0,255,0,16383,thePlayer)
							local nowMarker = createMarker(0,0,0,"checkpoint",1.50,90,20,85,120,thePlayer)
							setElementData(nowBlip,"blipSize",10)
							setBlipColor(nowBlip,255,0,0,255)
							attachElements(nowMarker,taraf)
							setElementData(thePlayer,"inFind",taraf)
							setElementData(thePlayer,"inFindBlip",nowBlip)
							setElementData(thePlayer,"inFindMarker",nowMarker)
							findTimer[thePlayer] = setTimer(positionUpdater,1000,0,thePlayer)
							setElementData(nowBlip,"exclusiveBlip",true)
							sendPlayerMessage("#0cfc07[Helper-System]:#FFFFFF Player #0cfc07"..getPlayerName(taraf).."#FFFFFF Find Shod!",thePlayer)
							triggerClientEvent("syncFindTarget",thePlayer,thePlayer,taraf)
						end
					else
						sendPlayerMessage("#ff0000[Error]:#FFFFFF Levele In Player Bayad Zire 5 Bashe!",thePlayer)
					end
				end
			end
		else
			sendPlayerMessage("#CDCDCDSyntax: /find <PartofName/ID (or) 0>",thePlayer)
		end
	else
		sendPlayerMessage("#ff0000[Error]:#FFFFFF Shoma Nemitavanid Az In CMD Estefade Konid!",thePlayer)
	end
end)

addEventHandler("onPlayerQuit",getRootElement(),function(qtp)
	for i,v in ipairs(getElementsByType("player")) do
		if getElementData(v,"inFind") == source then
			local myBlip = getElementData(v,"inFindBlip")
			local myMarker = getElementData(v,"inFindMarker")
			destroyElement(myBlip)
			destroyElement(myMarker)
			
			setElementData(v,"inFind",nil)
			setElementData(v,"inFindBlip",nil)
			setElementData(v,"inFindMarker",nil)
			sendPlayerMessage("#0cfc07[Department]:#FFFFFF Taraf Az Server Raft ("..qtp..")",v)
			triggerClientEvent("offFindTarget",v,v)
			
			if findTimer[v] then
				if isTimer(findTimer[v]) then
					killTimer(findTimer[v])
				end
				findTimer[v] = nil
			end
		end
	end
end)



WeaponsTable = {}

addCommandHandler("frisk",
function(thePlayer, cmd, player)
	if accSys:GetPlayerData(thePlayer,"pFaction") == 2 or accSys:GetPlayerData(thePlayer,"pFaction") == 1 and accSys:GetPlayerData(thePlayer,"pFactionRank") == 7 or accSys:GetPlayerData(thePlayer,"pFaction") == 3 and accSys:GetPlayerData(thePlayer,"pFactionRank") == 7  then
		if player then
			local find = miscSys:findPlayer ( thePlayer,player )
			if find then
				WeaponsTable[find] = ""
				for i=1,12 do
					if getPedWeapon(find,i) ~= 0 then
						WeaponsTable[find] = WeaponsTable[find].." #ff0000|#FFFFFF "..getWeaponNameFromID(getPedWeapon(find,i))
					end
				end
				local x,y,z = getElementPosition(thePlayer)
				local mx,my,mz = getElementPosition(find)
				if getDistanceBetweenPoints3D(x,y,z,mx,my,mz) < 6.5 then
					sendPlayerMessage("#ff0000[Frisk]:#ffffff Natije Bazresi Badani: #ff0000 "..getPlayerName(find).."", thePlayer, 255, 255, 255, true)
					sendPlayerMessage("#ff0000Mavad AslaheSazi: #FFFFFF"..accSys:GetPlayerData(find,"pMats").."gr", thePlayer, 255, 255, 255, true)
					sendPlayerMessage("#ff0000Mavad Mokhader: #FFFFFF"..accSys:GetPlayerData(find,"pDrugs").."gr", thePlayer, 255, 255, 255, true)
					if #WeaponsTable[find] >= 1 then
						sendPlayerMessage("#ff0000Aslaheha: #FFFFFF"..WeaponsTable[find].." #ff0000|#FFFFFF", thePlayer, 255, 255, 255, true)
					else
						sendPlayerMessage("#ff0000Aslaheha: #FFFFFFNadare", thePlayer, 255, 255, 255, true)
					end
				else
					sendPlayerMessage("#ff0000[Error]:#ffffffIn Player Az Shoma Fasele Darad!", thePlayer, 255, 255, 255, true)
				end
			end
		else
			sendPlayerMessage("#cdcdcdSyntax: /frisk <PartOfName/ID>", thePlayer, 205, 205, 205, true)
		end
	else
		sendPlayerMessage("#ff0000[Error]:#FFFFFF Shoma Nemitavanid Az In CMD Estefade Konid!",thePlayer)
	end
end)
-- FactionCars = {
-- 	{ "carpd",1},
-- 	{ "carfbi",2},
-- 	{ "NgCar",3},
-- 	{ "Pezeshk",4},
-- 	{ "FireDepartment",5},
-- 	{ "Amozesh",6},
-- 	{ "Khabarnegar",7},
-- 	{ "SchoolInstructor",8},
-- 	{ "TaxiCompanyCar",9},
-- 	{ "HitmanAgencyCar",10},
-- 	{ "mech_Car",11},
-- 	{ "yakuza",12},
-- 	{ "Virus",13},
-- 	{ "Albania",14},
-- 	{ "Avengers",15},



FactionCars = {
	{ "LSPD",1},
	{ "PoliceFederal",2},
	{ "NationalGuard",3},
	{ "AmbulanceDep",4},
	{ "FireDepartment",5},
	{ "Shahrdar",6},
	{ "NewsReporter",7},
	{ "SchoolInstructor",8},
	{ "TaxiCompanyCar",9},
	{ "HitmanAgencyCar",10},
	{ "MechanicVeh",11},
	{ "GroveMafia",12},
	{ "BallasMafia",13},
	{ "VagosMafia",14},
	{ "AztecasMafia",15},
}

function isVehicleEmpty( vehicle )
	if not isElement( vehicle ) or getElementType( vehicle ) ~= "vehicle" then
		return true
	end

	local passengers = getVehicleMaxPassengers( vehicle )
	if type( passengers ) == 'number' then
		for seat = 0, passengers do
			if getVehicleOccupant( vehicle, seat ) then
				return false
			end
		end
	end
	return true
end

function isVehicleOccupied(vehicle)
    assert(isElement(vehicle) and getElementType(vehicle) == "vehicle", "Bad argument @ isVehicleOccupied [expected vehicle, got " .. tostring(vehicle) .. "]")
    local _, occupant = next(getVehicleOccupants(vehicle))
    return occupant and true, occupant
end

addEventHandler ( "onVehicleStartEnter", getRootElement(),
function ( player, seat, jacked ) 
	if seat == 0 then
		local vehModel = getElementModel(source)
		if bikes[vehModel] then
			if accSys:GetPlayerData(player,"pBikeLic") == 0 then
				--cancelEvent()
				outputChatBox("#ff0000 Shoma Govahiname Motor Savari Nadarid",source,255,255,255,true)
				return false
			end
		end
		if aircrafts[vehModel] then
			if accSys:GetPlayerData(player,"pFlightLic") == 0 then
			--	cancelEvent()
				outputChatBox("#ff0000 Shoma Govahiname Parvaz Nadarid",source,255,255,255,true)
				return false
			end
		end
		if boats[vehModel] then
			if accSys:GetPlayerData(player,"pSailLic") == 0 then
			--	cancelEvent()
				outputChatBox("#ff0000 Shoma Govahiname Ghayegh Savari Nadarid",source,255,255,255,true)
				return false
			end
		end
		if not boats[vehModel] and not aircrafts[vehModel] and not bikes[vehModel] and not docharkhe[vehModel] then
			if accSys:GetPlayerData(player,"pCarLic") == 0 then
			--	cancelEvent()
				outputChatBox("#ff0000 Shoma Govahiname Mashin Savari Nadarid",source,255,255,255,true)
				return false
			end
		end
		local vehid = getElementID ( source )
		for i=1 , #FactionCars do
			if string.find(vehid,FactionCars[i][1]) then
				if FactionCars[i][2] == 1 then
					if accSys:GetPlayerData(player,"pFaction") ~= 1 
					and accSys:GetPlayerData(player,"pFaction") ~= 2
					and accSys:GetPlayerData(player,"pFaction") ~= 3 then
					cancelEvent()
					adminSys:OutPutChat ( "#fc3600Shoma Nemitavanid Savare In Khodro Shavid!", player, 230,0,0 ,true) 
				end
			elseif FactionCars[i][2] == 2 then
				if accSys:GetPlayerData(player,"pFaction") ~= 2
				and accSys:GetPlayerData(player,"pFaction") ~= 3 then
				cancelEvent()
				adminSys:OutPutChat ( "#fc3600Shoma Nemitavanid Savare In Khodro Shavid!", player, 230,0,0 ,true) 
				end
			else
				if accSys:GetPlayerData(player,"pFaction") ~= FactionCars[i][2] then
				cancelEvent()
				adminSys:OutPutChat ( "#fc3600Shoma Nemitavanid Savare In Khodro Shavid!", player, 230,0,0 ,true) 
					end
				end
			end
		end
	end
end)


addCommandHandler("rv",
function(thePlayer, cmd)
if accSys:GetPlayerData(thePlayer,"pFaction") > 0 and accSys:GetPlayerData(thePlayer,"pFactionRank") > 5 then 
local MyFactionID = tonumber(accSys:GetPlayerData(thePlayer,"pFaction"))
if FactionCars[MyFactionID] then
	for index, FactionMembers in ipairs(getElementsByType("player")) do 
		if accSys:GetPlayerData(FactionMembers,"pFaction") == MyFactionID then
			adminSys:OutPutChat(""..factions[MyFactionID][2].."[Faction]: #FFFFFF Khodro Haye Faction Tavasote "..factions[MyFactionID][2]..""..getPlayerName(thePlayer).." #ffffffRespawn Shodand!", FactionMembers, 255, 255, 255, true)
		end
	end
	for index, AllCars in ipairs(getElementsByType("vehicle")) do 
		local AllCarsID = getElementID ( AllCars )
		if string.find(AllCarsID,FactionCars[MyFactionID][1]) then
			if isVehicleEmpty(AllCars) then
				respawnVehicle(AllCars)
				setElementData(AllCars,"fuel",100)
				setVehicleEngineState(AllCars,false)
				setElementData(AllCars,"nowKm",0)
			end
		end
	end
else
	adminSys:OutPutChat ( "#fc3800[Error]:#FFFFFF Factione Shoma Mashin Nadare!", thePlayer, 230,0,0 ,true) 
end
else
adminSys:OutPutChat("#fc3600[Error]:#FFFFFF Shoma Nemitooni Az In CMD Estefade Koni!",thePlayer)
end
end,false,false)


-- ETC

for index,hamemashina in ipairs(getElementsByType("vehicle")) do
	if string.find(getElementID(hamemashina),"PoliceFederal") then
		setVehicleColor(hamemashina,0,0,0,0,0,0)
	end
end

vehSiren = {}
redCorona = {}
blueCorona = {}

for index,ng_cars in ipairs(getElementsByType("vehicle")) do
	if string.find(getElementID(ng_cars),"NationalGuard6") or 
	string.find(getElementID(ng_cars),"NationalGuard7") or 
	string.find(getElementID(ng_cars),"NationalGuard8") or 
	string.find(getElementID(ng_cars),"NationalGuard9") or 
	string.find(getElementID(ng_cars),"NationalGuard10") or 
	string.find(getElementID(ng_cars),"NationalGuard11") or 
	string.find(getElementID(ng_cars),"NationalGuard12") or 
	string.find(getElementID(ng_cars),"NationalGuard13") then
		setVehicleColor(ng_cars,0,0,255,255,255,255,255,255,255,255,255,255)
		vehSiren[ng_cars] = createObject(1930,0,0,0)
		setObjectScale(vehSiren[ng_cars],0.75)
		attachElements(vehSiren[ng_cars],ng_cars,0,0.2,0.63)
		
		blueCorona[ng_cars] = createMarker(0,0,0,"corona",0.6,0,0,255,0)
		attachElements(blueCorona[ng_cars],ng_cars,0.3,0.1,0.6)
		
		redCorona[ng_cars] = createMarker(0,0,0,"corona",0.6,255,0,0,0)
		attachElements(redCorona[ng_cars],ng_cars,-0.3,0.1,0.6)
		setVehicleHandling(ng_cars,"maxVelocity",340)
		setVehicleHandling(ng_cars,"dragCoeff",0)
		setVehicleHandling(ng_cars,"engineAcceleration",35)
		setVehicleHandling(ng_cars,"tractionMultiplier",1.7)
		setVehicleHandling(ng_cars,"tractionLoss",1.2)
		setVehicleHandling(ng_cars,"mass",3200)
		setVehicleHandling(ng_cars,"collisionDamageMultiplier",0.1)
		
	end
end


for index,PD_cars in ipairs(getElementsByType("vehicle")) do
	if string.find(getElementID(PD_cars),"LSPD") then
		if string.find(getElementID(PD_cars),"LSPD_") then
			setVehicleColor(PD_cars,187,187,187,187,187,187,187,187,187,187,187,187)
		elseif string.find(getElementID(PD_cars),"LSPDR") then
			setVehicleColor(PD_cars,0,0,0,0,0,0,0,0,0,0,0,0)
		elseif string.find(getElementID(PD_cars),"LSPDX") then
			vehSiren[PD_cars] = createObject(1930,0,0,0)
			setObjectScale(vehSiren[PD_cars],0.75)
			attachElements(vehSiren[PD_cars],PD_cars,0,0.2,0.63)
			
			blueCorona[PD_cars] = createMarker(0,0,0,"corona",0.6,0,0,255,0)
			attachElements(blueCorona[PD_cars],PD_cars,0.3,0.1,0.6)
			
			redCorona[PD_cars] = createMarker(0,0,0,"corona",0.6,255,0,0,0)
			attachElements(redCorona[PD_cars],PD_cars,-0.3,0.1,0.6)
			setVehicleColor(PD_cars,0,80,255,205,205,205)
		end
	end
end

vs = {}

function toggleVehicleSirens(thePlayer)
	if isPedInVehicle(thePlayer) then
		local veh = getPedOccupiedVehicle(thePlayer)
		local vehid = getElementID(veh)
		if string.find(vehid, "LSPDX") or
		string.find(getElementID(veh),"NationalGuard6") or 
		string.find(getElementID(veh),"NationalGuard7") or 
		string.find(getElementID(veh),"NationalGuard8") or 
		string.find(getElementID(veh),"NationalGuard9") or 
		string.find(getElementID(veh),"NationalGuard10") or 
		string.find(getElementID(veh),"NationalGuard11") or 
		string.find(getElementID(veh),"NationalGuard12") or 
		string.find(getElementID(veh),"NationalGuard13") then
			if vs[veh] then
				vs[veh] = nil
				triggerClientEvent("turnOffSirens",getRootElement(),veh)
				sendPlayerMessage("#FF0000Azhir Khamoosh Shod!",thePlayer)
				setElementAlpha(blueCorona[veh],0)
				setElementAlpha(redCorona[veh],0)
				if lightTimer[veh] then
					if isTimer(lightTimer[veh]) then
						killTimer(lightTimer[veh])
					end
					lightTimer[veh] = nil
				end
			else
				vs[veh] = true
				triggerClientEvent("turnOnSirens",getRootElement(),veh)
				sendPlayerMessage("#00FF00Azhir Roshan Shod!",thePlayer)
				setElementAlpha(blueCorona[veh],255)
				setElementAlpha(redCorona[veh],255)
				if lightTimer[veh] then
					if isTimer(lightTimer[veh]) then
						killTimer(lightTimer[veh])
					end
					lightTimer[veh] = nil
				end
				lightTimer[veh] = setTimer(moveLights,100,0,veh)
				
			end
		else
			unbindKey(thePlayer,"H","down",toggleVehicleSirens)
		end
	else
		unbindKey(thePlayer,"H","down",toggleVehicleSirens)
	end
end

addEventHandler("onVehicleEnter",getRootElement(),function(thePlayer)
	local veh = source
	local vehid = getElementID(veh)
	if string.find(getElementID(veh), "LSPDX") or
		string.find(getElementID(veh),"NationalGuard6") or 
		string.find(getElementID(veh),"NationalGuard7") or 
		string.find(getElementID(veh),"NationalGuard8") or 
		string.find(getElementID(veh),"NationalGuard9") or 
		string.find(getElementID(veh),"NationalGuard10") or 
		string.find(getElementID(veh),"NationalGuard11") or 
		string.find(getElementID(veh),"NationalGuard12") or 
		string.find(getElementID(veh),"NationalGuard13") then
		bindKey(thePlayer,"H","down",toggleVehicleSirens)
	end
end)

addEventHandler("onVehicleExit",getRootElement(),function(thePlayer)
	unbindKey(thePlayer,"H","down",toggleVehicleSirens)
end)--]]

lightModel = {}
lightTimer = {}

function moveLights(vehicle)
	if lightModel[vehicle] then
		attachElements(redCorona[vehicle],vehicle,0.3,0.1,0.6)
		attachElements(blueCorona[vehicle],vehicle,-0.3,0.1,0.6)
		lightModel[vehicle] = nil
	else
		attachElements(redCorona[vehicle],vehicle,-0.3,0.1,0.6)
		attachElements(blueCorona[vehicle],vehicle,0.3,0.1,0.6)
		lightModel[vehicle] = true
	end
end


local cellGates = {


}



cell = {}
cellmark = {}
markid = {}
cellstat = {}
moveZ = {}

for i=1,#cellGates do
	cellmark[i] = createMarker(cellGates[i][5],cellGates[i][6],cellGates[i][7],"cylinder",cellGates[i][9],255,255,255,0)
	setElementInterior(cellmark[i],3)
	cell[cellmark[i]] = createObject(cellGates[i][8],cellGates[i][1],cellGates[i][2],cellGates[i][3])
	setElementInterior(cell[cellmark[i]],3)
	setElementRotation(cell[cellmark[i]],0,0,cellGates[i][4])
	markid[cellmark[i]] = i
	cellstat[cell[cellmark[i]]] = 0
	moveZ[cell[cellmark[i]]] = cellGates[i][10]
	
end


pMark = {}
addEventHandler("onMarkerHit",getRootElement(),function(thePlayer,matchingDimension)
	if isElement(thePlayer) then
		if getElementType(thePlayer) == "player" then
			if matchingDimension then
				if not pMark[thePlayer] then
					pMark[thePlayer] = source
				end
			end
		end
	end
end)

addEventHandler("onMarkerLeave",getRootElement(),function(thePlayer,matchingDimension)
	if isElement(thePlayer) then
		if getElementType(thePlayer) == "player" then
			if pMark[thePlayer] then
				pMark[thePlayer] = nil
			end
		end
	end
end)

ctime = {}
healRequest = {}
healTimer = {}
HealCash = 100

RegisterCommand("heal",function(thePlayer,cmd,target)
	local fac = tonumber(accSys:GetPlayerData(thePlayer,"pFaction"))
	if fac == 4 then
		if target then
			local taraf = miscSys:findPlayer(thePlayer,target)
			if taraf then
				if isPedInVehicle(thePlayer) then
					local myVeh = getPedOccupiedVehicle(thePlayer)
					if isPedInVehicle(taraf) then
						local TarafVeh = getPedOccupiedVehicle(taraf)
						if TarafVeh == myVeh then
							if getElementHealth(taraf) <= 99 then
								local VehID = getElementID(myVeh)
								if string.find(VehID,"AmbulanceDep") then
									if getPlayerMoney(taraf) >= HealCash then
										takePlayerMoney(taraf,HealCash)
										givePlayerMoney(thePlayer,HealCash)
										setElementHealth(taraf,100)
										triggerClientEvent("ejectPlayerFromVeh",taraf,taraf)
										sendPlayerMessage("#00cc00[Health]:#FFFFFF In Fard Darman Shod!",thePlayer)
										sendPlayerMessage("#00cc00[Health]:#FFFFFF Shoma Tavasote #00CC00"..getPlayerName(thePlayer).."#FFFFFF Darman Shodi!",taraf)
										if healRequest[taraf] then
											healRequest[taraf] = nil
										end
										
										if healTimer[taraf] then
											if isTimer(healTimer[taraf]) then
												killTimer(healTimer[taraf])
											end
											healTimer[taraf] = nil
										end
									else
										sendPlayerMessage("#ff0000[Error]:#FFFFFF In Bande Khoda Hata $"..HealCash.." Ham Nadare!",thePlayer)
									end
								else
									sendPlayerMessage("#ff0000[Error]:#FFFFFF Baraye Darman Hatman Bayad Dar Mashin Haye Faction Bashid!",thePlayer)
								end
							else
								sendPlayerMessage("#ff0000[Error]:#FFFFFF Ishoon Dar Salamate Kamel be Sar Mibarand!",thePlayer)
							end
						else
							sendPlayerMessage("#ff0000[Error]:#FFFFFF Shoma Savare Mashini Va Ishoon Dar Mashine Shoma Nist!",thePlayer)
						end
					else
						sendPlayerMessage("#ff0000[Error]:#FFFFFF Shoma Savare Mashini Va Ishoon Dar Mashine Shoma Nist!",thePlayer)
					end
				else
					if not isPedInVehicle(taraf) then
						if not healRequest[taraf] then
							if getElementHealth(taraf) <= 99 then
								healRequest[taraf] = thePlayer
								sendPlayerMessage("#00cc00[Health]:#FFFFFF Darkhaste Darman Ersal Shod: "..getPlayerName(taraf).."",thePlayer)
								sendPlayerMessage("#00cc00[Health]:#FFFFFF Doctor "..getPlayerName(thePlayer).." Mikhad Darmanet Kone!",taraf)
								sendPlayerMessage("#00cc00[Health]:#FFFFFF Baraye Ghabool #00ff00/aheal #ffffffBaraye Rad Kardan #ff0000/rheal",taraf)
								healTimer[taraf] = setTimer(function(Player)
									if healRequest[Player] then
										healRequest[Player] = nil
									end
									
									if healTimer[Player] then
										if isTimer(healTimer[Player]) then
											killTimer(healTimer[Player])
										end
										healTimer[Player] = nil
									end
								end,15000,1,taraf)
							else
								sendPlayerMessage("#ff0000[Error]:#FFFFFF Ishoon Dar Salamate Kamel be Sar Mibarand!",thePlayer)
							end
						else
							sendPlayerMessage("#ff0000[Error]:#FFFFFF Ishoon Darhale Darman Shodan Tavasote Yek Doctore Dige Mibashad!",thePlayer)
						end
					else
						sendPlayerMessage("#ff0000[Error]:#FFFFFF In Fard Dakhele Mashin Mibashad!",thePlayer)
					end
				end
			end
		else
			sendPlayerMessage("#cdcdcdSyntax: /heal <PartOfName/ID>",thePlayer)
		end
	else
		sendPlayerMessage("#ff0000[Error]:#FFFFFF Shoma Nemitavanid Az In CMD Estefade Konid!",thePlayer)
	end
end)


addCommandHandler("aheal",function(thePlayer,cmd)
	if healRequest[thePlayer] then
		if getElementHealth(thePlayer) <= 99 then
			if getPlayerMoney(thePlayer) >= HealCash then
				takePlayerMoney(thePlayer,HealCash)
				setElementHealth(thePlayer,100)
				sendPlayerMessage("#00cc00[Health]:#FFFFFF Shoma Darman Shodi!",thePlayer)
				
				local TarafMedic = healRequest[thePlayer]
				if isElement(TarafMedic) and getElementType(TarafMedic) == "player" then
					givePlayerMoney(TarafMedic,HealCash)
					sendPlayerMessage("#00cc00[Accepted]:#FFFFFF Darkhaste Shoma Tavasote #00CC00"..getPlayerName(thePlayer).."#FFFFFF Accept Shod! +$"..HealCash.."",TarafMedic)
				end
				
				if healRequest[thePlayer] then
					healRequest[thePlayer] = nil
				end
				
				if healTimer[thePlayer] then
					if isTimer(healTimer[thePlayer]) then
						killTimer(healTimer[thePlayer])
					end
					healTimer[thePlayer] = nil
				end
			else
				sendPlayerMessage("#ff0000[Error]:#FFFFFF Shoma Poolet Kafi Nist!",thePlayer)
			end
		else
			sendPlayerMessage("#ff0000[Error]:#FFFFFF Shoma Joonet Pore!",thePlayer)
		end
	else
		sendPlayerMessage("#ff0000[Error]:#FFFFFF Kasi Be Shoma Darkhaste Darman Nadade!",thePlayer)
	end
end)


addCommandHandler("rheal",function(thePlayer,cmd)
	if healRequest[thePlayer] then
		sendPlayerMessage("#ff0000[Health]:#FFFFFF Darkhaste Darman Reject Shod!",thePlayer)
		local TarafMedic = healRequest[thePlayer]
		if isElement(TarafMedic) and getElementType(TarafMedic) == "player" then
			sendPlayerMessage("#ff0000[Rejected]:#FFFFFF Darkhaste Shoma Tavasote #00CC00"..getPlayerName(thePlayer).."#FFFFFF Reject Shod!",TarafMedic)
		end
		if healRequest[thePlayer] then
			healRequest[thePlayer] = nil
		end
		if healTimer[thePlayer] then
			if isTimer(healTimer[thePlayer]) then
				killTimer(healTimer[thePlayer])
			end
			healTimer[thePlayer] = nil
		end
	else
		sendPlayerMessage("#ff0000[Error]:#FFFFFF Kasi Be Shoma Darkhaste Darman Nadade!",thePlayer)
	end
end)




addCommandHandler("sadaghe",function(thePlayer,cmd,meqdar)
	if meqdar then
		local meqdarNum = math.floor(tonumber(meqdar))
		if meqdarNum >= 5000 then
			if getPlayerMoney(thePlayer) >= meqdarNum then
				takePlayerMoney(thePlayer,meqdarNum)
				local xml = xmlLoadFile("sadaghe.xml")
				local xmlRoot = xmlFindChild (xml,"sadaghe",0)
				if (xmlRoot) then
					for i,v in ipairs (xmlNodeGetChildren(xmlRoot)) do
						if xmlNodeGetAttribute(v, "Name") == "sadaghe" then
							local BehCash = xmlNodeGetAttribute(v,"Money")
							local FinalMission = tonumber(BehCash) + meqdarNum
							local ForSetMission = tostring(FinalMission)
							xmlNodeSetAttribute(v,"Money",ForSetMission)
						end
					end
					xmlSaveFile(xml)
					xmlUnloadFile(xml)
				end
				sendPlayerMessage("#00cc00[Sadaghe]:#ffffff Shoma Mablaghe #00cc00$"..convertNumber(meqdarNum).."#FFFFFF Sadaghe Dadid!",thePlayer,255,255,255,true)
			else
				sendPlayerMessage("#ff0000[Error]:#ffffff Shoma In Meghdar Pool Hamrahetoon Nadarid!",thePlayer,255,255,255,true)
			end
		else
			sendPlayerMessage("#ff0000[Error]:#FFFFFF Meghdare Sadaghe Bayad +$5,000 Bashad!",thePlayer,255,255,255,true)
		end
	else
		sendPlayerMessage("#CDCDCDSyntax: /sadaghe <Meghdar>",thePlayer,255,255,255,true)
	end
end,false,false)


function getBehnamMoney(thePlayer)
	if tonumber(accSys:GetPlayerData(thePlayer,"pFaction")) == 6 then
		local xml = xmlLoadFile("sadaghe.xml")
		local xmlRoot = xmlFindChild (xml,"sadaghe",0)
		if (xmlRoot) then
			for i,v in ipairs (xmlNodeGetChildren(xmlRoot)) do
				if xmlNodeGetAttribute(v, "Name") == "sadaghe" then
					local BehCash = xmlNodeGetAttribute(v,"Money")
					sendPlayerMessage("#ff0000[Shahrdari]:#ffffff Budget'e Shahrdari $"..BehCash.." Mibashad!",thePlayer,255,255,255,true)
					
					xmlSaveFile(xml)
					xmlUnloadFile(xml)
					return
				end
			end
			xmlSaveFile(xml)
			xmlUnloadFile(xml)
		end
	end
end
addCommandHandler("getsadaghe",getBehnamMoney,false,false)

function GetBudget()
	local xml = xmlLoadFile("sadaghe.xml")
	local xmlRoot = xmlFindChild (xml,"sadaghe",0)
	if (xmlRoot) then
		for i,v in ipairs (xmlNodeGetChildren(xmlRoot)) do
			if xmlNodeGetAttribute(v, "Name") == "sadaghe" then
				local BehCash = xmlNodeGetAttribute(v,"Money")
				xmlSaveFile(xml)
				xmlUnloadFile(xml)
				return BehCash
			end
		end
	end
	xmlSaveFile(xml)
	xmlUnloadFile(xml)
	return false
end

function GetLoggedInPlayers()
	ns = 0
	for index,allpl in ipairs(getElementsByType("player")) do
		if getElementData(allpl,"loggedIn") == true then
			ns = ns + 1
		end
	end
	return ns
end
--[[{ "LSPD",1},
	{ "PoliceFederal",2},
	{ "NationalGuard",3},]]

function GiveTaxShahrdar(thePlayer,cmd,meghdar)
	if tonumber(accSys:GetPlayerData(thePlayer,"pFaction")) == 6 then
		if meghdar then
			local TotalBudget = tonumber(GetBudget())
			local meqdar = math.floor(tonumber(meghdar))
			if TotalBudget >= 1000 then
				if TotalBudget >= meqdar then
					local players = GetLoggedInPlayers()
					local math2 = math.floor(tonumber(meqdar / players))
					local xml = xmlLoadFile("sadaghe.xml")
					local xmlRoot = xmlFindChild (xml,"sadaghe",0)
					if (xmlRoot) then
						for i,v in ipairs (xmlNodeGetChildren(xmlRoot)) do
							if xmlNodeGetAttribute(v, "Name") == "sadaghe" then
								local BehCash = xmlNodeGetAttribute(v,"Money")
								local FinalMission = tonumber(BehCash) - meqdar
								local ForSetMission = tostring(FinalMission)
								xmlNodeSetAttribute(v,"Money",ForSetMission)
							end
						end
					end
					xmlSaveFile(xml)
					xmlUnloadFile(xml)
					
					for index,allplayers in ipairs(getElementsByType("player")) do
						if getElementData(allplayers,"loggedIn") == true then
							givePlayerMoney(allplayers,math2)
							sendPlayerMessage("#00ff00Shahrdar #cdcdcd"..getPlayerName(thePlayer).."#00ff00 Be Player Haye Online Nafari #cdcdcd$"..convertNumber(math2).."#00ff00 Komake Mali Kard!",allplayers)
						end
					end
				else
					sendPlayerMessage("#ff0000[Error]:#FFFFFF In Meghdar Pool Dar Budget'e Shahrdari Nist!",thePlayer)
				end
			else
				sendPlayerMessage("#ff0000[Error]:#FFFFFF Meghdare Budget Bayad Bishtar Az $1,000 Bashe!",thePlayer)
			end
		else
			sendPlayerMessage("#cdcdcdSyntax: /"..cmd.." <Meghdar>",thePlayer)
		end
	end
end
addCommandHandler("givesadaghe",GiveTaxShahrdar,false,false)






addCommandHandler("cuff",function(thePlayer,cmd,taraf)
	local fac = tonumber(accSys:GetPlayerData(thePlayer,"pFaction"))
	if fac >= 1 and fac <= 3 then
		if isPedInVehicle(thePlayer) then
			local car = getPedOccupiedVehicle(thePlayer)
			local vehid = getElementID(car)
			if string.find(vehid,"LSPD") or string.find(vehid,"PoliceFederal") or string.find(vehid,"NationalGuard") then
				if taraf then
					local taraf = miscSys:findPlayer(thePlayer,taraf)
					if taraf then
						if isPedInVehicle(taraf) and getPedOccupiedVehicle(taraf) == car and nowseat[taraf] == car then
						if getElementData(taraf,"iscuff") == false then
							setElementData(taraf,"iscuff",true)
							sendPlayerMessage("#cdcdcdPlayer #00ff00"..getPlayerName(taraf).." #cdcdcdCuff Shod",thePlayer)
							sendPlayerMessage("#ff0000Shoma Cuff Shodid!",taraf)
							sendDepartment("Player "..getPlayerName(taraf).." Dar Mashin "..getPlayerName(thePlayer).." Cuff Shod")
						else 
							sendPlayerMessage("#ff0000In Player Cuff Ast!",thePlayer)
						end
						
						else
							sendPlayerMessage("#ff0000[Error]:#FFFFFF In Player Dar Mashine Shoma Nist!",thePlayer)
						end
					end
				else
					sendPlayerMessage("#cdcdcdSyntax: /cuff <PartOfName/ID>",thePlayer)
				end
			else
				sendPlayerMessage("#ff0000[Error]:#FFFFFF Too In Mashin Nemitavanid Dastband Bezanid!",thePlayer)
			end
		else
			sendPlayerMessage("#ff0000[Error]:#FFFFFF Baraye Cuff Kardan Bayad Dakhele Yek Mashin Bashid!",thePlayer)
		end
	else
		sendPlayerMessage("#ff0000[Error]:#FFFFFF Shoma Nemitavanid Az In CMD Estefade Konid!",thePlayer)
	end
end,false,false)


addCommandHandler("uncuff",function(thePlayer,cmd,taraf)
	local fac = tonumber(accSys:GetPlayerData(thePlayer,"pFaction"))
	if fac >= 1 and fac <= 3 then
		if isPedInVehicle(thePlayer) then
			local car = getPedOccupiedVehicle(thePlayer)
			local vehid = getElementID(car)
			if string.find(vehid,"LSPD") or string.find(vehid,"PoliceFederal") or string.find(vehid,"NationalGuard") then
				if taraf then
					local taraf = miscSys:findPlayer(thePlayer,taraf)
					if taraf then
						if isPedInVehicle(taraf) and getPedOccupiedVehicle(taraf) == car and nowseat[taraf] == car then
						if getElementData(taraf,"iscuff") == true then
							setElementData(taraf,"iscuff",false)
							sendPlayerMessage("#cdcdcdPlayer #00ff00"..getPlayerName(taraf).." #cdcdcdUnCuff Shod",thePlayer)
							sendPlayerMessage("#00ff00Shoma UnCuff Shodid",taraf)
							sendDepartment("Player "..getPlayerName(taraf).." Dar Mashin "..getPlayerName(thePlayer).." UnCuff Shod")
						else 
							sendPlayerMessage("#ff0000In Player Cuff Nist!",thePlayer)
						end
					
						else
							sendPlayerMessage("#ff0000[Error]:#FFFFFF In Player Dar Mashine Shoma Nist!",thePlayer)
						end
					end
				else
					sendPlayerMessage("#cdcdcdSyntax: /uncuff <PartOfName/ID>",thePlayer)
				end
			else
				sendPlayerMessage("#ff0000[Error]:#FFFFFF Too In Mashin Nemitavanid Dastband Bezanid!",thePlayer)
			end
		else
			sendPlayerMessage("#ff0000[Error]:#FFFFFF Baraye UnCuff Kardan Bayad Dakhele Yek Mashin Bashid!",thePlayer)
		end
	else
		sendPlayerMessage("#ff0000[Error]:#FFFFFF Shoma Nemitavanid Az In CMD Estefade Konid!",thePlayer)
	end
end,false,false)


addEventHandler("onVehicleStartExit",getRootElement(),function(p)
	if getElementData(p,"iscuff") == true then
		cancelEvent()
	end
end)

nowseat = {}

addEventHandler("onVehicleEnter",getRootElement(),function(p)
	nowseat[p] = source
end)

addEventHandler("onVehicleExit",getRootElement(),function(p)
	if nowseat[p] then
		nowseat[p] = nil
	end
end)

jailPositions = {
	-- Ex: x , y , z , rotz , int , dim
	[1] = {
		{264.244140625,77.416015625,1001.0390625,270,6,0},
		{263.98828125,81.990234375,1001.0390625,270,6,0},
		{264.2626953125,86.4345703125,1001.0390625,270,6,0},
	},
	[2] = {
		{264.244140625,77.416015625,1001.0390625,270,6,0},
		{263.98828125,81.990234375,1001.0390625,270,6,0},
		{264.2626953125,86.4345703125,1001.0390625,270,6,0},
	},
	[3] = {
		{97.2275390625,181.8251953125,998.86010742188,180,3,0},
		{92.9248046875,181.4169921875,998.85931396484,180,3,0},
		{88.621101379395,181.3056640625,998.85931396484,180,3,0},
		{97.181640625,194.6650390625,998.85357666016,0,3,0},
		{92.92578125,194.6494140625,998.85357666016,0,3,0},
		{88.765625,194.87442016602,998.85931396484,0,3,0},
	},
	[4] = {
		{109.9130859375,202.6376953125,998.86138916016,0,3,0},
		{118.1318359375,203.0458984375,998.86138916016,0,3,0}
	}
}

styleNames = {"Kill","Arrest","Taslim","AdminJail"}
jailNames = {"PD","FBI","NG","AdminJail"}


function SendJailLog(message,style)
	if message and style then
		local style = string.lower(style)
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
		
		if xmlLoadFile("Jail.xml") then
			local loadedXML = xmlLoadFile("Jail.xml")
			local createdChildForLog2 = xmlCreateChild ( loadedXML, styleNames[tonumber(style)] )
			xmlNodeSetAttribute ( createdChildForLog2, "Message", tostring(message))
			xmlNodeSetAttribute ( createdChildForLog2, "Date", tostring(Tarikh))
			xmlNodeSetAttribute ( createdChildForLog2, "Time", tostring(Times))
			xmlSaveFile(loadedXML)
			xmlUnloadFile(loadedXML)
		else
			local newLog = xmlCreateFile("Jail.xml","Jail")
			local createdChildForLog = xmlCreateChild ( newLog, styleNames[tonumber(style)] )
			xmlNodeSetAttribute ( createdChildForLog, "Message", tostring(message))
			xmlNodeSetAttribute ( createdChildForLog, "Date", tostring(Tarikh))
			xmlNodeSetAttribute ( createdChildForLog, "Time", tostring(Times))
			xmlSaveFile(newLog)
			xmlUnloadFile(newLog)
		end
	end
end

jailTimes = {
	-- Ex: [wanted] = {Kill,Arrest,Taslim}
	[1] = {500,250,150},
	[2] = {900,500,250},
	[3] = {1300,900,500},
	[4] = {1900,1300,900},
	[5] = {2500,1900,1300},
	[6] = {4000,2500,1900},
}

function JailPlayer(thePlayer,Jail,style,JailTime,Wanted,Message)
	if thePlayer and isElement(thePlayer) and getElementType(thePlayer) == "player" and Jail and style then
		if isPedInVehicle(thePlayer) then
			removePedFromVehicle(thePlayer)
		end
		if style == 1 then -- Kill
			local RandomValue = math.random(1,#jailPositions[3])
			local x,y,z = jailPositions[tonumber(3)][RandomValue][1],jailPositions[tonumber(3)][RandomValue][2],jailPositions[tonumber(3)][RandomValue][3]
			local rot = jailPositions[tonumber(3)][RandomValue][4]
			local int = jailPositions[tonumber(3)][RandomValue][5]
			local dim = jailPositions[tonumber(3)][RandomValue][6]
			takeAllWeapons (thePlayer)
			setElementPosition(thePlayer,x,y,z)
			setElementRotation(thePlayer,0,0,rot)
			setElementInterior(thePlayer,int)
			setElementDimension(thePlayer,dim)
			
			accSys:SetPlayerData(thePlayer,"pJail",tonumber(Jail))
			accSys:SetPlayerData(thePlayer,"pJailTime",tonumber(jailTimes[Wanted][1]))
			setElementData(thePlayer,"jtime",tonumber(jailTimes[Wanted][1]))
			SendJailLog(Message,tonumber(style))
		elseif style == 2 then -- arrest
			local RandomValue = math.random(1,#jailPositions[tonumber(Jail)])
			local x,y,z = jailPositions[tonumber(Jail)][RandomValue][1],jailPositions[tonumber(Jail)][RandomValue][2],jailPositions[tonumber(Jail)][RandomValue][3]
			local rot = jailPositions[tonumber(Jail)][RandomValue][4]
			local int = jailPositions[tonumber(Jail)][RandomValue][5]
			local dim = jailPositions[tonumber(Jail)][RandomValue][6]
			
			setElementPosition(thePlayer,x,y,z)
			setElementRotation(thePlayer,0,0,rot)
			setElementInterior(thePlayer,int)
			setElementDimension(thePlayer,dim)
			takeAllWeapons (thePlayer)
			accSys:SetPlayerData(thePlayer,"pJail",tonumber(Jail))
			accSys:SetPlayerData(thePlayer,"pJailTime",tonumber(jailTimes[Wanted][2]))
			setElementData(thePlayer,"jtime",tonumber(jailTimes[Wanted][2]))
			SendJailLog(Message,tonumber(style))
		elseif style == 3 then
			local RandomValue = math.random(1,#jailPositions[tonumber(Jail)])
			local x,y,z = jailPositions[tonumber(Jail)][RandomValue][1],jailPositions[tonumber(Jail)][RandomValue][2],jailPositions[tonumber(Jail)][RandomValue][3]
			local rot = jailPositions[tonumber(Jail)][RandomValue][4]
			local int = jailPositions[tonumber(Jail)][RandomValue][5]
			local dim = jailPositions[tonumber(Jail)][RandomValue][6]
			takeAllWeapons (thePlayer)
			setElementPosition(thePlayer,x,y,z)
			setElementRotation(thePlayer,0,0,rot)
			setElementInterior(thePlayer,int)
			setElementDimension(thePlayer,dim)
			
			accSys:SetPlayerData(thePlayer,"pJail",tonumber(Jail))
			accSys:SetPlayerData(thePlayer,"pJailTime",tonumber(jailTimes[Wanted][3]))
			setElementData(thePlayer,"jtime",tonumber(jailTimes[Wanted][3]))
			SendJailLog(Message,tonumber(style))
		elseif style == 4 then-- ajail
			local RandomValue = math.random(1,#jailPositions[tonumber(Jail)])
			local x,y,z = jailPositions[tonumber(Jail)][RandomValue][1],jailPositions[tonumber(Jail)][RandomValue][2],jailPositions[tonumber(Jail)][RandomValue][3]
			local rot = jailPositions[tonumber(Jail)][RandomValue][4]
			local int = jailPositions[tonumber(Jail)][RandomValue][5]
			local dim = jailPositions[tonumber(Jail)][RandomValue][6]
			takeAllWeapons (thePlayer)
			setElementPosition(thePlayer,x,y,z)
			setElementRotation(thePlayer,0,0,rot)
			setElementInterior(thePlayer,int)
			setElementDimension(thePlayer,dim)
			
			accSys:SetPlayerData(thePlayer,"pJail",tonumber(Jail))
			accSys:SetPlayerData(thePlayer,"pJailTime",tonumber(JailTime))
			setElementData(thePlayer,"jtime",tonumber(JailTime))
			SendJailLog(Message,tonumber(style))
		end
	else
		error("Error In Custom Function: JailPlayer at "..getResourceName(getThisResource()).."")
	end
end


addCommandHandler("ajail",function(thePlayer,cmd,target,minute,...)
	if	tonumber(accSys:GetPlayerData(thePlayer,"pAdmin")) >= 2 then
	if target and minute and ... then
		local taraf = miscSys:findPlayer(thePlayer,target)
		local minute = math.floor(tonumber(minute))
		local dalil = table.concat({...}," ")
		if minute and dalil then
			if taraf then
				if tonumber(accSys:GetPlayerData(taraf,"pJail")) == 0 then
					JailPlayer(taraf,4,4,tonumber(tonumber(minute)*60),0,"Player "..getPlayerName(taraf).." Tavasote Admin "..getPlayerName(thePlayer).." Admin Jail Shod Be Modate "..minute.." Daghighe!")
					outputDebugString(tonumber(tonumber(minute)*60))
					sendPlayerMessage("#ff0000[Tavajoh]: Player "..getPlayerName(taraf).." Tavasote Admin "..getPlayerName(thePlayer).." Be Modate "..minute.." Daghighe Admin Jail Shod, Dalil: "..dalil.."",getRootElement())
				else
					sendPlayerMessage("#ff0000[Error]:#FFFFFF In Player Time Jail Darad!",thePlayer)
				end
			end
		else
			sendPlayerMessage("#CDCDCDSyntax: /ajail <PartOfName/ID> <Minute> <Reason>",thePlayer)
		end
	else
		sendPlayerMessage("#CDCDCDSyntax: /ajail <PartOfName/ID> <Minute> <Reason>",thePlayer)
	end
	end
end)


addCommandHandler("unjail",function(thePlayer,cmd,target)
	if	tonumber(accSys:GetPlayerData(thePlayer,"pAdmin")) >= 5 then
	if target then
		local taraf = miscSys:findPlayer(thePlayer,target)
		if taraf then
			if tonumber(accSys:GetPlayerData(taraf,"pJail")) == 0 then
				sendPlayerMessage("#ff0000[Error]:#FFFFFF In Player Jail Nist!",thePlayer)
			else
				UnjailPlayer(taraf)
				sendPlayerMessage("#00cc00In Player Unjail Shod!",thePlayer)
			end
		end
	else
		sendPlayerMessage("#CDCDCDSyntax: /unjail <PartOfName/ID>",thePlayer)
	end
	else 
		sendPlayerMessage("#ff0000Shoma Dastresi Be In CMD Ra Nadarid!",thePlayer)
	end
end)



function CreateMarkerUnjail ()
    for i=1 , #MarkerTables do
        UnjailMarkers[i] = createMarker ( MarkerTables[i][1], MarkerTables[i][2], MarkerTables[i][3] +1 , "cylinder", 2.0, 255, 255, 255, 255 )
		addEventHandler("onMarkerHit", UnjailMarkers[i], UnjailFunction)
	end 
end 
function UnjailPlayer(thePlayer)
	local jailLoc = tonumber(accSys:GetPlayerData(thePlayer,"pJail"))
	
	setElementData(thePlayer,"jtime",0)
	accSys:SetPlayerData(thePlayer,"pJail",0)
	accSys:SetPlayerData(thePlayer,"pJailTime",0)
	if tonumber(accSys:GetPlayerData(thePlayer,"pFaction")) >= 1 then
	setElementModel(thePlayer,accSys:GetPlayerData(thePlayer,"pFactionSkin"))
	else
	setElementModel(thePlayer,accSys:GetPlayerData(thePlayer,"pSkin"))
	end
	
	if isPedInVehicle(thePlayer) then
		removePedFromVehicle(thePlayer)
	end
	if jailLoc == 1 then -- PD
		setElementPosition(thePlayer,253.916015625,87.658203125,1002.4453125)
		setElementInterior(thePlayer,6)
		setElementDimension(thePlayer,0)
		sendPlayerMessage("#00ff00Shoma Az Zendan Azad Shodi!",thePlayer)
	elseif jailLoc == 2 then -- FBI
		setElementPosition(thePlayer,253.916015625,87.658203125,1002.4453125)
		setElementInterior(thePlayer,6)
		setElementDimension(thePlayer,0)
		sendPlayerMessage("#00ff00Shoma Az Zendan Azad Shodi!",thePlayer)
	elseif jailLoc == 3 then -- NG
		setElementPosition(thePlayer,569.0712890625,-2615.447265625,2.5984375476837)
		setElementInterior(thePlayer,0)
		setElementDimension(thePlayer,0)
		sendPlayerMessage("#00ff00Shoma Az Zendan Azad Shodi!",thePlayer)
	elseif jailLoc == 4 then -- ADM-Jail
		setElementPosition(thePlayer,625.19921875,-2476.4794921875,6.519118309021)
		setElementInterior(thePlayer,0)
		setElementDimension(thePlayer,0)
		sendPlayerMessage("#00ff00Shoma Az Zendan Azad Shodi!",thePlayer)
	end
end

function jailtiming()
	for i,v in ipairs(getElementsByType("player")) do
		if getElementData(v,"loggedIn") == true then
			if tonumber(accSys:GetPlayerData(v,"pJail")) >= 1 then
				local jailtime = getElementData(v,"jtime")
				if jailtime then
					local nexttime = jailtime - 1
					setElementData(v,"jtime",nexttime)
					if getElementData(v,"jtime") <= 1 then
						UnjailPlayer(v)
					end
				else
					setElementData(v,"jtime",tonumber(accSys:GetPlayerData(v,"pJailTime")))
				end
			end
		end
	end
end

setTimer(jailtiming,1000,0)

function jailtiming2()
	for i,v in ipairs(getElementsByType("player")) do
		if getElementData(v,"loggedIn") == true then
			if tonumber(accSys:GetPlayerData(v,"pJail")) >= 1 then
				local jailtime = getElementData(v,"jtime")
				if jailtime and tonumber(jailtime) then
					accSys:SetPlayerData(v,"pJailTime",tonumber(jailtime))
				end
			end
		end
	end
end


setTimer(jailtiming2,5000,0)


function SpawnPlayerInJail(thePlayer)
	if	tonumber(accSys:GetPlayerData(thePlayer,"pJail")) >= 1 then
		local Jail = tonumber(accSys:GetPlayerData(thePlayer,"pJail"))
		local RandomValue = math.random(1,#jailPositions[tonumber(Jail)])
		local x,y,z = jailPositions[tonumber(Jail)][RandomValue][1],jailPositions[tonumber(Jail)][RandomValue][2],jailPositions[tonumber(Jail)][RandomValue][3]
		local rot = jailPositions[tonumber(Jail)][RandomValue][4]
		local int = jailPositions[tonumber(Jail)][RandomValue][5]
		local dim = jailPositions[tonumber(Jail)][RandomValue][6]
		
		spawnPlayer(thePlayer,x,y,z)
		setElementRotation(thePlayer,0,0,rot)
		setElementInterior(thePlayer,int)
		setElementDimension(thePlayer,dim)
		fadeCamera(thePlayer,true)
		setCameraTarget(thePlayer,thePlayer)
		
		if Jail >= 2 then
			setElementModel(thePlayer,1)
		else
			if tonumber(accSys:GetPlayerData(thePlayer,"pFaction")) >= 1 then
				setElementModel(thePlayer,accSys:GetPlayerData(thePlayer,"pFactionSkin"))
			else
				setElementModel(thePlayer,accSys:GetPlayerData(thePlayer,"pSkin"))
			end
		end
	end
end


local PDArrest = createPickup(1560.2021484375,-1694.5146484375,5.8969912528992,3,1247,0)
local FBIArrest = createPickup(897.5908203125,-1041.04296875,31.6015625,3,1247,0)
--local NGArrest = createPickup(787.76251220703,-2583.6293945313,4.3171873092651,3,1247,0)
--[[{ "LSPD",1},
	{ "PoliceFederal",2},
	{ "NationalGuard",3},]]

addCommandHandler("arrest",function(thePlayer,cmd,target)
	local fac = tonumber(accSys:GetPlayerData(thePlayer,"pFaction"))
	if fac >= 1 and fac <= 3 then
		if target then
			local taraf = miscSys:findPlayer(thePlayer,target)
			if taraf then
				if isPedInVehicle(thePlayer) then
					local car = getPedOccupiedVehicle(thePlayer)
					local vehid = getElementID(car)
					local x,y,z = getElementPosition(car)
					if string.find(vehid,"LSPD") or string.find(vehid,"PoliceFederal") or string.find(vehid,"NationalGuard") then
						if getPedOccupiedVehicleSeat(thePlayer) == 0 then
							if getPedOccupiedVehicle(taraf) and getPedOccupiedVehicle(taraf) == car then
								local wanted = tonumber(getPlayerWantedLevel(taraf))
								if wanted == 1 or wanted == 2 then
									if getDistanceBetweenPoints3D(x,y,z,1560.2021484375,-1694.5146484375,5.8969912528992) <= 10 then
										JailPlayer(taraf,1,2,0,wanted,"Mojrem "..getPlayerName(taraf).." Tavasote Cop "..getPlayerName(thePlayer).." Dar PD Arrest Shod Ba "..wanted.." Wanted!")
										sendPlayerMessage("#00ff00[Arrest]:#FFFFFF Shoma Mojrem #00ff00"..getPlayerName(taraf).."#FFFFFF ra Ba #00ff00"..wanted.." Wanted#FFFFFF Be Zendan Andakhtid!",thePlayer)
										givePlayerMoney(thePlayer,killprizes[wanted])
									   sendPlayerMessage("#00ff00+ $"..killprizes[wanted].."",thePlayer)
										setPlayerWantedLevel(taraf,0)
										setElementData(taraf,"iscuff",nil)
										sendDepartment("Mojrem "..getPlayerName(taraf).." Tavasote "..getPlayerName(thePlayer).." Ba "..wanted.." Wanted Arrest Shod!")
									else
										sendPlayerMessage("#ff0000[Error]:#FFFFFF Wanted Haye 1 va 2 Dar PD Arrest Mishan!",thePlayer)
									end
								elseif wanted == 3 or wanted == 4 then
									if getDistanceBetweenPoints3D(x,y,z,897.5908203125,-1041.04296875,31.6015625) <= 10 then
										JailPlayer(taraf,2,2,0,wanted,"Mojrem "..getPlayerName(taraf).." Tavasote Cop "..getPlayerName(thePlayer).." Dar FBI Jail Arrest Ba "..wanted.." Wanted!")
										sendPlayerMessage("#00ff00[Arrest]:#FFFFFF Shoma Mojrem #00ff00"..getPlayerName(taraf).."#FFFFFF ra Ba #00ff00"..wanted.." Wanted#FFFFFF Be Zendan Andakhtid!",thePlayer)
									    givePlayerMoney(thePlayer,killprizes[wanted])
									    sendPlayerMessage("#00ff00+ $"..killprizes[wanted].."",thePlayer)
										setPlayerWantedLevel(taraf,0)
										setElementData(taraf,"iscuff",nil)
										sendDepartment("Mojrem "..getPlayerName(taraf).." Tavasote "..getPlayerName(thePlayer).." Ba "..wanted.." Wanted Arrest Shod!")
									else
										sendPlayerMessage("#ff0000[Error]:#FFFFFF Wanted Haye 3 va 4 Dar F.B.I Arrest Mishan!",thePlayer)
									end
								elseif wanted == 5 or wanted == 6 then
									if getDistanceBetweenPoints3D(x,y,z,787.76251220703,-2583.6293945313,4.3171873092651) <= 10 then
										JailPlayer(taraf,3,2,0,wanted,"Mojrem "..getPlayerName(taraf).." Tavasote Cop "..getPlayerName(thePlayer).." Dar Zendan Markazi Arrest Shod Ba "..wanted.." Wanted!")
										sendPlayerMessage("#00ff00[Arrest]:#FFFFFF Shoma Mojrem #00ff00"..getPlayerName(taraf).."#FFFFFF ra Ba #00ff00"..wanted.." Wanted#FFFFFF Be Zendan Andakhtid!",thePlayer)
										givePlayerMoney(thePlayer,killprizes[wanted])
									    sendPlayerMessage("#00ff00+ $"..killprizes[wanted].."",thePlayer)
										setPlayerWantedLevel(taraf,0)
										setElementData(taraf,"iscuff",nil)
										sendDepartment("Mojrem "..getPlayerName(taraf).." Tavasote "..getPlayerName(thePlayer).." Ba "..wanted.." Wanted Arrest Shod!")
									else
										sendPlayerMessage("#ff0000[Error]:#FFFFFF Wanted Haye 5 va 6 Dar Jail Markazi Arrest Mishan!",thePlayer)
									end
								else
									sendPlayerMessage("#ff0000[Error]:#FFFFFF In Player Wanted Nadare!",thePlayer)
								end
							else
								sendPlayerMessage("#ff0000[Error]:#FFFFFF In Fard Dar Mashine Shoma Nist!",thePlayer)
							end
						else
							sendPlayerMessage("#ff0000[Error]:#FFFFFF Shoma Ranande Nisti!",thePlayer)
						end
					else
						sendPlayerMessage("#ff0000[Error]:#FFFFFF Baraye Inkar Bayad Dar Mashin Faction Savar Bashid!",thePlayer)
					end
				else
					sendPlayerMessage("#ff0000[Error]:#FFFFFF Shoma Dar Mashin Nisti!",thePlayer)
				end
			end
		else
			sendPlayerMessage("#cdcdcdSyntax: /arrest <PartOfName/ID>",thePlayer)
		end
	else
		sendPlayerMessage("#ff0000[Error]:#FFFFFF Shoma Nemitavanid Az In CMD Estefade Konid!",thePlayer)
	end
end,false,false)


government = {}
government[1] = true
government[2] = true
government[3] = true
government[4] = true
government[5] = true
government[6] = true
government[7] = true
government[8] = true
government[9] = true

govlimit = false

addCommandHandler("gov",function(thePlayer,cmd,...)
	if	tonumber(accSys:GetPlayerData(thePlayer,"pFactionRank")) >= 6 then
	local fac = tonumber(accSys:GetPlayerData(thePlayer,"pFaction"))
	if government[fac] then
		if ... then
			if not govlimit then
				local text = table.concat({...}," ")
				sendPlayerMessage(""..factions[fac][2].."(( Government News: #FFFFFF"..text..""..factions[fac][2].."))",getRootElement())
				govlimit = setTimer(function()
					govlimit = nil
				end,300000,1)
			else
				sendPlayerMessage("#fc3800[Error]:#FFFFFF Government Limit Shode , Lotfan Saboor Bashid!",thePlayer)
			end
		else
			sendPlayerMessage("#cdcdcdSyntax: /gov <Text>",thePlayer)
		end
	else
		sendPlayerMessage("#fc3800[Error]:#FFFFFF Shoma Nemitavanid Az In CMD Estefade Konid!",thePlayer)
	end
	end
end,false,false)

registeredFactionsForPanel = {
	[1] = true,
	[2] = true,
	[3] = true,
}

addEvent("showFactionPanel",true)
addEventHandler("showFactionPanel",getRootElement(),function(thePlayer)
	local fac = tonumber(accSys:GetPlayerData(thePlayer,"pFaction"))
	if fac >= 1 then
		if registeredFactionsForPanel[fac] then
			triggerClientEvent("showmyfactionpage",thePlayer,thePlayer,fac)
		else
			sendPlayerMessage("#ff0000Factione Shoma Panel nadare!",thePlayer)
		end
	else
		sendPlayerMessage("#ff0000Shoma Dar Faction/Mafia Nisti!",thePlayer)
	end
end)

loadedWanteds = {}

addEvent("loadWanteds",true)
addEventHandler("loadWanteds",getRootElement(),function(thePlayer)
	loadedWanteds[thePlayer] = ""
	for index,wanteds in ipairs(getElementsByType("player")) do
		if getPlayerWantedLevel(wanteds) >= 1 then
			loadedWanteds[thePlayer] = loadedWanteds[thePlayer].."\n "..getPlayerName(wanteds).."("..getElementData(wanteds,"ID")..") - "..getPlayerWantedLevel(wanteds).." Wanted"
		end
	end
	
	triggerClientEvent("setupWanteds",thePlayer,thePlayer,loadedWanteds[thePlayer])
	
end)



addCommandHandler("news",function(thePlayer,cmd,...)
	if accSys:GetPlayerData(thePlayer,"pFaction") == 7 then
		if ... then
			if isPedInVehicle(thePlayer) then
				local car = getPedOccupiedVehicle(thePlayer)
				local vehid = getElementID(car)
				if string.find(vehid,"NewsReporter") then
					local Text = table.concat({...}," ")
					
					sendPlayerMessage("#00ff00[Done]:#FFFFFF Shoma In Khabar ra Pakhsh Kardid!",thePlayer,255,255,255,true)
					for index,allplayers in ipairs(getElementsByType("player")) do
						if accSys:GetPlayerData(allplayers,"pFaction") ==  8 then
							sendPlayerMessage("#cd5c5c**[KhabarNegar] "..getPlayerName(thePlayer)..":#ffffff "..Text.."#cd5c5c **",allplayers,255,255,255,true)
						else
							sendPlayerMessage("#cd5c5c**[KhabarNegar] "..getPlayerName(thePlayer)..":#ffffff "..Text.."#cd5c5c **",allplayers,255,255,255,true)
						end
					end
					
				else
					sendPlayerMessage("#FF0000[Error]:#FFFFFFBayad Savare Mashin Haye News Reporter Bashid!",thePlayer,255,255,255,true)
				end
			else
				sendPlayerMessage("#FF0000[Error]:#FFFFFFBayad Savare Mashin Haye News Reporter Bashid!",thePlayer,255,255,255,true)
			end
		else
			sendPlayerMessage("Syntax: /news <Text>",thePlayer,205,205,205,true)
		end
	else
		sendPlayerMessage("#FF0000[Error]:#FFFFFFShoma Khabarnegar Nistid!",thePlayer,255,255,255,true)
	end
end)

islive = false
livecolor = "#FF00CF"
mojri = false
isMH = {}

addCommandHandler("live",function(thePlayer,cmd)
if accSys:GetPlayerData(thePlayer,"pFaction") == 7 then
if islive == false then
local car = getPedOccupiedVehicle(thePlayer)
local vehid = getElementID(car)
if string.find(vehid,"NewsReporter") then
		islive = true
		sendPlayerMessage(""..livecolor.."[LIVE]:#FFFFFF Ham Aknoon Barnameye Zende Az Shabake "..livecolor.."Nova-TV#FFFFFF Dar Hale Ejra Ast!",getRootElement())
		sendPlayerMessage(""..livecolor.."[LIVE]:#FFFFFF Mojrie Barname: "..livecolor..""..getPlayerName(thePlayer).."#FFFFFF",getRootElement())
		mojri = thePlayer
		else
		sendPlayerMessage("#FF0000[Error]:#FFFFFFBayad Savare Khodro Haye News Reporter Bashid!",thePlayer,255,255,255,true)
		end
	else
		sendPlayerMessage("#fc3800[Error]:#FFFFFF Yek Live Dar Hale Pakhsh Ast!",thePlayer)
	end
	end
end)


addCommandHandler("addmh",function(thePlayer,cmd,target)
if accSys:GetPlayerData(thePlayer,"pFaction") == 7 then
	if islive == true then
		if mojri == thePlayer then
			if target then
				local taraf = miscSys:findPlayer(thePlayer,target)
				if taraf then
					if not isMH[taraf] then
						isMH[taraf] = true
						sendPlayerMessage(""..livecolor.."[LIVE]:#ffffff Mehman "..livecolor..""..getPlayerName(taraf).."#FFFFFF Be Barnameye Zende Vared Shod!",getRootElement())
						
					else
						sendPlayerMessage("#fc3800[Error]:#FFFFFF Ishoon Darhale Hazer Mehmane Live Ast!",thePlayer)
					end
				end
			else
				sendPlayerMessage("#cdcdcdSyntax: /addmh <PartofName/ID>",thePlayer)
			end
		else
			sendPlayerMessage("#fc3800[Error]:#FFFFFF Faghat Mojrie Barname Mitoone Mehman Davat Kone!",thePlayer)
		end
	else
		sendPlayerMessage("#fc3800[Error]:#FFFFFF Barnameye Zende Dar Hale Pakhsh Nist!",thePlayer)
	end
	end
end)

addCommandHandler("remmh",function(thePlayer,cmd,target)
if accSys:GetPlayerData(thePlayer,"pFaction") == 7 then
	if islive == true then
		if mojri == thePlayer then
			if target then
				local taraf = miscSys:findPlayer(thePlayer,target)
				if taraf then
					if isMH[taraf] then
						isMH[taraf] = nil
						sendPlayerMessage(""..livecolor.."[LIVE]:#ffffff Mehman "..livecolor..""..getPlayerName(taraf).."#FFFFFF Az Barnameye Zende Raft!",getRootElement())
						
					else
						sendPlayerMessage("#fc3800[Error]:#FFFFFF Ishoon Mehmane Barname Nist!",thePlayer)
					end
				end
			else
				sendPlayerMessage("#cdcdcdSyntax: /remmh <PartofName/ID>",thePlayer)
			end
		else
			sendPlayerMessage("#fc3800[Error]:#FFFFFF Faghat Mojrie Barname Mitoone Mehman Remove Kone!",thePlayer)
		end
	else
		sendPlayerMessage("#fc3800[Error]:#FFFFFF Barnameye Zende Dar Hale Pakhsh Nist!",thePlayer)
	end
	end
end)


addCommandHandler("mh",function(thePlayer,cmd,...)
	if islive == true then
		if mojri == thePlayer or isMH[thePlayer] then
			if ... then
				local text = table.concat({...}," ")
				if isMH[thePlayer] then
					sendPlayerMessage(""..livecolor.."<[LIVE] Mehman "..getPlayerName(thePlayer)..":#FFFFFF "..text..""..livecolor..">",getRootElement())
				else
					sendPlayerMessage(""..livecolor.."<[LIVE] Mojri "..getPlayerName(thePlayer)..":#FFFFFF "..text..""..livecolor..">",getRootElement())
				end
			else
				sendPlayerMessage("#cdcdcdSyntax: /mh <Text>",thePlayer)
			end
		else
			sendPlayerMessage("#fc3800[Error]:#FFFFFF Shoma Nemitavanid Dar Live Sohbat Konid!",thePlayer)
		end
	else
		sendPlayerMessage("#fc3800[Error]:#FFFFFF Barnameye Zende Dar Hale Pakhsh Nist!",thePlayer)
	end
end)

addCommandHandler("stoplive",function(thePlayer,cmd,...)
if accSys:GetPlayerData(thePlayer,"pFaction") == 7 then
	if islive == true then
		if mojri == thePlayer then
			islive = false
			mojri = false
			sendPlayerMessage(""..livecolor.."[LIVE]:#FFFFFF Barnameye Zende Be Payan Resid!",getRootElement())
			for index,allpl in ipairs(getElementsByType("player")) do
				if isMH[allpl] then
					isMH[allpl] = nil
				end
			end
		else
			sendPlayerMessage("#fc3800[Error]:#FFFFFF Shoma Nemitavanid Dar Live Sohbat Konid!",thePlayer)
		end
	else
		sendPlayerMessage("#fc3800[Error]:#FFFFFF Barnameye Zende Dar Hale Pakhsh Nist!",thePlayer)
	end
	end
end)


addEventHandler("onPlayerQuit",getRootElement(),function(quitType)
	if mojri == source then
		islive = false
		mojri = false
		sendPlayerMessage(""..livecolor.."[LIVE]:#FFFFFF Mojri Az Server Raft ("..quitType..")",getRootElement())
		outputDebugString(""..livecolor.."[LIVE]:#FFFFFF Mojri Az Server Raft ("..quitType..")")
		for index,allpl in ipairs(getElementsByType("player")) do
			if isMH[allpl] then
				isMH[allpl] = nil
			end
		end
		return
	end
	
	if isMH[source] then
		sendPlayerMessage(""..livecolor.."[LIVE]:#ffffff Mehman "..livecolor..""..getPlayerName(source).."#FFFFFF Az Server Kharej Shod"..livecolor.."("..quitType..")#FFFFFF!",getRootElement())
		isMH[source] = nil
	end
end)

-- Kill Cop


killprizes = {
	[1] = 3000,
	[2] = 5000,
	[3] = 8000,
	[4] = 10000,
	[5] = 12000,
	[6] = 15000,
}
addEventHandler("onPlayerWasted",getRootElement(),function(ammo,attacker,gun,bodypart)
	if attacker then
		if isElement(attacker) then
			if getElementType(attacker) == "player" then
				if getPlayerDutyStatus(attacker) then
					if getElementData(attacker,"loggedIn") == true then
						local fac = tonumber(accSys:GetPlayerData(attacker,"pFaction"))
						if fac >= 1 and fac <= 3 then
							local wanted = tonumber(getPlayerWantedLevel(source))
							if wanted >= 1 then
								JailPlayer(source,3,1,0,wanted,"Mojrem "..getPlayerName(source).." Tavasote Cop "..getPlayerName(attacker).." Ba "..wanted.." Wanted Kill Shod!")
								sendPlayerMessage("#00FF00[Department]:#FFFFFF Shoma Mojrem #00FF00"..getPlayerName(source).."#FFFFFF ra Ba #00FF00"..wanted.." Wanted#FFFFFF Be Zendan Andakhtid!",attacker)
								setPlayerWantedLevel(source,0)
								setElementData(source,"iscuff",nil)
								sendDepartment("Mojrem "..getPlayerName(source).." Tavasote "..getPlayerName(attacker).." Ba "..wanted.." Wanted Be Ghatl Resid!")
							
								givePlayerMoney(attacker,killprizes[wanted])
								sendPlayerMessage("#00ff00+ $"..killprizes[wanted].."",attacker)
							end
						end
					end
				end
			elseif getElementType(attacker) == "vehicle" then
				if getVehicleController(attacker) then
					local attacker = getVehicleController(attacker)
					if getElementData(attacker,"loggedIn") == true then
						local fac = tonumber(accSys:GetPlayerData(attacker,"pFaction"))
						if fac >= 1 and fac <= 3 then
							if getPlayerDutyStatus(attacker) then
								local wanted = tonumber(getPlayerWantedLevel(source))
								if wanted >= 1 then
									JailPlayer(source,3,1,0,wanted,"Mojrem "..getPlayerName(source).." Tavasote Cop "..getPlayerName(attacker).." Ba "..wanted.." Wanted Kill Shod!")
									sendPlayerMessage("#00FF00[Department]:#FFFFFF Shoma Mojrem #00FF00"..getPlayerName(source).."#FFFFFF ra Ba #00FF00"..wanted.." Wanted#FFFFFF Be Ghatl Resandid!",attacker)
									setPlayerWantedLevel(source,0)
									setElementData(source,"iscuff",nil)
									sendDepartment("Mojrem "..getPlayerName(source).." Tavasote "..getPlayerName(attacker).." Ba "..wanted.." Wanted Be Ghatl Resid!")
								
									givePlayerMoney(attacker,killprizes[wanted])
									sendPlayerMessage("#00ff00+ $"..killprizes[wanted].."",attacker)
								end
							end
						end
					end
				end
			end
		end
	end
end)


addCommandHandler("sl",function(thePlayer,cmd,target)
	if target then
		local taraf = miscSys:findPlayer(thePlayer,target)
		if taraf then
			if getDistanceBetweenPoints3D(Vector3(getElementPosition(thePlayer)),Vector3(getElementPosition(taraf))) <= 5 then
				sendPlayerMessage("#00ff00[License]:#ffffff Shoma Mojavez Haye Khod ra Be #00ff00"..getPlayerName(taraf).."#FFFFFF Neshan Dadid!",thePlayer)
			
				sendPlayerMessage(" ",taraf)
				sendPlayerMessage("#00FF00|||------------------------------------------|||",taraf)
				sendPlayerMessage("#00FF00Mojavez Haye "..getPlayerName(thePlayer).." Be Shoma Neshan Dade Shod!",taraf)
				sendPlayerMessage("#00FF00Mashin: #FFFFFF"..accSys:GetPlayerData(thePlayer,"pCarLic").." Saat#00ff00 Motor: #ffffff"..accSys:GetPlayerData(thePlayer,"pBikeLic").." Saat",taraf)
				sendPlayerMessage("#00FF00Ghayegh: #FFFFFF"..accSys:GetPlayerData(thePlayer,"pSailLic").." Saat#00ff00 Parvaz: #ffffff"..accSys:GetPlayerData(thePlayer,"pFlightLic").." Saat",taraf)
				sendPlayerMessage("#00FF00Material: #FFFFFF"..accSys:GetPlayerData(thePlayer,"pMatLic").." Saat#00ff00 Aslahe: #ffffff"..accSys:GetPlayerData(thePlayer,"pGunLic").." Saat",taraf)
				sendPlayerMessage(" ",taraf)
			else
				sendPlayerMessage("#FF0000[Error]:#FFFFFF In Player Kenare Shoma Nist!",thePlayer)
			end
		end
	else
		sendPlayerMessage("#cdcdcdSyntax: /"..cmd.." <PartofName/ID>",thePlayer)
	end
end,false,false)

lics = {
	["mat"] = {20,"pMatLic","Material"},
	["gun"] = {20,"pGunLic","Aslahe"},
	["flight"] = {20,"pFlightLic","Parvaz"},
	["sail"] = {20,"pSailLic","Ghayegh"},
}

addCommandHandler("gl",function(thePlayer,cmd,target,lic)
	if tonumber(accSys:GetPlayerData(thePlayer,"pFaction")) == 6 then
		if target and lic then
			local taraf = miscSys:findPlayer(thePlayer,target)
			local lic = string.lower(tostring(lic))
			if lics[lic] then
				local dbName = lics[lic][2]
				local licName = lics[lic][3]
				local neededAmount = tonumber(lics[lic][1])
				if accSys:GetPlayerData(taraf,dbName) <= neededAmount then
					accSys:SetPlayerData(taraf,dbName,300)
					sendPlayerMessage("#00FF00[Done]:#FFFFFF Shoma Be #00ff00"..getPlayerName(taraf).."#FFFFFF Mojaveze #00ff00"..licName.."#FFFFFF Dadid! (300 Saat)",thePlayer)
					sendPlayerMessage("#00FF00[SchoolInstructor]:#FFFFFF Moalem #00ff00"..getPlayerName(thePlayer).."#FFFFFF Mojaveze #00ff00"..licName.."#FFFFFF Ra Be Shoma Dad! (300 Saat)",taraf)
				else
					sendPlayerMessage("#fc3800[Error]:#FFFFFF Mojaveze #fc3800"..licName.."#FFFFFF In Player Bayad Zire #fc3800"..neededAmount.." Saat#FFFFFF Bashe!",thePlayer)
				end
			else
				sendPlayerMessage("#fc3800[Error]:#FFFFFF Esme License Eshtebah Ast!",thePlayer)
			end
		else
			sendPlayerMessage("#cdcdcdSyntax: /gl <PartofName/ID> <License>",thePlayer)
			sendPlayerMessage("#cdcdcdLicenses: mat - gun - sail - flight",thePlayer)
		end
	else
		sendPlayerMessage("#fc3800[Error]:#FFFFFF Shoma Moalem Nisti!",thePlayer)
	end
end,false,false)




schoolVehicles = {
{487,370,2538.7109375,17.773466110229,180},
{487,360,2538.7109375,17.773466110229,180},
{487,350,2538.7109375,17.773466110229,180},


{473,1465,-2785.861328125,-0.26738032698631,0},
{473,1470,-2785.861328125,-0.26738032698631,0},
{473,1475,-2785.861328125,-0.26738032698631,0},
{473,1480,-2785.861328125,-0.26738032698631,0},
{473,1485,-2785.861328125,-0.26738032698631,0},
{473,1490,-2785.861328125,-0.26738032698631,0},

}

schoolcar = {}

function CreateSchoolCars()
	for i=1,#schoolVehicles do
		schoolcar[i] = createVehicle(schoolVehicles[i][1],schoolVehicles[i][2],schoolVehicles[i][3],schoolVehicles[i][4])
		setElementRotation(schoolcar[i],0,0,schoolVehicles[i][5])
		setElementData(schoolcar[i],"SchoolVeh",true)
	end
end

CreateSchoolCars()


inTest = {}

addCommandHandler("starttest",function(thePlayer,cmd,target)
	local fac = tonumber(accSys:GetPlayerData(thePlayer,"pFaction"))
	if fac == 6 then
		if target then
			local taraf = miscSys:findPlayer(thePlayer,target)
			if taraf then
				if not inTest[taraf] then
					if not inTest[thePlayer] then
						inTest[taraf] = {thePlayer}
						inTest[thePlayer] = {taraf}
						sendPlayerMessage("#2fa1d6[School]:#FFFFFF Shoma Azmoone Mojavez ra Baraye #2fa1d6"..getPlayerName(taraf).."#FFFFFF Start Kardid!",thePlayer)
						sendPlayerMessage("#2fa1d6[School]:#FFFFFF Azmoone Shoma Tavasote #2fa1d6"..getPlayerName(thePlayer).."#FFFFFF Start Shod!",taraf)
						
					else
						sendPlayerMessage("#fc3800[Error]:#FFFFFF Shoma Dakhele Testi Alan!",thePlayer)
					end
				else
					sendPlayerMessage("#fc3800[Error]:#FFFFFF In Player Dakhele Test Hast!",thePlayer)
				end
			end
		else
			sendPlayerMessage("#cdcdcdSyntax: /starttest <PartofName/ID>",thePlayer)
		end
	else
		sendPlayerMessage("#fc3800[Error]:#FFFFFF Shoma Moalem Nisti!",thePlayer)
	end
end)


inTest = {}

addCommandHandler("stoptest",function(thePlayer,cmd,target)
	local fac = tonumber(accSys:GetPlayerData(thePlayer,"pFaction"))
	if fac == 6 then
		if target then
			local taraf = miscSys:findPlayer(thePlayer,target)
			if taraf then
				if inTest[taraf] and inTest[taraf][1] == thePlayer then
					inTest[taraf] = nil
					inTest[thePlayer] = nil
					sendPlayerMessage("#2fa1d6[School]:#FFFFFF Shoma Azmoone #2fa1d6"..getPlayerName(taraf).."#FFFFFF ra STOP Kardid!",thePlayer)
					sendPlayerMessage("#2fa1d6[School]:#FFFFFF Azmoone Shoma Tavasote #2fa1d6"..getPlayerName(thePlayer).."#FFFFFF STOP Shod!",taraf)
				else
					sendPlayerMessage("#fc3800[Error]:#FFFFFF Shoma Azmoone In Player ra Start Nakarde Boodid!",thePlayer)
				end
			end
		else
			sendPlayerMessage("#cdcdcdSyntax: /stoptest <PartofName/ID>",thePlayer)
		end
	else
		sendPlayerMessage("#fc3800[Error]:#FFFFFF Shoma Moalem Nisti!",thePlayer)
	end
end)


addEventHandler("onVehicleStartEnter",getRootElement(),function(thePlayer,seat,jacked)
	if getElementData(source,"SchoolVeh") == true then
		if not inTest[thePlayer] then
			sendPlayerMessage("#ff0000[Error]:#FFFFFF Shoma Dar Hale Test Nistid!",thePlayer)
			cancelEvent()
			return
		end
	end
end)


-- Taxi System


inTaxiMission = {}
taxiRequest = {}

addEvent("syncLocationForTaxi",true)
addEventHandler("syncLocationForTaxi",getRootElement(),function(thePlayer,XYZTable)
	if isPedInVehicle(thePlayer) then
		if not inTaxiMission[thePlayer] then
			local car = getPedOccupiedVehicle(thePlayer)
			local vehid = getElementID(car)
			if string.find(vehid,"TaxiCompanyCar") then
				if getPedOccupiedVehicleSeat(thePlayer) ~= 0 then
					local taraf = getVehicleController(car)
					if taraf and isElement(taraf) and getElementType(taraf) == "player" then
						if getElementData(taraf,"loggedIn") == true then
							local fac = tonumber(accSys:GetPlayerData(taraf,"pFaction"))
							if fac == 9 then
								if not taxiRequest[thePlayer] then
									local x,y,z = getElementPosition(car)
									local x2,y2 = XYZTable.x,XYZTable.y
									local distance = math.floor(tonumber(getDistanceBetweenPoints2D(x,y,x2,y2)))
									if distance >= 300 then
										local gheymat = math.floor(math.floor(getDistanceBetweenPoints2D(x,y,x2,y2))/100*95)
										local myMoney = math.floor(tonumber(getPlayerMoney(thePlayer)))
										if myMoney >= gheymat then
											sendPlayerMessage("#00FF00[Taxi]:#FFFFFF Makani ke Mikhahid Berid , Baraye Ranande Moshakhas Shod!",thePlayer)
											sendPlayerMessage("#00FF00[Taxi]:#FFFFFF Fasele: #00ff00"..distance.." Metr#FFFFFF Gheymat: #00ff00$"..gheymat.."",thePlayer)
											triggerClientEvent("Taxi:doHideBigmap",thePlayer,thePlayer)
											taxiRequest[thePlayer] = {taraf,gheymat,x2,y2}
											triggerClientEvent("showTaxiSurePage",thePlayer,thePlayer)
										else
											triggerClientEvent("Taxi:doHideBigmap",thePlayer,thePlayer,"book")
											sendPlayerMessage("#fc3800[Error]:#FFFFFF Shoma Poole Kafi Nadarid!",thePlayer)
										end	
									else
										triggerClientEvent("Taxi:doHideBigmap",thePlayer,thePlayer,"book")
										sendPlayerMessage("#fc3800[Error]:#FFFFFF Fasele Kheyli Kame!",thePlayer)
									end
								end
							end
						end
					end
				end
			end
		end
	end
end)

addEvent("Taxi:CancelByCustomer",true)
addEventHandler("Taxi:CancelByCustomer",getRootElement(),function(thePlayer)
	if taxiRequest[thePlayer] then
		if isElement(taxiRequest[thePlayer][1]) and getElementType(taxiRequest[thePlayer][1]) == "player" then
			sendPlayerMessage("#00FF00[Cancel]:#FFFFFF Player #00ff00"..getPlayerName(thePlayer).."#FFFFFF Az Raftan Be Maghsad Pashiman Shod!",taxiRequest[thePlayer])
		end
		taxiRequest[thePlayer] = nil
		triggerClientEvent("ejectPlayerFromVeh",thePlayer,thePlayer)
		triggerClientEvent("Taxi:doHideBigmap",thePlayer,thePlayer,"book")
		sendPlayerMessage("#00FF00[Taxi]:#FFFFFF Shoma Pashiman Shodi!",thePlayer)
	end
end)


addEvent("Taxi:AcceptByCustomer",true)
addEventHandler("Taxi:AcceptByCustomer",getRootElement(),function(thePlayer)
	if taxiRequest[thePlayer] then
		local gheymat = tonumber(taxiRequest[thePlayer][2])
		local taraf = taxiRequest[thePlayer][1]
		if getPlayerMoney(thePlayer) >= gheymat then
			takePlayerMoney(thePlayer,gheymat)
			givePlayerMoney(taraf,gheymat)
			
			triggerClientEvent("Taxi:doHideBigmap",thePlayer,thePlayer,"book")
			sendPlayerMessage("#00FF00[Taxi]:#FFFFFF Shoma Darhale Raftan Be Maghsad Hastid!",thePlayer)
			sendPlayerMessage("#00FF00[Taxi]:#FFFFFF Makani Ke "..getPlayerName(thePlayer).." Mikhad Bere Barat Mark Shod!",taraf)
			sendPlayerMessage("#00FF00+ $"..gheymat.."",taraf)
			
			
			inTaxiMission[thePlayer] = true
			taxiBlip[thePlayer] = createBlip(taxiRequest[thePlayer][3],taxiRequest[thePlayer][4],0,28)
			setBlipVisibleDistance(taxiBlip[thePlayer],16383)
			
			
		else
			sendPlayerMessage("#ff0000[Error]:#FFFFFF Poole Shoma Kafi Nist!",thePlayer)
		end
	end
end)

-- For Faction Hitman
RegisterCommand("contract",function(thePlayer,cmd,target,meghdar)
	local fac = tonumber(accSys:GetPlayerData(thePlayer,"pFaction")) 
	if fac ~= 5 then
		if target and meghdar then
			local taraf = miscSys:findPlayer(thePlayer,target)
			local amount = math.floor(tonumber(meghdar))
			if taraf then
				if amount >= 5000 then
					if thePlayer ~= taraf then
						local tarafvalue = tonumber(accSys:GetPlayerData(taraf,"pContractValue"))
						accSys:SetPlayerData(taraf,"pContractValue",tarafvalue + amount)
						
						sendPlayerMessage("#FC3800[Contract]:#FFFFFF Shoma Mablaghe #00cc00$"..amount.."#ffffff Baraye Sare #FC3800"..getPlayerName(taraf).."#FFFFFF Gozashtid!",thePlayer)
						
						for index,allhitman in ipairs(getElementsByType("player")) do
							if getElementData(allhitman,"loggedIn") then
								if tonumber(accSys:GetPlayerData(allhitman,"pFaction")) == 5 then
									sendPlayerMessage("#7a0707[New-Contract]:#FFFFFF Contracte Jadid Resid , Check #7a0707/contracts",allhitman)
								end
							end
						end
					else
						sendPlayerMessage("#ff0000[Error]:#FFFFFF Khodetan ra Nemitavanid Contract Konid!",thePlayer)
					end
				else
					sendPlayerMessage("#ff0000[Error]:#FFFFFF Mablaghe Contract Bayad Bishtar az #ff0000$5,000#ffffff Bashe!",thePlayer)
				end
			end
		else
			sendPlayerMessage("#CDCDCDSyntax: /jarime <PartofName/ID> <Meghdar> <Dalil>",thePlayer)
		end
	else
		sendPlayerMessage("#ff0000[Error]:#FFFFFF Shoma Hitman hasti va Nemitavanid Contract Konid!",thePlayer)
	end
end)



RegisterCommand("contracts",function(thePlayer,cmd)
	local fac = tonumber(accSys:GetPlayerData(thePlayer,"pFaction")) 
	if fac == 5 then
		contracttable = {}
		for i,v in ipairs(getElementsByType("player")) do
			if getElementData(v,"loggedIn") == true then
				if tonumber(accSys:GetPlayerData(v,"pContractValue")) >= 1 then
					table.insert(contracttable,{player = v, headprize = tonumber(accSys:GetPlayerData(v,"pContractValue"))})
				end
			end
		end
		table.sort(contracttable, function (a, b) return a.headprize > b.headprize end);
		
		if tonumber(#contracttable) >= 1 then
			sendPlayerMessage("#7a0707[Contract-List]:#ffffff Liste Afrade Contract Shode:",thePlayer)
			for i,v in ipairs(contracttable) do
				if i >= 1 then
					local id = tonumber(v.headprize)
					sendPlayerMessage("#FFFFFF"..i.." - "..(getPlayerName(v.player)).." (#00cc00$"..(v.headprize).."#FFFFFF)",thePlayer,255,255,255,true)
				end
			end
		else
			sendPlayerMessage("#FF0000[Error]:#FFFFFF Hichki Contract Nashode!",thePlayer)
		end
	else
		sendPlayerMessage("#ff0000[Error]:#FFFFFF Shoma Nemitavanid Az In Cmd Estefade Konid!",thePlayer)
	end
end)
addCommandHandler("service",function(thePlayer,cmd,whatNeed)
	sendPlayerMessage("#CDCDCDBaraye Darkhaste Service Az /call <115-112> Estefade Konid!",thePlayer)
end)





addCommandHandler("lists",
function(thePlayer, command)
	local fac = tonumber(accSys:GetPlayerData(thePlayer,"pFaction")) 
	if getElementData(thePlayer, "loggedIn") == true then
		if fac == 9 or fac == 4 then
		  outputChatBox("#ff0000[Emergency]: #fffffflist Afrad Ke Darkhast Emergency  Dadand :",thePlayer,255,255,255,true )
			for k, v in ipairs (getElementsByType("player")) do
				if getElementData(v, "loggedIn") == true then
					if fac == 9 and getElementData(v, "emergencyCall") == 9 then
						--local ID = getElementData(v,"ID")
						outputChatBox(""..factions[fac][2]..""..getPlayerName(v).."("..getElementData(v,"ID")..")", thePlayer, 255, 255, 255, true)
						elseif fac == 4 and getElementData(v, "emergencyCall") == 4 then
						outputChatBox(""..factions[fac][2]..""..getPlayerName(v).."("..getElementData(v,"ID")..")", thePlayer, 255, 255, 255, true)
					end
				end
			end
		end
	end
end)
