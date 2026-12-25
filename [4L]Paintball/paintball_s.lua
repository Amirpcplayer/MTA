accSys = exports["[4L]Accounts"]
miscSys = exports["[4L]Core"]
adminSys = exports["[4L]Staff"]
notfSys = exports["[4L]Notification"]


NormalShotScore = 2
HeadShotScore = 5


local paintballPickup = createPickup(823.0361328125,3,1004.1796875,3,2061,0)
local paintballMarker = createMarker(823.0361328125,3,1004.1796875,"cylinder",2.00,255,255,255,0)
setElementInterior(paintballPickup,3)
setElementInterior(paintballMarker,3)

--[[
local carfightPickup = createPickup(823.0361328125,3,1004.1796875,3,1254,0)
local carfightMarker = createMarker(823.0361328125,3,1004.1796875,"cylinder",2.00,255,255,255,0)
setElementInterior(carfightPickup,3)
setElementInterior(carfightMarker,3)


local derbyPickup = createPickup(823.0361328125,00,1004.1796875,3,1314,0)
local derbyMarker = createMarker(823.0361328125,00,1004.1796875,"cylinder",2.00,255,255,255,0)
setElementInterior(derbyPickup,3)
setElementInterior(derbyMarker,3)
--]]

carfightMatch = false


addEventHandler("onMarkerHit",getRootElement(),function(thePlayer,matchingDimension)
	if matchingDimension then
		if getElementType(thePlayer) == "player" then
			if source == paintballMarker then
				if paintballMatch == true then
					exports["[4L]Notification"]:addNotification(thePlayer,"Baraye Vorood Be Paintball Az Dokme [E] Estefade Konid!","info")
					bindKey(thePlayer,"E","down",joinPaintball)
				else
					triggerClientEvent("paintball:showPaintballPanel",thePlayer,thePlayer)
				end
			end
		end
	end
end)

addEventHandler("onMarkerLeave",getRootElement(),function(thePlayer,matchingDimension)
	if matchingDimension then
		if getElementType(thePlayer) == "player" then
			unbindKey(thePlayer,"E","down",joinPaintball)
			unbindKey(thePlayer,"E","down",joinCarFight)
			triggerClientEvent("closePaintballpage",thePlayer,thePlayer)
		end
	end
end)

function joinPaintball(thePlayer)
	if paintballMatch == true then
		if playersCanJoin == true then
			adminSys:OutPutChat("#00FF00(Paintball):#FFFFFF Shoma Varede Paintball Shodid!",thePlayer)
			
			PaintballSpawner(thePlayer)
			
			setElementData(thePlayer,"inPaintBall",true)
			
			takeAllWeapons(thePlayer)
			giveWeapon(thePlayer,gunsTable[nowGun][1],99999,true)
			
			triggerClientEvent("closePaintballpage",thePlayer,thePlayer)
			toggleControl(thePlayer,"fire",false)
			setElementFrozen(thePlayer,true)
			unbindKey(thePlayer,"E","down",joinPaintball)
			unbindKey(thePlayer,"E","down",joinCarFight)
		else
			notfSys:addNotification(thePlayer,"Alan Dige Nemishe Varede Paintball Beshi, Dige Dire!","error")
			unbindKey(thePlayer,"E","down",joinPaintball)
			unbindKey(thePlayer,"E","down",joinCarFight)
		end
	else
		unbindKey(thePlayer,"E","down",joinPaintball)
	end
end
myScore = {}

paintballMatch = false
nowGun = 0
nowMap = 0
nowTime = 0
reserver = false
playersCanJoin = true

startTimer = false
stopTimer = false

gunsTable = {}

gunsTable[0] = {31,"M4"}
gunsTable[1] = {24,"Deagle"}
gunsTable[2] = {34,"Sniper"}
gunsTable[3] = {28,"UZI"}

mapsTable = {}
mapsTable[1] = "Keshti"
mapsTable[2] = "Stadium"

timesTable = {}

timesTable[0] = {1200000,"20 Min"}
timesTable[1] = {900000,"15 Min"}
timesTable[2] = {600000,"10 Min"}
timesTable[3] = {300000,"5 Min"}
timesTable[4] = {120000,"2 Min"}

function getPaintballMembers()
	tedadMember = 0
	for i,v in ipairs(getElementsByType("player")) do
		if getElementDimension(v) == 65000 then
			tedadMember = tedadMember + 1
		end
	end
	return tedadMember
