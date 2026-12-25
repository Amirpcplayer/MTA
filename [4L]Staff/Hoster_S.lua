local accSys = exports["[4L]Accounts"]
local miscSys = exports["[4L]Core"]
local coreSys = exports["[4L]Core"]
local notfSys = exports["[4L]Notification"]
dbpTime = 500

function SendHoster(Hrt)
for index,allhoster in ipairs(getElementsByType("player")) do
if getElementData(allhoster,"loggedIn") == true then
local hrt = tonumber(accSys:GetPlayerData(allMafia, "pHoster"))
if hrt >= 1 and hrt <= 3 then
outputChatBox(tostring(hrt),allMafia,255,255,255,true)
end
end
end
end


local HosterRanks = {
	[1] = {"Hoster Bronze"},
	[2] = {"Hoster Silver"},
	[3] = {"Hoster Gold"},
}

KolAccounts = 0

function CanUseCommands(thePlayer,taraf)
	local yourHoster = tonumber(accSys:GetPlayerData(taraf,"pHoster"))
	local myHoster = tonumber(accSys:GetPlayerData(thePlayer,"pHoster"))
	if myHoster >= yourHoster then
		return true
	else
		return false
	end
end


function GetAllHosters()
	htrTable = {}
	for i,v in ipairs(getElementsByType("player")) do
		if getElementData(v,"loggedIn") == true then
			if tonumber(accSys:GetPlayerData(v,"pHoster")) >= 1 and tonumber(accSys:GetPlayerData(v,"pHoster")) <= 3 then
				table.insert(htrTable,{player = accSys:GetPlayerData(v,"pName"), hosterlevel = tonumber(accSys:GetPlayerData(v,"pHoster"))})
			end
		end
	end
	table.sort(htrTable, function (a, b) return a.hosterlevel > b.hosterlevel end);
	return htrTable
end


