local accSys = exports["[4L]Accounts"]
local miscSys = exports["[4L]Core"]


Goldskill = {}
Goldskill[24] = 1000
Goldskill[25] = 900
Goldskill[26] = 900
Goldskill[22] = 1000
Goldskill[29] = 900
Goldskill[30] = 1100
Goldskill[31] = 1200
Goldskill[32] = 1000
Goldskill[33] = 1200

allowedGuns = {}

allowedGuns[24] = 71
allowedGuns[25] = 72
allowedGuns[26] = 73
allowedGuns[22] = 69
allowedGuns[32] = 75
allowedGuns[29] = 76
allowedGuns[30] = 77
allowedGuns[31] = 78
allowedGuns[33] = 79

--[[addCommandHandler("skills",function(thePlayer,cmd)
	for i=20,50 do
		if allowedGuns[i] then
			triggerClientEvent("LoadThisGunSkill",thePlayer,thePlayer,accSys:GetPlayerData(thePlayer,"pSkill"..i..""),i)
		end
	end
	triggerClientEvent("ShowMySkills",thePlayer,thePlayer)
end)]]

local Pickuptamrin = createPickup(286.1328125,-30.447265625,1001.515625, 3, 1239, 0)
setElementInterior ( Pickuptamrin, 1 )
setElementDimension ( Pickuptamrin, 0 )

addCommandHandler("buyskill",function(thePlayer,cmd)
	for i=20,50 do
		if Goldskill[i] then
			local X,Y,Z = getElementPosition(thePlayer)
			if getDistanceBetweenPoints3D(X,Y,Z,286.1328125,-30.447265625,1001.515625) > 2 then return outputChatBox ("#ff0000Shoma Dar Gun Shop Nistid !",thePlayer,255,255,255,true) end
			--triggerClientEvent("LoadGoldBuyGun",thePlayer,thePlayer,Goldskill[i],i)
		end
	end
	triggerClientEvent("ShowBuySkills",thePlayer,thePlayer)
end)


------------------------------- Kharid Skill ---------------------------------


function SkillRifel()
	local Goldesh = accSys:GetPlayerData(source, "pGold")
	if tonumber(accSys:GetPlayerData(source, "pGold")) >= 1000 then
		if tonumber(accSys:GetPlayerData(source, "pSkill33")) ~= 1000 then
		    setPedStat (source, 79, 1000)
			accSys:SetPlayerData(source, "pSkill33", 1000)
			accSys:SetPlayerData(source, "pGold", tonumber(Goldesh) - 1000)
			outputChatBox ( "#00ff00[Tabrik] #ffffffSkill Rifel Shoma Max Shod.", client, 230,0,0 ,true)
		else
			exports["[4L]notification"]:addNotification(client, "Skill Rifel Shoma Max Mibashad!" , 'error')
		end
	else
		exports["[4L]notification"]:addNotification(client, "Gold Shoma Kafi Nemibashad!" , 'error')
	end
end
addEvent( "SkillRifel",true)
addEventHandler( "SkillRifel",root,SkillRifel )


function Skillak47()
	local Goldesh = accSys:GetPlayerData(source, "pGold")
	if tonumber(accSys:GetPlayerData(source, "pGold")) >= 1000 then
		if tonumber(accSys:GetPlayerData(source, "pSkill30")) ~= 1000 then
		    setPedStat (source, 77, 1000)
			accSys:SetPlayerData(source, "pSkill30", 1000)
			accSys:SetPlayerData(source, "pGold", tonumber(Goldesh) - 1000)
			outputChatBox ( "#00ff00[Tabrik] #ffffffSkill Ak47 Shoma Max Shod.", client, 230,0,0 ,true)
		else
			exports["[4L]notification"]:addNotification(client, "Skill Ak47 Shoma Max Mibashad!" , 'error')
		end
	else
		exports["[4L]notification"]:addNotification(client, "Gold Shoma Kafi Nemibashad!" , 'error')
	end
end
addEvent( "Skillak47",true)
addEventHandler( "Skillak47",root,Skillak47 )



function SkillDeagle()
	local Goldesh = accSys:GetPlayerData(source, "pGold")
	if tonumber(accSys:GetPlayerData(source, "pGold")) >= 1000 then
		if tonumber(accSys:GetPlayerData(source, "pSkill24")) ~= 1000 then
		    setPedStat (source, 71, 1000)
			accSys:SetPlayerData(source, "pSkill24", 1000)
			accSys:SetPlayerData(source, "pGold", tonumber(Goldesh) - 1000)
			outputChatBox ( "#00ff00[Tabrik] #ffffffSkill Deagle Shoma Max Shod.", client, 230,0,0 ,true)
		else
			exports["[4L]notification"]:addNotification(client, "Skill Deagle Shoma Max Mibashad!" , 'error')
		end
	else
		exports["[4L]notification"]:addNotification(client, "Gold Shoma Kafi Nemibashad!" , 'error')
	end
end
addEvent( "SkillDeagle",true)
addEventHandler( "SkillDeagle",root,SkillDeagle )



function SkillM4()
	local Goldesh = accSys:GetPlayerData(source, "pGold")
	if tonumber(accSys:GetPlayerData(source, "pGold")) >= 1000 then
		if tonumber(accSys:GetPlayerData(source, "pSkill31")) ~= 1000 then
		    setPedStat (source, 78, 1000)
			accSys:SetPlayerData(source, "pSkill31", 1000)
			accSys:SetPlayerData(source, "pGold", tonumber(Goldesh) - 1000)
			outputChatBox ( "#00ff00[Tabrik] #ffffffSkill M4 Shoma Max Shod.", client, 230,0,0 ,true)
		else
			exports["[4L]notification"]:addNotification(client, "Skill M4 Shoma Max Mibashad!" , 'error')
		end
	else
		exports["[4L]notification"]:addNotification(client, "Gold Shoma Kafi Nemibashad!" , 'error')
	end
