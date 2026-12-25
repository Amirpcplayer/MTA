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

local mGM = createMarker ( 266.3998046875,81.955078125,1000.0390625, "cylinder", 15.5, 255, 255, 0, 0 )
setElementInterior(mGM, 6)
--createMarker(1413.9580078125,-1442.810546875,13.3828125-0.5,"cylinder",5,255,255,255)

addEventHandler("onMarkerHit",mGM,
function(thePlayer)
	if accSys:GetPlayerData(thePlayer,"pFaction") >= 10 then
		takeAllWeapons(thePlayer)
	end
end)

addEventHandler("onMarkerHit",mGM,
function(thePlayer)
	if accSys:GetPlayerData(thePlayer,"pFaction") <= 0 then
		takeAllWeapons(thePlayer)
	end
end)

addEventHandler("onMarkerHit",mGM,
function(thePlayer)
	setElementData ( thePlayer, "invincible", true )
end)

addEventHandler("onMarkerHit",mGM,
function(thePlayer)
	if accSys:GetPlayerData(thePlayer,"pWanted") >= 1 then
		setElementData ( thePlayer, "invincible", false )
	end
end)

addEventHandler("onMarkerLeave",mGM,
function(thePlayer)
    setElementData ( thePlayer, "invincible", false )
end)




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

-- Faction IDs are intentionally kept stable. IDs 8 and 10-16 are retired
-- placeholders so old numeric IDs never shift into a different faction.
local factions = {
	{"Edare Police","#507dde",80,125,222,265}, -- 1
	{"Criminal Investigation Department","#2f64e1",47,100,225,126}, -- 2
	{"Security Unit","#1953e6",25,83,230,282}, -- 3
	{"Pezeshk","#ff7700",255,119,0,258}, -- 4
	{"ICA","#ffffff",255,255,255,279}, -- 5
	{"Edare Amoozesh","#2fa1d6",47,161,214,227}, -- 6
	{"KhabarNegar","#cd5c5c",205,92,92,187}, -- 7
	{"Disabled Faction","#777777",255,255,255,0}, -- 8
	{"Mechanic","#649c9e",100,156,158,268}, -- 9
	{"Disabled Gang","#777777",255,255,255,0}, -- 10
	{"Disabled Gang","#777777",255,255,255,0}, -- 11
	{"Disabled Gang","#777777",255,255,255,0}, -- 12
	{"Disabled Gang","#777777",255,255,255,0}, -- 13
	{"Disabled Gang","#777777",255,255,255,0}, -- 14
	{"Disabled Gang","#777777",255,255,255,0}, -- 15
	{"Disabled Gang","#777777",255,255,255,0}, -- 16
}

local activeFactionIDs = {
	[1]=true, [2]=true, [3]=true, [4]=true,
	[5]=true, [6]=true, [7]=true, [9]=true
}

local function isFactionActive(factionID)
	return activeFactionIDs[tonumber(factionID)] == true
end

mafiaColors = {[11] = {255,255,255},[12] = {255,255,255},[13] = {255,255,255}, [14] = {255, 255, 255}, [15] = {255, 255, 255}, [16] = {255, 255, 255}}

factionSkins = {}

factionSkins[1] = {265,267,190,164,163,162,169,285,195}
-- FBI uses its own model 286; it must not share PD model 280.
factionSkins[2] = {143,142,134,126,169,162,192,195,285}
-- NG currently uses five default GTA ped models. Custom NG replacements are disabled.
factionSkins[3] = {281,280,282,283,284,285,237,195,93,157}
factionSkins[4] = {258,256,275,276,191}
factionSkins[5] = {6,279,144,294} -- ICA
factionSkins[6] = {172,227} -- Training: exactly two skins
factionSkins[7] = {187,147,295}
factionSkins[9] = {268,310,69,305,50}


function getAllLeaders()
	leadertables = {}
	for i,v in ipairs(getElementsByType("player")) do
		if getElementData(v,"loggedIn") == true then
			if tonumber(accSys:GetPlayerData(v,"pFactionRank")) >= 7 and isFactionActive(accSys:GetPlayerData(v,"pFaction")) then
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
				if isFactionActive(fID) then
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
				if isFactionActive(fID) then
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
		if ID == 5 then
			setPlayerNametagColor(source,255,255,255)
		elseif factions[ID] then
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
	if isFactionActive(accSys:GetPlayerData(thePlayer,"pFaction")) then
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
	if isFactionActive(accSys:GetPlayerData(thePlayer,"pFaction")) then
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
	if isFactionActive(fac) then
		local rank = tonumber(accSys:GetPlayerData(thePlayer,"pFactionRank")) or 0
		if rank >= 7 then
			if target and FP then
				local taraf = miscSys:findPlayer(thePlayer,target)
				local fpValue = tonumber(FP)
				local fp = fpValue and math.floor(fpValue) or -1
				if taraf then
					if fp >= minFP and fp <= maxFP then
						local taraffaction = tonumber(accSys:GetPlayerData(taraf,"pFaction"))
						local tarafrank = tonumber(accSys:GetPlayerData(taraf,"pFactionRank")) or 0
						if fac == taraffaction and tarafrank < rank and taraf ~= thePlayer then
							accSys:SetPlayerData(taraf,"pFaction",0)
							accSys:SetPlayerData(taraf,"pFactionRank",0)
							accSys:SetPlayerData(taraf,"pFactionSkin",0)
							accSys:SetPlayerData(taraf,"pFactionWarn",0)
							accSys:SetPlayerData(taraf,"pFactionPunish",fp)
							accSys:SetPlayerData(taraf,"pSpawn",0)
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
			setPlayerNametagColor(thePlayer, fID == 5 and 255 or factions[fID][3], fID == 5 and 255 or factions[fID][4], fID == 5 and 255 or factions[fID][5])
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
	if isFactionActive(accSys:GetPlayerData(thePlayer,"pFaction")) then
		if accSys:GetPlayerData(thePlayer,"pFactionRank") >= 7 then
			local rooz = tonumber(getRealTime().weekday)
				if target and tonumber(skinID) then
					local find = miscSys:findPlayer(thePlayer,target)
					if find then
					local skinID = tonumber(skinID)
					if skinID and skinID >= 1 and skinID <= 7 and skinID == math.floor(skinID) then
						if accSys:GetPlayerData(thePlayer,"pFaction") == accSys:GetPlayerData(find,"pFaction")
							and (tonumber(accSys:GetPlayerData(find,"pFactionRank")) or 0) < (tonumber(accSys:GetPlayerData(thePlayer,"pFactionRank")) or 0) then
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
	local fac = tonumber(accSys:GetPlayerData(thePlayer,"pFaction"))
	if isFactionActive(fac) then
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
factionHelps[1] = "/duty - Duty/Off Duty\n/in - Vorood be mashine ghofl shode\n/order 1-8 - Daryaft yek item az equipment\n/wanted - Wanted dadan\n/cwanted - Pak kardane Wanted\n/m - Chat department\n/b - Bisim\n/d - Chat moshtarak department\n/take - Gereftane madarek/amval\n/find - Peyda kardane afrاد"
factionHelps[2] = "/duty - Duty/Off Duty\n/in - Vorood be mashine ghofl shode\n/order 1-8 - Daryaft yek item az equipment\n/wanted - Wanted dadan\n/cwanted - Pak kardane Wanted\n/m - Chat department\n/b - Bisim\n/d - Chat moshtarak department\n/take - Gereftane madarek/amval\n/frisk - Bazresi badani\n/find - Peyda kardane afrاد"
factionHelps[3] = "/duty - Duty/Off Duty\n/in - Vorood be mashine ghofl shode\n/order 1-8 - Daryaft yek item az equipment\n/wanted - Wanted dadan\n/cwanted - Pak kardane Wanted\n/m - Chat department\n/b - Bisim\n/d - Chat moshtarak department\n/take - Gereftane madarek/amval\n/find - Peyda kardane afrاد\n/og - Baz kardan gate zendan\n/approval - Forooshe approval"
factionHelps[4] = "/duty - Duty/Off Duty\n/lists - Emergency list\n/b - Radio\n/d - Chat ba organ haye dolati\n/find - Peyda kardane afrاد\n/heal - Heal kardan\n/bandage - Forooshe bandage"
factionHelps[5] = "/duty - Duty/Off Duty\n/lebas 1-10 - Entekhab lebase makhfi\n/contracts - Liste contract haye faal\n/hide <ID> - Makhfi kardan identity\n/chide - Bazgardani identity khod\n/hides - Liste hidden ha\n/hids <ID> - Didane identity asli"
factionHelps[6] = "/duty - Duty/Off Duty\n/gl - Dadane mojavez\n/starttest - Shoroo azmoon\n/stoptest - Payane azmoon"
factionHelps[7] = "/duty - Duty/Off Duty\n/news - Ersale akhbar\n/live - Shoroo live\n/mh - Chat live\n/stoplive - Payane live\n/addmh - Ezafe kardan mehman\n/remmh - Hazfe mehman"
factionHelps[9] = "/duty - Duty/Off Duty\n/fixcar - Tamir mashin khod ya darkhast tamir\n/afix - Ghabool darkhast tamir\n/refill - Por kardan benzin khod ya darkhast\n/arefill - Ghabool darkhast benzin\n/tune - Tuninge mashin shakhsi\n/installdrift - Nasbe drift kit\n/sellkit drift <ID> <Price> - Forooshe drift kit\n/acceptkit - Ghabool foroosh kit\n/drift - Faal/khamoosh kardan drift kit"

