---------- Code By Thunderking ----------
---------- Thunderking Always Is Here ----------
------------------------------------------------------
local accSys = exports["[4L]Accounts"]
function SendMafia(Str)
for index,allMafia in ipairs(getElementsByType("player")) do
if getElementData(allMafia,"loggedIn") == true then
local mafia = tonumber(accSys:GetPlayerData(allMafia, "pMafia"))
if mafia >= 1 then
outputChatBox(tostring(Str),allMafia,255,255,255,true)
end
end
end
end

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

fixtimer = {}

local bardair = createMarker(-1536.2,2366.3,44.7, 'cylinder', 4, 255, 255, 0, 0, thePlayer)
function FireEffect(thePlayer)
setTimer(function()
  local x, y, z = getElementPosition(thePlayer)
  setTimer(function()
   createExplosion(x, y+1, z, 0)
  end, 0.5, 1)
end, 0.5, 1)
end
local easing = "InOutQuad"
addEvent("onMaterialSpawn")
addEventHandler("onResourceStart", getResourceRootElement(), function(rs)
	setTimer(function ()
		triggerEvent("onMaterialSpawn", root)
	end, 1000, 0)
end)

MMat1 = 0
MMat2 = 0
MMat3 = 0
MMat4 = 0
MMat5 = 0
MMat6 = 0
MMat7 = 0
MMat8 = 0
MMat9 = 0