end
addEvent( "SkillM4",true)
addEventHandler( "SkillM4",root,SkillM4 )



function SkillMp5()
	local Goldesh = accSys:GetPlayerData(source, "pGold")
	if tonumber(accSys:GetPlayerData(source, "pGold")) >= 900 then
		if tonumber(accSys:GetPlayerData(source, "pSkill29")) ~= 1000 then
		    setPedStat (source, 76, 1000)
			accSys:SetPlayerData(source, "pSkill29", 1000)
			accSys:SetPlayerData(source, "pGold", tonumber(Goldesh) - 900)
			outputChatBox ( "#00ff00[Tabrik] #ffffffSkill Mp5 Shoma Max Shod.", client, 230,0,0 ,true)
		else
			exports["[4L]notification"]:addNotification(client, "Skill Mp5 Shoma Max Mibashad!" , 'error')
		end
	else
		exports["[4L]notification"]:addNotification(client, "Gold Shoma Kafi Nemibashad!" , 'error')
	end
end
addEvent( "SkillMp5",true)
addEventHandler( "SkillMp5",root,SkillMp5 )

function SkillSawed()
	local Goldesh = accSys:GetPlayerData(source, "pGold")
	if tonumber(accSys:GetPlayerData(source, "pGold")) >= 1000 then
		if tonumber(accSys:GetPlayerData(source, "pSkill26")) ~= 1000 then
		    setPedStat (source, 73, 1000)
			accSys:SetPlayerData(source, "pSkill26", 1000)
			accSys:SetPlayerData(source, "pGold", tonumber(Goldesh) - 1000)
			outputChatBox ( "#00ff00[Tabrik] #ffffffSkill Sawed Off Shoma Max Shod.", client, 230,0,0 ,true)
		else
			exports["[4L]notification"]:addNotification(client, "Skill Sawed Off Shoma Max Mibashad!" , 'error')
		end
	else
		exports["[4L]notification"]:addNotification(client, "Gold Shoma Kafi Nemibashad!" , 'error')
	end
end
addEvent( "SkillSawed",true)
addEventHandler( "SkillSawed",root,SkillSawed )



function SkillShutgun()
	local Goldesh = accSys:GetPlayerData(source, "pGold")
	if tonumber(accSys:GetPlayerData(source, "pGold")) >= 1000 then
		if tonumber(accSys:GetPlayerData(source, "pSkill25")) ~= 1000 then
		    setPedStat (source, 72, 1000)
			accSys:SetPlayerData(source, "pSkill25", 1000)
			accSys:SetPlayerData(source, "pGold", tonumber(Goldesh) - 1000)
			outputChatBox ( "#00ff00[Tabrik] #ffffffSkill Shutgun Shoma Max Shod.", client, 230,0,0 ,true)
		else
			exports["[4L]notification"]:addNotification(client, "Skill Shutgun Shoma Max Mibashad!" , 'error')
		end
	else
		exports["[4L]notification"]:addNotification(client, "Gold Shoma Kafi Nemibashad!" , 'error')
	end
end
addEvent( "SkillShutgun",true)
addEventHandler( "SkillShutgun",root,SkillShutgun )

function SkillUzi()
	local Goldesh = accSys:GetPlayerData(source, "pGold")
	if tonumber(accSys:GetPlayerData(source, "pGold")) >= 1000 then
		if tonumber(accSys:GetPlayerData(source, "pSkill32")) ~= 1000 then
		    setPedStat (source, 75, 1000)
			accSys:SetPlayerData(source, "pSkill32", 1000)
			accSys:SetPlayerData(source, "pGold", tonumber(Goldesh) - 1000)
			outputChatBox ( "#00ff00[Tabrik] #ffffffSkill Uzi & Tec-9 Shoma Max Shod.", client, 230,0,0 ,true)
		else
			exports["[4L]notification"]:addNotification(client, "Skill Uzi & Tec-9 Shoma Max Mibashad!" , 'error')
		end
	else
		exports["[4L]notification"]:addNotification(client, "Gold Shoma Kafi Nemibashad!" , 'error')
	end
end
addEvent( "SkillUzi",true)
addEventHandler( "SkillUzi",root,SkillUzi )


function Skillpistol()
	local Goldesh = accSys:GetPlayerData(source, "pGold")
	if tonumber(accSys:GetPlayerData(source, "pGold")) >= 800 then
		if tonumber(accSys:GetPlayerData(source, "pSkill22")) ~= 1000 then
		    setPedStat (source, 69, 1000)
			accSys:SetPlayerData(source, "pSkill22", 1000)
			accSys:SetPlayerData(source, "pGold", tonumber(Goldesh) - 800)
			outputChatBox ( "#00ff00[Tabrik] #ffffffSkill Pistol Shoma Max Shod.", client, 230,0,0 ,true)
		else
			exports["[4L]notification"]:addNotification(client, "Skill Pistol Shoma Max Mibashad!" , 'error')
		end
	else
		exports["[4L]notification"]:addNotification(client, "Gold Shoma Kafi Nemibashad!" , 'error')
	end
end
addEvent( "Skillpistol",true)
addEventHandler( "Skillpistol",root,Skillpistol )


myScore = {}
inPracticeStation = {}
myLev = {}

