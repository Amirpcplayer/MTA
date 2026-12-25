accSys = exports["[4L]Accounts"]
adminSys = exports["[4L]Staff"]
miscSys = exports["[4L]Core"]
notfSys = exports["[4L]Notification"]
facSys = exports["[4L]Faction"]
function sendPlayerMessage(Str,player)
	outputChatBox(tostring(Str),player,255,255,255,true)
end
active = true
dbpTime = 500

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

-- colors
qermez = "#fc3800"
sabz = "#00ff00"

serverTurfs = {}
turfCol = {}
attachedTurf = {}

turfData = {}
isTurf = {}

myTurf = {}

settings = {
	["turfsAlpha"] = 100,
	["leaveTurf"] = 3,
	["inTurfScore"] = 3,
	["teamKillScore"] = 3,
}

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

{"Tokyo Gang","#cf9c0a",207, 156, 10, 108},-- 10
{"Piky Gang","#00FFF7",0, 255, 255, 178},-- 11
{"Virus Gang","#FF2D00",255,45,0, 255},-- 12
{"Gang - oFF","#9400FF",148, 0, 255, 223},-- 13
{"Silver Gang","#9400FF",148, 0, 255, 223},-- 14
{"Grove Street","#008000",0, 128, 0, 270},-- 15

{"Hackers","#686e9b",104,110,155, 210},-- 16
}

addEventHandler("onResourceStart",resourceRoot,function(resource)
	if resource == getThisResource() then
		if active == true then
			local loadTurfQuery = dbQuery(accSys:getMySQLC(), "SELECT * FROM turfs;" )
			local result, numrows = dbPoll(loadTurfQuery, 500)
			if (result and numrows > 0) then
				for index, row in pairs(result) do
					turfCol[tonumber(row["turfID"])] = createColRectangle(tonumber(row["turfX"]),tonumber(row["turfY"]),tonumber(row["turfWidth"]),tonumber(row["turfHeight"]))
					
					serverTurfs[tonumber(row["turfID"])] = createRadarArea(tonumber(row["turfX"]),tonumber(row["turfY"]),tonumber(row["turfWidth"]),tonumber(row["turfHeight"]))
				
					-- Data
					setRadarAreaColor(serverTurfs[tonumber(row["turfID"])],factions[tonumber(row["turfOwner"])][3],factions[tonumber(row["turfOwner"])][4],factions[tonumber(row["turfOwner"])][5],settings["turfsAlpha"])
					
					-- Table
					
					turfData[turfCol[tonumber(row["turfID"])]] = {}
					turfData[turfCol[tonumber(row["turfID"])]]["Stable"] = tonumber(row["turfStable"])
					turfData[turfCol[tonumber(row["turfID"])]]["Owner"] = tonumber(row["turfOwner"])
					turfData[turfCol[tonumber(row["turfID"])]]["Attacked"] = tonumber(row["turfAttacked"])
					turfData[turfCol[tonumber(row["turfID"])]]["HQ"] = tonumber(row["turfHQ"])
					turfData[turfCol[tonumber(row["turfID"])]]["ID"] = tonumber(row["turfID"])
					
					isTurf[turfCol[tonumber(row["turfID"])]] = tonumber(row["turfID"])
					
					attachedTurf[turfCol[tonumber(row["turfID"])]] = serverTurfs[tonumber(row["turfID"])]
					
					print("Turf ID ("..tonumber(row["turfID"])..") Have Been Loaded Successfully!")
				end
			else
				print("*** Turfs Database Was Not Found ***")
				cancelEvent()
			end
			dbFree(loadTurfQuery)
		else
			print("*** War System Cannot Be Loaded ***")
			cancelEvent()
		end
	end
end)

addCommandHandler("turf",
function ( thePlayer, command )
	if myTurf[thePlayer] then
		local occupiedTurf = myTurf[thePlayer]
		sendPlayerMessage("#00FF00[DATA]:#FFFFFF ID:#00FF00 "..turfData[occupiedTurf]["ID"].."#ffffff Owner: #00ff00"..factions[tonumber(turfData[occupiedTurf]["Owner"])][1].."("..turfData[occupiedTurf]["Owner"]..")#ffffff Stable: #00ff00"..factions[tonumber(turfData[occupiedTurf]["Stable"])][1].."("..turfData[occupiedTurf]["Stable"]..")", thePlayer, 212, 156, 49,true)
	end
end)


inTurfTimer = {}

blip = {}
isturfblip = {}

addEventHandler ( "onColShapeHit", getRootElement(),function(thePlayer)
	if isTurf[source] then
		if getElementType ( thePlayer ) == "player" then
			if getElementInterior(thePlayer) == 0 and getElementDimension(thePlayer) == 0 then
			myTurf[thePlayer] = source
			notfSys:addNotification(thePlayer,"(( Shoma Vared Turf ID "..turfData[source]["ID"].." Shodid! ))","warning")
			
			if inTurfTimer[thePlayer] then
				if isTimer(inTurfTimer[thePlayer]) then
					killTimer(inTurfTimer[thePlayer])
				end
				inTurfTimer[thePlayer] = nil
			end
			
			if isWar then
				if warTurf == source then
					local fac = tonumber(accSys:GetPlayerData(thePlayer,"pFaction"))
					if fac == NAttacker then
						inTurfTimer[thePlayer] = setTimer(inTurfAsLongTime,60000,0,thePlayer)
						if blip[thePlayer] then
							destroyElement(blip[thePlayer])
							blip[thePlayer] = nil
						end
						blip[thePlayer] = createBlipAttachedTo(thePlayer,0)
						isturfblip[blip[thePlayer]] = true
						setBlipVisibleDistance(blip[thePlayer],16383)
						setElementData(blip[thePlayer],"blipSize",15)
						setBlipColor(blip[thePlayer],factions[fac][3],factions[fac][4],factions[fac][5],255)
						setElementVisibleTo(blip[thePlayer],getRootElement(),false)
						for mafia1,mafia2 in ipairs(getElementsByType("player")) do
							if myTurf[mafia2] and myTurf[mafia2] == warTurf then
								setElementVisibleTo(blip[thePlayer],mafia2,true)
							end
						end
						for blip1,blip2 in ipairs(getElementsByType("blip")) do
							if isturfblip[blip2] then
								setElementVisibleTo(blip2,thePlayer,true)
							end
						end
					elseif fac == NDefender then
						inTurfTimer[thePlayer] = setTimer(inTurfAsLongTime,60000,0,thePlayer)
						if blip[thePlayer] then
							destroyElement(blip[thePlayer])
							blip[thePlayer] = nil
						end
						blip[thePlayer] = createBlipAttachedTo(thePlayer,0)
						isturfblip[blip[thePlayer]] = true
						setBlipVisibleDistance(blip[thePlayer],16383)
						setElementData(blip[thePlayer],"blipSize",15)
						setBlipColor(blip[thePlayer],factions[fac][3],factions[fac][4],factions[fac][5],255)
						setElementVisibleTo(blip[thePlayer],getRootElement(),false)
						for mafia1,mafia2 in ipairs(getElementsByType("player")) do
							if myTurf[mafia2] and myTurf[mafia2] == warTurf then
								setElementVisibleTo(blip[thePlayer],mafia2,true)
							end
						end
						for blip1,blip2 in ipairs(getElementsByType("blip")) do
							if isturfblip[blip2] then
								setElementVisibleTo(blip2,thePlayer,true)
							end
						end
					end
				end
			end
			end
		end
	end
end)