------------------------------------------------------
SpawnKeshtiLoc = {
	{-2303,2030,7.19}, -- Jazire SF
	{-2303,1880,7.19}, -- Jazire SF
	{-2303,1750,7.19}, -- Jazire SF
	{685,527,7.19}, -- Madan
	{2103,500,7.19}, -- 4Rah LV
	{2926,427,7.19}, -- Rosta 2 Biz
}
function SpawnBedeKeshti(thePlayer)
   --if accSys:GetPlayerData(thePlayer,"pAdmin") >= 13 then
        --if (thePlayer) then
			local ShansKeshti = math.random(1,5)
			--local xKeshti,yKeshti,zKeshti =	-2290, 2030, 7.19
			local xKeshti,yKeshti,zKeshti = SpawnKeshtiLoc[ShansKeshti][1],SpawnKeshtiLoc[ShansKeshti][2],SpawnKeshtiLoc[ShansKeshti][3]
			local KodomLoc = ShansKeshti
			triggerClientEvent("addBedeEtelaatKeshti",root,root,KodomLoc)
            local Keshti1 = createObject(10230, xKeshti,yKeshti,zKeshti, 0, 0, 0)
            local Keshti2 = createObject(10140, xKeshti+14.72, yKeshti-1.06, zKeshti+0.02, 0, 0, 0)
            local Keshti3 = createObject(10227, xKeshti+44.81, yKeshti-0.22, zKeshti+5.01, 0, 0, 0)
            local Keshti4 = createObject(10231, xKeshti-0.91, yKeshti-1.5, zKeshti+1.41, 0, 0, 0)
            local Keshti5 = createObject(10229, xKeshti-0.21, yKeshti-1.44, zKeshti-1.19, 0, 0, 0)
            local Keshti6 = createObject(10226, xKeshti+44.4, yKeshti+0.8, zKeshti-0.89, 0, 0, 0)
			local Lamp = createObject(8875, xKeshti-49.3, yKeshti-1.7, zKeshti+6.41, 0, 0, 180)
			local KBlip = createBlip (xKeshti,yKeshti,zKeshti,39) --Keshti Blip
			local x,y,z = xKeshti+47.16, yKeshti-0.2, zKeshti+4.19 --Position Dar
			local kgate = createObject(1965, x,y,z, 0, 0, 0) --Sakht Dar
			local hgate = createObject(1965, xKeshti+38.7,yKeshti+1.2,zKeshti+1.9, 0, 0, 180) --Sakht Dar
			
			local hackgate = createObject(1965, xKeshti+47.511,yKeshti+2.33,zKeshti-5.19, 0, 0, 0) --Sakht Dar
			local kmarker = createMarker(xKeshti+48, yKeshti+0.51, zKeshti+3.11, 'cylinder', 1.1, 100, 255, 255, 50, thePlayer)
			local minimarker = createMarker(xKeshti+45.14,yKeshti+2.58,zKeshti+3.11, 'cylinder', 1.1, 255, 255, 0, 50, thePlayer)
			local hackmarker = createMarker(xKeshti+48.64,yKeshti-2.97,zKeshti-4.34, 'cylinder', 1.1, 255, 0, 0, 50, thePlayer)
			local Rocket1 = createObject(3267, xKeshti+42.1, yKeshti+2.9, zKeshti+7.91, 0, 0, 45)
			local Rocket2 = createObject(3267, xKeshti+42.1, yKeshti-4.1, zKeshti+7.91, 0, 0, 135)
			setElementData(KBlip,"exclusiveBlip",true)
			-------------------C4 Dar Keshti--------------------
				addEventHandler("onMarkerHit",kmarker,function(hitElement,matchingDimension)
					exports["[4L]Notification"]:addNotification(hitElement, "Baraye Bomb Zadan Be Dar /c4 Bezanid!" , 'info')
				end)
				addCommandHandler("c4",function(thePlayer)
					if accSys:GetPlayerData(thePlayer,"pMafia") >= 1 then
						local x2, y2, z2 = getElementPosition(thePlayer)
						local x3, y3, z3 = getElementPosition(kmarker)
					if fixtimer[thePlayer] then
						exports["[4L]Notification"]:addNotification(thePlayer,"Lotfan Spam Nakonid!","error")
						return 
					end
					fixtimer[thePlayer] = setTimer(function(thePlayer)
						fixtimer[thePlayer] = nil
					end,2000,1,thePlayer)
					local dis = getDistanceBetweenPoints3D(x3, y3, z3, x2, y2, z2)
						if dis < 2 then
							if tonumber(accSys:GetPlayerData(thePlayer,"pMats")) >= 50000 then
								local BombObject = createObject(1252,x, y+0.6 ,z) -- Bomb Object
								accSys:SetPlayerData(thePlayer,"pMats",tonumber(accSys:GetPlayerData(thePlayer,"pMats"))-50000)
								destroyElement(kmarker) -- Pak Marker
								setPedAnimation(thePlayer, 'bomber', 'bom_plant') -- Anim
								local kmarkerred = createMarker(x3, y3, z3, 'cylinder', 1.1, 255, 40, 40, 50, thePlayer)
								setTimer( function ()
								setPedAnimation(thePlayer) -- Pak Anim
								for index,allplayers in ipairs(getElementsByType("player")) do
									triggerClientEvent('C4', root,allplayers)
								end
								end, 3000, 1)
								setTimer( function ()
								FireEffect(kgate)-- Terekidan Bomb
								FireEffect(Rocket1)-- Terekidan Bomb
								FireEffect(Rocket2)-- Terekidan Bomb
								destroyElement(kmarkerred) -- Pak MarkerGhermez
								end, 6000, 1)
								setTimer( function ()
								destroyElement(kgate) -- Pak Dar
								destroyElement(BombObject) --Pak Bomb
								--triggerClientEvent('startFireMinigun', root)
								SendMafia("#FFFF00[Keshti-Alarm] #FFFFFFBe Dare Keshti Material C4 Zade Shod!")
								end, 6300, 1)
							else 
								outputChatBox("#FFFF00[Keshti-Alarm] #ffffffShoma Bayad #ff000050000 Material#ffffff Dashte Bashid!",thePlayer,255,255,255,true)
							end
						else 
							outputChatBox("#FFFF00[Keshti-Alarm] #ffffffShoma Dar Makan C4 Nistid!",thePlayer,255,255,255,true)
						end	
					else 
						outputChatBox("#FF0000Shoma Ozv Mafia Nistid",thePlayer,255,255,255,true)
					end
				end)
----------------------Hack Dar----------------------
				addEventHandler( "onMarkerHit",minimarker,function(hitElement,matchingDimension)
					exports["[4L]Notification"]:addNotification(hitElement, "Baraye Hack Kardan Dar /hack Bezanid!" , 'info')
				end)

				addCommandHandler("hack",function(thePlayer,cmd)
					if fixtimer[thePlayer] then
						exports["[4L]Notification"]:addNotification(thePlayer,"Lotfan Spam Nakonid!","error")
						return 
					end
					fixtimer[thePlayer] = setTimer(function(thePlayer)
						fixtimer[thePlayer] = nil
					end,2000,1,thePlayer)
					local x2, y2, z2 = getElementPosition(thePlayer)
					local x3, y3, z3 = getElementPosition(minimarker)
					local dis = getDistanceBetweenPoints3D(x3, y3, z3, x2, y2, z2)
					if dis < 2 then
					outputChatBox("#FFFF00[Keshti-Alarm] #ffffffTa #ff00001 Daghighe#ffffff Digar Dar Hack Mishavand!",thePlayer,255,255,255,true)
					destroyElement(minimarker)
					setTimer( function ()
						--triggerClientEvent('stopFireMinigun', root)
						local x3,y3,z3 = getElementPosition(hgate)
						moveObject(hgate,2000,x3,y3,3,0,0,0,easing)
						SendMafia("#FFFF00[Keshti-Alarm] #FFFFFFDare Balaye Keshti Material Hack Shod!")
					end, 72000, 1)
					end
				end)