local pracMark = createMarker(286.1328125,-30.447265625,1001.515625,"cylinder",1.5,255,255,255,0)
setElementInterior(pracMark,1)

addEventHandler("onMarkerHit",pracMark,function(thePlayer,matchingDimension)
	if matchingDimension then
		exports["[4L]Notification"]:addNotification(thePlayer,"Baraye Tamrine Aslahe: /tamrin Ya Baraye Kharid Skill /buyskill ","info")
	end
end)


addCommandHandler("tamrin",function(thePlayer,cmd,value)
	local X,Y,Z = getElementPosition(thePlayer)
	if getElementInterior(thePlayer) == 1 then
		if getDistanceBetweenPoints3D(X,Y,Z,286.1328125,-30.447265625,1001.515625) <= 2 then
			if tonumber(accSys:GetPlayerData(thePlayer,"pPracticePoint")) >= 2 then
				if value then
					if allowedGuns[tonumber(value)] then
						if getPedStat(thePlayer,allowedGuns[tonumber(value)]) < 1000 then
							StartPractice(thePlayer,tonumber(value))
						else
							outputChatBox("#ff0000Skill'e Aslahe "..getWeaponNameFromID(value).." Shoma Max(1000) Mibashad!",thePlayer,255,255,255,true)
						end
					else
						outputChatBox("#ff0000In Gun-ID Eshtebah Ast!",thePlayer,255,255,255,true)
					end
				else
					outputChatBox("Syntax: /tamrin <Gun-ID>",thePlayer,205,205,205,true)
				end
			else
				outputChatBox("#ff0000Shoma Practice Point Kafi Nadarid!",thePlayer,255,255,255,true)
			end
		else
			outputChatBox("#ff0000Baraye Tamrin'e Aslahe Bayad Jeloye Darb Practice Station Bashid!",thePlayer,255,255,255,true)
		end
	else
		outputChatBox("#ff0000Baraye Tamrin'e Aslahe Bayad Dar GunShop Bashid!",thePlayer,255,255,255,true)
	end
end)

nowDim = {}
nowGun = {}
myTimer = {}
myped = {}


addEventHandler("onResourceStart",getResourceRootElement(),function(res)
	if res == getThisResource() then
		for index,allpl in ipairs(getElementsByType("player")) do
			if getElementInterior(allpl) == 1 then
				toggleControl(allpl,"next_weapon",true) 
				toggleControl(allpl,"previous_weapon",true) 
				setElementFrozen(allpl,false)
				setElementData(allpl,"tamrin",nil)
			end
		end
	end
end)

function StartPractice(thePlayer,GunID)
	if not accSys:GetPlayerData(thePlayer,"pSkill"..GunID.."") then
		outputChatBox("#ff0000In Gun-ID Eshtebah Ast!",thePlayer,255,255,255,true)
		return
	end
	inPracticeStation[thePlayer] = true
	nowDim[thePlayer] = tonumber(accSys:GetPlayerData(thePlayer,"pID"))
	nowGun[thePlayer] = tonumber(GunID)
	setElementDimension(thePlayer,nowDim[thePlayer])
	setElementPosition(thePlayer,293.666015625,-24.841796875,1001.515625)
	setElementRotation(thePlayer,0,0,0)
	setElementFrozen(thePlayer,true)
	setElementData(thePlayer,"tamrin",true)
	
	takeAllWeapons(thePlayer)
	giveWeapon(thePlayer,GunID,50,true)
	toggleControl(thePlayer,"next_weapon",false) 
	toggleControl(thePlayer,"previous_weapon",false) 
	
	accSys:SetPlayerData(thePlayer,"pPracticePoint",tonumber(accSys:GetPlayerData(thePlayer,"pPracticePoint"))-2)

	if tonumber(accSys:GetPlayerData(thePlayer,"pSkill"..nowGun[thePlayer].."")) >= 0 and accSys:GetPlayerData(thePlayer,"pSkill"..nowGun[thePlayer].."") <= 400 then
		myLev[thePlayer] = 1
	elseif accSys:GetPlayerData(thePlayer,"pSkill"..nowGun[thePlayer].."") > 400 and accSys:GetPlayerData(thePlayer,"pSkill"..nowGun[thePlayer].."") <= 600 then
		myLev[thePlayer] = 2
	elseif accSys:GetPlayerData(thePlayer,"pSkill"..nowGun[thePlayer].."") > 600 then
		myLev[thePlayer] = 3
	end

	myScore[thePlayer] = 0
	triggerClientEvent("ShowScoreLabel",thePlayer,thePlayer,myScore[thePlayer])
	outputChatBox("#00ff00[Practice]:#FFFFFF Tamrin'e Aslahe "..getWeaponNameFromID(GunID).." Shoroo Shod!",thePlayer,255,255,255,true)
	
	if myLev[thePlayer] == 1 then
		myped[thePlayer] = createPed(116,math.random(284,299),-12,1001.515625)
	elseif myLev[thePlayer] == 2 then
		myped[thePlayer] = createPed(116,math.random(284,299),-8,1001.515625)
	elseif myLev[thePlayer] == 3 then
		myped[thePlayer] = createPed(116,math.random(284,299),-6,1001.515625)
	end
	setElementData(myped[thePlayer],"PedGM",true)
	setElementRotation(myped[thePlayer],0,0,180)
	
	setElementInterior(myped[thePlayer],1)
	setElementDimension(myped[thePlayer],nowDim[thePlayer])
	
	
	if myLev[thePlayer] == 1 then
		myTimer[thePlayer] = setTimer(SetMyPedPos,6000,0,thePlayer)
	elseif myLev[thePlayer] == 2 then
		myTimer[thePlayer] = setTimer(SetMyPedPos,4000,0,thePlayer)
	elseif myLev[thePlayer] == 3 then
		myTimer[thePlayer] = setTimer(SetMyPedPos,2500,0,thePlayer)
	end