addCommandHandler("hosters",function(thePlayer,cmd)
	local tedad = GetAllHosters()
	sendPlayerMessage("#00ff00#ffffff Online Hoster: #00ff00"..#tedad.."",thePlayer,255,255,255,true)
	for i,v in ipairs(htrTable) do
		if i >= 1 then
			sendPlayerMessage("#00ff00[#00ff00"..i.."#00ff00] - #00ff00Name: #FFFFFF"..(v.player).."#00ff00 Rank: #FFFFFF"..HosterRanks[v.hosterlevel][1].."",thePlayer,255,255,255,true)
		end
	end
end,false,false)

addCommandHandler("makehoster",function(thePlayer,cmd,target,Rank)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 12 then
		if target and tonumber(Rank) then
			local HosterRank = tonumber(Rank)
			local taraf = miscSys:findPlayer(thePlayer,target)
			if taraf then
				if HosterRank >= 1 and HosterRank <= #HosterRanks then
					local RankName = HosterRanks[HosterRank][1]
					sendPlayerMessage("#00ff00[Hoster]:#ffffff Shoma #00ff00"..getPlayerName(taraf).."#ffffff Ra Be #00ff00"..RankName.."#ffffff Promote Kardid!",thePlayer,255,255,255,true)
					sendPlayerMessage("#00ff00[Hoster]:#ffffff Shoma Tavasote #00ff00"..getPlayerName(thePlayer).."#ffffff Be #00ff00"..RankName.."#ffffff Promote Shodid!",taraf,255,255,255,true)
					accSys:SetPlayerData(taraf,"pHoster",HosterRank)
				elseif HosterRank == 0 then
					sendPlayerMessage("#00ff00[Hoster]:#ffffff Shoma #00ff00"..getPlayerName(taraf).."#ffffff Ra Az Team Staff #ff0000Demote#ffffff Kardid!",thePlayer,255,255,255,true)
					sendPlayerMessage("#00ff00[Hoster]:#ffffff Shoma Tavasote #00ff00"..getPlayerName(thePlayer).."#ffffff Az Team Staff #ff0000Demote#ffffff Shodid!",taraf,255,255,255,true)
					accSys:SetPlayerData(taraf,"pHoster",0)
				else
					sendPlayerMessage("#ff0000[Error]:#ffffffID Haye mojaz: Az 1 Ta "..#HosterRanks.."",thePlayer,255,255,255,true)
				end
			end
		else
			sendPlayerMessage("Synatx: /"..cmd.." <Partofname/ID> <Rank-ID>",thePlayer,205,205,205,true)
		end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end,false,false)

addCommandHandler("goto",function(thePlayer,cmd,target)
	if accSys:GetPlayerData(thePlayer,"pHoster") >= 1 then
		if target then
			local taraf = miscSys:findPlayer(thePlayer,target)
			if taraf then
				if not TpTimer1[thePlayer] then
					sendPlayerMessage("#00FA9A(Teleport-System): #ffffffShoma Be #cccccc"..getPlayerName(taraf).." #ffffffTeleport Kardid",thePlayer,255,255,255,true)
					sendPlayerMessage("#00FA9A(Teleport-System): #ffffffHoster #FFFFFF"..getPlayerName(thePlayer).."#ffffff Be Shoma Teleport Kard!",taraf,255,255,255,true)
					fadeCamera(thePlayer,false,0.1)
					sendAdminWarn("#ffffffHoster #ffa700"..getPlayerName(thePlayer).."#FFFFFF Be #ffa700"..getPlayerName(taraf).."#FFFFFF Goto Kard!",accSys:GetPlayerData(thePlayer,"pAdmin"))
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
							if isPedInVehicle(taraf) then
								local car = getPedOccupiedVehicle(taraf)
								if findEmptyCarSeat(car) then
									warpPedIntoVehicle(thePlayer,car,findEmptyCarSeat(car))
								end
							end
						end
						fadeCamera(thePlayer,true,0.2)
						TpTimer1[thePlayer] = nil
					end,100,1)
				end
			end
		else
			sendPlayerMessage("Synatx: /"..cmd.." <Partofname/ID>",thePlayer,205,205,205,true)
		end
	end
end,false,false)


addCommandHandler("gotof",function(thePlayer,cmd,target)
	if accSys:GetPlayerData(thePlayer,"pHoster") >= 3 then
		if target then
			local taraf = miscSys:findPlayer(thePlayer,target)
			if taraf then
			if accSys:GetPlayerData(thePlayer,"pHoster") < accSys:GetPlayerData(taraf,"pHoster") then
				outputChatBox("#ff0000[Error] Rank In Hoster Az Shoma Balatar Ast",thePlayer,255,255,255,true)
			elseif accSys:GetPlayerData(thePlayer,"pHoster") >= accSys:GetPlayerData(taraf,"pHoster") then
				if not TpTimer1[thePlayer] then
					sendPlayerMessage("#00FA9A(Teleport-System): #ffffffShoma Be #cccccc"..getPlayerName(taraf).." #ffffffTeleport Kardid",thePlayer,255,255,255,true)
					sendPlayerMessage("#00FA9A(Teleport-System): #ffffffHoster #FFFFFF"..getPlayerName(thePlayer).."#ffffff Be Shoma Teleport Kard!",taraf,255,255,255,true)
					fadeCamera(thePlayer,false,0.1)
					sendAdminWarn("#ffffffHoster #ffa700"..getPlayerName(thePlayer).."#FFFFFF Be #ffa700"..getPlayerName(taraf).."#FFFFFF Goto Kard!",accSys:GetPlayerData(thePlayer,"pAdmin"))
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
							if isPedInVehicle(taraf) then
								local car = getPedOccupiedVehicle(taraf)
								warpPedIntoVehicle(thePlayer,car)
								warpPedIntoVehicle(taraf,car,findEmptyCarSeat(car))
							end
						end
						fadeCamera(thePlayer,true,0.2)
						TpTimer1[thePlayer] = nil
					end,100,1)
				end
			end
			end
		else
			sendPlayerMessage("Synatx: /"..cmd.." <Partofname/ID>",thePlayer,205,205,205,true)
		end
	end
end,false,false)