addCommandHandler("fhelp",function(player)
	local factionID = tonumber(accSys:GetPlayerData(player,"pFaction")) or 0
	local helpText = factionHelps[factionID]
	if not helpText then
		sendPlayerMessage("#fc3600[Error]:#FFFFFF Shoma nemitavanid az in command estefade konid!",player)
		return
	end
	outputChatBox("#00c8ff========== Faction Help ==========",player,255,255,255,true)
	for line in string.gmatch(helpText,"[^\n]+") do
		outputChatBox("#ffffff"..line,player,255,255,255,true)
	end
end,false,false)


leaderhelp = {}
local commonLeaderHelp = "/lc - Chat leader ha\n/rv - Respawn khodro haye faction\n/invite - Invite member\n/setfrank - Taghir rank member\n/factionkick - Kick member az faction\n/fpanel - Modiriat member ha"
for _, factionID in ipairs({1,2,3,4,5,6,7,9}) do
	leaderhelp[factionID] = commonLeaderHelp
end

addCommandHandler("lhelp",function(player)
	local factionID = tonumber(accSys:GetPlayerData(player,"pFaction")) or 0
	if not leaderhelp[factionID] or (tonumber(accSys:GetPlayerData(player,"pFactionRank")) or 0) < 6 then
		sendPlayerMessage("#fc3600[Error]:#FFFFFF Shoma dastresi Leader/Sub-Leader nadarid!",player)
		return
	end
	outputChatBox("#00c8ff========== Faction Leader Help ==========",player,255,255,255,true)
	for line in string.gmatch(leaderhelp[factionID],"[^\n]+") do
		outputChatBox("#ffffff"..line,player,255,255,255,true)
	end
end,false,false)

dutyStatus = {}
local dutyOriginalSkin = {}
DutyFactions = {
	[1]=true, -- PD
	[2]=true, -- FBI
	[3]=true, -- NG
	[4]=true, -- Medic
	[5]=true, -- ICA
	[6]=true, -- Training
	[7]=true, -- KhabarNegari
	[9]=true, -- Mechanic
}

dutyMarker = {}
dutyPickup = {}
canDuty = {}

dutyLocations = {
	-- { X, Y, Z, Interior, Dimension, FactionID }
	{257.7486,77.2442,1003.6406,6,0,1}, -- PD Duty
	{237.3837890625,111.6669921875,1003.21875,10,0,2}, -- FBI Duty
	{237.2978515625,111.50390625,1003.21875,10,2,3}, -- NG Duty
	{246.0497,186.3591,1008.1719,3,0,4}, -- Medic Duty
	{361.0082,165.3271,1008.3828,3,0,5}, -- ICA Duty HQ
	{2311.6814,-1138.1604,1054.3047,12,45,6}, -- Training HQ area
	{2311.1628,-1136.0081,1054.3047,12,84,7}, -- News HQ area
	{1712.2556,-1660.9050,20.2221,1,0,9}, -- Mechanic garage

}

local dutyMarkerOwner = {}
for i, location in ipairs(dutyLocations) do
	dutyMarker[i] = createMarker(location[1],location[2],location[3],"cylinder",1.5,0,0,0,0)
	dutyPickup[i] = createPickup(location[1],location[2],location[3],3,1275,0)
	setElementInterior(dutyMarker[i],location[4])
	setElementInterior(dutyPickup[i],location[4])
	setElementDimension(dutyMarker[i],location[5])
	setElementDimension(dutyPickup[i],location[5])
	dutyMarkerOwner[dutyMarker[i]] = location[6]

	addEventHandler("onMarkerHit",dutyMarker[i],function(hitElement,matchingDimension)
		if not matchingDimension or not isElement(hitElement) or getElementType(hitElement) ~= "player" then return end
		local markerFaction = dutyMarkerOwner[source]
		local playerFaction = tonumber(accSys:GetPlayerData(hitElement,"pFaction")) or 0
		if markerFaction >= 1 and markerFaction <= 3 then
			if playerFaction >= 1 and playerFaction <= 3 then
				canDuty[hitElement] = true
			end
		elseif playerFaction == markerFaction and DutyFactions[playerFaction] then
			canDuty[hitElement] = true
		end
	end)

	addEventHandler("onMarkerLeave",dutyMarker[i],function(hitElement)
		if isElement(hitElement) and getElementType(hitElement) == "player" then
			canDuty[hitElement] = nil
		end
	end)
end

local dutyTransition = {}
local function playDutyChangeAnimation(player, callback)
	if not isElement(player) then return end
	if dutyTransition[player] and isTimer(dutyTransition[player]) then killTimer(dutyTransition[player]) end
	setPedAnimation(player, "CLOTHES", "CLO_Buy", 1800, false, false, false, false)
	dutyTransition[player] = setTimer(function(p)
		dutyTransition[p] = nil
		if isElement(p) then
			if callback then callback(p) end
			setPedAnimation(p, false)
		end
	end, 1500, 1, player)
end

addCommandHandler("duty",function(player)
	local factionID = tonumber(accSys:GetPlayerData(player,"pFaction")) or 0
	if dutyTransition[player] then
		sendPlayerMessage("#ff0000[Error]:#FFFFFF Lotfan sabr konid ta taghir lebas tamam shavad.",player)
		return
	end
	if not DutyFactions[factionID] then
		sendPlayerMessage("#ff0000[Error]:#FFFFFF Shoma nemitavanid az Duty estefade konid!",player)
		return
	end
	if not canDuty[player] then
		sendPlayerMessage("#ff0000[Error]:#FFFFFF Baraye taghir Duty bayad dar HQ faction bashid!",player)
		return
	end

	if dutyStatus[player] == true then
		dutyStatus[player] = false
		setElementData(player,"Faction:TaserMode",false,false)
		if factionID >= 1 and factionID <= 3 then
			takeAllWeapons(player)
			setPedArmor(player,0)
		elseif factionID == 5 then
			takeWeapon(player,42)
		end
		local restoreSkin = tonumber(accSys:GetPlayerData(player,"pSkin")) or dutyOriginalSkin[player] or getElementModel(player) or 0
		dutyOriginalSkin[player] = nil
		playDutyChangeAnimation(player,function(p)
			if restoreSkin > 0 then setElementModel(p,restoreSkin) end
		end)
		sendPlayerMessage("#00ff00[Faction]:#FFFFFF Shoma az halate Anjame Vazife kharej shodid.",player)
	else
		local personalSkin = tonumber(accSys:GetPlayerData(player,"pSkin")) or getElementModel(player)
		local factionSkin = tonumber(accSys:GetPlayerData(player,"pFactionSkin"))
		if not factionSkin or factionSkin <= 0 then
			factionSkin = factions[factionID] and tonumber(factions[factionID][6]) or personalSkin
		end
		dutyOriginalSkin[player] = personalSkin
		dutyStatus[player] = true
		playDutyChangeAnimation(player,function(p)
			if factionSkin and factionSkin > 0 then setElementModel(p,factionSkin) end
		end)
		if factionID >= 1 and factionID <= 3 then setPedArmor(player,100) end
		sendPlayerMessage("#00ff00[Faction]:#FFFFFF Shoma hamaknoon dar halate Anjame Vazife hastid.",player)
	end
end,false,false)

function getPlayerDutyStatus(player)
	return isElement(player) and dutyStatus[player] == true
end

addEventHandler("onPlayerJoin",root,function()
	dutyStatus[source] = false
end)

addEventHandler("onPlayerQuit",root,function()
	dutyStatus[source] = nil
	dutyOriginalSkin[source] = nil
	canDuty[source] = nil
end)

for _, player in ipairs(getElementsByType("player")) do
	dutyStatus[player] = false
end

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
	if isFactionActive(accSys:GetPlayerData(thePlayer,"pFaction")) then
		if accSys:GetPlayerData(thePlayer,"pFactionRank") >= 7 then
			local fac = tonumber(accSys:GetPlayerData(thePlayer,"pFaction"))
			if ... then
				local message = table.concat({...}," ")
				for index,leaders in ipairs(getElementsByType("player")) do
					if getElementData(leaders,"loggedIn") == true then
						if isFactionActive(accSys:GetPlayerData(leaders,"pFaction")) then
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

 local AutoPolice = createPed(244,258.53515625,88.0341796875,1002.4453125)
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
{359.9323,181.7936,1008.3828,3,0,5}, -- ICA Order HQ
{2312.5144,-1141.4412,1054.3047,12,84,7}, -- KhabarNegari camera order

}