end


function SetMyPedPos(thePlayer)
	if myped[thePlayer] then
		if myLev[thePlayer] == 1 then
			setElementPosition(myped[thePlayer],math.random(284,299),-12,1001.515625)
		elseif myLev[thePlayer] == 2 then
			setElementPosition(myped[thePlayer],math.random(284,299),-8,1001.515625)
		elseif myLev[thePlayer] == 3 then
			setElementPosition(myped[thePlayer],math.random(284,299),-6,1001.515625)
		end
	end
end

addEvent("CheckPedAttacking",true)
addEventHandler("CheckPedAttacking",getRootElement(),function(Attacker,Weapon,BodyPart,RealPed)
	if inPracticeStation[Attacker] then
		if tonumber(BodyPart) == 9 then
			if myped[Attacker] == RealPed then
				if myLev[Attacker] == 1 then
					setElementPosition(myped[Attacker],math.random(284,299),-12,1001.515625)
				elseif myLev[Attacker] == 2 then
					setElementPosition(myped[Attacker],math.random(284,299),-8,1001.515625)
				elseif myLev[Attacker] == 3 then
					setElementPosition(myped[Attacker],math.random(284,299),-6,1001.515625)
				end
				myScore[Attacker] = myScore[Attacker] + 1
				
				triggerClientEvent("RefreshPracticeScore",Attacker,Attacker,myScore[Attacker])
				
				if myScore[Attacker] >= 50 then
					setElementPosition(Attacker,286.0888671875,-32.416015625,1001.515625)
					setElementDimension(Attacker,0)
					setElementInterior(Attacker,1)
					setElementRotation(Attacker,0,0,180)
					toggleControl(Attacker,"next_weapon",true) 
					toggleControl(Attacker,"previous_weapon",true) 
					setElementFrozen(Attacker,false)
					takeWeapon(Attacker,nowGun[Attacker]) --#Mohkam_Kari
					
					accSys:SetPlayerData(Attacker,"pSkill"..nowGun[Attacker].."",accSys:GetPlayerData(Attacker,"pSkill"..nowGun[Attacker].."")+myScore[Attacker])
					
					if accSys:GetPlayerData(Attacker,"pSkill"..nowGun[source].."") >= 1000 then
						accSys:SetPlayerData(Attacker,"pSkill"..nowGun[source].."",1000)
					end
					triggerClientEvent("HideScoreLabel",Attacker,Attacker,myScore[Attacker])
					setPedStat(source,allowedGuns[nowGun[Attacker]],accSys:GetPlayerData(Attacker,"pSkill"..nowGun[Attacker]..""))
					inPracticeStation[Attacker] = nil
					
					destroyElement(myped[Attacker])
					myped[Attacker] = nil
					nowDim[Attacker] = nil
					nowGun[Attacker] = nil
					if isTimer[myTimer[Attacker]] then
						killTimer(myTimer[Attacker])
						myTimer[Attacker] = nil
					end
					setElementData(Attacker,"tamrin",false)
					myScore[Attacker] = nil
					outputChatBox("#00ff00[Practice]:#FFFFFF Tamrin'e Shoma Be Payan Resid!",Attacker,255,255,255,true)
				end
			end
		end
	end
end)

addEventHandler ("onPlayerWeaponFire", root, function (weapon, endX, endY, endZ, hitElement, startX, startY, startZ)
	if inPracticeStation[source] then
		if nowGun[source] == getPedWeapon(source) and getPedTotalAmmo(source) <= 1 then
			setElementPosition(source,286.0888671875,-32.416015625,1001.515625)
			setElementDimension(source,0)
			setElementInterior(source,1)
			setElementRotation(source,0,0,180)
			
			toggleControl(source,"next_weapon",true) 
			toggleControl(source,"previous_weapon",true) 
			setElementFrozen(source,false)
			takeWeapon(source,nowGun[source]) --#Mohkam_Kari
			
			accSys:SetPlayerData(source,"pSkill"..nowGun[source].."",tonumber(accSys:GetPlayerData(source,"pSkill"..nowGun[source]..""))+tonumber(myScore[source]))
			
			if accSys:GetPlayerData(source,"pSkill"..nowGun[source].."") >= 1000 then
				accSys:SetPlayerData(source,"pSkill"..nowGun[source].."",1000)
			end
			
			destroyElement(myped[source])
			myped[source] = nil
			setPedStat(source,allowedGuns[nowGun[source]],accSys:GetPlayerData(source,"pSkill"..nowGun[source]..""))
			inPracticeStation[source] = nil
			nowDim[source] = nil
			nowGun[source] = nil
			killTimer(myTimer[source])
			myTimer[source] = nil
		
			triggerClientEvent("HideScores",source,source)
			myScore[source] = nil
			setElementData(source,"tamrin",false)
			
			outputChatBox("#00ff00[Practice]:#FFFFFF Tamrin'e Shoma Be Payan Resid!",source,255,255,255,true)
		end
	end
end)


----- create Gun -----
function sendPlayerMessage(Str,player)
	outputChatBox(tostring(Str),player,255,255,255,true)
end

addCommandHandler("mymats",function(thePlayer,cmd)
	local mymats = tonumber(accSys:GetPlayerData(thePlayer,"pMats"))
	sendPlayerMessage("#00ff00Material Haye Shoma: #FFFFFF"..mymats.." Geram",thePlayer)
end,false,false)