addCommandHandler("hfix",function(thePlayer,cmd,target)
	if accSys:GetPlayerData(thePlayer,"pHoster") >= 1 then
		if fixtimer[thePlayer] then
			exports["[4L]Notification"]:addNotification(thePlayer,"Lotfan Spam Nakonid!","error")
			return 
		end
		
		fixtimer[thePlayer] = setTimer(function(thePlayer)
			fixtimer[thePlayer] = nil
		end,2000,1,thePlayer)
			if isPedInVehicle(thePlayer) then
				fixVehicle(getPedOccupiedVehicle(thePlayer))
				sendPlayerMessage("#00FF00Mashin Shoma Fix Shod!",thePlayer,255,255,255,true)
				sendAdminWarn(" #ffa700Hoster "..getPlayerName(thePlayer).." #ffffffMashin Khod Ra Fix Kard!",1)				
				local x,y,z = getElementRotation(getPedOccupiedVehicle(thePlayer))
				local rx, ry, rz = getVehicleRotation ( getPedOccupiedVehicle(thePlayer) )
				if ( rx > 110 ) and ( rx < 250 ) then
					local x, y, z = getElementPosition ( getPedOccupiedVehicle(thePlayer) )
					setVehicleRotation ( getPedOccupiedVehicle(thePlayer), rx + 180, ry, rz )
					setElementPosition ( getPedOccupiedVehicle(thePlayer), x, y, z + 2 )
				end
			else
				sendPlayerMessage("#ff0000[Error]:#FFFFFF Shoma Dar Khodro Nisti!",thePlayer,2,2,2,true)
			end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end,false,false)


isHosterVeh = {}

VehicleIDS = {400, 401, 402, 403, 404, 405, 406, 407, 408, 409, 410, 411, 412, 413, 414, 415,
	416, 417, 418, 419, 420, 421, 422, 423, 424, 425, 426, 427, 428, 429, 430, 431, 432, 433,
	434, 435, 436, 437, 438, 439, 440, 441, 442, 443, 444, 445, 446, 447, 448, 449, 450, 451,
	452, 453, 454, 455, 456, 457, 458, 459, 460, 461, 462, 463, 464, 465, 466, 467, 468, 469,
	470, 471, 472, 473, 474, 475, 476, 477, 478, 479, 480, 481, 482, 483, 484, 485, 486, 487,
	488, 489, 490, 491, 492, 493, 494, 495, 496, 497, 498, 499, 500, 501, 502, 503, 504, 505,
	506, 507, 508, 509, 510, 511, 512, 513, 514, 515, 516, 517, 518, 519, 520, 521, 522, 523,
	524, 525, 526, 527, 528, 529, 530, 531, 532, 533, 534, 535, 536, 537, 538, 539, 540, 541,
	542, 543, 544, 545, 546, 547, 548, 549, 550, 551, 552, 553, 554, 555, 556, 557, 558, 559,
	560, 561, 562, 563, 564, 565, 566, 567, 568, 569, 570, 571, 572, 573, 574, 575, 576, 577,
	578, 579, 580, 581, 582, 583, 584, 585, 586, 587, 588, 589, 590, 591, 592, 593, 594, 595,
	596, 597, 598, 599, 600, 601, 602, 603, 604, 605, 606, 607, 608, 609, 610, 611
}

function IsValidVehicle(VehID)
	for i=1,#VehicleIDS do
		if VehicleIDS[i] == VehID then
			return i
		end
	end
	return false
end