addEventHandler("onPlayerQuit",getRootElement(),function()
	if inTurfTimer[source] then
		if isTimer(inTurfTimer[source]) then
			killTimer(inTurfTimer[source])
		end
		inTurfTimer[source] = nil
	end
end)

function inTurfAsLongTime(thePlayer)
	local fac = tonumber(accSys:GetPlayerData(thePlayer,"pFaction"))
	if fac == NAttacker then
		warAttackerScore = warAttackerScore + tonumber(settings["inTurfScore"])
		sendPlayerMessage(""..sabz.."[War]:#FFFFFF Shoma Be Dalile Paydari dar Turf "..sabz..""..tonumber(settings["inTurfScore"]).." Score#FFFFFF Daryaft Kardid!",thePlayer)
	elseif fac == NDefender then
		warDefenderScore = warDefenderScore + tonumber(settings["inTurfScore"])
		sendPlayerMessage(""..sabz.."[War]:#FFFFFF Shoma Be Dalile Paydari dar Turf "..sabz..""..tonumber(settings["inTurfScore"]).." Score#FFFFFF Daryaft Kardid!",thePlayer)
	end
end

havePanel = {}
killtedad = {}
margtedad = {}
infoTimer = {}


addEventHandler("onPlayerLoggedIn",getRootElement(),function(thePlayer)
	if isWar then
		local fac = tonumber(accSys:GetPlayerData(thePlayer,"pFaction"))
		
		if fac == NAttacker then
			sendPlayerMessage("#FF0000[War]:#FFFFFF Shoma Ba #FF0000"..factions[NDefender][1].."#ffffff War Darid!",thePlayer)
			infoTimer[thePlayer] = setTimer(refreshMyInfo,500,0,thePlayer)
		elseif fac == NDefender then
			sendPlayerMessage("#FF0000[War]:#FFFFFF Shoma Ba #FF0000"..factions[NAttacker][1].."#ffffff War Darid!",thePlayer)
			infoTimer[thePlayer] = setTimer(refreshMyInfo,500,0,thePlayer)
		end
	end
end)

addEventHandler("onPlayerQuit",getRootElement(),function()
	if infoTimer[source] then
		if isTimer(infoTimer[source]) then
			killTimer(infoTimer[source])
		end
		infoTimer[source] = nil
	end
end)


function refreshMyInfo(thePlayer)
	if not havePanel[thePlayer] then
		triggerClientEvent("toggleWarInfo",thePlayer,thePlayer,true)
		havePanel[thePlayer] = true
	end
	
	if not killtedad[thePlayer] then
		killtedad[thePlayer] = 0
	end
	if not margtedad[thePlayer] then
		margtedad[thePlayer] = 0
	end
	
	local fac = tonumber(accSys:GetPlayerData(thePlayer,"pFaction"))
	
	if fac == NAttacker then
		triggerClientEvent("setupWarInfo",thePlayer,thePlayer,"Total Score: "..warAttackerScore.."\nKills: "..killtedad[thePlayer].."\nDeaths: "..margtedad[thePlayer].."")
	elseif fac == NDefender then
		triggerClientEvent("setupWarInfo",thePlayer,thePlayer,"Total Score: "..warDefenderScore.."\nKills: "..killtedad[thePlayer].."\nDeaths: "..margtedad[thePlayer].."")
	end
end

addEventHandler ( "onColShapeLeave", getRootElement(),function(thePlayer)
	if isTurf[source] then
		if getElementType ( thePlayer ) == "player" then
			if myTurf[thePlayer] then
				myTurf[thePlayer] = nil
				notfSys:addNotification(thePlayer,"Shoma Az Turf Kharej Shodid!","warning")
				
				if inTurfTimer[thePlayer] then
					if isTimer(inTurfTimer[thePlayer]) then
						killTimer(inTurfTimer[thePlayer])
					end
					inTurfTimer[thePlayer] = nil
				end
				
				if isWar then
					local myfaction = tonumber(accSys:GetPlayerData(thePlayer,"pFaction"))
					if myfaction == NAttacker or myfaction == NDefender then
						if blip[thePlayer] then
							destroyElement(blip[thePlayer])
							blip[thePlayer] = nil
						end
						for blip1,blip2 in ipairs(getElementsByType("blip")) do
							if isturfblip[blip2] then
								setElementVisibleTo(blip2,thePlayer,false)
							end
						end
					end
				end
				
				if not morde[thePlayer] then
					if isWar then
						if source == warTurf then
							local myfaction = tonumber(accSys:GetPlayerData(thePlayer,"pFaction"))
							if myfaction == NAttacker then
								warAttackerScore = warAttackerScore - tonumber(settings["leaveTurf"])
								sendPlayerMessage("#FF0000[War]:#FFFFFF Shoma Be Dalile Tarke Turf #ff0000"..tonumber(settings["leaveTurf"]).."#FFFFFF Score Az Dast Dadid!",thePlayer)
							elseif myfaction == NDefender then
								warDefenderScore = warDefenderScore - tonumber(settings["leaveTurf"])
								sendPlayerMessage("#FF0000[War]:#FFFFFF Shoma Be Dalile Tarke Turf #ff0000"..tonumber(settings["leaveTurf"]).."#FFFFFF Score Az Dast Dadid!",thePlayer)
							end
						end
					end
				end
			end
		end
	end
end)

morde = {}
margtimer = {}

addEventHandler("onPlayerWasted",getRootElement(),function()
	morde[source] = true
end)

addEventHandler("onPlayerSpawn",getRootElement(),function()
	if margtimer[source] then
		if isTimer(margtimer[source]) then
			killTimer(margtimer[source])
		end
		margtimer[source] = nil
	end
	margtimer[source] = setTimer(function(thePlayer)
		margtimer[thePlayer] = nil
		
		if morde[thePlayer] then
			morde[thePlayer] = nil
		end
	end,1000,1,source)
end)


function thisMafiaAlreadyDefending(mafiaID)
	local query = dbQuery(accSys:getMySQLC(), "SELECT * FROM wars;" )
	local result, numrows = dbPoll(query, dbpTime)
	if (result and numrows > 0) then
		for index, row in pairs(result) do
			if tonumber(row["warDefender"]) == tonumber(mafiaID) then
				if tonumber(row["warNow"]) == 1 then
					return true
				end
			end
		end
	end
	return false
end

function thisMafiaAlreadyAttacking(mafiaID)
	local query = dbQuery(accSys:getMySQLC(), "SELECT * FROM wars;" )
	local result, numrows = dbPoll(query, dbpTime)
	if (result and numrows > 0) then
		for index, row in pairs(result) do
			if tonumber(row["warAttacker"]) == tonumber(mafiaID) then
				if tonumber(row["warNow"]) == 1 then
					return true
				end
			end
		end
	end
	return false
end