allowedWeapons = {
	[22] = {2,"Colt 45"}, [28] = {3,"UZI"}, [33] = {10,"Rifle"},
	[24] = {2,"Deagle",1}, [29] = {2,"MP5"}, 
	[25] = {4,"Shotgun"}, [32] = {3,"Tec-9"},
	[30] = {3,"AK-47"},
	[27] = {5,"Combat Shotgun",1}, [31] = {3,"M4"},
}


addCommandHandler("creategun",function(thePlayer,cmd,gunID,gunAmmo)
	if gunID and gunAmmo then
		local wid = math.floor(tonumber(gunID))
		local wammo = math.floor(tonumber(gunAmmo))
		if wid and wammo then
			if allowedWeapons[wid] then
				if wammo >= 1 then
					if isPedInVehicle( thePlayer ) and allowedWeapons[wid][3] == 1 then return outputChatBox("#ff0000Error!",thePlayer,255,255,255,true) end
					if tonumber(accSys:GetPlayerData(thePlayer,"pJail")) == 0 then
						local fac = tonumber(accSys:GetPlayerData(thePlayer,"pFaction"))
						if fac == 1 or fac == 2 or fac == 3 or fac == 4 then return outputChatBox ("#ff0000 Faction Shoma Dastresi Be Create Gun Nadarad !",thePlayer,255,255,255,true) end
						if getElementDimension(thePlayer) ~= 2 or getElementDimension(thePlayer) ~= 5 then
						if not getElementData(thePlayer,"tamrin") == true then
						if getElementDimension(thePlayer) == 2 or getElementDimension(thePlayer) == 5 then
							return
							
						end
						if not getElementData(thePlayer,"eventMember") then
							local reqMat = allowedWeapons[wid][1] * wammo
							local myMats = math.floor(tonumber(accSys:GetPlayerData(thePlayer,"pMats")))
							if myMats >= reqMat then
								accSys:SetPlayerData(thePlayer,"pMats",myMats - reqMat)
								sendPlayerMessage("#00ff00Shoma Aslahe "..allowedWeapons[wid][2].." Ba "..wammo.." Tir Sakhtid!",thePlayer)
								sendPlayerMessage("#FF0000- "..reqMat.." Material",thePlayer)
								giveWeapon(thePlayer,wid,wammo)
							else
								sendPlayerMessage("#fc3800[Error]:#FFFFFF Materiale Shoma Baraye Sakhtane In Aslahe Kafi Nist!",thePlayer)
							end
						else
							sendPlayerMessage("#fc3800[Error]:#FFFFFF Too Event Nemishe CreateGun Kard!",thePlayer)
						end
						else
							sendPlayerMessage("#fc3800[Error]:#FFFFFF Shoma Dar Shooting Range Hastid!",thePlayer)
						end
						else 
							sendPlayerMessage("#fc3800[Error]:#FFFFFF To Paintball Nemishe Creategun Kard!",thePlayer)
						end
					else
						sendPlayerMessage("#fc3800[Error]:#FFFFFF Dar Zendan Emkan CreateGun Nist!",thePlayer)
					end
					--else
						--sendPlayerMessage("#fc3800[Error]:#FFFFFF Dar Mashin Nemitavanid Creategun Konid!",thePlayer)
					--end
				else
					sendPlayerMessage("#fc3800[Error]:#FFFFFF Aslahe Ba In Meghdar Tir Nemishe Create Kard!",thePlayer)
				end
			else
				sendPlayerMessage("#fc3800[Error]:#FFFFFF ID'e Weapon Eshtebah Ast!",thePlayer)
			end
		else
			sendPlayerMessage("#cdcdcdSyntax: /creategun <WeaponID> <Ammo>",thePlayer)
		end
	else
		sendPlayerMessage("#cdcdcdSyntax: /creategun <WeaponID> <Ammo>",thePlayer)
	end
end,false,false)

sellreq = {}
seller = {}
selltimer = {}