end

function getCarFightMembers()
	tedadMember2 = 0
	for i,v in ipairs(getElementsByType("player")) do
		if getElementData(v,"inCarFight") then
			tedadMember2 = tedadMember2 + 1
		end
	end
	return tedadMember2
end

addEvent("createPaintballMatch",true)
addEventHandler("createPaintballMatch",getRootElement(),function(thePlayer,nMap,nGun,nTime)
	local finalMap = tonumber(nMap)
	local finalGun = tonumber(nGun)
	local finalTime = tonumber(nTime)
	if paintballMatch == false then
		paintballMatch = true
		playersCanJoin = true
		nowGun = finalGun
		nowTime = finalTime
		nowMap = finalMap
		reserver = getPlayerName(thePlayer)
		adminSys:OutPutChat("#00FF00(Paintball):#FFFFFF Shoma Matche Paintball Create Kardid!",thePlayer)
		adminSys:OutPutChat("#00FF00* Time: #FFFFFF"..timesTable[nowTime][2].." #00ff00Gun: #FFFFFF"..gunsTable[nowGun][2].."#00FF00 Map: #FFFFFF"..mapsTable[nowMap],thePlayer)
		
		PaintballSpawner(thePlayer)
		
		setElementData(thePlayer,"inPaintBall",true)
		
		takeAllWeapons(thePlayer)
		giveWeapon(thePlayer,gunsTable[nowGun][1],99999,true)
		toggleControl(thePlayer,"fire",false)
		triggerClientEvent("closePaintballpage",thePlayer,thePlayer)
		setElementFrozen(thePlayer,true)
		startTimer = setTimer(function(thePlayer)
			if getPaintballMembers() >= 2 then
				for index,pbMembers in ipairs(getElementsByType("player")) do
					if getElementDimension(pbMembers) == 65000 then
						setElementFrozen(pbMembers,false)
						adminSys:OutPutChat("#00FF00(Paintball):#FFFFFF Match Start Shod!",pbMembers)
						myScore[pbMembers] = 0
						toggleControl(pbMembers,"fire",true)
						bindKey(pbMembers,"B","down",showScoreList)
						bindKey(pbMembers,"B","up",hideScoreList)
						createBlipForPlayer(pbMembers)
						startTimer = false
						stopTimer = setTimer(function()
							ScoreTable = {}
							for i,v in ipairs(getElementsByType("player")) do
								if getElementData(v,"loggedIn") == true then
									if myScore[v] then
										table.insert(ScoreTable,{player = v, playerScore = myScore[v]});
									end
								end
							end
							table.sort(ScoreTable, function (a, b) return a.playerScore > b.playerScore end);
							
							for i=1,1 do
								if ScoreTable[i] then
									TheWinner = ScoreTable[i].player
									WinnerScore = ScoreTable[i].playerScore
								end
							end
							
							for index,allplayers in ipairs(getElementsByType("player")) do
								if getElementDimension(allplayers) == 65000 then
									adminSys:OutPutChat("#FCC000(Paintball):#FFFFFF Barande: #FCC000"..getPlayerName(TheWinner).."#ffffff Score: #FCC000"..WinnerScore.."",allplayers)
									leavePlayerFromPaintball(allplayers)
									unbindKey(allplayers,"B","down",showScoreList)
									unbindKey(allplayers,"B","up",hideScoreList)
									triggerClientEvent("closeScorePage",allplayers,allplayers)
								end
							end
							
							paintballMatch = false
						end,timesTable[nowTime][1],1)--timesTable[nowTime][1]
					end
				end
				playersCanJoin = false
			else
				for index,allplayers in ipairs(getElementsByType("player")) do
					if getElementDimension(allplayers) == 65000 then
						adminSys:OutPutChat("#FCC000(Paintball):#FFFFFF Player Haye Paintball Kame! Injoori Nemishe Bazi Kard!",allplayers)
						setElementFrozen(allplayers,false)
						leavePlayerFromPaintball(allplayers)
					end
				end
				paintballMatch = false
			end
		end,30000,1,thePlayer)
	else
		notfSys:addNotification(thePlayer,"Paintball Az Ghabl Tavasote "..reserver.." Reserve Shode!","error")
		triggerClientEvent("closePaintballpage",thePlayer,thePlayer)
	end
end)