function thisHQCanBeAttacked(mafiaID)
	local query = dbQuery(accSys:getMySQLC(), "SELECT * FROM turfs;" )
	local result, numrows = dbPoll(query, dbpTime)
	if (result and numrows > 0) then
		for index, row in pairs(result) do
			if tonumber(row["turfOwner"]) == tonumber(mafiaID) and tonumber(row["turfHQ"]) == 0 then
				return false
			end
		end
	end
	return true
end

addCommandHandler("attack",function(thePlayer,cmd)
	if myTurf[thePlayer] then
		local fac = tonumber(accSys:GetPlayerData(thePlayer,"pFaction"))
		local rank = tonumber(accSys:GetPlayerData(thePlayer,"pFactionRank"))
		if fac >= 10 and fac <= 15 then
			if rank >= 7 then
				local turf = myTurf[thePlayer]
				if tonumber(turfData[turf]["Attacked"]) == 0 then
					if tonumber(turfData[turf]["Owner"]) ~= fac then
						local saheb = tonumber(turfData[turf]["Owner"])
						if not thisMafiaAlreadyDefending(saheb) then
							if not thisMafiaAlreadyAttacking(fac) then	
								if tonumber(turfData[turf]["HQ"]) == 1 then
									if not thisHQCanBeAttacked(saheb) then
										sendPlayerMessage(""..qermez.."[Error]:#FFFFFF In Mafia Turf Dare , Nemitoonid Be HQ Attack Bedid!",thePlayer)
										return
									end
								end
								local nowday = tonumber(getRealTime().weekday)
								if nowday == 1 or nowday == 3 or nowday == 6 or nowday == 5 then
									if tonumber(nowday) == 1 then
										local query = dbQuery(accSys:getMySQLC(), "SELECT * FROM wars;" )
										local result, numrows = dbPoll(query, dbpTime)
										if (result and numrows > 0) then
											for index, row in pairs(result) do
												if tonumber(row["warDay"]) == 2 then
													if tonumber(row["warNow"]) == 0 then
														local NewWarQuery = dbQuery(accSys:getMySQLC(), "UPDATE `wars` SET `warNow` = '1', `warAttacker` = '"..fac.."', `warDefender` = '"..tonumber(turfData[turf]["Owner"]).."', `warTurf` = '"..tonumber(turfData[turf]["ID"]).."' WHERE `warID` = '"..row["warID"].."'")
														dbFree(NewWarQuery)
														
														local NewWarQuery2 = dbQuery(accSys:getMySQLC(), "UPDATE `turfs` SET `turfAttacked` = '"..fac.."' WHERE `turfID` = '"..tonumber(turfData[turf]["ID"]).."'")
														dbFree(NewWarQuery2)
														turfData[turf]["Attacked"] = tonumber(fac)
														sendPlayerMessage(""..sabz.."[Attack]:#FFFFFF War Baraye #ff0000"..days[2].."(Saat "..row["warHour"]..")#ffffff Sabt Shod!",thePlayer,255,255,255,true)
														return
													end
												end
											end
											sendPlayerMessage(""..qermez.."[Error]:#FFFFFF Tamamie War Haye #ff0000"..days[2].."#ffffff Az Ghabl Sabt Shodan!",thePlayer,255,255,255,true)
											return
										end
									elseif tonumber(nowday) == 3 then --2
										local query = dbQuery(accSys:getMySQLC(), "SELECT * FROM wars;" )
										local result, numrows = dbPoll(query, dbpTime)
										if (result and numrows > 0) then
											for index, row in pairs(result) do
												if tonumber(row["warDay"]) == 4 then
													if tonumber(row["warNow"]) == 0 then
														local NewWarQuery = dbQuery(accSys:getMySQLC(), "UPDATE `wars` SET `warNow` = '1', `warAttacker` = '"..fac.."', `warDefender` = '"..tonumber(turfData[turf]["Owner"]).."', `warTurf` = '"..tonumber(turfData[turf]["ID"]).."' WHERE `warID` = '"..row["warID"].."'")
														dbFree(NewWarQuery)
														
														local NewWarQuery2 = dbQuery(accSys:getMySQLC(), "UPDATE `turfs` SET `turfAttacked` = '"..fac.."' WHERE `turfID` = '"..tonumber(turfData[turf]["ID"]).."'")
														dbFree(NewWarQuery2)
														turfData[turf]["Attacked"] = tonumber(fac)
														sendPlayerMessage(""..sabz.."[Attack]:#FFFFFF War Baraye #ff0000"..days[4].."(Saat "..row["warHour"]..")#ffffff Sabt Shod!",thePlayer,255,255,255,true)
														return
													end
												end
											end
											outputChatBox("#ff0000[Error]:#FFFFFF Tamamie War Haye #ff0000"..days[4].."#ffffff Az Ghabl Sabt Shodan!",thePlayer,255,255,255,true)
											return
										end
									elseif tonumber(nowday) == 6 or tonumber(nowday) == 5 then
										local query = dbQuery(accSys:getMySQLC(), "SELECT * FROM wars;" )
										local result, numrows = dbPoll(query, dbpTime)
										if (result and numrows > 0) then
											for index, row in pairs(result) do
												if tonumber(row["warDay"]) == 0 then
													if tonumber(row["warNow"]) == 0 then
														local NewWarQuery = dbQuery(accSys:getMySQLC(), "UPDATE `wars` SET `warNow` = '1', `warAttacker` = '"..fac.."', `warDefender` = '"..tonumber(turfData[turf]["Owner"]).."', `warTurf` = '"..tonumber(turfData[turf]["ID"]).."' WHERE `warID` = '"..row["warID"].."'")
														dbFree(NewWarQuery)
														
														local NewWarQuery2 = dbQuery(accSys:getMySQLC(), "UPDATE `turfs` SET `turfAttacked` = '"..fac.."' WHERE `turfID` = '"..tonumber(turfData[turf]["ID"]).."'")
														dbFree(NewWarQuery2)
														turfData[turf]["Attacked"] = tonumber(fac)
														sendPlayerMessage(""..sabz.."[Attack]:#FFFFFF War Baraye #ff0000"..days[0].."(Saat "..row["warHour"]..")#ffffff Sabt Shod!",thePlayer,255,255,255,true)
														return
													end
												end
											end
											outputChatBox("#ff0000[Error]:#FFFFFF Tamamie War Haye #ff0000"..days[0].."#ffffff Az Ghabl Sabt Shodan!",thePlayer,255,255,255,true)
											return
										end
									end
								else
									sendPlayerMessage(""..qermez.."[Error]:#FFFFFF Rooz Haye Attack: "..days[1].." , "..days[3].." , "..days[6].."",thePlayer)
								end
							else
								sendPlayerMessage(""..qermez.."[Error]:#FFFFFF Shoma Az Ghabl be yek Mafia Attack Dade Boodid!",thePlayer)
							end
						else
							sendPlayerMessage(""..qermez.."[Error]:#FFFFFF In Mafia Az Ghabl Attack Khorde Bood!",thePlayer)
						end
					else
						sendPlayerMessage(""..qermez.."[Error]:#FFFFFF Be Turfe Khodetoon Nemitoonid Attack Bedid!",thePlayer)
					end
				else
					sendPlayerMessage(""..qermez.."[Error]:#FFFFFF In Turf Az Ghabl Attack Khorde Bood!",thePlayer)
				end
			else
				sendPlayerMessage(""..qermez.."[Error]:#FFFFFF Ranke Shoma Baraye Attack Kafi Nemibashad!",thePlayer)
			end
		else
			sendPlayerMessage(""..qermez.."[Error]:#FFFFFF Shoma Nemitooni Attack Bedi!",thePlayer)
		end
	else
		sendPlayerMessage(""..qermez.."[Error]:#FFFFFF Baraye Attack Dadan Bayad Dakhele Turf Bashid!",thePlayer)
	end
end)

