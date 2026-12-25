---------- Code By Thunderking ----------
---------- Thunderking Always Is Here ----------
------------------------------------------------------
local accSys = exports["[4L]Accounts"]
function SendMafia(Str)
	for index,allMafia in ipairs(getElementsByType("player")) do
		if getElementData(allMafia,"loggedIn") == true then
			local maf = tonumber(accSys:GetPlayerData(allMafia, "pMafia"))
			if maf >= 1 then
				outputChatBox(tostring(Str),allMafia,255,255,255,true)
			end
		end
	end
end

MahdodeMat1 = 0
MahdodeMat2 = 0
MahdodeMat3 = 0
MahdodeMat4 = 0

function SpawnBedeAirPlane ()
	local BadaneAir = createObject(14553, 105.5, 2460.5, 66, 10, 0, 270)
	moveObject(BadaneAir,3000,-305.5,2460.5,66,0,0,0,"InOutQuad")
	setTimer(function()
	local DakhelAir = createObject(14548, -301.77, 2460.5, 66.385, 10, 0, 270)
	local Sang = createObject(745, -292.9, 2457.9, 60.2, 0, 0, 0)
	local Sang2 = createObject(745, -280.9, 2456.9, 59.9, 0, 0, 0)
	local BlipAirPlane = createBlip(-305.5,2460.5,66,39)
	
	createExplosion(-314.55,2481.5,69.7,0)
	createExplosion(-306.30,2494.53,68.36,0)
	createExplosion(-312.9,2439.43,69.25,0)
	createExplosion(-305.9,2426.2,68.61,0)
	createExplosion(-305.5,2460.5,66,0)
	createExplosion(-301.77,2460.5,66.385,0)
	createExplosion(-332.4,2460.4,76.2,0)
	createExplosion(-314.7,2460.2,75,0)
	createExplosion(-281.1,2460.5,73.6,0)
	
	SendMafia("#FFFF00[AirPlane-Alarm-Alarm] #FFFFFFAirPlane Dar Nazdiki Air Khaki LV Soghot Kard!")
	
	local Mat1 = createObject(3630, -300, 2458.4, 65.5, 0, 3, 0)
	local Mat2 = createObject(3630, -300, 2461.9, 65.5, 0, 3, 0)
	local Mat3 = createObject(3630, -287, 2461.3, 65.1, 0, 3, 0)
	local Mat4 = createObject(3630, -286.9, 2458.3, 65.1, 0, 3, 0)
	
	addEventHandler("onElementClicked",root,function(button,state,player)
		if accSys:GetPlayerData(player,"pMafia") >= 1 then
		if source == Mat1 then
			if MahdodeMat1 == 50 then
				destroyElement(Mat1)
			else
				if accSys:GetPlayerData(player,"bMats") <= 20000 then	
					accSys:SetPlayerData(player,"kMats",tonumber(accSys:GetPlayerData(player,"kMats"))+1000)
					accSys:SetPlayerData(player,"bMats",tonumber(accSys:GetPlayerData(player,"bMats"))+1000)
					outputChatBox("#00ff00[Tavajoh]#ffffff: #ffffffShoma Ba #00ff00Movafaghiat #ffffff1000 #808080Material #ffffffAz In Baste Ra Bardashtid!",player,255,255,255,true)
					MahdodeMat1 = MahdodeMat1 + 1
				else
					outputChatBox("#ff0000[Tavajoh]#ffffff: Shoma Bishtar Az In #ff0000Nemitavanid #ffffffMaterial Haml Konid!",player,255,255,255,true)
				end
			end
		elseif source == Mat2 then
			if MahdodeMat2 == 50 then
				destroyElement(Mat2)
			else
				if accSys:GetPlayerData(player,"bMats") <= 20000 then	
					accSys:SetPlayerData(player,"kMats",tonumber(accSys:GetPlayerData(player,"kMats"))+1000)
					accSys:SetPlayerData(player,"bMats",tonumber(accSys:GetPlayerData(player,"bMats"))+1000)
					outputChatBox("#00ff00[Tavajoh]#ffffff: #ffffffShoma Ba #00ff00Movafaghiat #ffffff1000 #808080Material #ffffffAz In Baste Ra Bardashtid!",player,255,255,255,true)
					MahdodeMat2 = MahdodeMat2 + 1
				else
					outputChatBox("#ff0000[Tavajoh]#ffffff: Shoma Bishtar Az In #ff0000Nemitavanid #ffffffMaterial Haml Konid!",player,255,255,255,true)
				end
			end
		elseif source == Mat3 then
			if MahdodeMat3 == 50 then
				destroyElement(Mat3)
			else
				if accSys:GetPlayerData(player,"bMats") <= 20000 then	
					accSys:SetPlayerData(player,"kMats",tonumber(accSys:GetPlayerData(player,"kMats"))+1000)
					accSys:SetPlayerData(player,"bMats",tonumber(accSys:GetPlayerData(player,"bMats"))+1000)
					outputChatBox("#00ff00[Tavajoh]#ffffff: #ffffffShoma Ba #00ff00Movafaghiat #ffffff1000 #808080Material #ffffffAz In Baste Ra Bardashtid!",player,255,255,255,true)
					MahdodeMat3 = MahdodeMat3 + 1
				else
					outputChatBox("#ff0000[Tavajoh]#ffffff: Shoma Bishtar Az In #ff0000Nemitavanid #ffffffMaterial Haml Konid!",player,255,255,255,true)
				end
			end
		elseif source == Mat4 then
			if MahdodeMat4 == 50 then
				destroyElement(Mat4)
			else
				if accSys:GetPlayerData(player,"bMats") <= 20000 then	
					accSys:SetPlayerData(player,"kMats",tonumber(accSys:GetPlayerData(player,"kMats"))+1000)
					accSys:SetPlayerData(player,"bMats",tonumber(accSys:GetPlayerData(player,"bMats"))+1000)
					outputChatBox("#00ff00[Tavajoh]#ffffff: #ffffffShoma Ba #00ff00Movafaghiat #ffffff1000 #808080Material #ffffffAz In Baste Ra Bardashtid!",player,255,255,255,true)
					MahdodeMat4 = MahdodeMat4 + 1
				else
					outputChatBox("#ff0000[Tavajoh]#ffffff: Shoma Bishtar Az In #ff0000Nemitavanid #ffffffMaterial Haml Konid!",player,255,255,255,true)
				end
			end
		end
		end
		setTimer( function ()
			destroyElement(BadaneAir)
			destroyElement(DakhelAir)
			destroyElement(Sang)
			destroyElement(Sang2)
			destroyElement(Mat1)
			destroyElement(Mat2)
			destroyElement(Mat3)
			destroyElement(Mat4)
			destroyElement(BlipAirPlane)
			restartResource(getThisResource()) -- Reastart Resource
			SendMafia("#FFFF00[AirPlane-Alarm] #ffffffAirPlane Pak Shod!")
		end, 7100000, 1)
	end)
	end,3000,1)
end

addCommandHandler("spawnbedeairplane",function(thePlayer)
	if getPlayerName(thePlayer) == "Thunderking" then
		SpawnBedeAirPlane()
		outputChatBox("#ffff00[AirPlane-Alarm]: #ffffffSpawn Shod Honey!",thePlayer,255,255,255,true)
	end
end)

---------- Code By Thunderking ----------
---------- Thunderking Always Is Here ----------