----------------------Hack Keshti----------------------
				addEventHandler("onMarkerHit",hackmarker,
				function(hitElement,matchingDimension)
					if (hitElement and getElementType(hitElement)) == "player" then
						triggerClientEvent ( hitElement, "BiadPanelHack", hitElement)
					else
						exports["[4L]Notification"]:addNotification(hitElement, "Error" , 'info')
					end
				end)
				addEvent("HackKon",true)
				addEventHandler("HackKon",root,function(thePlayer)
					if fixtimer[thePlayer] then
						exports["[4L]Notification"]:addNotification(thePlayer,"Lotfan Spam Nakonid!","error")
						return 
					end
					fixtimer[thePlayer] = setTimer(function(thePlayer)
						fixtimer[thePlayer] = nil
					end,2000,1,thePlayer)
					outputChatBox("#FFFF00[Keshti-Alarm] #ffffffTa #ff00001 Daghighe#ffffff Digar Dar Hack Mishavand!",thePlayer,255,255,255,true)
					destroyElement(hackmarker)	
					setTimer( function ()
					local x3,y3,z3 = getElementPosition(hackgate)
					moveObject(hackgate,2000,x3,y3,-1,0,0,0,easing) --Pos Baad Az Hack
					for index,allplayers in ipairs(getElementsByType("player")) do
						triggerClientEvent('HackDoor', root,allplayers)
					end
					SendMafia("#FFFF00[Keshti-Alarm] #FFFFFFDar Keshti Material Hack Shod!")
					SendMafia("#FFFF00[Keshti-Alarm] #FFFFFFFaghat #ff000030 Saniye#ffffff Vaght Darid Mat Bardarid!")
						local Mat1 = createObject(2973, xKeshti+20.47,yKeshti+0.45,zKeshti-6.26)
						local Mat2 = createObject(2973, xKeshti-13.25,yKeshti+0.098,zKeshti-6.26)
						local Mat3 = createObject(2991, xKeshti+12.12,yKeshti-3.211,zKeshti-5.56)
						local Mat4 = createObject(2991, xKeshti-13.253,yKeshti-4.902,zKeshti-5.56)
						local Mat5 = createObject(2991, xKeshti-13.253,yKeshti+5.098,zKeshti-5.56)
						local Mat6 = createObject(18260, xKeshti-0.92,yKeshti-2.02,zKeshti-4.76)
						local Mat7 = createObject(18260, xKeshti+5.57,yKeshti-7.24,zKeshti-4.76)
						local Mat8 = createObject(18260, xKeshti+25.48,yKeshti-5.48,zKeshti-4.76)
						local Mat9 = createObject(18260, xKeshti+8.17,yKeshti+4.62,zKeshti-4.76)
						
						addEventHandler("onElementClicked",root,function ( button, state, player )
							if accSys:GetPlayerData(player,"pMafia") >= 1 then
								if source == Mat1 then
									if MMat1 == 50 then
										destroyElement(Mat1)
									else
										if accSys:GetPlayerData(player,"bMats") <= 20000 then	
											accSys:SetPlayerData(player,"kMats",tonumber(accSys:GetPlayerData(player,"kMats"))+1250)
											accSys:SetPlayerData(player,"bMats",tonumber(accSys:GetPlayerData(player,"bMats"))+1250)
											outputChatBox("#00ff00[Tavajoh]#ffffff: #ffffffShoma Ba #00ff00Movafaghiat #ffffff1250 #808080Material #ffffffAz In Baste Ra Bardashtid!",player,255,255,255,true)
											MMat1 = MMat1+1
										else
											outputChatBox("#ff0000[Tavajoh]#ffffff: Shoma Bishtar Az In #ff0000Nemitavanid #ffffffMaterial Haml Konid!",player,255,255,255,true)
										end
									end
								end
								if source == Mat2 then
									if MMat2 == 50 then
										destroyElement(Mat2)
									else
										if accSys:GetPlayerData(player,"bMats") <= 20000 then	
											accSys:SetPlayerData(player,"kMats",tonumber(accSys:GetPlayerData(player,"kMats"))+1250)
											accSys:SetPlayerData(player,"bMats",tonumber(accSys:GetPlayerData(player,"bMats"))+1250)
											outputChatBox("#00ff00[Tavajoh]#ffffff: #ffffffShoma Ba #00ff00Movafaghiat #ffffff1250 #808080Material #ffffffAz In Baste Ra Bardashtid!",player,255,255,255,true)
											MMat2 = MMat2+1
										else
											outputChatBox("#ff0000[Tavajoh]#ffffff: Shoma Bishtar Az In #ff0000Nemitavanid #ffffffMaterial Haml Konid!",player,255,255,255,true)
										end
									end
								end	
								if source == Mat3 then
									if MMat3 == 50 then
										destroyElement(Mat3)
									else
										if accSys:GetPlayerData(player,"bMats") <= 20000 then	
											accSys:SetPlayerData(player,"kMats",tonumber(accSys:GetPlayerData(player,"kMats"))+1275)
											accSys:SetPlayerData(player,"bMats",tonumber(accSys:GetPlayerData(player,"bMats"))+1275)
											outputChatBox("#00ff00[Tavajoh]#ffffff: #ffffffShoma Ba #00ff00Movafaghiat #ffffff1275 #808080Material #ffffffAz In Baste Ra Bardashtid!",player,255,255,255,true)
											MMat3 = MMat3+1
										else
											outputChatBox("#ff0000[Tavajoh]#ffffff: Shoma Bishtar Az In #ff0000Nemitavanid #ffffffMaterial Haml Konid!",player,255,255,255,true)
										end
									end
								end	
								if source == Mat4 then
									if MMat4 == 50 then
										destroyElement(Mat4)
									else
										if accSys:GetPlayerData(player,"bMats") <= 20000 then	
											accSys:SetPlayerData(player,"kMats",tonumber(accSys:GetPlayerData(player,"kMats"))+1275)
											accSys:SetPlayerData(player,"bMats",tonumber(accSys:GetPlayerData(player,"bMats"))+1275)
											outputChatBox("#00ff00[Tavajoh]#ffffff: #ffffffShoma Ba #00ff00Movafaghiat #ffffff1275 #808080Material #ffffffAz In Baste Ra Bardashtid!",player,255,255,255,true)
											MMat4 = MMat4+1
										else
											outputChatBox("#ff0000[Tavajoh]#ffffff: Shoma Bishtar Az In #ff0000Nemitavanid #ffffffMaterial Haml Konid!",player,255,255,255,true)
										end
									end
								end
								if source == Mat5 then
									if MMat5 == 50 then
										destroyElement(Mat3)
									else
										if accSys:GetPlayerData(player,"bMats") <= 20000 then	
											accSys:SetPlayerData(player,"kMats",tonumber(accSys:GetPlayerData(player,"kMats"))+1275)
											accSys:SetPlayerData(player,"bMats",tonumber(accSys:GetPlayerData(player,"bMats"))+1275)
											outputChatBox("#00ff00[Tavajoh]#ffffff: #ffffffShoma Ba #00ff00Movafaghiat #ffffff1275 #808080Material #ffffffAz In Baste Ra Bardashtid!",player,255,255,255,true)
											MMat5 = MMat5+1
										else
											outputChatBox("#ff0000[Tavajoh]#ffffff: Shoma Bishtar Az In #ff0000Nemitavanid #ffffffMaterial Haml Konid!",player,255,255,255,true)
										end
									end
								end	
								if source == Mat6 then
									if MMat6 == 50 then
										destroyElement(Mat6)
									else
										if accSys:GetPlayerData(player,"bMats") <= 20000 then	
											accSys:SetPlayerData(player,"kMats",tonumber(accSys:GetPlayerData(player,"kMats"))+1000)
											accSys:SetPlayerData(player,"bMats",tonumber(accSys:GetPlayerData(player,"bMats"))+1000)
											outputChatBox("#00ff00[Tavajoh]#ffffff: #ffffffShoma Ba #00ff00Movafaghiat #ffffff1000 #808080Material #ffffffAz In Baste Ra Bardashtid!",player,255,255,255,true)
											MMat6 = MMat6+1
										else
											outputChatBox("#ff0000[Tavajoh]#ffffff: Shoma Bishtar Az In #ff0000Nemitavanid #ffffffMaterial Haml Konid!",player,255,255,255,true)
										end
									end
								end
								if source == Mat7 then
									if MMat7 == 50 then
										destroyElement(Mat7)
									else
										if accSys:GetPlayerData(player,"bMats") <= 20000 then	
											accSys:SetPlayerData(player,"kMats",tonumber(accSys:GetPlayerData(player,"kMats"))+1000)
											accSys:SetPlayerData(player,"bMats",tonumber(accSys:GetPlayerData(player,"bMats"))+1000)
											outputChatBox("#00ff00[Tavajoh]#ffffff: #ffffffShoma Ba #00ff00Movafaghiat #ffffff1000 #808080Material #ffffffAz In Baste Ra Bardashtid!",player,255,255,255,true)
											MMat7 = MMat7+1
										else
											outputChatBox("#ff0000[Tavajoh]#ffffff: Shoma Bishtar Az In #ff0000Nemitavanid #ffffffMaterial Haml Konid!",player,255,255,255,true)
										end
									end
								end	
								if source == Mat8 then
									if MMat8 == 50 then
										destroyElement(Mat8)
									else
										if accSys:GetPlayerData(player,"bMats") <= 20000 then	
											accSys:SetPlayerData(player,"kMats",tonumber(accSys:GetPlayerData(player,"kMats"))+1000)
											accSys:SetPlayerData(player,"bMats",tonumber(accSys:GetPlayerData(player,"bMats"))+1000)
											outputChatBox("#00ff00[Tavajoh]#ffffff: #ffffffShoma Ba #00ff00Movafaghiat #ffffff1000 #808080Material #ffffffAz In Baste Ra Bardashtid!",player,255,255,255,true)
											MMat8 = MMat8+1
										else
											outputChatBox("#ff0000[Tavajoh]#ffffff: Shoma Bishtar Az In #ff0000Nemitavanid #ffffffMaterial Haml Konid!",player,255,255,255,true)
										end
									end
								end	
								if source == Mat9 then
									if MMat9 == 50 then
										destroyElement(Mat9)
									else
										if accSys:GetPlayerData(player,"bMats") <= 20000 then	
											accSys:SetPlayerData(player,"kMats",tonumber(accSys:GetPlayerData(player,"kMats"))+1000)
											accSys:SetPlayerData(player,"bMats",tonumber(accSys:GetPlayerData(player,"bMats"))+1000)
											outputChatBox("#00ff00[Tavajoh]#ffffff: #ffffffShoma Ba #00ff00Movafaghiat #ffffff1000 #808080Material #ffffffAz In Baste Ra Bardashtid!",player,255,255,255,true)
											MMat9 = MMat9+1
										else
											outputChatBox("#ff0000[Tavajoh]#ffffff: Shoma Bishtar Az In #ff0000Nemitavanid #ffffffMaterial Haml Konid!",player,255,255,255,true)
										end
									end
								end	
							end
						end)
					end, 72000, 1)
				end)