days ={
	[ 6 ] = 'Shanbe',-- attack Time
	[ 0 ] = '1 Shanbe',-- war
	[ 1 ] = '2 Shanbe',-- attack Time
	[ 2 ] = '3 Shanbe',-- war
	[ 3 ] = '4 Shanbe',-- attack Time
	[ 4 ] = '5 Shanbe',-- war
	[ 5 ] = 'Jome', -- esterahat :D
}



addCommandHandler("resetall",function(thePlayer,cmd)
if accSys:GetPlayerData(thePlayer,"pAdmin") >= 7 then
	for i=1,9 do
		local resetwars = dbQuery(accSys:getMySQLC(), "UPDATE `wars` SET `warNow` = '0', `warAttacker` = '0', `warDefender` = '0', `warAttackerScore` = '0', `warDefenderScore` = '0', `warTurf` = '0' WHERE `warID` = '"..i.."'")
		dbFree(resetwars)
	end
	
	for i=1,16 do
		local reset_turfs = dbQuery(accSys:getMySQLC(), "UPDATE `turfs` SET `turfAttacked` = '0' WHERE `turfID` = '"..i.."'")
		dbFree(reset_turfs)
	end
	
	local query = dbQuery(accSys:getMySQLC(), "SELECT * FROM turfs;" )
	local result, numrows = dbPoll(query, dbpTime)
	if (result and numrows > 0) then
		for index, row in pairs(result) do
			local NewWarQuery = dbQuery(accSys:getMySQLC(), "UPDATE `turfs` SET `turfOwner` = '"..row["turfStable"].."' WHERE `turfID` = '"..row["turfID"].."'")
			dbFree(NewWarQuery)
		end
	end
	
	sendPlayerMessage("#00ff00ok",thePlayer)
	end
end)
addCommandHandler("resetwars",function(thePlayer,cmd)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 7 then
	for i=1,9 do
		local resetwars = dbQuery(accSys:getMySQLC(), "UPDATE `wars` SET `warNow` = '0', `warAttacker` = '0', `warDefender` = '0', `warAttackerScore` = '0', `warDefenderScore` = '0', `warTurf` = '0' WHERE `warID` = '"..i.."'")
		dbFree(resetwars)
	end
	
	for i=1,16 do
		local reset_turfs = dbQuery(accSys:getMySQLC(), "UPDATE `turfs` SET `turfAttacked` = '0' WHERE `turfID` = '"..i.."'")
		dbFree(reset_turfs)
	end
	sendPlayerMessage("#00ff00ok",thePlayer)
	end
end)
function refreshTurf(turf)
	local radarArea = attachedTurf[turf]
	
	setRadarAreaColor(radarArea,factions[tonumber(turfData[turf]["Owner"])][3],factions[tonumber(turfData[turf]["Owner"])][4],factions[tonumber(turfData[turf]["Owner"])][5],settings["turfsAlpha"])
end


isWar = nil
NAttacker = 0
NDefender = 0
warAttackerScore = 0
warDefenderScore = 0
warTurf = false
NID = 0


warInTurfScoreTimer = false
warStopTimer = false


myKills = {}
myDeaths = {}

lastHour = 0
lastMinute = 0

function checkServerWars()
	local nDay = tonumber(getRealTime().weekday)
	local nHour = tonumber(getRealTime().hour)
	local nMinute = tonumber(getRealTime().minute)
	
	local MQuery = dbQuery(accSys:getMySQLC(), "SELECT * FROM wars;" )
	local result, numrows = dbPoll(MQuery, dbpTime)
	if (result and numrows > 0) then
		for index, row in pairs(result) do
			if tonumber(row["warNow"]) == 1 then
				if nDay == tonumber(row["warDay"]) then
					if tonumber(row["warHour"]) == nHour then
						for index,turf_ in ipairs(getElementsByType("colshape")) do
							if isTurf[turf_] and tonumber(turfData[turf_]["ID"]) == tonumber(row["warTurf"]) then
								setRadarAreaFlashing(attachedTurf[turf_],true)
								warTurf = turf_
							end
						end
						
						NAttacker = tonumber(row["warAttacker"])
						NDefender = tonumber(row["warDefender"])
						
						isWar = true
						NID = tonumber(row["warID"])
						warAttackerScore = 0
						warDefenderScore = 0

						warStopTimer = setTimer(stopFunction,1800000,1) -- 1800000

						local myQH = dbQuery(accSys:getMySQLC(), "UPDATE `wars` SET `warNow` = '2' WHERE `warID` = '"..row["warID"].."'")
						dbFree(myQH)
						
						
						for index,allMafia in ipairs(getElementsByType("player")) do
							if getElementData(allMafia,"loggedIn") == true then
								local fac = tonumber(accSys:GetPlayerData(allMafia,"pFaction"))
								if fac == NAttacker then
									sendPlayerMessage("#FF0000[War]:#FFFFFF Ware Shoma Ba #FF0000"..factions[NDefender][1].."#ffffff Shoroo Shod!",allMafia)
									infoTimer[allMafia] = setTimer(refreshMyInfo,500,0,allMafia)
									
									if myTurf[allMafia] and myTurf[allMafia] == warTurf then
										if blip[allMafia] then
											destroyElement(blip[allMafia])
											blip[allMafia] = nil
										end
										blip[allMafia] = createBlipAttachedTo(allMafia,0)
										isturfblip[blip[allMafia]] = true
										setBlipVisibleDistance(blip[allMafia],16383)
										setElementData(blip[allMafia],"blipSize",15)
										setBlipColor(blip[allMafia],factions[fac][3],factions[fac][4],factions[fac][5],255)
										setElementVisibleTo(blip[allMafia],getRootElement(),false)
										for mafia1,mafia2 in ipairs(getElementsByType("player")) do
											if myTurf[mafia2] and myTurf[mafia2] == warTurf then
												setElementVisibleTo(blip[allMafia],mafia2,true)
											end
										end
										for blip1,blip2 in ipairs(getElementsByType("blip")) do
											if isturfblip[blip2] then
												setElementVisibleTo(blip2,allMafia,true)
											end
										end
									end
								elseif fac == NDefender then
									sendPlayerMessage("#FF0000[War]:#FFFFFF Ware Shoma Ba #FF0000"..factions[NAttacker][1].."#ffffff Shoroo Shod!",allMafia)
									infoTimer[allMafia] = setTimer(refreshMyInfo,500,0,allMafia)
									
									if myTurf[allMafia] and myTurf[allMafia] == warTurf then
										if blip[allMafia] then
											destroyElement(blip[allMafia])
											blip[allMafia] = nil
										end
										blip[allMafia] = createBlipAttachedTo(allMafia,0)
										isturfblip[blip[allMafia]] = true
										setBlipVisibleDistance(blip[allMafia],16383)
										setElementData(blip[allMafia],"blipSize",15)
										setBlipColor(blip[allMafia],factions[fac][3],factions[fac][4],factions[fac][5],255)
										setElementVisibleTo(blip[allMafia],getRootElement(),false)
										for mafia1,mafia2 in ipairs(getElementsByType("player")) do
											if myTurf[mafia2] and myTurf[mafia2] == warTurf then
												setElementVisibleTo(blip[allMafia],mafia2,true)
											end
										end
										for blip1,blip2 in ipairs(getElementsByType("blip")) do
											if isturfblip[blip2] then
												setElementVisibleTo(blip2,allMafia,true)
											end
										end
									end
								end
							end
						end
						
						return
					end
				end
			end
		end
		return
	end
	dbFree(MQuery)