function leavePlayerFromPaintball(thePlayer)
	local randomY = math.random(1,9)
	spawnPlayer(thePlayer,828.79296875,randomY,1004.1796875)
	setElementRotation(thePlayer,0,0,0,"default",true)
	setElementInterior(thePlayer,3)
	setElementDimension(thePlayer,0)
	setElementAlpha(thePlayer,255)
	fadeCamera(thePlayer,true,0.5)
	setCameraTarget(thePlayer,thePlayer)
	
	if tonumber(accSys:GetPlayerData(thePlayer,"pFaction")) >= 1 then
		setElementModel(thePlayer,accSys:GetPlayerData(thePlayer,"pFactionSkin"))
	else
		setElementModel(thePlayer,accSys:GetPlayerData(thePlayer,"pSkin"))
	end
	toggleControl(thePlayer,"fire",true)
	takeAllWeapons(thePlayer)
	deleteBlipForPlayer(thePlayer)
	setElementData(thePlayer,"inPaintBall",false)
end


addEventHandler("onPlayerWasted",getRootElement(),function()
	if source then
		if getElementDimension(source) == 65000 then
			setTimer(PaintballSpawner, 3000, 1, source)
			fadeCamera(source,false,1.00)
		end
	end
end)

spawners = {
	[1] = {
		{-1472.9248046875,1490.2158203125,8.2578125},
		{-1452.822265625,1493.3076171875,7.1015625},
		{-1428.828125,1489.38671875,7.1015625},
		{-1406.162109375,1485.9384765625,7.1015625},
		{-1391.216796875,1492.76953125,7.1015625},
		{-1383.7998046875,1498.3125,8.5625},
		{-1365.119140625,1489.6572265625,11.039062},
		{-1376.583984375,1492.77734375,11.196062088013},
		{-1383.966796875,1486.6005859375,8.90625},
		{-1371.9013671875,1493.95703125,1.8515625},
		{-1402.8046875,1487.7578125,1.8515625},
	},
	
	[2] = {
		{1120.0703125,1669.845703125,5.820312},
		{1098.3291015625,1668.26171875,11.400808334351},
		{1054.60546875,1589.9248046875,12.546875},
		{1036.2646484375,1544.568359375,5.8203125},
		{1078.22265625,1418.9296875,5.8203125},
		{1098.01953125,1418.3203125,11.770680427551},
		{1162.6630859375,1437.546875,5.8203125},
		{1151.7724609375,1493.66015625,12.546875},
		{1148.470703125,1563.576171875,5.8203125},
		{1164.337890625,1627.078125,5.8203125},
	}
}