---------------------------------------------------------------------------------------------
			if (Keshti1) and (Keshti2) and (Keshti3) and (Keshti4) and (Keshti5) and (Keshti6) and (KBlip) and (easing) and (Rocket1) and (Rocket2) and (Lamp) then
				outputChatBox("#FFFF00[Keshti-Alarm] #FFFFFFKeshti Material Ba Movafaghiat Create Shod.",thePlayer,255,255,255,true)
				SendMafia("#FFFF00[Keshti-Alarm] #FFFFFFKeshti Hamele Material Spawn Shod!")
			setTimer( function ()
			destroyElement(Keshti1)
			destroyElement(Keshti2)
			destroyElement(Keshti3)
			destroyElement(Keshti4)
			destroyElement(Keshti5)
			destroyElement(Keshti6)
			destroyElement(Rocket1)
			destroyElement(Rocket2)
			destroyElement(Lamp)
			destroyElement(KBlip)
			destroyElement(kmarker)
			destroyElement(kgate)
			destroyElement(minimarker)
			destroyElement(hackmarker)
			restartResource(getThisResource()) -- Reastart Resource
			SendMafia("#FFFF00[Keshti-Alarm] #ffffffKeshti Material Pak Shod!")
			end, 7100000, 1)
		--else
			--outputChatBox("#FFFF00[Keshti-Alarm] #FFFFFFKeshti Material Ba Movafaghiat Create Nashod!",thePlayer,255,255,255,true)
		--end
	--else
		--outputChatBox("#FFFF00[Keshti-Alarm] #FF0000Shoma Dastresi Create Keshti Ra Nadarid!",thePlayer,255,255,255,true)
	--end