addCommandHandler("sellmat",function(thePlayer,cmd,target,meghdar)
	if target and meghdar  then
		local taraf = miscSys:findPlayer(thePlayer,target)
		local meqdar = tonumber(meghdar)
		local qeymat = tonumber(meghdar)
		if meqdar and qeymat then
			if taraf then
				if getDistanceBetweenPoints3D(Vector3(getElementPosition(thePlayer)),Vector3(getElementPosition(taraf))) >= 5 then
					sendPlayerMessage("#fc3800[Error]:#FFFFFF In Player Doore!",thePlayer)
					return
				end
				if taraf == thePlayer then
					sendPlayerMessage("#fc3800[Error]:#FFFFFF Shoma Nemitoonid Be Khodetan Material Befrooshid!",thePlayer)
					return
				end
				if meqdar >= 1 then
						local mymats = math.floor(tonumber(accSys:GetPlayerData(thePlayer,"pMats")))
						if mymats >= meqdar then
							if not sellreq[taraf] and not seller[taraf] then
								if not seller[thePlayer] and not sellreq[thePlayer] then
									sellreq[taraf] = {thePlayer,meqdar,qeymat}
									seller[thePlayer] = {taraf,meqdar,qeymat}
									
									sendPlayerMessage("#00FF00[Done]:#FFFFFFDarkhaste Forooshe #00ff00"..meqdar.." Material#FFFFFF Be Gheymate #00ff00$"..qeymat.."#FFFFFF Baraye#00ff00 "..getPlayerName(taraf).."#FFFFFF Ersal Shod!",thePlayer)
									sendPlayerMessage("#00FF00[Material]:#FFFFFF Player #00ff00"..getPlayerName(thePlayer).."#FFFFFF Mikhad Be Shoma #00ff00"..meqdar.." Material#FFFFFF Be Gheymate #00ff00$"..qeymat.."#FFFFFF Befrooshe!",taraf)
									sendPlayerMessage("#00FF00[Material]:#FFFFFF Baraye Ghabool Kardane Darkhast:#00ff00 /amat#FFFFFF Baraye Rad Kardan: #ff0000/rmat",taraf)
									selltimer[thePlayer] = setTimer(function(thePlayer)
										if seller[thePlayer] then
											local taraf = seller[thePlayer][1]
											if taraf then
												sellreq[taraf] = nil
												seller[thePlayer] = nil
											end
										end
									end,15000,1,thePlayer)
								else
									sendPlayerMessage("#fc3800[Error]:#FFFFFF Shoma Yek Darkhaste Kharide Material Dari!",thePlayer)
								end
							else
								sendPlayerMessage("#fc3800[Error]:#FFFFFF In Player Yek Darkhaste Kharide Material Dare!",thePlayer)
							end
						else
							sendPlayerMessage("#fc3800[Error]:#FFFFFF Shoma Inghadr Material Nadarid!",thePlayer)
						end
				else
					sendPlayerMessage("#fc3800[Error]:#FFFFFF In Meghdar Material Ro Nemishe Forookht.",thePlayer)
				end
			end
		else
			sendPlayerMessage("#cdcdcdSyntax: /sellmat <PartofName/ID> <Meghdar>",thePlayer)
		end
	else
		sendPlayerMessage("#cdcdcdSyntax: /sellmat <PartofName/ID> <Meghdar>",thePlayer)
	end
end)

addEventHandler("onPlayerQuit",getRootElement(),function(qt)
	if seller[source] then
		local taraf = seller[source][1]
		seller[source] = nil
		sellreq[taraf] = nil
	end
	
	if sellreq[source] then
		local taraf = sellreq[source][1]
		sellreq[source] = nil
		seller[taraf] = nil
	end
end)

function acceptMaterial(thePlayer)
	if sellreq[thePlayer] then
		local forooshande = sellreq[thePlayer][1]
		local meghdar = tonumber(sellreq[thePlayer][2])
		local gheymat = tonumber(sellreq[thePlayer][3])
		if getPlayerMoney(thePlayer) >= gheymat then
			local tarafMats = tonumber(accSys:GetPlayerData(forooshande,"pMats"))
			local mymats = tonumber(accSys:GetPlayerData(thePlayer,"pMats"))
			if tarafMats >= meghdar then
				accSys:SetPlayerData(forooshande,"pMats",tarafMats - meghdar)
				accSys:SetPlayerData(thePlayer,"pMats",mymats + meghdar)
				
				takePlayerMoney(thePlayer,gheymat)
				givePlayerMoney(forooshande,gheymat)
				
				sendPlayerMessage("#00FF00[Material]:#FFFFFF Shoma Darkhaste Material ro Ghabool Kardi!",thePlayer)
				sendPlayerMessage("#00FF00+ "..meghdar.." Material",thePlayer)
				sendPlayerMessage("#FF0000- $"..gheymat.."",thePlayer)
				
				
				sendPlayerMessage("#00FF00[Material]:#FFFFFF Darkhaste Material Tavasote #00FF00"..getPlayerName(thePlayer).."#FFFFFF Accept Shod!",forooshande)
				sendPlayerMessage("#00FF00+ $"..gheymat.."",forooshande)
				sendPlayerMessage("#FF0000- "..meghdar.." Material",forooshande)
				
				seller[forooshande] = nl
				sellreq[thePlayer] = nil
				
			else
				sendPlayerMessage("#fc3800[Error]:#FFFFFF Forooshande In Meghdar Material Nadare ke!",thePlayer)
			end
		else
			sendPlayerMessage("#fc3800[Error]:#FFFFFF Shoma Poole Kafi Nadari!",thePlayer)
		end
	else
		sendPlayerMessage("#fc3800[Error]:#FFFFFF Shoma Darkhaste Material Nadarid!",thePlayer)
	end
end
addCommandHandler("amat",acceptMaterial)

function rejectMaterial(thePlayer)
	if sellreq[thePlayer] then
		local forooshande = sellreq[thePlayer][1]
		local meghdar = tonumber(sellreq[thePlayer][2])
		local gheymat = tonumber(sellreq[thePlayer][3])
		sendPlayerMessage("#00FF00[Material]:#FFFFFF Shoma Darkhaste Material ro #ff0000Rad#FFFFFF Kardi!",thePlayer)
		sendPlayerMessage("#00FF00[Material]:#FFFFFF Darkhaste Material Tavasote #ff0000"..getPlayerName(thePlayer).."#FFFFFF Reject Shod!",forooshande)
		seller[forooshande] = nl
		sellreq[thePlayer] = nil
	else
		sendPlayerMessage("#fc3800[Error]:#FFFFFF Shoma Darkhaste Material Nadarid!",thePlayer)
	end
end
addCommandHandler("rmat",rejectMaterial)


---- Drug System ----
--[[addCommandHandler("mydrugs",function(thePlayer,cmd)
	local mydrugs = tonumber(accSys:GetPlayerData(thePlayer,"pDrugs"))
	sendPlayerMessage("#00ff00Drug Haye Shoma: #FFFFFF"..mydrugs.." Geram",thePlayer)
end,false,false)]]