function PaintballSpawner(thePlayer)
	if paintballMatch == true then
		local RandomTable = math.random(1,#spawners[nowMap])
		local X,Y,Z = spawners[nowMap][RandomTable][1],spawners[nowMap][RandomTable][2],spawners[nowMap][RandomTable][3]
		spawnPlayer(thePlayer,X,Y,Z)
		setElementRotation(thePlayer,0,0,0,"default",true)
		setElementInterior(thePlayer,0)
		setElementDimension(thePlayer,65000)
		setElementAlpha(thePlayer,255)
		fadeCamera(thePlayer,true,0.5)
		setCameraTarget(thePlayer,thePlayer)
		
		
		takeAllWeapons(thePlayer)
		if nowGun then
		giveWeapon(thePlayer,gunsTable[nowGun][1],99999,true)
		end
		
		if tonumber(accSys:GetPlayerData(thePlayer,"pFaction")) >= 1 then
			setElementModel(thePlayer,accSys:GetPlayerData(thePlayer,"pFactionSkin"))
		else
			setElementModel(thePlayer,accSys:GetPlayerData(thePlayer,"pSkin"))
		end
	end
	if paintballMatch == false then
		leavePlayerFromPaintball(thePlayer)
	end
end



function CarFightSpawner(thePlayer)
	if carfightMatch == true then
		local RandomTable = math.random(1,#carFightLocations[carFightNowMap])
		local X,Y,Z = carFightLocations[carFightNowMap][RandomTable][1],carFightLocations[carFightNowMap][RandomTable][2],carFightLocations[carFightNowMap][RandomTable][3]
		local mv = myCarFightVehicle[thePlayer]
		
		setElementPosition(mv,X,Y,Z)
		setElementRotation(mv,0,0,carFightLocations[carFightNowMap][RandomTable][4],"default",true)
		setElementInterior(mv,0)
		setElementDimension(mv,63000)
		setElementAlpha(mv,255)
		fadeCamera(thePlayer,true,0.5)
		setCameraTarget(thePlayer,thePlayer)
		
		setElementInterior(thePlayer,0)
		setElementDimension(thePlayer,63000)
		
		takeAllWeapons(thePlayer)
		
		if tonumber(accSys:GetPlayerData(thePlayer,"pFaction")) >= 1 then
			setElementModel(thePlayer,accSys:GetPlayerData(thePlayer,"pFactionSkin"))
		else
			setElementModel(thePlayer,accSys:GetPlayerData(thePlayer,"pSkin"))
		end
	end
	if carfightMatch == false then
		leavePlayerFromPaintball(thePlayer)
	end
end

function showScoreList(thePlayer)
	if paintballMatch == true then
	ScoreTable = {}
	for i,v in ipairs(getElementsByType("player")) do
		if getElementData(v,"loggedIn") == true then
			if myScore[v] then
				table.insert(ScoreTable,{player = v, playerScore = myScore[v]});
			end
		end
	end
	table.sort(ScoreTable, function (a, b) return a.playerScore > b.playerScore end);
	
	ScoreString = ""
	for i=1,5 do
		if ScoreTable[i] then
			ScoreString = ""..ScoreString.."\n"..i.." - "..getPlayerName(ScoreTable[i].player).." - Score: "..ScoreTable[i].playerScore..""
		end
	end
	
	triggerClientEvent("showScorePage",thePlayer,thePlayer,ScoreString,myScore[thePlayer])
	end
end

function hideScoreList(thePlayer)
	triggerClientEvent("closeScorePage",thePlayer,thePlayer)
end




addEventHandler ( "onPlayerWasted", getRootElement(),
function ( ammo, attacker, weapon, bodypart )
	if attacker then
		if paintballMatch then
			if weapon == gunsTable[nowGun][1] then
				if getElementDimension(attacker) == 65000 then
					if getElementDimension(attacker) == getElementDimension(source) then
						if ( attacker ) then
							local kojazad = getBodyPartName ( bodypart )
							if kojazad == "Head" then
								myScore[attacker] = myScore[attacker] + HeadShotScore
								myScore[source] = myScore[source] - 2
								adminSys:OutPutChat("#FF0000Mordi! -2 Score",source)
								adminSys:OutPutChat("#00FF00Koshti! +"..HeadShotScore.." Score",attacker)
							else
								myScore[attacker] = myScore[attacker] + NormalShotScore
								myScore[source] = myScore[source] - 1
								adminSys:OutPutChat("#FF0000Mordi! -1 Score",source)
								adminSys:OutPutChat("#00FF00Koshti! +"..NormalShotScore.." Score",attacker)
							end
						end
					end
				end
			end
		end
	end
end)

-- Blip Sys

playerBlip = {}

function createBlipForPlayer(thePlayer)
	if playerBlip[thePlayer] then
		if isElement(playerBlip[thePlayer]) then
			destroyElement(playerBlip[thePlayer])
		end
		playerBlip[thePlayer] = nil
	end
	
	local X,Y,Z = getElementPosition(thePlayer)
	playerBlip[thePlayer] = createBlipAttachedTo(thePlayer,0)
	setBlipVisibleDistance(playerBlip[thePlayer],16383)
	setElementData(playerBlip[thePlayer],"blipSize",10)
	setBlipColor(playerBlip[thePlayer],255,0,0,255)
	setElementDimension(playerBlip[thePlayer],65000)
	
	setElementVisibleTo(playerBlip[thePlayer],getRootElement(),false)
	
	for index,allplayers in ipairs(getElementsByType("player")) do
		if getElementDimension(allplayers) == 65000 then
			if allplayers ~= thePlayer then
				setElementVisibleTo(playerBlip[thePlayer],allplayers,true)
			end
		end
	end
end

function deleteBlipForPlayer(thePlayer)
	if playerBlip[thePlayer] then
		if isElement(playerBlip[thePlayer]) then
			destroyElement(playerBlip[thePlayer])
		end
		playerBlip[thePlayer] = nil
	end
end



carFightLocations = {
	[0] = {
		{1342.9775390625,1325.8515625,10.486424446106,271.42858886719}, -- 1
		{1350.2412109375,1358.876953125,10.486503601074,269.93408203125}, -- 2
		{1351.3916015625,1406.6162109375,10.482372283936,272.13186645508}, -- 3
		{1360.4892578125,1612.2216796875,10.486507415771,270.19781494141}, -- 4
		{1329.0712890625,1685.31640625,10.486516952515,268.43957519531}, -- 5
		{1327.59375,1735.0693359375,10.486541748047,269.23077392578}, -- 6
		{1332.91015625,1785.537109375,10.486454963684,272.30770874023}, -- 7
		{1356.2548828125,1839.6171875,10.486510276794,181.1428527832}, -- 8
		{1450.697265625,1841.6142578125,10.478898048401,177.71429443359}, -- 9
		{1521.77734375,1838.9755859375,10.486471176147,188.17582702637}, -- 10
		{1546.7607421875,1836.8369140625,10.486667633057,136.48352050781}, -- 11
		{1548.875,1786.595703125,10.486526489258,91.384613037109}, -- 12
		{1549.3623046875,1741.8818359375,10.4865026474,90.593383789063}, -- 13
		{1547.4541015625,1700.853515625,10.486367225647,91.296722412109}, -- 14
		{1565.859375,1647.013671875,10.486368179321,88.307678222656}, -- 15
		{1582.6162109375,1461.857421875,10.493552207947,90.945068359375}, -- 16
		{1575.45703125,1413.943359375,10.503421783447,87.428558349609}, -- 17
		{1556.4443359375,1316.521484375,10.539158821106,87.604400634766}, -- 18
		{1548.88671875,1232.83203125,10.478711128235,92.615386962891}, -- 19
		{1525.4033203125,1203.400390625,10.478571891785,29.494506835938}, -- 20
		{1495.46875,1191.4765625,10.486471176147,14.197814941406}, -- 21
		{1434.3447265625,1347.0234375,10.479019165039,1.0110168457031}, -- 22
		{1434.578125,1373.77734375,10.48680305481,359.51647949219}, -- 23
		{1433.2666015625,1487.5703125,10.486545562744,1.1868286132813}, -- 24
		{1431.087890625,1565.7412109375,10.486722946167,1.0110168457031}, -- 25
		{1431.83203125,1634.208984375,10.486346244812,1.0110168457031}, -- 26
		{1432.416015625,1687.970703125,10.486795425415,1.0110168457031}, -- 27
	},
}

carFightVehicles = {
	[0] = {503,"Lamborghini Aventador"},
	[1] = {411,"Progen T20"},
	[2] = {602,"Bugatti"},
	[3] = {527,"Laferrari"},
}

carFightMaps = {
	[0] = {"Airport LV"},
}

carFightTimes = {
	[0] = {"2 Min",120000},
	[1] = {"5 Min",300000},
	[2] = {"10 Min",600000},
	
	
}

carfightReserver = "-"
carfightCanJoin = false
myCarFightVehicle = {}

CF_StartingTimer = false
CF_StopTimer = false


myKills = {}
killingMeterTable = {}

carFightWinner = ""
carFightWinnerKills = 0

function carfightSyncer(thePlayer,yourx,youry,zart,whatToSync)
	if tonumber(whatToSync) == 1 then
		triggerClientEvent("carfightdoing",thePlayer,thePlayer,tonumber(whatToSync))
	elseif tonumber(whatToSync) == 2 then
		triggerClientEvent("carfightdoing",thePlayer,thePlayer,tonumber(whatToSync))
	end
end


addEventHandler("onVehicleStartExit",getRootElement(),function(thePlayer)
	if getElementData(thePlayer,"inCarFight") == true then
		cancelEvent()
	end
end)

addEvent("submitCarFightCreation",true)
addEventHandler("submitCarFightCreation",getRootElement(),function(thePlayer,defCar,defMap,defTime)
	local car = tonumber(defCar)
	local map = tonumber(defMap)
	local zaman = tonumber(defTime)
	
	notfSys:addNotification(thePlayer,"Car Fight Dar Dastres Nemibashad!","error")
	--[[if carfightMatch == false then
		carfightMatch = true
		carfightCanJoin = true
		carFightNowCar = carFightVehicles[car][1]
		carFightNowTime = carFightTimes[zaman][2]
		carFightNowMap = map
		carfightReserver = getPlayerName(thePlayer)
		adminSys:OutPutChat("#00FF00[Car-Fight]:#FFFFFF Shoma Matche Car-Fight Create Kardid!",thePlayer)
		adminSys:OutPutChat("#00FF00* Time: #FFFFFF"..carFightTimes[zaman][1].." #00ff00Car: #FFFFFF"..carFightVehicles[car][2].."#00FF00 Map: #FFFFFF"..carFightMaps[map][1],thePlayer)
		
		
		takeAllWeapons(thePlayer)
		triggerClientEvent("carfightpanel",thePlayer,thePlayer,false)
		myCarFightVehicle[thePlayer] = createVehicle(carFightNowCar,carFightLocations[carFightNowMap][1][1],carFightLocations[carFightNowMap][2][1],carFightLocations[carFightNowMap][3][1])
		setElementData(myCarFightVehicle[thePlayer],"CarFightVeh",true)
		setElementFrozen(myCarFightVehicle[thePlayer],true)
		setElementData(thePlayer,"inCarFight",true)
		
		warpPedIntoVehicle(thePlayer,myCarFightVehicle[thePlayer])
		CarFightSpawner(thePlayer)
		
		CF_StartingTimer = setTimer(function(thePlayer)
			if getCarFightMembers() >= 2 then
				for index,pbMembers in ipairs(getElementsByType("player")) do
					if getElementData(pbMembers,"inCarFight") == true then
						setElementFrozen(pbMembers,false)
						setElementFrozen(myCarFightVehicle[pbMembers],false)
						
						adminSys:OutPutChat("#00FF00[Car-Fight]:#FFFFFF Match Start Shod!",pbMembers)
						myKills[pbMembers] = 0
						bindKey(pbMembers,"lshift","down",carfightSyncer,pbMembers,1,1,1)
						bindKey(pbMembers,"mouse1","down",carfightSyncer,pbMembers,2,2,2)
						CF_StartingTimer = false
						CF_StopTimer = setTimer(function()
							killingMeterTable = {}
							for i,v in ipairs(getElementsByType("player")) do
								if getElementData(v,"loggedIn") == true then
									if myKills[v] then
										if getElementData(v,"inCarFight") == true then
											table.insert(killingMeterTable,{player = v, playerScore = myKills[v]});
										end
									end
								end
							end
							table.sort(killingMeterTable, function (a, b) return a.playerScore > b.playerScore end);
							
							for i=1,1 do
								if killingMeterTable[i] then
									carFightWinner = killingMeterTable[i].player
									carFightWinnerKills = killingMeterTable[i].playerScore
								end
							end
							
							for index,allplayers in ipairs(getElementsByType("player")) do
								if getElementData(allplayers,"inCarFight") == true then
									adminSys:OutPutChat("#FCC000[Car-Fight]:#FFFFFF Barande: #FCC000"..getPlayerName(carFightWinner).."#ffffff Kills: #FCC000"..carFightWinnerKills.."",allplayers)
									leavePlayerFromPaintball(allplayers)
									unbindKey(allplayers,"Z","down",showScoreList)
									unbindKey(allplayers,"Z","up",hideScoreList)
									triggerClientEvent("closeScorePage",allplayers,allplayers)
									
									if myCarFightVehicle[allplayers] then
										destroyElement(myCarFightVehicle[allplayers])
										myCarFightVehicle[allplayers] = nil
									end
								end
							end
							
							paintballMatch = false
						end,carFightNowTime,1)--timesTable[nowTime][1]
					end
				end
				carfightCanJoin = false
			else
				for index,allplayers in ipairs(getElementsByType("player")) do
					if getElementData(allplayers,"inCarFight") == true then
						adminSys:OutPutChat("#FCC000[Car-Fight]:#FFFFFF Player Haye Car-Fight Kame! Injoori Nemishe Bazi Kard!",allplayers)
						setElementFrozen(allplayers,false)
						leavePlayerFromPaintball(allplayers)
						setElementData(allplayers,"inCarFight",nil)
						
						if myCarFightVehicle[allplayers] then
							destroyElement(myCarFightVehicle[allplayers])
							myCarFightVehicle[allplayers] = nil
						end
					end
				end
				carfightMatch = false
			end
		end,8000,1,thePlayer)
	else
		notfSys:addNotification(thePlayer,"Car Fight Az Ghabl Tavasote "..carfightReserver.." Reserve Shode!","error")
	end]]--
end)


for p1,p2 in ipairs(getElementsByType("player")) do
	if getElementData(p2,"inCarFight") == true then
		setElementData(p2,"inCarFight",nil)
		leavePlayerFromPaintball(p2)
	end
end