addCommandHandler("hveh",function(thePlayer,cmd,vehID)
	if accSys:GetPlayerData(thePlayer,"pHoster") >= 1 then
		if tonumber(vehID) then
			local finalVeh = tonumber(vehID)
			if IsValidVehicle(finalVeh) then
				local x , y , z = getElementPosition(thePlayer)
				local r = getPedRotation ( thePlayer )
				local x = x - math.sin ( math.rad ( r ) ) * 3.5
				local y = y + math.cos ( math.rad ( r ) ) * 3.5
				local HCar = createVehicle(finalVeh,x,y,z)
				setElementRotation(HCar,0,0,r)
				isHosterVeh[HCar] = true
				warpPedIntoVehicle(thePlayer,HCar,0)
				sendAdminWarn("Hoster #ffa700"..getPlayerName(thePlayer).."#ffffff Mashin ID #ffa700"..finalVeh.." #ffffffRa Spawn Dad.",accSys:GetPlayerData(thePlayer,"pAdmin"))
				sendPlayerMessage("#00ff00[Vehicles]:#ffffff Shoma Yek Mashin Ba ID #00ff00"..finalVeh.."#ffffff Spawn Kardid!",thePlayer,255,255,255,true)
			else
				sendPlayerMessage("#ff0000In Khodro Eshtebah Ast!",thePlayer,205,205,205,true)
			end
		else
			sendPlayerMessage("Synatx: /veh <Veh-ID>",thePlayer,205,205,205,true)
		end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end,false,false)

addCommandHandler("hdv",function(thePlayer,cmd)
	if accSys:GetPlayerData(thePlayer,"pHoster") >= 1 then
		if isPedInVehicle(thePlayer) then
			local car = getPedOccupiedVehicle(thePlayer)
			if isHosterVeh[car] then
				destroyElement(car)
				sendPlayerMessage("#ff0000In Khodro Delete Shod!",thePlayer,255,255,255,true)
			
			end
		else
			sendPlayerMessage("#ff0000[Error] Ebteda Savare yek Khodro Shavid!",thePlayer,255,255,255,true)
		end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end,false,false)