end
end
addCommandHandler("spawnbedekeshti",function(thePlayer)
	if getPlayerName(thePlayer) == "Thunderking" then
		SpawnBedeKeshti()
		outputChatBox("#ffff00[Keshti-Alarm]: #ffffffSpawn Shod Honey!",thePlayer,255,255,255,true)
	end
end)
local SpawnSaat20 = 20
addEventHandler("onMaterialSpawn", root, function ()
	if tonumber(getRealTime().hour) ~= tonumber(SpawnSaat20) then
		SpawnSaat20 = getRealTime().hour
		if SpawnSaat20 == 20 then
			SpawnBedeKeshti()
		end
	end
end)

-----------------------Air Drop-----------------------
SpawnAirDrop = {
	{2369.880859375,-650.3720703125,127.59066772461}, --Kolbe Sina Zipo
	{2634.92578125,-378.537109375,59.215076446533}, --Mosalas Bermoda
	{1071.1630859375,-325.271484375,73.9921875}, --Hilltop Farm
	{-12.4228515625,-354.8857421875,5.2707276344299}, --Karkhone Mantaghe 0
	{-1516.044921875,-401.6640625,6.8810257911682}, --AirPort SF
	{-1523.6328125,2830.0791015625,96.889587402344}, --Koh Master
	{-1532.7275390625,2367.71484375,45.99406814575}, --Serah
	{-736.0810546875,2060.57421875,60.224514007568}, --Sad
	{678.291015625,894.1767578125,-40.247940063477}, --Madan
	{1078.6435546875,271.982421875,26.349727630615}, --NMD Vala
}