orderMarker = {}
orderPickup = {}
canOrder = {}


-- Every order grants exactly one selected weapon (no weapon packs).
Orders = {}
local function makeOrder(weaponID, ammo, requiredRank)
	return {requiredRank or 1, weapon = weaponID, ammo = ammo or 500}
end

Orders[1] = {
	[1]=makeOrder(3,500),  -- Baton
	[2]=makeOrder(23,10),  -- Taser mode (handled by the custom stun handler below)
	[3]=makeOrder(24,100), -- Desert Eagle
	[4]=makeOrder(25,100), -- Shotgun
	[5]=makeOrder(29,250), -- MP5
	[6]=makeOrder(31,250), -- M4
	[7]=makeOrder(30,250), -- AK47
	[8]=makeOrder(28,250), -- Uzi
}
Orders[2] = {
	[1]=makeOrder(3,500),
	[2]=makeOrder(23,10),
	[3]=makeOrder(24,100),
	[4]=makeOrder(25,100),
	[5]=makeOrder(29,250),
	[6]=makeOrder(31,250),
	[7]=makeOrder(30,250),
	[8]=makeOrder(28,250),
}
Orders[3] = {
	[1]=makeOrder(3,500),
	[2]=makeOrder(23,10),
	[3]=makeOrder(24,100),
	[4]=makeOrder(25,100),
	[5]=makeOrder(29,250),
	[6]=makeOrder(31,250),
	[7]=makeOrder(30,250),
	[8]=makeOrder(28,250),
}
-- ICA receives the same eight individual orders as the departments.
Orders[5] = {
	[1]=makeOrder(3,500),
	[2]=makeOrder(23,10),
	[3]=makeOrder(24,100),
	[4]=makeOrder(25,100),
	[5]=makeOrder(29,250),
	[6]=makeOrder(31,250),
	[7]=makeOrder(30,250),
	[8]=makeOrder(28,250),
}
Orders[7] = {
	[1]={1, weapon=43, ammo=100}, -- Camera with 100 film
}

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
		setPlayerNametagColor(source,47,100,225)
		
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
	local factionOrders = Orders[myFaction]
	if not factionOrders then
		sendPlayerMessage("#ff0000[Error]:#FFFFFF Shoma nemitavanid az in command estefade konid!",thePlayer)
		return
	end
	if not canOrder[thePlayer] then
		sendPlayerMessage("#ff0000[Error]:#FFFFFF Inja nemishe az Order estefade kard!",thePlayer)
		return
	end
	local finalOrderID = tonumber(orderID)
	if not finalOrderID or finalOrderID ~= math.floor(finalOrderID) or not factionOrders[finalOrderID] then
		sendPlayerMessage("#CDCDCDSyntax: /order <1-"..tostring(#factionOrders)..">",thePlayer)
		return
	end
	local order = factionOrders[finalOrderID]
	local myFactionRank = tonumber(accSys:GetPlayerData(thePlayer,"pFactionRank")) or 0
	if myFactionRank < (tonumber(order[1]) or 1) then
		sendPlayerMessage("#ff0000[Error]:#FFFFFF Ranke shoma baraye daryaft in item kafi nist!",thePlayer)
		return
	end
	if not getPlayerDutyStatus(thePlayer) then
		sendPlayerMessage("#ff0000[Error]:#FFFFFF Shoma Duty Faction Nistid!",thePlayer)
		return
	end
	-- Remove only the previous department-issued weapon, then grant one item.
	for _, weaponID in ipairs({3,23,24,25,28,29,30,31,43}) do
		takeWeapon(thePlayer, weaponID)
	end
	giveWeapon(thePlayer, order.weapon, order.ammo, true)
	setElementData(thePlayer, "Faction:TaserMode", order.weapon == 23, false)
	if myFaction == 7 then
		sendPlayerMessage("#00ff00[Department]:#FFFFFF Camera ba 100 film daryaft kardid.",thePlayer)
	else
		local orderNames = {
			[1]="Baton", [2]="Taser", [3]="Desert Eagle",
			[4]="Shotgun", [5]="MP5", [6]="M4", [7]="AK47", [8]="Uzi"
		}
		sendPlayerMessage("#00ff00[Department]:#FFFFFF "..(orderNames[finalOrderID] or "Weapon").." daryaft kardid.",thePlayer)
	end
end)


-- Custom taser behaviour: weapon 23 is treated as a non-lethal stun tool
-- only after the player explicitly receives the Taser order.
local taserTimers = {}
addEventHandler("onPlayerDamage", root, function(attacker, weapon)
	if not isElement(attacker) or getElementType(attacker) ~= "player" then return end
	if tonumber(weapon) ~= 23 or getElementData(attacker, "Faction:TaserMode") ~= true then return end
	local attackerFaction = tonumber(accSys:GetPlayerData(attacker, "pFaction"))
	if attackerFaction ~= 1 and attackerFaction ~= 2 and attackerFaction ~= 3 then return end
	if not getPlayerDutyStatus(attacker) then return end
	cancelEvent()
	if taserTimers[source] and isTimer(taserTimers[source]) then
		killTimer(taserTimers[source])
	end
	setElementFrozen(source, true)
	setPedAnimation(source, "ped", "handsup", 3500, false, true, false, false)
	taserTimers[source] = setTimer(function(target)
		if isElement(target) then
			setElementFrozen(target, false)
			setPedAnimation(target, false)
		end
		taserTimers[target] = nil
	end, 3500, 1, source)
end)

addEventHandler("onPlayerWeaponSwitch", root, function(previousSlot, newSlot)
	local newWeapon = getPedWeapon(source, newSlot)
	if newWeapon ~= 23 then
		setElementData(source, "Faction:TaserMode", false, false)
	end
end)

addEventHandler("onPlayerQuit", root, function()
	if dutyTransition[source] and isTimer(dutyTransition[source]) then killTimer(dutyTransition[source]) end
	dutyTransition[source] = nil
	dutyOriginalSkin[source] = nil
	dutyStatus[source] = nil
end)

addEventHandler("onPlayerWasted", root, function()
	setElementData(source, "Faction:TaserMode", false, false)
	if taserTimers[source] and isTimer(taserTimers[source]) then
		killTimer(taserTimers[source])
	end
	taserTimers[source] = nil
end)

addEventHandler("onPlayerQuit", root, function()
	if taserTimers[source] and isTimer(taserTimers[source]) then
		killTimer(taserTimers[source])
	end
	taserTimers[source] = nil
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
-- Keep the complete ICA fleet black, even if a map/editor later changes its colors.
addEventHandler("onResourceStart", resourceRoot, function()
    for _, vehicle in ipairs(getElementsByType("vehicle", root)) do
        local vehicleID = tostring(getElementID(vehicle) or "")
        if vehicleID:find("ICA", 1, true) then
            setVehicleColor(vehicle, 0,0,0, 0,0,0, 0,0,0, 0,0,0)
        end
    end
end)

FactionCars = {
	{ "LSPD",1 },
	{ "PoliceFederal",2 },
	{ "NationalGuard",3 },
	{ "AmbulanceDep",4 },
	{ "ICA",5 },
	{ "SchoolInstructor",6 },
	{ "NewsReporter",7 },
	{ "MechanicVeh",9 },
	{ "FireDepartment",99 }, -- retired faction vehicle
	{ "Shahrdar",99 }, -- retired faction vehicle
	{ "TaxiCompanyCar",99 }, -- retired faction vehicle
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

local MafiaVehiclePrefixes = {
	"GroveMafia", "BallasMafia", "VagosMafia", "AztecasMafia"
}

addEventHandler ( "onVehicleStartEnter", getRootElement(),
function ( player, seat, jacked ) 
	if seat == 0 then
		local vehicleElementID = tostring(getElementID(source) or "")
		for _, mafiaPrefix in ipairs(MafiaVehiclePrefixes) do
			if vehicleElementID:find(mafiaPrefix, 1, true) then
				local mafiaID = tonumber(accSys:GetPlayerData(player,"pMafia")) or 0
				if mafiaID <= 0 then
					cancelEvent()
					adminSys:OutPutChat("#fc3600Shoma Ozve Mafia Nistid va Nemitoonid Savare In Khodro Shavid!",player,230,0,0,true)
				end
				return
			end
		end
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
		local vehid = tostring(getElementID(source) or "")
		for i=1 , #FactionCars do
			if string.find(vehid,FactionCars[i][1],1,true) then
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

-- ICA vehicles require ICA membership AND active duty, for every seat.
-- This additional guard also covers the driver-seat handler above.
addEventHandler("onVehicleStartEnter", root, function(player, seat)
    local vehicleID = tostring(getElementID(source) or "")
    if vehicleID:find("ICA", 1, true) then
        local factionID = tonumber(accSys:GetPlayerData(player, "pFaction")) or 0
        if factionID == 5 and not getPlayerDutyStatus(player) then
            cancelEvent()
            adminSys:OutPutChat("#7a0707[ICA]:#FFFFFF Baraye savar shodan mashin haye ICA bayad Dar Hale Anjam Vazife bashid!", player, 255, 255, 255, true)
        end
    end
end)

-- Apply the same faction/Mafia access restrictions to passenger seats.
addEventHandler("onVehicleStartEnter", root, function(player, seat)
	if seat == 0 then return end
	local vehicleID = tostring(getElementID(source) or "")
	for _, prefix in ipairs(MafiaVehiclePrefixes) do
		if vehicleID:find(prefix,1,true) then
			if (tonumber(accSys:GetPlayerData(player,"pMafia")) or 0) <= 0 then
				cancelEvent()
				adminSys:OutPutChat("#fc3600Shoma ozve Mafia nistid va nemitoonid savare in khodro shavid!",player,230,0,0,true)
			end
			return
		end
	end
	for _, entry in ipairs(FactionCars) do
		if vehicleID:find(entry[1],1,true) then
			local factionID = tonumber(accSys:GetPlayerData(player,"pFaction")) or 0
			local allowed = factionID == tonumber(entry[2])
			if tonumber(entry[2]) == 1 then
				allowed = factionID == 1 or factionID == 2 or factionID == 3
			elseif tonumber(entry[2]) == 2 then
				allowed = factionID == 2 or factionID == 3
			end
			if not allowed then
				cancelEvent()
				adminSys:OutPutChat("#fc3600Shoma nemitavanid savare in khodro shavid!",player,230,0,0,true)
			end
			return
		end
	end
end)


addCommandHandler("rv",
function(thePlayer, cmd)
if isFactionActive(accSys:GetPlayerData(thePlayer,"pFaction")) and accSys:GetPlayerData(thePlayer,"pFactionRank") > 5 then 
local MyFactionID = tonumber(accSys:GetPlayerData(thePlayer,"pFaction"))
local myVehiclePrefixes = {}
for _, factionVehicle in ipairs(FactionCars) do
	if tonumber(factionVehicle[2]) == MyFactionID then
		table.insert(myVehiclePrefixes,factionVehicle[1])
	end
end
if #myVehiclePrefixes > 0 then
	for index, FactionMembers in ipairs(getElementsByType("player")) do 
		if accSys:GetPlayerData(FactionMembers,"pFaction") == MyFactionID then
			adminSys:OutPutChat(""..factions[MyFactionID][2].."[Faction]: #FFFFFF Khodro Haye Faction Tavasote "..factions[MyFactionID][2]..""..getPlayerName(thePlayer).." #ffffffRespawn Shodand!", FactionMembers, 255, 255, 255, true)
		end
	end
	for index, AllCars in ipairs(getElementsByType("vehicle")) do 
		local AllCarsID = tostring(getElementID(AllCars) or "")
		local belongsToFaction = false
		for _, prefix in ipairs(myVehiclePrefixes) do
			if string.find(AllCarsID,prefix,1,true) then
				belongsToFaction = true
				break
			end
		end
		if belongsToFaction then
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
	if string.find(getElementID(ng_cars),"NationalGuard") then
		if getElementModel(ng_cars) == 494 then
			Makets = createObject(1248,0,0,0)
			setObjectScale(Makets,0.75)
			setElementDoubleSided(Makets,true)
			attachElements(Makets,ng_cars,0,0,0.8)
			addVehicleSirens(ng_cars, 2, 2)
			setVehicleSirens(ng_cars, 1, -0.3, 0, 0.8, 0, 0, 255, 255, 255)
			setVehicleSirens(ng_cars, 2, 0.3, 0, 0.8, 255, 0, 0, 255, 255)
		end	
	end
	if string.find(getElementID(ng_cars),"NationalGuard6") or 
	string.find(getElementID(ng_cars),"NationalGuard7") or 
	string.find(getElementID(ng_cars),"NationalGuard8") or 
	string.find(getElementID(ng_cars),"NationalGuard9") or 
	string.find(getElementID(ng_cars),"NationalGuard10") or 
	string.find(getElementID(ng_cars),"NationalGuard11") or 
	string.find(getElementID(ng_cars),"NationalGuard12") or 
	string.find(getElementID(ng_cars),"NationalGuard13") then
		if getElementModel(ng_cars) == 494 then
			Makets = createObject(1248,0,0,0)
			setObjectScale(Makets,0.75)
			setElementDoubleSided(Makets,true)
			attachElements(Makets,ng_cars,0,0,0.8)
			addVehicleSirens(ng_cars, 2, 2)
			setVehicleSirens(ng_cars, 1, -0.3, 0, 0.8, 0, 0, 255, 255, 255)
			setVehicleSirens(ng_cars, 2, 0.3, 0, 0.8, 255, 0, 0, 255, 255)
		elseif getElementModel(ng_cars) == 576 then
			Maket = createObject(1248,0,0,0)
			setObjectScale(Maket,0.75)
			setElementDoubleSided(Maket,true)
			attachElements(Maket,ng_cars,0,0,0.65)
			addVehicleSirens(ng_cars, 2, 2)
			setVehicleSirens(ng_cars, 1, -0.3, 0, 0.8, 0, 0, 255, 255, 255)
			setVehicleSirens(ng_cars, 2, 0.3, 0, 0.8, 255, 0, 0, 255, 255)
		end
		setVehicleColor(ng_cars,0,0,255,187,187,187,187,187,187,187,187,187)
		--vehSiren[ng_cars] = createObject(1930,0,0,0)
		--setObjectScale(vehSiren[ng_cars],0.75)
		--attachElements(vehSiren[ng_cars],ng_cars,0,0.2,0.63)
		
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
		if getElementModel(PD_cars) == 494 then
			Makets = createObject(1248,0,0,0)
			setObjectScale(Makets,0.75)
			setElementDoubleSided(Makets,true)
			attachElements(Makets,PD_cars,0,0,0.8)
			addVehicleSirens(PD_cars, 2, 2)
			setVehicleSirens(PD_cars, 1, -0.3, 0, 0.8, 0, 0, 255, 255, 255)
			setVehicleSirens(PD_cars, 2, 0.3, 0, 0.8, 255, 0, 0, 255, 255)
		end
		if string.find(getElementID(PD_cars),"LSPD_") then
			setVehicleColor(PD_cars,0,75,255,187,187,187,187,187,187,187,187,187)
		elseif string.find(getElementID(PD_cars),"LSPDR") then
			setVehicleColor(PD_cars,0,75,255,187,187,187,187,187,187,187,187,187)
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
	local fac = tonumber(accSys:GetPlayerData(thePlayer,"pFaction")) or 0
	if (fac >= 1 and fac <= 3) or fac == 5 then
		if isPedInVehicle(thePlayer) then
			local car = getPedOccupiedVehicle(thePlayer)
			local vehid = tostring(getElementID(car) or "")
			local isFactionCuffVehicle =
				((fac == 1 or fac == 2 or fac == 3) and
					(string.find(vehid,"LSPD",1,true) or string.find(vehid,"PoliceFederal",1,true) or string.find(vehid,"NationalGuard",1,true)))
				or (fac == 5 and string.find(vehid,"ICA",1,true))
			if isFactionCuffVehicle then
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
	local fac = tonumber(accSys:GetPlayerData(thePlayer,"pFaction")) or 0
	if (fac >= 1 and fac <= 3) or fac == 5 then
		if isPedInVehicle(thePlayer) then
			local car = getPedOccupiedVehicle(thePlayer)
			local vehid = tostring(getElementID(car) or "")
			local isFactionCuffVehicle =
				((fac == 1 or fac == 2 or fac == 3) and
					(string.find(vehid,"LSPD",1,true) or string.find(vehid,"PoliceFederal",1,true) or string.find(vehid,"NationalGuard",1,true)))
				or (fac == 5 and string.find(vehid,"ICA",1,true))
			if isFactionCuffVehicle then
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

addCommandHandler("aoffjail",function(thePlayer,cmd,pID,minute,...)
	if	tonumber(accSys:GetPlayerData(thePlayer,"pAdmin")) >= 2 then
		local pIDp = tonumber(pID)
		if pIDp then
			local minute = math.floor(tonumber(minute))
			local dalil = table.concat({...}," ")
			if minute and dalil then
				if tonumber(GetPlayerDataOffline(pIDp,"pJail")) == 0 then
					local pName = GetPlayerDataOffline(pIDp,"pName")
					local Yaro = getPlayerFromName(pName)
					sendPlayerMessage("#ff0000[Tavajoh]: Player "..pName.." Tavasote Admin "..getPlayerName(thePlayer).." Be Modate "..minute.." Daghighe Offline Admin Jail Shod, Dalil: "..dalil.."",getRootElement())
					local Jail = 4
					local RandomValue = math.random(1,#jailPositions[tonumber(Jail)])
					local x,y,z = jailPositions[tonumber(Jail)][RandomValue][1],jailPositions[tonumber(Jail)][RandomValue][2],jailPositions[tonumber(Jail)][RandomValue][3]
					local rot = jailPositions[tonumber(Jail)][RandomValue][4]
					local int = jailPositions[tonumber(Jail)][RandomValue][5]
					local dim = jailPositions[tonumber(Jail)][RandomValue][6]
					setElementPosition(Yaro,x,y,z)
					setElementRotation(Yaro,0,0,rot)
					setElementInterior(Yaro,int)
					setElementDimension(Yaro,dim)
			
					SetPlayerDataOffline(pIDp,"pJail",tonumber(Jail))
					SetPlayerDataOffline(pIDp,"pJailTime",tonumber(minute*60))
					setElementData(Yaro,"jtime",tonumber(minute*60))
				else
					sendPlayerMessage("#ff0000[Error]:#FFFFFF In Player Time Jail Darad!",thePlayer)
				end	
			else
				sendPlayerMessage("#CDCDCDSyntax: /aoffjail <Ref> <Minute> <Reason>",thePlayer)
			end
		else
			sendPlayerMessage("#CDCDCDSyntax: /aoffjail <Ref> <Minute> <Reason>",thePlayer)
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
local NGArrest = createPickup(573.8701171875,-2592.5810546875,6.2114667892456,3,1247,0)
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
									if getDistanceBetweenPoints3D(x,y,z,573.8701171875,-2592.5810546875,6.2114667892456) <= 10 then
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
			sendPlayerMessage("#ff0000Factione Shoma Panel Nadare!",thePlayer)
		end
	else
		--sendPlayerMessage("#ff0000Shoma Dar Faction/Mafia Nisti!",thePlayer)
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
		sendPlayerMessage(""..livecolor.."[LIVE]:#FFFFFF Ham Aknoon Barnameye Zende Az Shabake "..livecolor.."4Life-TV#FFFFFF Dar Hale Ejra Ast!",getRootElement())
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
	local fac = tonumber(accSys:GetPlayerData(attacker,"pFaction"))
	if attacker then
	if fac >= 1 and fac <= 3 then
		if isElement(attacker) then
			if getElementType(attacker) == "player" then
				if getPlayerDutyStatus(attacker) then
					if getElementData(attacker,"loggedIn") == true then
						local fac = tonumber(accSys:GetPlayerData(attacker,"pFaction"))
						if fac >= 1 and fac <= 3 then
							local wanted = tonumber(accSys:GetPlayerData(source,"pWanted"))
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
-- ICA contract cooldowns are persisted by target account ID.
local CONTRACT_COOLDOWN_SECONDS = 3600
local contractDB = accSys:getMySQLC()

addEventHandler("onResourceStart", resourceRoot, function()
	dbExec(contractDB, [[
		CREATE TABLE IF NOT EXISTS ica_contract_cooldowns (
			targetID INT NOT NULL PRIMARY KEY,
			lastContractAt INT NOT NULL
		) ENGINE=InnoDB
	]])
end)

RegisterCommand("contract",function(player,cmd,targetArgument,amountArgument)
	local factionID = tonumber(accSys:GetPlayerData(player,"pFaction")) or 0
	if factionID == 5 then
		sendPlayerMessage("#ff0000[Error]:#FFFFFF Ozv-e ICA nemitavanad contract sabt konad.",player)
		return
	end
	if not targetArgument then
		triggerClientEvent(player,"ICAContract:Open",player)
		return
	end
	local target = targetArgument and miscSys:findPlayer(player,targetArgument) or false
	local amount = tonumber(amountArgument)
	if not target or target == player or not amount or amount ~= math.floor(amount) or amount < 5000 then
		sendPlayerMessage("#CDCDCDSyntax: /contract <Player ID/Name> <Amount - Min 5000>",player)
		return
	end
	if getElementData(target,"loggedIn") ~= true then return end
	local targetContract = tonumber(accSys:GetPlayerData(target,"pContractValue")) or 0
	if targetContract > 0 then
		sendPlayerMessage("#ff0000[Error]:#FFFFFF Baraye in player ghablan contract fa'al sabt shode ast.",player)
		return
	end
	local targetAccountID = tonumber(accSys:GetPlayerData(target,"pID"))
	if not targetAccountID then
		sendPlayerMessage("#ff0000[Error]:#FFFFFF Account ID player motabar nist.",player)
		return
	end
	local now = os.time()
	local cooldownQuery = dbQuery(contractDB,
		"SELECT lastContractAt FROM ica_contract_cooldowns WHERE targetID=? LIMIT 1",
		targetAccountID)
	local cooldownRows = dbPoll(cooldownQuery,-1) or {}
	if cooldownRows[1] then
		local lastAt = tonumber(cooldownRows[1].lastContractAt) or 0
		local remaining = CONTRACT_COOLDOWN_SECONDS - (now - lastAt)
		if remaining > 0 then
			sendPlayerMessage("#ff0000[Error]:#FFFFFF Baraye in target bayad "..math.ceil(remaining/60).." daghighe digar sabr konid.",player)
			return
		end
	end
	if getPlayerMoney(player) < amount then
		sendPlayerMessage("#ff0000[Error]:#FFFFFF Cash shoma baraye sabte contract kafi nist.",player)
		return
	end
	if not takePlayerMoney(player,amount) then
		sendPlayerMessage("#ff0000[Error]:#FFFFFF Pardakht contract anjam nashod.",player)
		return
	end

	accSys:SetPlayerData(target,"pContractValue",amount)
	dbExec(contractDB,
		"INSERT INTO ica_contract_cooldowns (targetID,lastContractAt) VALUES (?,?) ON DUPLICATE KEY UPDATE lastContractAt=VALUES(lastContractAt)",
		targetAccountID,now)
	sendPlayerMessage("#00ff00[ICA Contract]:#FFFFFF Contract be mablaghe #00cc00$"..amount.."#FFFFFF baraye #ff5555"..getPlayerName(target).."#FFFFFF sabt shod.",player)
	outputChatBox("#7a0707[ICA Contract]: #ffffffBaraye "..getPlayerName(target).." yek contract jadid sabt shod. Mablagh: #00cc00$"..amount,root,255,255,255,true)
end)

-- Only an ICA member who eliminates the contracted target receives the cash reward.
addEventHandler("onPlayerWasted",root,function(_,killer)
	local target = source
	local reward = tonumber(accSys:GetPlayerData(target,"pContractValue")) or 0
	if reward <= 0 then return end
	if not isElement(killer) or getElementType(killer) ~= "player" then return end
	if tonumber(accSys:GetPlayerData(killer,"pFaction")) ~= 5 or not getPlayerDutyStatus(killer) then return end

	accSys:SetPlayerData(target,"pContractValue",0)
	givePlayerMoney(killer,reward)
	outputChatBox("#7a0707[ICA Contract]: #ffffffTarget "..getPlayerName(target).." eliminated by "..getPlayerName(killer)..". Reward: #00cc00$"..reward,root,255,255,255,true)
	sendPlayerMessage("#00ff00[ICA Contract]:#FFFFFF Shoma reward contract be mablaghe #00cc00$"..reward.."#FFFFFF ra daryaft kardid.",killer)
end)


addEvent("ICAContract:RequestPlayers",true)
addEventHandler("ICAContract:RequestPlayers",root,function()
	local actor = client
	if not actor or source ~= actor or (tonumber(accSys:GetPlayerData(actor,"pFaction")) or 0) == 5 then return end
	local playerList = {}
	for _, target in ipairs(getElementsByType("player")) do
		if target ~= actor and getElementData(target,"loggedIn") == true then
			table.insert(playerList,{
				id = tonumber(getElementData(target,"ID")) or 0,
				name = getPlayerName(target),
				hasContract = (tonumber(accSys:GetPlayerData(target,"pContractValue")) or 0) > 0
			})
		end
	end
	triggerClientEvent(actor,"ICAContract:Players",actor,playerList)
end)

addEvent("ICAContract:Submit",true)
addEventHandler("ICAContract:Submit",root,function(targetID,amount)
	local actor = client
	if not actor or source ~= actor or (tonumber(accSys:GetPlayerData(actor,"pFaction")) or 0) == 5 then return end
	local id = tonumber(targetID)
	local money = tonumber(amount)
	if not id or not money or money ~= math.floor(money) then return end
	for _, target in ipairs(getElementsByType("player")) do
		if getElementData(target,"loggedIn") == true and tonumber(getElementData(target,"ID")) == id then
			executeCommandHandler("contract",actor,tostring(id),tostring(money))
			return
		end
	end
	sendPlayerMessage("#ff0000[ICA Contract]:#FFFFFF Player mored nazar online nist.",actor)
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

local NGBalabar1 = createObject(3115, 3444.8,-316.5,18.8, 0, 0, 0)
createObject(3115, 3444.8,-297.725,0.2, 0, 0, 0)
local NGBalabarMarker1 = createMarker(3444.8283691406,-316.5615234375,19, 'cylinder',10,0,0,0,0)
local NGBalabarMarker2 = createMarker(3444.8283691406,-316.5615234375,0, 'cylinder',10,0,0,0,0)
local easing = "InOutQuad"

addEventHandler("onMarkerHit",NGBalabarMarker1,function(thePlayer)
	if accSys:GetPlayerData(thePlayer,"pFaction") == 3 then
		outputChatBox("#0000ff(NG): #ffffffBaraye Paeen Raftan #0000ff/paeen",thePlayer,255,255,255,true)
		addCommandHandler("paeen",function(thePlayer)
			local x,y,z = getElementPosition(thePlayer)
			local dis = getDistanceBetweenPoints3D(3444.8,-316.5,18.8,x,y,z)
			if dis <= 5 then
				moveObject(NGBalabar1,3115, 3444.8,-316.5,0.2,0,0,0,easing)
			end
		end)
	end
end)

addEventHandler("onMarkerHit",NGBalabarMarker2,function(thePlayer)
	if accSys:GetPlayerData(thePlayer,"pFaction") == 3 then
		outputChatBox("#0000ff(NG): #ffffffBaraye Bala Raftan #0000ff/bala",thePlayer,255,255,255,true)
		addCommandHandler("bala",function(thePlayer)
			local x,y,z = getElementPosition(thePlayer)
			local dis = getDistanceBetweenPoints3D(3444.8,-316.5,0.2,x,y,z)
			if dis <= 5 then
				moveObject(NGBalabar1,3115, 3444.8,-316.5,18.8,0,0,0,easing)
			end
		end)
	end
end)

-- =========================================================
-- ICA identity concealment
-- /hide <ID/Name> : hide a player's visible identity (ICA members only)
-- /hides          : list currently hidden players (all ICA ranks)
-- /hids <ID/Name> : reveal a hidden player's real identity (all ICA ranks)
-- /chide          : only the hidden player can clear their own hidden status
-- =========================================================
local ICA_HIDDEN_TABLE = "ica_hidden_players"

local ICA_PROFILE_TABLE = "ica_identity_profiles"
local ICA_STEALTH_SKINS = {7,9,14,15,17,20,21,22,23,24}
local ICA_TAG_CHARS = "ABCDEFGHJKLMNPQRSTUVWXYZ23456789"
local function generateICATag()
	local tag = ""
	for i=1,5 do
		local index = math.random(1,#ICA_TAG_CHARS)
		tag = tag .. string.sub(ICA_TAG_CHARS,index,index)
	end
	return tag
end
local function getOrCreateICATag(accountID)
	accountID = tonumber(accountID)
	if not accountID then return nil end
	local rows = dbPoll(dbQuery(contractDB,"SELECT tag FROM "..ICA_PROFILE_TABLE.." WHERE accountID=? LIMIT 1",accountID),-1) or {}
	if rows[1] and rows[1].tag then return tostring(rows[1].tag) end
	for attempt=1,30 do
		local tag = generateICATag()
		local inserted = dbExec(contractDB,"INSERT IGNORE INTO "..ICA_PROFILE_TABLE.." (accountID,tag,stealthSkin) VALUES (?,?,0)",accountID,tag)
		local check = dbPoll(dbQuery(contractDB,"SELECT tag FROM "..ICA_PROFILE_TABLE.." WHERE accountID=? LIMIT 1",accountID),-1) or {}
		if check[1] and check[1].tag then return tostring(check[1].tag) end
	end
	return nil
end
local function getICATagDisplay(accountID)
	local tag = getOrCreateICATag(accountID)
	return tag and ("ICA - "..tag) or "ICA - ?????"
end
local function getICAStealthSkin(accountID)
	local rows = dbPoll(dbQuery(contractDB,"SELECT stealthSkin FROM "..ICA_PROFILE_TABLE.." WHERE accountID=? LIMIT 1",tonumber(accountID)), -1) or {}
	local skin = rows[1] and tonumber(rows[1].stealthSkin) or 0
	return skin > 0 and skin or nil
end

addEventHandler("onPlayerSpawn",root,function()
	local player = source
	setTimer(function(p)
		if isElement(p) and getElementData(p,"loggedIn") == true
			and tonumber(accSys:GetPlayerData(p,"pFaction")) == 5
			and not getPlayerDutyStatus(p) then
			local accountID = tonumber(accSys:GetPlayerData(p,"pID"))
			local stealthSkin = accountID and getICAStealthSkin(accountID)
			if stealthSkin then setElementModel(p,stealthSkin) end
		end
	end,2800,1,player)
end)
local function isICAPlayer(player)
	return isElement(player)
		and getElementType(player) == "player"
		and getElementData(player,"loggedIn") == true
		and tonumber(accSys:GetPlayerData(player,"pFaction")) == 5
end

local function getAccountID(player)
	return tonumber(accSys:GetPlayerData(player,"pID"))
end

-- Keep the native GTA nametag disabled for hidden identities.
-- The public tag is drawn client-side by client.lua; real player names and IDs
-- remain untouched for the scoreboard and server-side account systems.
local function enforceICAHiddenNametag(player)
	if not isElement(player) or getElementType(player) ~= "player" then return false end
	if getElementData(player,"ICA:hidden") == true then
		setPlayerNametagShowing(player,false)
		return true
	end
	return false
end

local function setICAHiddenState(player, hidden)
	if not isElement(player) then return false end
	local accountID = getAccountID(player)
	if not accountID then return false end
	local tagDisplay = getICATagDisplay(accountID)
	setElementData(player,"ICA:Tag",tagDisplay,true)

	if hidden then
		-- Set hidden state first, then immediately suppress the native name/ID.
		setElementData(player,"ICA:hidden",true,true)
		setPlayerNametagShowing(player,false)
		dbExec(contractDB, "INSERT IGNORE INTO "..ICA_HIDDEN_TABLE.."(accountID,hiddenAt) VALUES(?,?)",accountID,os.time())
		-- Some other scripts/game events may re-enable native nametags after spawn.
		-- Re-apply suppression briefly to win any such race.
		for _,delay in ipairs({100,500,1200,2500}) do
			setTimer(enforceICAHiddenNametag,delay,1,player)
		end
	else
		setElementData(player,"ICA:hidden",false,true)
		setPlayerNametagShowing(player,true)
		dbExec(contractDB, "DELETE FROM "..ICA_HIDDEN_TABLE.." WHERE accountID=?",accountID)
	end
	return true
end

local function loadICAHiddenState(player)
	if not isElement(player) or getElementData(player,"loggedIn") ~= true then return end
	local accountID = getAccountID(player)
	if not accountID then return end
	local qh = dbQuery(contractDB,"SELECT accountID FROM "..ICA_HIDDEN_TABLE.." WHERE accountID=? LIMIT 1",accountID)
	local rows = dbPoll(qh,-1) or {}
	if rows[1] then
		setElementData(player,"ICA:Tag",getICATagDisplay(accountID),true)
		setElementData(player,"ICA:hidden",true,true)
		setPlayerNametagShowing(player,false)
		for _,delay in ipairs({100,500,1200,2500}) do
			setTimer(enforceICAHiddenNametag,delay,1,player)
		end
	else
		setElementData(player,"ICA:hidden",false,true)
		if (tonumber(accSys:GetPlayerData(player,"pFaction")) or 0) == 5 then
			setElementData(player,"ICA:Tag",getICATagDisplay(accountID),true)
		else
			if getElementData(player,"ICA:Tag") then removeElementData(player,"ICA:Tag") end
		end
	end
end

addEventHandler("onResourceStart",resourceRoot,function()
	math.randomseed(getTickCount() + os.time())
	dbExec(contractDB,[[
		CREATE TABLE IF NOT EXISTS ica_hidden_players (
			accountID INT NOT NULL PRIMARY KEY,
			hiddenAt INT NOT NULL
		) ENGINE=InnoDB
	]])
	dbExec(contractDB,[[
		CREATE TABLE IF NOT EXISTS ica_identity_profiles (
			accountID INT NOT NULL PRIMARY KEY,
			tag VARCHAR(5) NOT NULL UNIQUE,
			stealthSkin INT NOT NULL DEFAULT 0
		) ENGINE=InnoDB
	]])
	for _,p in ipairs(getElementsByType("player")) do
		if getElementData(p,"loggedIn") == true then
			setTimer(loadICAHiddenState,500,1,p)
		end
	end
end)

addEventHandler("onElementDataChange",root,function(dataName,oldValue,newValue)
	if dataName == "loggedIn" and newValue == true and getElementType(source) == "player" then
		setTimer(loadICAHiddenState,750,1,source)
	end
end)

addEventHandler("onPlayerSpawn",root,function()
	setTimer(loadICAHiddenState,1800,1,source)
end)

-- Re-hide native nametags after spawn and whenever hidden state is restored.
addEventHandler("onPlayerSpawn",root,function()
	local player = source
	setTimer(function(p)
		if isElement(p) and getElementData(p,"ICA:hidden") == true then
			setPlayerNametagShowing(p,false)
		end
	end,250,1,player)
end)

addEventHandler("onElementDataChange",root,function(dataName,oldValue,newValue)
	if dataName == "ICA:hidden" and getElementType(source) == "player" and newValue == true then
		setPlayerNametagShowing(source,false)
	end
end)

-- Safety net against other resources re-enabling the real name above hidden players.
setTimer(function()
	for _,player in ipairs(getElementsByType("player")) do
		if getElementData(player,"ICA:hidden") == true then
			setPlayerNametagShowing(player,false)
		end
	end
end,1000,0)



addEventHandler("onElementDataChange",root,function(dataName,oldValue,newValue)
	if getElementType(source) == "player" and ((dataName == "loggedIn" and newValue == true) or (dataName == "pFaction" and tonumber(newValue) == 5)) then
		local player = source
		setTimer(function(p)
			if isElement(p) and getElementData(p,"loggedIn") == true and tonumber(accSys:GetPlayerData(p,"pFaction")) == 5 then
				local accountID = getAccountID(p)
				if accountID then
					local tag = getICATagDisplay(accountID)
					setElementData(p,"ICA:Tag",tag,true)
					local stealthSkin = getICAStealthSkin(accountID)
					if stealthSkin and not getPlayerDutyStatus(p) then setElementModel(p,stealthSkin) end
				end
			end
		end,1200,1,player)
	end
end)

addCommandHandler("lebas", function(player, cmd, slotArg)
    if not isICAPlayer(player) then
        sendPlayerMessage("#ff0000[Error]:#FFFFFF Faghat ozve ICA mitavanad az /lebas estefade konad.", player)
        return
    end

    local slot = tonumber(slotArg)

    if not slot or slot ~= math.floor(slot) or not ICA_STEALTH_SKINS[slot] then
        sendPlayerMessage("#CDCDCDSyntax: /lebas <1-10>", player)

        for i, model in ipairs(ICA_STEALTH_SKINS) do
            sendPlayerMessage("#aaaaaa"..i.." = Skin ID "..model, player)
        end
        return
    end

    local accountID = getAccountID(player)
    if not accountID then return end

    local model = ICA_STEALTH_SKINS[slot]
    local personalSkin = tonumber(accSys:GetPlayerData(player, "pSkin")) or 0

    if personalSkin > 0 then
        setElementData(player, "ICA:PersonalSkin", personalSkin, false)
    end

    getOrCreateICATag(accountID)

    if not dbExec(contractDB, "UPDATE "..ICA_PROFILE_TABLE.." SET stealthSkin=? WHERE accountID=?", model, accountID) then
        sendPlayerMessage("#ff0000[Error]:#FFFFFF Skin save nashod.", player)
        return
    end

    setElementData(player, "ICA:StealthSkin", model, true)

    -- Apply ICA skin only while on duty.
    if getPlayerDutyStatus(player) then
        setElementModel(player, model)
    end

    sendPlayerMessage("#00ff00[ICA]:#FFFFFF Lebas makhfi shomare "..slot.." entekhab shod.", player)
end)

addCommandHandler("hide",function(player,cmd,targetArg)
	if not isICAPlayer(player) then
		sendPlayerMessage("#ff0000[Error]:#FFFFFF Faghat ozve ICA mitavanad az /hide estefade konad.",player)
		return
	end
	if not targetArg then
		sendPlayerMessage("#CDCDCDSyntax: /hide <Player ID/Name>",player)
		return
	end
	local target = miscSys:findPlayer(player,targetArg)
	if not target or getElementData(target,"loggedIn") ~= true then
		sendPlayerMessage("#ff0000[Error]:#FFFFFF Player mored nazar peyda nashod.",player)
		return
	end
	if getElementData(target,"ICA:hidden") == true then
		sendPlayerMessage("#ffcc00[ICA]:#FFFFFF In player ghablan hidden shode ast.",player)
		return
	end
	if not setICAHiddenState(target,true) then
		sendPlayerMessage("#ff0000[Error]:#FFFFFF Identity player save nashod.",player)
		return
	end
	sendPlayerMessage("#7a0707[ICA]:#FFFFFF Identity player "..getPlayerName(target).." makhfi shod. Faghat khode player mitavanad ba /chide an ra bazgardand.",player)
	sendPlayerMessage("#7a0707[ICA]:#FFFFFF Identity shoma tavasote ICA makhfi shod. Baraye bazgardani khodetan /chide bezanid.",target)
end)

addCommandHandler("chide",function(player)
	if getElementData(player,"ICA:hidden") ~= true then
		sendPlayerMessage("#ffcc00[ICA]:#FFFFFF Shoma dar hal hazer hidden nistid.",player)
		return
	end
	if not setICAHiddenState(player,false) then
		sendPlayerMessage("#ff0000[Error]:#FFFFFF Bazgardani identity anjam nashod.",player)
		return
	end
	sendPlayerMessage("#00ff00[ICA]:#FFFFFF Identity shoma az halate makhfi kharej shod.",player)
end)

addCommandHandler("hides",function(player)
	if not isICAPlayer(player) then
		sendPlayerMessage("#ff0000[Error]:#FFFFFF Faghat ozve ICA mitavanad az /hides estefade konad.",player)
		return
	end
	local rows = dbPoll(dbQuery(contractDB,
		"SELECT h.accountID, a.pName FROM "..ICA_HIDDEN_TABLE.." h LEFT JOIN accounts a ON a.pID=h.accountID ORDER BY h.hiddenAt DESC"),-1) or {}
	local count = 0
	sendPlayerMessage("#7a0707========== ICA Hidden Players ==========",player)
	for _,row in ipairs(rows) do
		count = count + 1
		local accountID = tonumber(row.accountID)
		local onlinePlayer = false
		for _,target in ipairs(getElementsByType("player")) do
			if getElementData(target,"loggedIn") == true and getAccountID(target) == accountID then
				onlinePlayer = target
				break
			end
		end
		local label = tostring(row.pName or ("Account "..tostring(accountID)))
		local playerID = onlinePlayer and (tonumber(getElementData(onlinePlayer,"ID")) or 0) or "-"
		local tag = getICATagDisplay(accountID)
		sendPlayerMessage("#ffffff"..label.." #7a0707| ID: #ffcc00"..playerID.." #7a0707| Tag: #ffffff"..tag.." #ff4444| HIDE",player)
	end
	if count == 0 then
		sendPlayerMessage("#aaaaaaHich playeri hidden nist.",player)
	else
		sendPlayerMessage("#aaaaaaTedade kol identity haye hidden: "..count,player)
	end
end)

addCommandHandler("hids",function(player,cmd,targetArg)
	if not isICAPlayer(player) then
		sendPlayerMessage("#ff0000[Error]:#FFFFFF Faghat ozve ICA mitavanad az /hids estefade konad.",player)
		return
	end
	if not targetArg then
		sendPlayerMessage("#CDCDCDSyntax: /hids <Player ID/Name/Account ID>",player)
		return
	end
	local target = miscSys:findPlayer(player,targetArg)
	if target and getElementData(target,"loggedIn") == true then
		local accountID = getAccountID(target)
		local tag = getICATagDisplay(accountID)
		local status = getElementData(target,"ICA:hidden") == true and "HIDE" or "UNHIDE"
		sendPlayerMessage("#ffffff"..getPlayerName(target).." #7a0707| ID: #ffcc00"..(tonumber(getElementData(target,"ID")) or 0).." #7a0707| Tag: #ffffff"..tag.." #7a0707| "..(status == "HIDE" and "#ff4444" or "#00ff00")..status,player)
		return
	end
	local offlineAccountID = tonumber(targetArg)
	if not offlineAccountID then
		sendPlayerMessage("#ff0000[Error]:#FFFFFF Player peyda nashod. Baraye player offline Account ID vared konid.",player)
		return
	end
	local qh = dbQuery(contractDB,
		"SELECT a.pName, a.pID, h.accountID AS hiddenAccount FROM accounts a LEFT JOIN "..ICA_HIDDEN_TABLE.." h ON h.accountID=a.pID WHERE a.pID=? LIMIT 1",
		offlineAccountID)
	local rows = dbPoll(qh,-1) or {}
	if not rows[1] then
		sendPlayerMessage("#ffcc00[ICA]:#FFFFFF Account peyda nashod.",player)
		return
	end
	local tag = getICATagDisplay(offlineAccountID)
	local status = rows[1].hiddenAccount and "HIDE" or "UNHIDE"
	sendPlayerMessage("#ffffff"..tostring(rows[1].pName or "Unknown").." #7a0707| ID: #- #7a0707| Tag: #ffffff"..tag.." #7a0707| "..(status == "HIDE" and "#ff4444" or "#00ff00")..status,player)
end)

-- =========================================================
-- ICA spawn point (replaces the retired Hitman spawn point) 
-- =========================================================

local function scheduleICAMemberSpawn(player)
	if not isElement(player) then return end
	if icaSpawnTimers[player] then
		for _,timer in ipairs(icaSpawnTimers[player]) do
			if isTimer(timer) then killTimer(timer) end
		end
	end
	icaSpawnTimers[player] = {}
	-- A single delayed placement avoids the previous three consecutive teleports.
	table.insert(icaSpawnTimers[player],setTimer(function(p)
		applyICAMemberSpawn(p)
	end,1200,1,player))
end
addEventHandler("onPlayerSpawn",root,function()
	scheduleICAMemberSpawn(source)
end)
addEventHandler("onElementDataChange",root,function(dataName,oldValue,newValue)
	if getElementType(source) == "player" and ((dataName == "loggedIn" and newValue == true) or (dataName == "pFaction" and tonumber(newValue) == 5)) then
		scheduleICAMemberSpawn(source)
	end
end)
addEventHandler("onPlayerQuit",root,function()
	if icaSpawnTimers[source] then
		for _,timer in ipairs(icaSpawnTimers[source]) do
			if isTimer(timer) then killTimer(timer) end
		end
		icaSpawnTimers[source] = nil
	end
end)

-- =========================================================
-- Department forced vehicle entry
-- /in lets on-duty PD/FBI/NG enter the nearest locked vehicle.
-- It does not teleport through buildings or use an elevator.
-- =========================================================
local function getFreeVehicleSeat(vehicle)
	local maxPassengers = getVehicleMaxPassengers(vehicle) or 0
	for seat=0,maxPassengers do
		if not getVehicleOccupant(vehicle,seat) then
			return seat
		end
	end
	return false
end

addCommandHandler("in",function(player)
	local factionID = tonumber(accSys:GetPlayerData(player,"pFaction")) or 0
	if factionID < 1 or factionID > 3 or dutyStatus[player] ~= true then
		sendPlayerMessage("#ff0000[Error]:#FFFFFF Faghat police, FBI va NG dar Duty mitavanand az /in estefade konand.",player)
		return
	end
	if isPedInVehicle(player) then
		sendPlayerMessage("#ffcc00[Department]:#FFFFFF Shoma alan dakhele mashin hastid.",player)
		return
	end

	local px,py,pz = getElementPosition(player)
	local nearest,nearestDistance = nil,5
	for _,vehicle in ipairs(getElementsByType("vehicle")) do
		if getElementInterior(vehicle) == getElementInterior(player)
			and getElementDimension(vehicle) == getElementDimension(player)
			and isVehicleLocked(vehicle) then
			local vx,vy,vz = getElementPosition(vehicle)
			local distance = getDistanceBetweenPoints3D(px,py,pz,vx,vy,vz)
			if distance <= nearestDistance then
				nearest,nearestDistance = vehicle,distance
			end
		end
	end

	if not nearest then
		sendPlayerMessage("#ff0000[Error]:#FFFFFF Mashine ghofl shodei dar nazdiki shoma peyda nashod.",player)
		return
	end
	local seat = getFreeVehicleSeat(nearest)
	if seat == false then
		sendPlayerMessage("#ff0000[Error]:#FFFFFF Hame sandali haye mashin por ast.",player)
		return
	end

	setVehicleLocked(nearest,false)
	local entered = warpPedIntoVehicle(player,nearest,seat)
	if entered then
		setTimer(function(vehicle)
			if isElement(vehicle) then
				setVehicleLocked(vehicle,true)
			end
		end,1000,1,nearest)
		sendPlayerMessage("#00ff00[Department]:#FFFFFF Shoma vared mashine ghofl shode shodid.",player)
	else
		setVehicleLocked(nearest,true)
		sendPlayerMessage("#ff0000[Error]:#FFFFFF Vorood be mashin momken nashod.",player)
	end
end,false,false)


-- =========================================================
-- ICA HQ elevator and controlled fleet (server authoritative)
-- =========================================================
local ICA_HQ = {
    outside = {x=-2624.5366,y=1412.2939,z=7.0938,interior=0,dimension=0},
    inside  = {x=389.4178,y=173.8004,z=1008.3828,interior=3,dimension=0},
    spawn   = {x=364.0929,y=173.7183,z=1008.3828,interior=3,dimension=0}
}
local function createICAElevatorMarker(pos, label)
    local marker = createMarker(pos.x,pos.y,pos.z-0.9,"cylinder",1.35,40,150,255,90)
    setElementInterior(marker,pos.interior)
    setElementDimension(marker,pos.dimension)
    setElementData(marker,"ICA:Elevator",label,false)
    addEventHandler("onMarkerHit",marker,function(hit,matchingDimension)
        if not matchingDimension or not isElement(hit) or getElementType(hit) ~= "player" then return end
        if getElementData(hit,"loggedIn") ~= true then return end
        local destination = label == "outside" and ICA_HQ.inside or ICA_HQ.outside
        if isPedInVehicle(hit) then return end
        fadeCamera(hit,false,0.2)
        setTimer(function(player, dest)
            if not isElement(player) then return end
            setElementInterior(player,dest.interior)
            setElementDimension(player,dest.dimension)
            setElementPosition(player,dest.x,dest.y,dest.z+0.15)
            setTimer(function(p) if isElement(p) then fadeCamera(p,true,0.2) end end,250,1,player)
        end,250,1,hit,destination)
    end)
    return marker
end

local function createICAFleet()
    local groups = {
        {model=400,count=5,x=-2618.7595,y=1377.6478,z=6.9850},
        {model=404,count=5,x=-2618.9473,y=1369.2238,z=6.6936}
    }
    for _,group in ipairs(groups) do
        for i=0,group.count-1 do
            local vehicle = createVehicle(group.model,group.x-(i*5),group.y,group.z,0,0,0)
            if vehicle then
                setElementInterior(vehicle,0); setElementDimension(vehicle,0)
                setVehicleColor(vehicle,0,0,0,0,0,0,0,0,0,0,0,0)
                setVehiclePlateText(vehicle,"ICA")
                setElementData(vehicle,"ICA:Fleet",true,false)
                setElementData(vehicle,"ICA:FleetModel",group.model,false)
                setVehicleLocked(vehicle,false)
                addEventHandler("onVehicleStartEnter",vehicle,function(player,seat)
                    if getElementData(source,"ICA:Fleet") ~= true then return end
                    if not isElement(player) or getElementType(player) ~= "player" then cancelEvent(); return end
                    local allowed = getElementData(player,"loggedIn") == true
                        and tonumber(accSys:GetPlayerData(player,"pFaction")) == 5
                        and getPlayerDutyStatus(player) == true
                    if not allowed then
                        cancelEvent()
                        sendPlayerMessage("#ff0000[ICA]:#FFFFFF Baraye estefade az khodro bayad ICA On Duty bashid.",player)
                    end
                end)
            end
        end
    end
end
addEventHandler("onResourceStart",resourceRoot,function() createICAFleet() end)


-- Enforce on-duty access for every faction fleet and every seat.
-- Keep the existing cross-department sharing rules for PD/FBI/NG.
addEventHandler("onVehicleStartEnter", root, function(player)
    if not isElement(player) or getElementType(player) ~= "player" then return end
    local vehicleID = tostring(getElementID(source) or "")
    for _, entry in ipairs(FactionCars) do
        if vehicleID:find(entry[1], 1, true) then
            local playerFaction = tonumber(accSys:GetPlayerData(player, "pFaction")) or 0
            local requiredFaction = tonumber(entry[2]) or 0
            local member = playerFaction == requiredFaction
            if requiredFaction == 1 then
                member = playerFaction == 1 or playerFaction == 2 or playerFaction == 3
            elseif requiredFaction == 2 then
                member = playerFaction == 2 or playerFaction == 3
            end
            if not member then
                cancelEvent()
                adminSys:OutPutChat("#fc3600Shoma ozv in faction nistid!", player, 230, 0, 0, true)
            elseif not getPlayerDutyStatus(player) then
                cancelEvent()
                adminSys:OutPutChat("#fc3600Baraye savar shodan bayad On Duty bashid!", player, 230, 0, 0, true)
            end
            return
        end
    end
end)