end

winner = 0

function stopFunction()
	if isWar then
		setRadarAreaFlashing(attachedTurf[warTurf],false)
		local myQH = dbQuery(accSys:getMySQLC(), "UPDATE `wars` SET `warNow` = '3', `warAttackerScore` = '"..warAttackerScore.."', `warDefenderScore` = '"..warDefenderScore.."' WHERE `warID` = '"..NID.."'")
		dbFree(myQH)
		if warAttackerScore > warDefenderScore then
			local setUpTurf = dbQuery(accSys:getMySQLC(), "UPDATE `turfs` SET `turfOwner` = '"..tonumber(NAttacker).."', `turfAttacked` = '0' WHERE `turfID` = '"..turfData[warTurf]["ID"].."'")
			dbFree(setUpTurf)
			turfData[warTurf]["Owner"] = tonumber(NAttacker)
			winner = tonumber(NAttacker)
			print("[War-Log]: War Saate "..getRealTime().hour.." Dar Rooze "..days[getRealTime().weekday].." Be Etmam Resid , Winner: "..factions[NAttacker][1].."")
		else
			local setUpTurf = dbQuery(accSys:getMySQLC(), "UPDATE `turfs` SET `turfOwner` = '"..tonumber(NDefender).."', `turfAttacked` = '0' WHERE `turfID` = '"..turfData[warTurf]["ID"].."'")
			dbFree(setUpTurf)
			turfData[warTurf]["Owner"] = tonumber(NDefender)
			winner = tonumber(NDefender)
			print("[War-Log]: War Saate "..getRealTime().hour.." Dar Rooze "..days[getRealTime().weekday].." Be Etmam Resid , Winner: "..factions[NDefender][1].."")
		end
		
		for hamemafia,hamemafia2 in ipairs(getElementsByType("player")) do
			if getElementData(hamemafia2,"loggedIn") == true then
				local fac = tonumber(accSys:GetPlayerData(hamemafia2,"pFaction"))
				if fac == NAttacker or fac == NDefender then
					sendPlayerMessage("#00FF00[Natije]:#FFFFFF Winnere War: "..factions[winner][2]..""..factions[winner][1].."",hamemafia2)
				end
			end
		end
		
		refreshTurf(warTurf)
		NAttacker = 0
		NDefender = 0
		isWar = nil
		warAttackerScore = 0
		warDefenderScore = 0
		NID = 0
		if isTimer(warStopTimer) then
			killTimer(warStopTimer)
		end
		
		for index,allplayers in ipairs(getElementsByType("player")) do
			if infoTimer[allplayers] then
				if isTimer(infoTimer[allplayers]) then
					killTimer(infoTimer[allplayers])
				end
				infoTimer[allplayers] = nil
			end
			if havePanel[allplayers] then
				havePanel[allplayers] = nil
			end
			killtedad[allplayers] = 1
			margtedad[allplayers] = 1
			triggerClientEvent("toggleWarInfo",allplayers,allplayers,false)
		end
		
		for gang1,gang2 in ipairs(getElementsByType("player")) do
			if blip[gang2] then
				destroyElement(blip[gang2])
				blip[gang2] = nil
			end
		end
	end
end


addEventHandler("OnGlobalTimer", root, function ()
	if (getRealTime().hour ~= lastHour) then
		lastHour = tonumber(getRealTime().hour)
		if not isWar then
			checkServerWars()
		end
	end
end)


addEventHandler("onPlayerWasted",getRootElement(),function(ammo,killer,weapon,bodypart)
	if isWar then
		if getElementData(source,"loggedIn") == true then
			if killer and isElement(killer) and getElementType(killer) == "player" then
				if getElementData(killer,"loggedIn") == true then
					if myTurf[source] and myTurf[killer] and myTurf[source] == myTurf[killer] and myTurf[source] == warTurf and myTurf[killer] == warTurf then
						local diedFac,diedRank = tonumber(accSys:GetPlayerData(source,"pFaction")),tonumber(accSys:GetPlayerData(source,"pFactionRank"))
						local killerFac,killerRank = tonumber(accSys:GetPlayerData(killer,"pFaction")),tonumber(accSys:GetPlayerData(killer,"pFactionRank"))
						if killerFac == NAttacker or killerFac == NDefender and diedFac == NAttacker or diedFac == NDefender then
							if diedFac == killerFac then
								-- outputDebugString("check 1")
								if killerFac == NAttacker then
									-- outputDebugString("check 2")
									sendPlayerMessage(""..qermez.."Khodi Zadi -"..settings["teamKillScore"].."",killer)
									warAttackerScore = warAttackerScore - tonumber(settings["teamKillScore"])
									
									killtedad[killer] = killtedad[killer] + 1
									margtedad[source] = margtedad[source] - 1
									
								elseif killerFac == NDefender then
									-- outputDebugString("check 3")
									sendPlayerMessage(""..qermez.."Khodi Zadi -"..settings["teamKillScore"].."",killer)
									warDefenderScore = warDefenderScore - tonumber(settings["teamKillScore"])
									
									killtedad[killer] = killtedad[killer] + 1
									margtedad[source] = margtedad[source] - 1
									
								end
							else
								if killerFac == NAttacker then
									sendPlayerMessage(""..sabz.."Kill Gerefti +"..killerRank.."",killer)
									warAttackerScore = warAttackerScore + tonumber(killerRank)
									
									sendPlayerMessage(""..qermez.."Kill Shodi -"..diedRank.."",source)
									warDefenderScore = warDefenderScore - tonumber(diedRank)
									
									killtedad[killer] = killtedad[killer] + 1
									margtedad[source] = margtedad[source] - 1
								elseif killerFac == NDefender then
									sendPlayerMessage(""..sabz.."Kill Gerefti +"..killerRank.."",killer)
									warDefenderScore = warDefenderScore + tonumber(killerRank)
									
									sendPlayerMessage(""..qermez.."Kill Shodi -"..diedRank.."",source)
									warAttackerScore = warAttackerScore - tonumber(diedRank)
									
									killtedad[killer] = killtedad[killer] + 1
									margtedad[source] = margtedad[source] - 1
								end
							end
						end
					end
				end
			end
		end
	end
end)

warsSpam = {}