MatAir = 0

function SpawnBedeAirDrop()
	local ShansAirDrop = math.random(1,10)
	local XAir,YAir,ZAir = SpawnAirDrop[ShansAirDrop][1],SpawnAirDrop[ShansAirDrop][2],SpawnAirDrop[ShansAirDrop][3]
	local ARBlip = createBlip (XAir,YAir,ZAir,39)--AirDrop Blip
	setElementData(ARBlip,"exclusiveBlip",true)
	SendMafia("#FF0000[AirDrop-Alarm] #FFFFFFAirDrop Ta #ff00005 Daghighe #ffffffDigar Dar Makan Moshakhas Shode Spawn Khahad Shod!")
	setTimer( function ()
		local khodeair = createObject(2903,XAir,YAir,ZAir+100)
		x,y,z = getElementPosition(khodeair)
		triggerClientEvent("NoorAirDrop",root,root,x,y,z)
		SendMafia("#FF0000[AirDrop-Alarm] #FFFFFFAirDrop Spawn Shod!")
		setTimer( function ()
		moveObject(khodeair,2000,XAir,YAir,ZAir+2,0,0,0,easing)
		end, 3600, 1)
		addEventHandler("onElementClicked",getRootElement(),function ( button, state, player )
			if accSys:GetPlayerData(player,"pMafia") >= 1 then
				if source == khodeair then
					if isPedInVehicle(player) then
					else
						local x,y,z = getElementPosition(player)
						local dis = getDistanceBetweenPoints3D(XAir,YAir,ZAir,x,y,z)
						if dis <= 5 then
							if MatAir == 50 then
								destroyElement(khodeair)
								destroyElement(khodenoor)
								destroyElement(ARBlip)
							else
								if accSys:GetPlayerData(player,"bMats") <= 20000 then	
									accSys:SetPlayerData(player,"kMats",tonumber(accSys:GetPlayerData(player,"kMats"))+1250)
									accSys:SetPlayerData(player,"bMats",tonumber(accSys:GetPlayerData(player,"bMats"))+1250)
									outputChatBox("#00ff00[Tavajoh]#ffffff: #ffffffShoma Ba #00ff00Movafaghiat #ffffff1250 #808080Material #ffffffAz In Baste Ra Bardashtid!",player,255,255,255,true)
									MatAir = MatAir+1
								else
									outputChatBox("#ff0000[Tavajoh]#ffffff: Shoma Bishtar Az In #ff0000Nemitavanid #ffffffMaterial Haml Konid!",player,255,255,255,true)
								end
							end
						end
					end
				end
			end
		end)
	end, 300000, 1)
end
addCommandHandler("spawnbedeairdrop",function(thePlayer)
	if getPlayerName(thePlayer) == "Thunderking" then
		SpawnBedeAirDrop()
		outputChatBox("#ff0000[AirDrop-Alarm]: #ffffffSpawn Shod Honey!",thePlayer,255,255,255,true)
	end
end)