addCommandHandler("ahdv",function(thePlayer,cmd)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 4 then
		for index,allcars in ipairs(getElementsByType("vehicle")) do
			if isHosterVeh[allcars] then
				if isVehicleEmpty(allcars) then
					destroyElement(allcars)
				end
			end
		end
		sendAdminWarn("Admin #ffa700"..getPlayerName(thePlayer).."#FFFFFF Khodro Haye Hosteri ra #ff0000Destroy#FFFFFF Kard!",1)
	else
		OutPutChat("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end,false,false)


function HosterJetpack(thePlayer)
	if getElementData(thePlayer,"loggedIn") == true then
		if accSys:GetPlayerData(thePlayer,"pHoster") >= 1 then
			if doesPedHaveJetPack(thePlayer) then
				removePedJetPack(thePlayer)
			else
				givePedJetPack(thePlayer)
			end
		end
	end
end

setTimer(function()
	for index,allpl in ipairs(getElementsByType("player")) do
		bindKey(allpl,"J","down",HosterJetpack)
	end
end,2000,1)

addEventHandler("onPlayerJoin",getRootElement(),function()
	bindKey(source,"J","down",HosterJetpack)
end)

addCommandHandler("hvgm",function(thePlayer,cmd,target)
	if accSys:GetPlayerData(thePlayer,"pHoster") >= 3 then
		if target then
			local taraf = miscSys:findPlayer(thePlayer,target)
			if taraf then
				if isPedInVehicle(taraf) then
					local vehesh = getPedOccupiedVehicle(taraf)
					if isVehicleDamageProof(vehesh) then
						sendPlayerMessage("#00ff00[VehGM]:#ffffff Halate God Mode Baraye Mashine Shoma #ff0000Off #ffffffShod!", thePlayer, 255, 255, 255, true)
						sendAdminWarn(" #ffa700"..getPlayerName(thePlayer).." #ffffffMashin #ffa700"..getPlayerName(taraf).." #ffffffRa Az GodMode Dar Avard!",1)
						setVehicleDamageProof(vehesh, false)
					else
						sendPlayerMessage("#00ff00[VehGM]:#ffffff Halate God Mode Baraye Mashine Shoma  #00ff00On #ffffffShod!", thePlayer, 255, 255, 255, true)
						sendAdminWarn(" #ffa700"..getPlayerName(thePlayer).." #ffffffMashin #ffa700"..getPlayerName(taraf).." #ffffffRa GodMode Kard!",1)
						setVehicleDamageProof(vehesh, true)
					end
				else
					sendPlayerMessage("#ff0000[Error]:#FFFFFFIn Fard Dar Mashin Nist!",thePlayer,2,2,2,true)
				end
			end
		else
			sendPlayerMessage("Synatx: /"..cmd.." <Partofname/ID>",thePlayer,205,205,205,true)
		end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end,false,false)

function toggleGodMode ( thePlayer )
    if accSys:GetPlayerData(thePlayer,"pHoster") >= 3 then
        local state = ( not getElementData ( thePlayer, "invincible" ) )
        setElementData ( thePlayer, "invincible", state )
        sendPlayerMessage ( "#00ff00[GodMode-System] #ffffffShoma God Mode ".. ( state and "#00ff00Faal Shod" or "#ff0000Gheyr Faal Shod" ) ..".", thePlayer, 0, 255, 0 )
		sendAdminWarn(" #ffa700"..getPlayerName(thePlayer).." #ffffffGodMode Ra".. ( state and " #00ff00Faal #ffffffKard" or " #ff0000Gheyr Faal #ffffffKard" ) ..".")
    end
end
addCommandHandler ( "hgm", toggleGodMode )

addCommandHandler("hpool",function(thePlayer,cmd,Pool)
	if accSys:GetPlayerData(thePlayer,"pHoster") >= 3 then
		if Pool then
			givePlayerMoney(thePlayer,Pool)
			outputChatBox("#00ff00+"..Pool.."",thePlayer,255,255,255,true)
			sendAdminWarn("Hoster #ffa700"..getPlayerName(thePlayer).." #ffffffBe Khod #ffa700"..Pool.." #ffffffPool Dad")
		else
			outputChatBox("Bezan: /"..cmd.." <Meghdar>",thePlayer,255,255,255,true)
		end
	end
end)

addCommandHandler("hhp",function(thePlayer,cmd,Heal)
	if accSys:GetPlayerData(thePlayer,"pHoster") >= 1 then
		if Heal then
			setElementHealth(thePlayer,Heal)
			outputChatBox("#00ffff(Heal-Sys): #ffffffHealth Shoma Be #ff0000"..Heal.." #ffffffSet Shod",thePlayer,255,255,255,true)
			sendAdminWarn("Hoster #ffa700"..getPlayerName(thePlayer).." #ffffffBe Khod #ffa700"..Heal.." #ffffffHP Dad")
		else
			outputChatBox("Bezan: /"..cmd.." <Meghdar>",thePlayer,255,255,255,true)
		end
	end
end)

addCommandHandler("hgg",function(thePlayer,cmd,target,id,ammo)
	if accSys:GetPlayerData(thePlayer,"pHoster") >= 2 then
		if target and tonumber(id) and tonumber(ammo) then
			local taraf = miscSys:findPlayer(thePlayer,target)
			local gunID = math.floor(tonumber(id))
			local gunAmmo = math.floor(tonumber(ammo))
			if taraf then
				if getWeaponNameFromID(gunID) then
					giveWeapon(taraf,gunID,gunAmmo,true)
					sendPlayerMessage("#00ff00[Give-Gun]:#FFFFFF Shoma Be #00ff00"..getPlayerName(taraf).."#ffffff Aslahe #00ff00"..getWeaponNameFromID(gunID) .."("..gunAmmo.." Tir)#ffffff Dadid!",thePlayer,255,255,255,true)
					sendPlayerMessage("#00ff00[Give-Gun]:#FFFFFF Hoster #00ff00"..getPlayerName(thePlayer).."#ffffff Be Shoma #00ff00"..getWeaponNameFromID(gunID) .."("..gunAmmo.." Tir)#ffffff Dad!",taraf,255,255,255,true)
				else
					sendPlayerMessage("#ff0000[Error]:#FFFFFFGunID Eshtebah Ast!",thePlayer,255,255,255,true)
				end
			end
		else
			sendPlayerMessage("Synatx: /"..cmd.." <Partofname/ID> <GunID> <Ammo>",thePlayer,205,205,205,true)
		end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end,false,false)

addCommandHandler("hskin",function(thePlayer,cmd,target,skinID)
	if accSys:GetPlayerData(thePlayer,"pHoster") >= 2 then
		if target and tonumber(skinID) then
			local skinIDs = math.floor(tonumber(skinID))
			local taraf = miscSys:findPlayer(thePlayer,target)
			if taraf then
				if IsValidPed(skinIDs) then
					if getElementModel(taraf) ~= skinIDs then
						sendPlayerMessage("#00ff00[Hoster]:#ffffff Shoma Skine #00ff00"..getPlayerName(taraf).."#ffffff Ra Be #00ff00"..math.floor(skinIDs).."#ffffff Set Kardid!",thePlayer,255,255,255,true)
						sendPlayerMessage("#00ff00[Hoster]:#ffffff Hoster #00ff00"..getPlayerName(thePlayer).."#ffffff Skine Shoma ra Be #00ff00"..math.floor(skinIDs).."#ffffff Set Kard!",taraf,255,255,255,true)
						setElementModel(taraf,skinIDs)
						accSys:SetPlayerData(taraf,"pSkin",skinIDs)
					else
						sendPlayerMessage("#ff0000[Error]:#ffffff Skine "..skinIDs.." Az Ghabl Rooye In Fard Set Shode Bood!",thePlayer,2,2,2,true)
					end
				else
					sendPlayerMessage("#ff0000[Error]:#FFFFFF Skin-ID Eshtebah Ast!",thePlayer,2,2,2,true)
				end
			end
		else
			sendPlayerMessage("Synatx: /"..cmd.." <Partofname/ID> <SkinID>",thePlayer,205,205,205,true)
		end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end,false,false)

addCommandHandler("hosterhelp",function(thePlayer,cmd,...)
	if accSys:GetPlayerData(thePlayer,"pHoster") >= 1 then
		sendPlayerMessage("#00ff00/goto <PartOfName/Id> #ffff00--> #ff0000Teleport Be Player **",thePlayer,255,255,255,true)
		sendPlayerMessage("#00ff00/gotof <PartOfName/Id> #ffff00--> #ff0000Teleport Be Player **",thePlayer,255,255,255,true)
		sendPlayerMessage("#00ff00/hskin #ffff00--> #ff0000Skin Dadan Be Player **",thePlayer,255,255,255,true)
		sendPlayerMessage("#00ff00/hhp #ffff00--> #ff0000HP Dadan Be Khod **",thePlayer,255,255,255,true)
		sendPlayerMessage("#00ff00/hgg #ffff00--> #ff0000Gun Dadan Be Player **",thePlayer,255,255,255,true)
		sendPlayerMessage("#00ff00/hfix <PartOfName/Id> #ffff00--> #ff0000Fix Mashin **",thePlayer,255,255,255,true)
		sendPlayerMessage("#00ff00/hveh #ffff00--> #ff0000Spawn Mashin **",thePlayer,255,255,255,true)
		sendPlayerMessage("#00ff00/hvgm #ffff00--> #ff0000GodMode Mashin **",thePlayer,255,255,255,true)
		sendPlayerMessage("#00ff00/hgm #ffff00--> #ff0000GodMode Player **",thePlayer,255,255,255,true)
		sendPlayerMessage("#00ff00/hdv #ffff00--> #ff0000Delete Mashin **",thePlayer,255,255,255,true)
		sendPlayerMessage("#00ff00/hpool #ffff00--> #ff0000Pool Dadan **",thePlayer,255,255,255,true)
		sendPlayerMessage("#00ff00Dokme J #ffff00--> #ff0000JetPack **",thePlayer,255,255,255,true)
		sendPlayerMessage("#00ff00/hosters #ffff00--> #ff0000Didan List Hoster Ha **",thePlayer,255,255,255,true)
	end
end)