addCommandHandler("wars",function(thePlayer,cmd)
	if not warsSpam[thePlayer] then
		warsSpam[thePlayer] = setTimer(function(thePlayer)
			warsSpam[thePlayer] = nil
		end,5000,1,thePlayer)
		triggerClientEvent("warspanel",thePlayer,thePlayer,true)
		
		local warsQuery = dbQuery(accSys:getMySQLC(), "SELECT * FROM wars;" )
		local result, numrows = dbPoll(warsQuery, 500)
		if (result and numrows > 0) then
			for index, row in pairs(result) do
				triggerClientEvent("addNewWar",thePlayer,thePlayer,row["warAttacker"],row["warDefender"],row["warHour"],row["warDay"],row["warNow"],row["warAttackerScore"],row["warDefenderScore"])
			end
		end
		dbFree(warsQuery)
	end
end)

-- baj

addCommandHandler("gp2",function(thePlayer,cmd)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 0 then
		--if isPedInVehicle(thePlayer) then
			local x,y,z = getElementPosition(thePlayer)
			local xx,yy,zz = getElementRotation(thePlayer)
			sendPlayerMessage("#ffffff{"..x.."#00ff00,#ffffff"..y.."#00ff00,#FFFFFF"..z..",0,"..turfData[myTurf[thePlayer]]["ID"].."},",thePlayer,255,255,255,true)
			--OutPutChat("#ffffff"..xx.."#00ff00,#ffffff"..yy.."#00ff00,#FFFFFF"..zz.."",thePlayer,255,255,255,true)
		--end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end,false,false)

bajLocations = {
{2199.595703125 ,986.037109375 ,10.824999809265,0,1},
{2199.5537109375 ,988.015625 ,10.824999809265,0,1},
{2199.576171875 ,989.267578125 ,10.824999809265,0,1},
{1882.8359375 ,1397.1572265625 ,9.2500972747803,0,2},
{1885.5087890625 ,1397.1884765625 ,9.2500972747803,0,2},
{1904.203125 ,1396.974609375 ,9.2578125,0,2},
{2855.201171875 ,1229.2926025391 ,11.057926177979,0,3},
{2852.8466796875 ,1235.7467041016 ,11.02499961853,0,3},
{2855.4482421875 ,1234.6441650391 ,11.02499961853,0,3},
{1938.001953125 ,1943.7867431641 ,10.236386299133,0,4},
{1945.7783203125 ,1945.4722900391 ,10.229687690735,0,4},
{1942.5869140625 ,1943.7252197266 ,10.229687690735,0,4},
{1708.6953125 ,772.38671875 ,10.823437690735,0,5},
{1705.0751953125 ,772.78125 ,10.830769538879,0,5},
{1696.68359375 ,770.7607421875 ,10.823437690735,0,5},
{2405.3271484375 ,2326.919921875 ,8.140625,0,6},
{2405.583984375 ,2322.4775390625 ,8.1407690048218,0,6},
{2405.6796875 ,2316.1552734375 ,8.1407690048218,0,6},
{2353.2578125 ,2791.447265625 ,10.984868049622,0,7},
{2361.5078125 ,2791.298828125 ,10.984868049622,0,7},
{2361.0300292969 ,2773.4768066406 ,10.984868049622,0,7},
{1155.6396484375 ,1721.34375 ,10.88413143158,0,8},
{1155.544921875 ,1718.94140625 ,10.88413143158,0,8},
{1148.0703125 ,1721.6015625 ,10.88413143158,0,8},
{1426.8916015625,1999.5771484375,10.823437690735,0,10},
{1432.7900390625,2000.357421875,10.830769538879,0,10},
{1435.751953125,1997.4599609375,10.830769538879,0,10},
{1547.904296875,2334.3359375,10.893982887268,0,9},
{1548.9267578125,2334.3134765625,10.893982887268,0,9},
{1550.23828125,2334.28515625,10.893982887268,0,9},
}


baj = {}

cantake = {}

bajData = {
	["pickup"] = {},
	["cash"] = {},
	["turf"] = {},
}

function getTurfOwnerFromID(ID)

end

function makeBaj()
	for i=1,#bajLocations do
		baj[i] = createPickup(bajLocations[i][1],bajLocations[i][2],bajLocations[i][3],3, 1212 , 0)
		bajData[baj[i]] = {}
		bajData[baj[i]]["pickup"] = baj[i]
		bajData[baj[i]]["cash"] = tonumber(bajLocations[i][4])
		bajData[baj[i]]["turf"] = tonumber(bajLocations[i][5])
		
		
		addEventHandler("onPickupHit",baj[i],function(thePlayer)
			if getElementType(thePlayer) == "player" then
				if getElementData(thePlayer,"loggedIn") == true then
					cantake[thePlayer] = source
				end
			end
		end)
		
		addEventHandler("onPickupLeave",baj[i],function(thePlayer)
			if cantake[thePlayer] then
				cantake[thePlayer] = nil
			end
		end)
	end
	
	setTimer( function()
		for i=1,#bajLocations do 
			if baj[i] then
				if tonumber(bajData[baj[i]]["cash"]) < maxbaj then
					bajData[baj[i]]["cash"] = tonumber(bajData[baj[i]]["cash"]) + math.random(5,5)
					
					if tonumber(bajData[baj[i]]["cash"]) >= maxbaj then
						bajData[baj[i]]["cash"] = tonumber(maxbaj)
					end
				end
			end
		end
	end, 60000, 0) 
end

maxbaj = 100000

makeBaj()

addCommandHandler("baj",function(thePlayer,cmd)
	if cantake[thePlayer] then
		if myTurf[thePlayer] then
			local turf = myTurf[thePlayer]
			if tonumber(turfData[turf]["ID"]) == tonumber(bajData[cantake[thePlayer]]["turf"]) then
				local owner = tonumber(turfData[turf]["Owner"])
				local faction = tonumber(accSys:GetPlayerData(thePlayer,"pFaction"))
				if faction == owner then
					if bajData[cantake[thePlayer]]["cash"] >= 1 then
						if not getElementData(thePlayer,"bajam") then
							setElementData(thePlayer,"bajam",tonumber(bajData[cantake[thePlayer]]["cash"]))
						else
							setElementData(thePlayer,"bajam",tonumber(getElementData(thePlayer,"bajam")) + tonumber(bajData[cantake[thePlayer]]["cash"]))
						end
						
						local x = bajData[cantake[thePlayer]]["cash"]
						bajData[cantake[thePlayer]]["cash"] = 0
						
						sendPlayerMessage(""..sabz.."* Shoma Az Inja $"..x.." Bardashti ...",thePlayer)
					else
						sendPlayerMessage(""..qermez.."[Error]:#FFFFFF In Baj Khalie!",thePlayer)
					end
				else
					sendPlayerMessage(""..qermez.."[Error]:#FFFFFF Shoma Nemitooni Az In Baj Pool Bardari!",thePlayer)
				end
			else
				sendPlayerMessage(""..qermez.."[Error]:#FFFFFF Moshkeli Pish Oomade , Lotfan /report Bedid!",thePlayer)
			end
		else
			sendPlayerMessage(""..qermez.."[Error]:#FFFFFF Shoma Dar Turf Nistid!",thePlayer)
		end
	else
		sendPlayerMessage(""..qermez.."[Error]:#FFFFFF Shoma Pishe Baj Nistid!",thePlayer)
	end
end,false,false)