local SpawnSaat19 = 19

addEventHandler("onMaterialSpawn", root, function ()
	if tonumber(getRealTime().hour) ~= tonumber(SpawnSaat19) then
		SpawnSaat19 = getRealTime().hour
		if SpawnSaat19 == 19 then
			SpawnBedeAirDrop()
		end
	end
end)

local SpawnSaat22 = 22

addEventHandler("onMaterialSpawn", root, function ()
	if tonumber(getRealTime().hour) ~= tonumber(SpawnSaat22) then
		SpawnSaat22 = getRealTime().hour
		if SpawnSaat22 == 22 then
			SpawnBedeAirDrop()
		end
	end
end)

------------------Bardashtan Mat---------------------
--[[function KeshtiGangMats( button, state, player )
	if accSys:GetPlayerData(player,"pMafia") >= 1 then
		if getElementModel(source) ==  2973 then
			if accSys:GetPlayerData(player,"bMats") <= 20000 then	
				accSys:SetPlayerData(player,"kMats",tonumber(accSys:GetPlayerData(player,"kMats"))+1250)
				accSys:SetPlayerData(player,"bMats",tonumber(accSys:GetPlayerData(player,"bMats"))+1250)
				outputChatBox("#00ff00[Tavajoh]#ffffff: #ffffffShoma Ba #00ff00Movafaghiat #ffffff1250 #808080Material #ffffffAz In Baste Ra Bardashtid!",player,255,255,255,true)
			else
				outputChatBox("#ff0000[Tavajoh]#ffffff: Shoma Bishtar Az In #ff0000Nemitavanid #ffffffMaterial Haml Konid!",player,255,255,255,true)
			end
		end	
		--AirDropObject--	
		if getElementModel(source) ==  2903 then
			if accSys:GetPlayerData(player,"bMats") <= 20000 then
				accSys:SetPlayerData(player,"kMats",tonumber(accSys:GetPlayerData(player,"kMats"))+1500)
				accSys:SetPlayerData(player,"bMats",tonumber(accSys:GetPlayerData(player,"bMats"))+1500)
				outputChatBox("#00ff00[Tavajoh]#ffffff: #ffffffShoma Ba #00ff00Movafaghiat #ffffff1500 #808080Material #ffffffAz In Baste Ra Bardashtid!",player,255,255,255,true)
			else
				outputChatBox("#ff0000[Tavajoh]#ffffff: Shoma Bishtar Az In #ff0000Nemitavanid #ffffffMaterial Haml Konid!",player,255,255,255,true)
			end
		end	
			
		if getElementModel(source) ==  2991 then
			if accSys:GetPlayerData(player,"bMats") <= 20000 then
				accSys:SetPlayerData(player,"kMats",tonumber(accSys:GetPlayerData(player,"kMats"))+1275)
				accSys:SetPlayerData(player,"bMats",tonumber(accSys:GetPlayerData(player,"bMats"))+1275)
				outputChatBox("#00ff00[Tavajoh]#ffffff: #ffffffShoma Ba #00ff00Movafaghiat #ffffff1275 #808080Material #ffffffAz In Baste Ra Bardashtid!",player,255,255,255,true)
			else
				outputChatBox("#ff0000[Tavajoh]#ffffff: Shoma Bishtar Az In #ff0000Nemitavanid #ffffffMaterial Haml Konid!",player,255,255,255,true)
			end
		end
			
		if getElementModel(source) ==  18260 then
			if accSys:GetPlayerData(player,"bMats") <= 20000 then
				accSys:SetPlayerData(player,"kMats",tonumber(accSys:GetPlayerData(player,"kMats"))+1800)
				accSys:SetPlayerData(player,"bMats",tonumber(accSys:GetPlayerData(player,"bMats"))+1800)
				outputChatBox("#00ff00[Tavajoh]#ffffff: #ffffffShoma Ba #00ff00Movafaghiat #ffffff1800 #808080Material #ffffffAz In Baste Ra Bardashtid!",player,255,255,255,true)
			else
				outputChatBox("#ff0000[Tavajoh]#ffffff: Shoma Bishtar Az In #ff0000Nemitavanid #ffffffMaterial Haml Konid!",player,255,255,255,true)
			end
		end
	end
end
addEventHandler( "onElementClicked", root, KeshtiGangMats )]]
-----------------------Drop Mat-----------------------

local MatDroped = {}
MatDr = 0