addCommandHandler("usedrug",
function(thePlayer, cmd, drug)
if getElementDimension(thePlayer) == 2 or getElementDimension(thePlayer) == 5 then
	outputChatBox("#ff0000Error!", thePlayer, 255, 255, 255, true)
	return
end
if isPedInVehicle( thePlayer ) then
	outputChatBox("#ff0000Nakhondam , Nadidam , Nashnidam !", thePlayer, 255, 255, 255, true)
	return
end
if getElementData(thePlayer,"eventMember") then
	outputChatBox("#ff0000Nakhondam , Nadidam , Nashnidam !", thePlayer, 255, 255, 255, true)
	return
end
if drug then
	local inDrug = getElementData(thePlayer, "inDrug")
	local drug = tonumber(drug)
	if not inDrug or inDrug == false then
		if drug then
			if drug > 0 then
				if tonumber(accSys:GetPlayerData(thePlayer, "pDrugs")) >= tonumber(drug) then
					local healthesh = getElementHealth ( thePlayer )
					local healthedrug = tonumber(drug)*5
					local finalhealth = tonumber(healthesh) + tonumber(healthedrug)
					setElementHealth(thePlayer, tonumber(finalhealth))
					drugesh = accSys:GetPlayerData(thePlayer, "pDrugs") - tonumber(drug)
					accSys:SetPlayerData(thePlayer, "pDrugs", tonumber(drugesh))
					setElementData(thePlayer, "inDrug", true)
					if tonumber(drug) > 20 then
						outputChatBox("#ffff00[Info]: #ffffffShoma Meqdare #ffff00"..drug.."#ffffff Geram Drug Zadi Va #ffff00"..healthedrug.."#ffffff Be Healthet Ezafe Shod!", thePlayer, 255, 255, 255, true)
						outputChatBox("#ffff00[Info]: #ffffffDoze Druget Kheyli Bala Bood Dari Tavahom Mibini!", thePlayer, 255, 255, 255, true)
						triggerClientEvent ( thePlayer, "shaderesh", thePlayer )
						setTimer ( function()
							triggerClientEvent ( thePlayer, "shaderesh", thePlayer )
							setElementData(thePlayer, "inDrug", false)
						end, 120000, 1 )
					else
						outputChatBox("#ffff00[Info]: #ffffffShoma Meqdare #ffff00"..drug.."#ffffff Geram Drug Zadi Va #ffff00"..healthedrug.."#ffffff Be Healthet Ezafe Shod!", thePlayer, 255, 255, 255, true)
						setTimer ( function()
							setElementData(thePlayer, "inDrug", false)
						end, 5000, 1 )
					end
				end
			else
				outputChatBox("#ffffff Aha Hale Da ", thePlayer, 255, 255, 255, true)
			end
		end
	else
		outputChatBox("#ff0000[Error]: Taze Drug Zadi Che Khabare?", thePlayer, 255, 255, 255, true)
	end
else
	outputChatBox("#ffff00SYNTAX: /usedrug [Meqdar]", thePlayer, 255, 255, 255, true)
end
end,false,false)


addCommandHandler("setdrug",
function ( thePlayer, command, target, meghdar )
if meghdar then
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 10 then
	local taraf = miscSys:findPlayer(thePlayer,target)
	if taraf then	
	local meghdar = tonumber(meghdar)
	local targetPlayer = getPlayerName ( taraf )
	accSys:SetPlayerData(taraf, "pDrugs", meghdar)
	outputChatBox("#00ff00[Done]: #ffffffShoma Druge #ffff00"..targetPlayer.."#ffffff Ra Be #ffff00"..meghdar.."#ffffff Geram Set Kardid!", thePlayer, 255, 255, 255, true)
	outputChatBox("#ffff00[Info]: #ffffffDruge Shoma Tavasot #ffff00"..getPlayerName(thePlayer).."#ffffff Be #ffff00"..meghdar.."#ffffff Geram Set Shod!", taraf, 255, 255, 255, true)
 else
 	outputChatBox("#ff0000[Error]: #ffffffMoteasefane Dastresi Be In CMD Baraye Shoma Maqdoor Nist!", thePlayer, 255, 255, 255, true)
 end
else
	outputChatBox("#ffff00SYNTAX: /setdrug [ID Or PartOfName] [Meqdar]", thePlayer, 255, 255, 255, true)
	end
end
end)

sellreqd = {}
sellerd = {}
selltimerd = {}