addCommandHandler("putbaj",function(thePlayer,cmd)
	local fac = tonumber(accSys:GetPlayerData(thePlayer,"pFaction"))
	if MafiaHQ[fac] then
		local playerX,playerY,playerZ = getElementPosition(thePlayer)
		local mafiaX,mafiaY,mafiaZ = MafiaHQ[fac][1],MafiaHQ[fac][2],MafiaHQ[fac][3]
		if getDistanceBetweenPoints3D(playerX,playerY,playerZ,mafiaX,mafiaY,mafiaZ) <= 10 then
			local mybaj = getElementData(thePlayer,"bajam")
			if mybaj and tonumber(mybaj) and tonumber(mybaj) >= 1 then
				if not isPedDead(thePlayer) then
					local hqAmount = tonumber(facSys:getFactionData(fac,"fBank"))
					facSys:setFactionData(fac,"fBank",hqAmount + mybaj)
					setElementData(thePlayer,"bajam",0)
					sendPlayerMessage("#00FF00Shoma #00CC00$"..mybaj.."#00FF00 Baj dar HQ Gozashtid!",thePlayer)
				else
					sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Mordid!",thePlayer)
				end
			else
				sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Hamratoon Baj Nadarid!",thePlayer)
			end
		else
			sendPlayerMessage("#FF0000[Error]:#FFFFFF Baraye Gozashtane Baj Bayad Dar HQ Bashid!",thePlayer)
		end
	else
		sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Nemitavanid az in Dastoor Estefade Konid!",thePlayer)
	end
end,false,false)

addCommandHandler("pardakhtbaj",function(thePlayer,cmd)
	local fac = tonumber(accSys:GetPlayerData(thePlayer,"pFaction"))
	if MafiaHQ[fac] then
		local playerX,playerY,playerZ = getElementPosition(thePlayer)
		local mafiaX,mafiaY,mafiaZ = MafiaHQ[fac][1],MafiaHQ[fac][2],MafiaHQ[fac][3]
		if getDistanceBetweenPoints3D(playerX,playerY,playerZ,mafiaX,mafiaY,mafiaZ) <= 10 then
				if not isPedDead(thePlayer) then
					local hqAmount = tonumber(facSys:getFactionData(fac,"fBank"))
					local money = tonumber(accSys:GetPlayerData(thePlayer,"pMoney"))
					accSys:SetPlayerData(thePlayer,"pMoney",money + hqAmount)
					facSys:setFactionData(fac,"fBank",hqAmount - hqAmount)
					sendPlayerMessage("#00FF00Shoma #00CC00$"..hqAmount.."#00FF00 Pool HQ Ra Pardakht Kardid!",thePlayer)
				else
					sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Mordid!",thePlayer)
				end
		else
			sendPlayerMessage("#FF0000[Error]:#FFFFFF Baraye Pardakhte Baj Bayad Dar HQ Bashid!",thePlayer)
		end
	else
		sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Nemitavanid az in Dastoor Estefade Konid!",thePlayer)
	end
end,false,false)

addCommandHandler("mybaj",
function (thePlayer, command)
	local fac = tonumber(accSys:GetPlayerData(thePlayer,"pFaction"))
	if fac == 9 and fac <= 15 then 
	if getElementData(thePlayer, "loggedIn") == true then
	if getElementData(thePlayer,"bajam") == nil or getElementData(thePlayer,"bajam") == false then outputChatBox("Shoma Baji Nadarid",thePlayer,255,0,0,true) return end
	outputChatBox("#ffffffShoma Meghdar #00ff00"..getElementData(thePlayer,"bajam").."$ #ffffffBaj Darid!", thePlayer, 0, 255, 0,true)
	end
	else
	outputChatBox("#ff0000[Error] #ffffffShoma Ozv Gang Nistin!", thePlayer, 255, 255, 255, true)
	end
end)

dropobject = {}
dropvalue = {}
dropmarker = {}
dropid = {}
taking = {}

addEventHandler("onPlayerWasted",getRootElement(),function()
	local thePlayer = source
	if getElementData(thePlayer,"bajam") and tonumber(getElementData(thePlayer,"bajam")) and tonumber(getElementData(thePlayer,"bajam")) >= 1 then
		local value = tonumber(getElementData(thePlayer,"bajam"))
		local x,y,z = getElementPosition(thePlayer)
		setElementData(thePlayer,"bajam",0)
		local KolID = #dropmarker + 5
		for i=1,KolID do
			if not dropmarker[i] then
				dropmarker[i] = createMarker(x,y,z,"cylinder",1.00,255,255,255,0)
				dropobject[dropmarker[i]] = createObject(2912,x,y,z-0.99)
				setElementCollisionsEnabled(dropobject[dropmarker[i]],false)
				dropvalue[dropmarker[i]] = tonumber(value)
				dropid[dropmarker[i]] = i
				
				setElementInterior(dropobject[dropmarker[i]],getElementInterior(thePlayer))
				setElementDimension(dropobject[dropmarker[i]],getElementDimension(thePlayer))
				
				setElementInterior(dropmarker[i],getElementInterior(thePlayer))
				setElementDimension(dropmarker[i],getElementDimension(thePlayer))
				
				return true
			end
		end
	end
end)

mydrop = {}

addEventHandler("onMarkerHit",getRootElement(),function(thePlayer,matchingDimension)
	if isElement(thePlayer) then
		if getElementType(thePlayer) == "player" then
			if dropobject[source] then
				if not taking[dropid[source]] then
					mydrop[thePlayer] = tonumber(dropid[source])
					bindKey(thePlayer,"Z","down",takeDroppedBaj)
					notfSys:addNotification(thePlayer,"Baraye Daryafte Baj Az Dokme 'Z' Estefade Konid!","info")
				end
			end
		end
	end
end)

addEventHandler("onMarkerLeave",getRootElement(),function(thePlayer,matchingDimension)
	if isElement(thePlayer) then
		if getElementType(thePlayer) == "player" then
			if mydrop[thePlayer] then
				mydrop[thePlayer] = nil
				unbindKey(thePlayer,"Z","down",takeDroppedBaj)
			end
		end
	end
end)

taketimer = {}

function takeDroppedBaj(thePlayer)
	if mydrop[thePlayer] then
		local id = tonumber(mydrop[thePlayer])
		if not taking[id] then
			taking[id] = thePlayer
			setPedAnimation(thePlayer,"bomber","bom_plant",-1, false, false, false, false)
			
			taketimer[id] = setTimer(function(thePlayer,id)
				taketimer[id] = nil
				local nowvalue = tonumber(dropvalue[dropmarker[id]])
				givePlayerMoney(thePlayer,nowvalue)
				
				destroyElement(dropmarker[id])
				destroyElement(dropobject[dropmarker[id]])
				
				dropobject[dropmarker[id]] = nil
				dropvalue[dropmarker[id]] = nil
				
				dropid[dropmarker[id]] = nil
				taking[id] = nil
				
				if not getElementData(thePlayer,"bajam") then
					setElementData(thePlayer,"bajam",tonumber(nowvalue))
				else
					setElementData(thePlayer,"bajam",tonumber(getElementData(thePlayer,"bajam")) + tonumber(nowvalue))
				end
				
				dropmarker[id] = nil
				sendPlayerMessage("#00FF00Shoma #00CC00$"..nowvalue.." #00FF00Az Rooye Zamin Bardashtid!",thePlayer)
			end,3000,1,thePlayer,id)
		end
	end