function DropMat( button, player )
	if accSys:GetPlayerData(source,"kMats") >= 1 then
		if accSys:GetPlayerData(source,"pMafia") >= 1 then
			local kmat = tonumber(accSys:GetPlayerData(source,"kMats"))
			local bmat = tonumber(accSys:GetPlayerData(source,"bMats"))
			x2, y2, z2 = getElementPosition(source)
			MatDr = MatDr + 1
			MatDroped[MatDr] = {createPickup(x2,y2,z2,3,1279,0),kmat,bmat,x2,y2,z2}
			accSys:SetPlayerData(source,"kMats", kmat - kmat)
			accSys:SetPlayerData(source,"bMats", bmat - bmat)
		
			addEventHandler("onPickupHit",getRootElement(),function( thePlayer )
				for i = 1,#MatDroped do
					if source == MatDroped[i][1] then
						if accSys:GetPlayerData(thePlayer,"pMafia") >= 1 then
							if accSys:GetPlayerData(thePlayer,"bMats") <= 20000 then
								if getElementData(thePlayer,"inDie") == false then
									kmat = MatDroped[i][2]
									bmat = MatDroped[i][3]
									accSys:SetPlayerData(thePlayer,"kMats",tonumber(accSys:GetPlayerData(thePlayer,"kMats"))+kmat)
									accSys:SetPlayerData(thePlayer,"bMats",tonumber(accSys:GetPlayerData(thePlayer,"bMats"))+bmat)
									outputChatBox("#00ff00[Tavajoh] #ffffffShoma "..kmat.." #808080Material #ffffffMovaghat Az Roye Zamin Bardashtid!",thePlayer,255,255,255,true)
									destroyElement(MatDroped[i][1])
								end
							else
								outputChatBox("#ff0000[Tavajoh]#ffffff: Shoma Bishtar Az In #ff0000Nemitavanid #ffffffMaterial Haml Konid!",thePlayer,255,255,255,true)
							end
						else
							outputChatBox("#ff0000[Tavajoh] Shoma Ozv Mafia Nistid!",thePlayer,255,255,255,true)
						end
					end
				end
			end)
		end
	end
end
addEventHandler( "onPlayerWasted", root, DropMat )
addEventHandler( "onPlayerQuit", root, DropMat )
-----------------------Put Mat------------------------

addCommandHandler("putmat",function(thePlayer)
	local MafiaID = accSys:GetPlayerData(thePlayer,"pMafia")
	if MafiaID >= 1 then
		if getElementDimension(thePlayer) == getMafiaData(MafiaID,"mHQID") then
			triggerClientEvent(thePlayer,"BiadPanelPutMat",thePlayer)
		else
			outputChatBox("#ff0000[Tavajoh] Shoma Bayad Dar HQ Mafia Khod Bashid!",thePlayer,255,255,255,true)
		end
	else
		outputChatBox("#ff0000[Tavajoh] Shoma Ozv Mafia Nistid!",thePlayer,255,255,255,true)
	end
end)


function PutKon( thePlayer )
	if accSys:GetPlayerData(thePlayer,"pMafia") >= 1 then
		local mafia = tonumber(accSys:GetPlayerData(thePlayer, "pMafia"))
		local kmat = tonumber(accSys:GetPlayerData(thePlayer,"kMats"))
		local bmat = tonumber(accSys:GetPlayerData(thePlayer,"bMats"))
		local hqAmount = tonumber(getMafiaData(mafia,"mMats"))
		setMafiaData(mafia,"mMats",hqAmount + kmat)
		accSys:SetPlayerData(thePlayer,"kMats",kmat - kmat)
		accSys:SetPlayerData(thePlayer,"bMats",bmat - bmat)
		outputChatBox("#FF0000[Mafia]:#FFFFFF Shoma #FF0000"..kmat.." Material #FFFFFFDar HQ Gozashtid!",thePlayer,255,255,255,true)
	else
		outputChatBox("#ff0000[Tavajoh] Shoma Ozv Mafia Nistid!",thePlayer,255,255,255,true)
	end
end
addEvent("PutKon",true)
addEventHandler("PutKon", root, PutKon)

addCommandHandler("mymmats",function(thePlayer,cmd)
	local mymmats = tonumber(accSys:GetPlayerData(thePlayer,"kMats"))
	outputChatBox("#00ff00Material Haye Movaghat Shoma: #FFFFFF"..mymmats.." Geram",thePlayer,255,255,255,true)
end,false,false)

------------------------------------------------------

---------- Code By Thunderking ----------
---------- Thunderking Always Is Here ----------