addCommandHandler("selldrug",function(thePlayer,cmd,target,meghdar)
	if target and meghdar  then
		local taraf = miscSys:findPlayer(thePlayer,target)
		local meqdar = tonumber(meghdar)
		local qeymat = tonumber(meghdar)
		if meqdar and qeymat then
			if taraf then
				if getDistanceBetweenPoints3D(Vector3(getElementPosition(thePlayer)),Vector3(getElementPosition(taraf))) >= 5 then
					sendPlayerMessage("#fc3800[Error]:#FFFFFF In Player Doore!",thePlayer)
					return
				end
				if taraf == thePlayer then
					sendPlayerMessage("#fc3800[Error]:#FFFFFF Shoma Nemitoonid Be Khodetan Drug Befrooshid!",thePlayer)
					return
				end
				if meqdar >= 1 then
						local mydrug = math.floor(tonumber(accSys:GetPlayerData(thePlayer,"pDrugs")))
						if mydrug >= meqdar then
							if not sellreqd[taraf] and not sellerd[taraf] then
								if not sellerd[thePlayer] and not sellreqd[thePlayer] then
									sellreqd[taraf] = {thePlayer,meqdar,qeymat}
									sellerd[thePlayer] = {taraf,meqdar,qeymat}
									
									sendPlayerMessage("#00FF00[Done]:#FFFFFFDarkhaste Forooshe #00ff00"..meqdar.." Drug#FFFFFF Be Gheymate #00ff00$"..qeymat.."#FFFFFF Baraye#00ff00 "..getPlayerName(taraf).."#FFFFFF Ersal Shod!",thePlayer)
									sendPlayerMessage("#00FF00[Drug]:#FFFFFF Player #00ff00"..getPlayerName(thePlayer).."#FFFFFF Mikhad Be Shoma #00ff00"..meqdar.." Drug#FFFFFF Be Gheymate #00ff00$"..qeymat.."#FFFFFF Befrooshe!",taraf)
									sendPlayerMessage("#00FF00[Drug]:#FFFFFF Baraye Ghabool Kardane Darkhast:#00ff00 /adrug#FFFFFF Baraye Rad Kardan: #ff0000/rdrug",taraf)
									selltimerd[thePlayer] = setTimer(function(thePlayer)
										if sellerd[thePlayer] then
											local taraf = sellerd[thePlayer][1]
											if taraf then
												sellreqd[taraf] = nil
												sellerd[thePlayer] = nil
											end
										end
									end,15000,1,thePlayer)
								else
									sendPlayerMessage("#fc3800[Error]:#FFFFFF Shoma Yek Darkhaste Kharide Drug Dari!",thePlayer)
								end
							else
								sendPlayerMessage("#fc3800[Error]:#FFFFFF In Player Yek Darkhaste Kharide Drug Dare!",thePlayer)
							end
						else
							sendPlayerMessage("#fc3800[Error]:#FFFFFF Shoma Inghadr Drug Nadarid!",thePlayer)
						end
				else
					sendPlayerMessage("#fc3800[Error]:#FFFFFF In Meghdar Drug Ro Nemishe Forookht.",thePlayer)
				end
			end
		else
			sendPlayerMessage("#cdcdcdSyntax: /selldrug <PartofName/ID> <Meghdar>",thePlayer)
		end
	else
		sendPlayerMessage("#cdcdcdSyntax: /selldrug <PartofName/ID> <Meghdar>",thePlayer)
	end
end)

addEventHandler("onPlayerQuit",getRootElement(),function(qt)
	if sellerd[source] then
		local taraf = sellerd[source][1]
		sellerd[source] = nil
		sellreqd[taraf] = nil
	end
	
	if sellreqd[source] then
		local taraf = sellreqd[source][1]
		sellreqd[source] = nil
		sellerd[taraf] = nil
	end
end)

function acceptDrug(thePlayer)
	if sellreqd[thePlayer] then
		local forooshande = sellreqd[thePlayer][1]
		local meghdar = tonumber(sellreqd[thePlayer][2])
		local gheymat = tonumber(sellreqd[thePlayer][3])
		if getPlayerMoney(thePlayer) >= gheymat then
			local tarafMats = tonumber(accSys:GetPlayerData(forooshande,"pDrugs"))
			local mydrug = tonumber(accSys:GetPlayerData(thePlayer,"pDrugs"))
			if tarafMats >= meghdar then
				accSys:SetPlayerData(forooshande,"pDrugs",tarafMats - meghdar)
				accSys:SetPlayerData(thePlayer,"pDrugs",mydrug + meghdar)
				
				takePlayerMoney(thePlayer,gheymat)
				givePlayerMoney(forooshande,gheymat)
				
				sendPlayerMessage("#00FF00[Drug]:#FFFFFF Shoma Darkhaste Drug ro Ghabool Kardi!",thePlayer)
				sendPlayerMessage("#00FF00+ "..meghdar.." Drug",thePlayer)
				sendPlayerMessage("#FF0000- $"..gheymat.."",thePlayer)
				
				
				sendPlayerMessage("#00FF00[Drug]:#FFFFFF Darkhaste Drug Tavasote #00FF00"..getPlayerName(thePlayer).."#FFFFFF Accept Shod!",forooshande)
				sendPlayerMessage("#00FF00+ $"..gheymat.."",forooshande)
				sendPlayerMessage("#FF0000- "..meghdar.." Drug",forooshande)
				
				sellerd[forooshande] = nl
				sellreqd[thePlayer] = nil
				
			else
				sendPlayerMessage("#fc3800[Error]:#FFFFFF Forooshande In Meghdar Drug Nadare ke!",thePlayer)
			end
		else
			sendPlayerMessage("#fc3800[Error]:#FFFFFF Shoma Poole Kafi Nadari!",thePlayer)
		end
	else
		sendPlayerMessage("#fc3800[Error]:#FFFFFF Shoma Darkhaste Drug Nadarid!",thePlayer)
	end
end
addCommandHandler("adrug",acceptDrug)

function rejectDrug(thePlayer)
	if sellreqd[thePlayer] then
		local forooshande = sellreqd[thePlayer][1]
		local meghdar = tonumber(sellreqd[thePlayer][2])
		local gheymat = tonumber(sellreqd[thePlayer][3])
		sendPlayerMessage("#00FF00[Drug]:#FFFFFF Shoma Darkhaste Drug ro #ff0000Rad#FFFFFF Kardi!",thePlayer)
		sendPlayerMessage("#00FF00[Drug]:#FFFFFF Darkhaste Drug Tavasote #ff0000"..getPlayerName(thePlayer).."#FFFFFF Reject Shod!",forooshande)
		sellerd[forooshande] = nl
		sellreqd[thePlayer] = nil
	else
		sendPlayerMessage("#fc3800[Error]:#FFFFFF Shoma Darkhaste Drug Nadarid!",thePlayer)
	end
end
addCommandHandler("rdrug",rejectDrug)