end

MafiaHQ = {
	[12] = {141.71817016602 ,-106.53926086426 ,1218.5999755859}, 
	[11] = {965.33203125 ,-53.208984375 ,1001.1245727539},  
	[10] = {998.01110839844,2.6371092796326,1270.7294921875},  
	[14] = {83.246101379395 ,-65.1376953125 ,1047.3000488281}, 
	[15] = {2519.1396484375 ,-1674.8560791016 ,1019.9879760742}, 
}
function sendPlayerMessage(Str,player)
	outputChatBox(tostring(Str),player,255,255,255,true)
end

addCommandHandler("hq",function(thePlayer,cmd)
	local fac = tonumber(accSys:GetPlayerData(thePlayer,"pFaction"))
	if MafiaHQ[fac] then
		local playerX,playerY,playerZ = getElementPosition(thePlayer)
		local mafiaX,mafiaY,mafiaZ = MafiaHQ[fac][1],MafiaHQ[fac][2],MafiaHQ[fac][3]
		if getDistanceBetweenPoints3D(playerX,playerY,playerZ,mafiaX,mafiaY,mafiaZ) <= 5 then
			local myRank = tonumber(accSys:GetPlayerData(thePlayer,"pFactionRank"))
			local AdminRank = tonumber(accSys:GetPlayerData(thePlayer,"pAdmin"))
			triggerClientEvent("showHQ",thePlayer,thePlayer,myRank,fac,AdminRank)
			triggerClientEvent("loadFactionData",thePlayer,thePlayer,facSys:getFactionData(fac,"fMats"),facSys:getFactionData(fac,"fDrugs"),getFactionData(fac,"fBank"))
			
		else
			sendPlayerMessage("#FF0000[Error]:#FFFFFFShoma Bayad Dakhele HQ Bashi!",thePlayer)
		end
	else
		sendPlayerMessage("#FF0000[Error]:#FFFFFFShoma Nemitooni Az In CMD Estefade Koni!",thePlayer)
	end
end)

MafiaItems = {
	[1] = {"fBank","Bank","pCash"},
	[2] = {"fDrugs","Drug","pDrugs"},
	[3] = {"fMats","Material","pMats"},
}



function outputHQLog(Message)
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
	local loadedXML = xmlLoadFile("HQ.xml")
	local createdChildForLog2 = xmlCreateChild ( loadedXML, "HQ" )
	xmlNodeSetAttribute ( createdChildForLog2, "Message", tostring(Message))
	xmlNodeSetAttribute ( createdChildForLog2, "Date", tostring(Tarikh))
	xmlNodeSetAttribute ( createdChildForLog2, "Time", tostring(Times))
	xmlSaveFile(loadedXML)
	xmlUnloadFile(loadedXML)
end

addEvent("hqActions",true)
addEventHandler("hqActions",getRootElement(),function(thePlayer,Wish,whatToDo,Selected)
	local wish = math.floor(tonumber(Wish))
	local x = tonumber(Selected)
	local fac = tonumber(accSys:GetPlayerData(thePlayer,"pFaction"))
	if whatToDo == "take" then
		local hqAmount = tonumber(facSys:getFactionData(fac,MafiaItems[x][1]))
		if hqAmount >= tonumber(wish) then
			facSys:setFactionData(fac,MafiaItems[x][1],hqAmount - wish)
			
			local myaddad = tonumber(accSys:GetPlayerData(thePlayer,MafiaItems[x][3]))
			accSys:SetPlayerData(thePlayer,MafiaItems[x][3],myaddad + wish)
			
			triggerClientEvent("closeHQ",thePlayer,thePlayer)
			
			sendPlayerMessage("#FF0000[Mafia]:#FFFFFF Shoma #FF0000"..wish.." "..MafiaItems[x][2].." #FFFFFFAz HQ Bardashtid!",thePlayer)
			outputHQLog(""..getPlayerName(thePlayer).." Have Taken "..wish.." "..MafiaItems[x][2].."s From HQ (Faction: "..accSys:GetPlayerData(thePlayer,"pFaction")..")")
		else
			notfSys:addNotification(thePlayer,"In Meghdar "..MafiaItems[x][2].." Dar HQ Nist!","error")
		end
	elseif whatToDo == "put" then
		local hqAmount = tonumber(facSys:getFactionData(fac,MafiaItems[x][1]))
		if tonumber(accSys:GetPlayerData(thePlayer,MafiaItems[x][3])) >= tonumber(wish) then
			facSys:setFactionData(fac,MafiaItems[x][1],hqAmount + wish)
			
			local myaddad = tonumber(accSys:GetPlayerData(thePlayer,MafiaItems[x][3]))
			accSys:SetPlayerData(thePlayer,MafiaItems[x][3],myaddad - wish)
			
			triggerClientEvent("closeHQ",thePlayer,thePlayer)
			
			sendPlayerMessage("#FF0000[Mafia]:#FFFFFF Shoma #FF0000"..wish.." "..MafiaItems[x][2].." #FFFFFFDar HQ Gozashtid!",thePlayer)
			outputHQLog(""..getPlayerName(thePlayer).." Have Puted "..wish.." "..MafiaItems[x][2].."s To HQ (Faction: "..accSys:GetPlayerData(thePlayer,"pFaction")..")")
		else
			notfSys:addNotification(thePlayer,"Shoma In Meghdar "..MafiaItems[x][2].." Ra Nadarid!","error")
		end
	end
end)

GunItems = {
	[1] = {"fMats","50000","pMats"},
	[2] = {"fMats","5000","pMats","34"},
	[3] = {"fMats","25000","pMats","18"},
}

addEvent("gunActions",true)
addEventHandler("gunActions",getRootElement(),function(thePlayer,Wish,whatToDo,SelectedGun)
	local x = tonumber(SelectedGun)
	local fac = tonumber(accSys:GetPlayerData(thePlayer,"pFaction"))
	local wish = math.floor(tonumber(Wish)*GunItems[x][2])
	local wish2 = math.floor(tonumber(Wish))
	if whatToDo == "create" then
		local hqAmount = tonumber(facSys:getFactionData(fac,GunItems[x][1]))
		if tonumber((facSys:getFactionData(fac,GunItems[x][1]))) >= tonumber(wish) then
			facSys:setFactionData(fac,GunItems[x][1],hqAmount - wish)
			giveWeapon(thePlayer,GunItems[x][4],wish2,true )
			--triggerClientEvent("closeHQ",thePlayer,thePlayer)
			sendPlayerMessage("#FF0000[Mafia]:#FFFFFF Shoma Yek Item Ba Tedad : #FF0000"..wish2.." #FFFFFFSakhtid !",thePlayer)
			outputHQLog(""..getPlayerName(thePlayer).." Have Created "..wish2.." "..GunItems[x][4].."s Az HQ Kharid (Faction: "..accSys:GetPlayerData(thePlayer,"pFaction")..")")
		else
			notfSys:addNotification(thePlayer,"Shoma In Meghdar Mat : "..wish.." Ra Nadarid!","error")
		end
	end
end)

