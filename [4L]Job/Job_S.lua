local accSys = exports["[4L]Accounts"]

local JobPlayer = {}
local MarkerJob = {}
local PedJob = {}
local BlipJob = {}
----- Jobs -----
local pJobYaqigari = {}
local pJobMineri = {}
local pJobOil = {}
local pJobRaffin = {}
----- Jobs -----

------------------------------------------------------------ JobInv ------------------------------------------------------------

JobTimerFix = {}
addCommandHandler("jobinv",function(thePlayer)
	if JobTimerFix[thePlayer] then
		return 
	end	
	JobTimerFix[thePlayer] = setTimer(function(thePlayer)
		JobTimerFix[thePlayer] = nil
	end,3000,1,thePlayer)
	triggerClientEvent("PanelJobInv",thePlayer,thePlayer,pJobYaqigari[thePlayer],pJobMineri[thePlayer],pJobOil[thePlayer],pJobRaffin[thePlayer])
end)

------------------------------------------------------------ JobInv ------------------------------------------------------------

function Jobs()
	-------------------- Yaqigari --------------------
	MarkerJob[1] = createMarker(2505.3,-2640.4,12.85,"cylinder",1.1,255,255,0,50)
	PedJob[1] = createPed(5,2503.75,-2640.4,13.85,270)
	addEventHandler("onMarkerHit",MarkerJob[1],function(hitElement)
		if hitElement then
			bindKey(hitElement,"E","down",StartJobYaqi)
			exports["[4L]Notification"]:addNotification(hitElement,"Baraye Start Job Az Dokme [E] Estefade Konid","info")
		end
	end)
	addEventHandler("onMarkerLeave",MarkerJob[1],function(hitElement)
		if hitElement then
			unbindKey(hitElement,"E","down",StartJobYaqi)
		end
	end)
	-------------------- Yaqigari --------------------
	-------------------- Mineri --------------------
	MarkerJob[2] = createMarker(820,857,11,"cylinder",1.1,255,255,0,50)
	PedJob[2] = createPed(27,819.75,858,12,200)
	addEventHandler("onMarkerHit",MarkerJob[2],function(hitElement)
		if hitElement then
			bindKey(hitElement,"E","down",StartJobMineri)
			exports["[4L]Notification"]:addNotification(hitElement,"Baraye Start Job Az Dokme [E] Estefade Konid","info")
		end
	end)
	addEventHandler("onMarkerLeave",MarkerJob[2],function(hitElement)
		if hitElement then
			unbindKey(hitElement,"E","down",StartJobMineri)
		end
	end)
	-------------------- Mineri --------------------
	-------------------- Raffin --------------------
	MarkerJob[3] = createMarker(-1017.2,-696.9,31,"cylinder",1.1,255,255,0,50)
	PedJob[3] = createPed(202,-1017.2,-697.9,32,0)
	addEventHandler("onMarkerHit",MarkerJob[3],function(hitElement)
		if hitElement then
			bindKey(hitElement,"E","down",StartJobRaffin)
			exports["[4L]Notification"]:addNotification(hitElement,"Baraye Start Job Az Dokme [E] Estefade Konid","info")
		end
	end)
	addEventHandler("onMarkerLeave",MarkerJob[3],function(hitElement)
		if hitElement then
			unbindKey(hitElement,"E","down",StartJobRaffin)
		end
	end)
	-------------------- Raffin --------------------
	
	for i=1,#MarkerJob do
		BlipJob[i] = createBlipAttachedTo(MarkerJob[i],60,2,255,0,0,255,0,99999.0,root)
		setBlipVisibleDistance(BlipJob[i],200)
	end
	for i=1,#PedJob do
		setElementFrozen(PedJob[i],true)
		setElementData(PedJob[i],"PedGM",true)
		setTimer(function()
			setPedAnimation(PedJob[i],'DEALER','DEALER_IDLE',-1,false,false,false,true)
		end,1000,1)
	end
end
Jobs()

addEventHandler("onPlayerLoggedIn",getRootElement(),function()
    JobPlayer[source] = tonumber(accSys:GetPlayerData(source,"pJob"))
    pJobYaqigari[source] = tonumber(accSys:GetPlayerData(source,"pJobYaqigari"))
    pJobMineri[source] = tonumber(accSys:GetPlayerData(source,"pJobMineri"))
    pJobRaffin[source] = tonumber(accSys:GetPlayerData(source,"pJobRaffin"))
    pJobOil[source] = tonumber(accSys:GetPlayerData(source,"pJobOil"))
end)

addEventHandler("onResourceStart",getRootElement(),function()
    for index,allpl in ipairs(getElementsByType("player")) do
        if getElementData(allpl,"loggedIn") == true then    
            JobPlayer[allpl] = tonumber(accSys:GetPlayerData(allpl,"pJob"))
            pJobYaqigari[allpl] = tonumber(accSys:GetPlayerData(allpl,"pJobYaqigari"))
            pJobMineri[allpl] = tonumber(accSys:GetPlayerData(allpl,"pJobMineri"))
            pJobOil[allpl] = tonumber(accSys:GetPlayerData(allpl,"pJobOil"))
            pJobRaffin[allpl] = tonumber(accSys:GetPlayerData(allpl,"pJobRaffin"))
        end
    end
end)

-------------------------------------------------------- Yaqigari --------------------------------------------------------

local VehJobYaqi = {}
local LocJobYaqi = {
	{2800,-252,9.65},
    {2741.35,-222.9,28.2},
    {2817,-1880,10.2},
    {1994.4,-1939.4,12.55},
    {1213.5,-1341.2,12.55},
}
local MarkerLocJobYaqi = {}
local BlipLocJobYaqi = {}
local ObjectLocJobYaqi = {}
local SellMarkerJobYaqi = {}
SellMarkerJobYaqi[1] = createMarker(2519.7,-2640.2,12.6,"cylinder",3,255,0,0,25)

function StartJobYaqi(thePlayer)
    if JobPlayer[thePlayer] == 1 then
		unbindKey(thePlayer,"E","down",StartJobYaqi)
        setElementData(thePlayer,"inJobYaqigari",true)
		setElementModel(thePlayer,5)
		takePlayerMoney(thePlayer,500000)
		takeAllWeapons(thePlayer)
        VehJobYaqi[thePlayer] = createVehicle(554,2475,-(math.random(2600,2610)),13.65,0,0,270)
        warpPedIntoVehicle(thePlayer,VehJobYaqi[thePlayer])
		setVehicleDamageProof(VehJobYaqi[thePlayer],true)
		setElementData(VehJobYaqi[thePlayer],"VehJob",true)
		triggerClientEvent("JobYaqiStarted",thePlayer,thePlayer,thePlayer)
        ShansLoc = math.random(1,5)
        MarkerLocJobYaqi[thePlayer] = createMarker(LocJobYaqi[ShansLoc][1],LocJobYaqi[ShansLoc][2],LocJobYaqi[ShansLoc][3],"cylinder",2,0,255,0,0)
        ObjectLocJobYaqi[thePlayer] = createObject(1568,LocJobYaqi[ShansLoc][1],LocJobYaqi[ShansLoc][2],LocJobYaqi[ShansLoc][3])
		setElementFrozen(ObjectLocJobYaqi[thePlayer],true)
        BlipLocJobYaqi[thePlayer] = createBlipAttachedTo(MarkerLocJobYaqi[thePlayer],0,2,0,255,0,255,0,99999.0,thePlayer)
		OwnerMarker = thePlayer
        addEventHandler("onMarkerHit",getRootElement(),function(hitElement)
			if source == MarkerLocJobYaqi[OwnerMarker] then
				if hitElement then
					if not isPedInVehicle(hitElement) then
						bindKey(hitElement,"E","down",BardashtLamp)
						exports["[4L]Notification"]:addNotification(hitElement,"Baraye Bardasht Lamp Az Dokme [E] Estefade Konid","info")
					end
				end
            end
        end)
		addEventHandler("onMarkerLeave",getRootElement(),function(hitElement)
			if source == MarkerLocJobYaqi[OwnerMarker] then
				if hitElement then
					if not isPedInVehicle(hitElement) then
						unbindKey(hitElement,"E","down",BardashtLamp)
					end
				end
            end
        end)
    elseif JobPlayer[thePlayer] == 0 then
        JobPlayer[thePlayer] = 1
        exports["[4L]Notification"]:addNotification(thePlayer,"Shoma Vared Job Yaqigari Shodid, Mojadad [E] Ra Bezanid","success")
    elseif JobPlayer[thePlayer] >= 2 then
        exports["[4L]Notification"]:addNotification(thePlayer,"Shoma Dar Job Digari Hastid, Az /estefa Estefade Konid","error")
    end
end

function BardashtLamp(thePlayer)
	unbindKey(thePlayer,"E","down",BardashtLamp)
	triggerClientEvent("BeMarkerResid",thePlayer,thePlayer,thePlayer)
	destroyElement(MarkerLocJobYaqi[thePlayer])
	destroyElement(ObjectLocJobYaqi[thePlayer])
	destroyElement(BlipLocJobYaqi[thePlayer])
	pJobYaqigari[thePlayer] = pJobYaqigari[thePlayer] + 1
	ShansLoc = math.random(1,5)
	MarkerLocJobYaqi[thePlayer] = createMarker(LocJobYaqi[ShansLoc][1],LocJobYaqi[ShansLoc][2],LocJobYaqi[ShansLoc][3],"cylinder",2,0,255,0,0)
	ObjectLocJobYaqi[thePlayer] = createObject(1568,LocJobYaqi[ShansLoc][1],LocJobYaqi[ShansLoc][2],LocJobYaqi[ShansLoc][3])
	setElementFrozen(ObjectLocJobYaqi[thePlayer],true)
	BlipLocJobYaqi[thePlayer] = createBlipAttachedTo(MarkerLocJobYaqi[thePlayer],0,2,0,255,0,255,0,99999.0,thePlayer)
end

addEventHandler("onMarkerHit",getRootElement(),function(hitElement)
	if source == SellMarkerJobYaqi[1] then
		if pJobYaqigari[hitElement] ~= nil and pJobYaqigari[hitElement] >= 1 then
			bindKey(hitElement,"E","down",ForoosheLamp)
			exports["[4L]Notification"]:addNotification(hitElement,"Baraye Forooshe Lamp Az Dokme [E] Estefade Konid","info")
		else
			exports["[4L]Notification"]:addNotification(hitElement,"Shoma Lampi Baraye Foroosh Nadarid","error")
		end
	end
end)
addEventHandler("onMarkerLeave",getRootElement(),function(hitElement)
	if source == SellMarkerJobYaqi[1] then
		if bindKey(hitElement,"E","down",ForoosheLamp) == true then
			unbindKey(hitElement,"E","down",ForoosheLamp)
		end
	end
end)

function ForoosheLamp(thePlayer)
	if pJobYaqigari[thePlayer] >= 1 then
		unbindKey(thePlayer,"E","down",ForoosheLamp)
		Money = math.random(5000,8000)
		givePlayerMoney(thePlayer,pJobYaqigari[thePlayer]*Money)
		exports["[4L]Notification"]:addNotification(thePlayer,"Shoma Lamp Haye Khod Ra Forokhtid "..pJobYaqigari[thePlayer]*Money.."$ Gereftid","success")
		pJobYaqigari[thePlayer] = 0
	else
		exports["[4L]Notification"]:addNotification(thePlayer,"Shoma Lamp Nadarid!","error")
	end
end

addEvent("JobYaqiFinished",true)
addEventHandler("JobYaqiFinished",getRootElement(),function()
	if getElementData(source,"inJobYaqigari") == true then
		setElementData(source,"inJobYaqigari",false)
		JobPlayer[source] = 0
		destroyElement(MarkerLocJobYaqi[source])
		destroyElement(ObjectLocJobYaqi[source])
		destroyElement(BlipLocJobYaqi[source])
		destroyElement(VehJobYaqi[source])
		givePlayerMoney(thePlayer,500000)
		exports["[4L]Notification"]:addNotification(source,"Job Shoma Be Payan Resid","info")
	end
end)

-------------------------------------------------------- Yaqigari --------------------------------------------------------
-------------------------------------------------------- Mineri --------------------------------------------------------

local VehJobMineri = {}
local LocJobMineri = {
	{712.4,822.9,-31.2},
	{709.15,817.8,-31.2},
	{481.9,880.6,-31.5},
	{702.5,807.65,-31.2},
	{627.5234375,964,-19.7},
	{590.6,900.2,-45.6},
}
local MarkerLocJobMineri = {}
local BlipLocJobMineri = {}
local ObjectLocJobMineri = {}
local MarkerJobMineri = {}
MarkerJobMineri[1] = createMarker(826.15,857.45,11,"cylinder",3,255,0,0,25)

function StartJobMineri(thePlayer)
    if JobPlayer[thePlayer] == 2 then
		unbindKey(thePlayer,"E","down",StartJobMineri)
        setElementData(thePlayer,"inJobMineri",true)
		setElementModel(thePlayer,27)
		takeAllWeapons(thePlayer)
        VehJobMineri[thePlayer] = createVehicle(455,850,(math.random(870,880)),13.35,0,0,200)
        warpPedIntoVehicle(thePlayer,VehJobMineri[thePlayer])
		setVehicleDamageProof(VehJobMineri[thePlayer],true)
		setElementData(VehJobMineri[thePlayer],"VehJob",true)
		setTimer(function()
			destroyElement(VehJobMineri[thePlayer])
			exports["[4L]Notification"]:addNotification(thePlayer,"Mashin Shoma Pak Shod","info")
		end,1800000,1)
		ShansLoc = math.random(1,6)
        MarkerLocJobMineri[thePlayer] = createMarker(LocJobMineri[ShansLoc][1],LocJobMineri[ShansLoc][2],LocJobMineri[ShansLoc][3],"cylinder",2,0,255,0,0)
        ObjectLocJobMineri[thePlayer] = createObject(2936,LocJobMineri[ShansLoc][1],LocJobMineri[ShansLoc][2],LocJobMineri[ShansLoc][3])
		setElementFrozen(ObjectLocJobMineri[thePlayer],true)
        BlipLocJobMineri[thePlayer] = createBlipAttachedTo(MarkerLocJobMineri[thePlayer],0,2,0,255,0,255,0,99999.0,thePlayer)
		OwnerMarker = thePlayer
        addEventHandler("onMarkerHit",getRootElement(),function(hitElement)
			if hitElement then
				if source == MarkerLocJobMineri[hitElement] then
					if not isPedInVehicle(hitElement) then
						bindKey(hitElement,"E","down",BardashtSang)
						exports["[4L]Notification"]:addNotification(hitElement,"Baraye Bardasht Sang Az Dokme [E] Estefade Konid","info")
					end
				end
            end
        end)
		addEventHandler("onMarkerLeave",getRootElement(),function(hitElement)
			if hitElement then
				if source == MarkerLocJobMineri[hitElement] then
					if not isPedInVehicle(hitElement) then
						unbindKey(hitElement,"E","down",BardashtSang)
					end
				end
            end
        end)
    elseif JobPlayer[thePlayer] == 0 then
        JobPlayer[thePlayer] = 2
        exports["[4L]Notification"]:addNotification(thePlayer,"Shoma Vared Job Mineri Shodid, Mojadad [E] Ra Bezanid","success")
    elseif JobPlayer[thePlayer] == 1 or JobPlayer[thePlayer] >= 3 then
        exports["[4L]Notification"]:addNotification(thePlayer,"Shoma Dar Job Digari Hastid, Az /estefa Estefade Konid","error")
    end
end

KolangPlayer = {}
function BardashtSang(thePlayer)
	unbindKey(thePlayer,"E","down",BardashtSang)
	KolangPlayer[thePlayer] = createObject(337,0,0,-1)
	exports["[4L]Attach"]:attachElementToBone(KolangPlayer[thePlayer],thePlayer,12,0,0.1,0,180,180,80)
	setElementFrozen(thePlayer,true)
	setPedAnimation(thePlayer,'sword','sword_4',-1,true,false,false,true)
	setTimer(function()
		exports["[4L]Attach"]:detachElementFromBone(KolangPlayer[thePlayer])
		setPedAnimation(thePlayer)
		setElementFrozen(thePlayer,false)
		destroyElement(KolangPlayer[thePlayer])
		KolangPlayer[thePlayer] = nil
		destroyElement(MarkerLocJobMineri[thePlayer])
		destroyElement(ObjectLocJobMineri[thePlayer])
		destroyElement(BlipLocJobMineri[thePlayer])
		pJobMineri[thePlayer] = pJobMineri[thePlayer] + 1
		exports["[4L]Notification"]:addNotification(thePlayer,"Shoma Yek Sang Bardashtid","success")
		ShansLoc = math.random(1,6)
		MarkerLocJobMineri[thePlayer] = createMarker(LocJobMineri[ShansLoc][1],LocJobMineri[ShansLoc][2],LocJobMineri[ShansLoc][3],"cylinder",2,0,255,0,0)
		ObjectLocJobMineri[thePlayer] = createObject(2936,LocJobMineri[ShansLoc][1],LocJobMineri[ShansLoc][2],LocJobMineri[ShansLoc][3])
		setElementFrozen(ObjectLocJobMineri[thePlayer],true)
		BlipLocJobMineri[thePlayer] = createBlipAttachedTo(MarkerLocJobMineri[thePlayer],0,2,0,255,0,255,0,99999.0,thePlayer)
	end,3100,1)
end

addEventHandler("onMarkerHit",getRootElement(),function(hitElement)
	if source == MarkerJobMineri[1] then
		if pJobMineri[hitElement] ~= nil and pJobMineri[hitElement] >= 1 then
			bindKey(hitElement,"E","down",ForoosheSang)
			exports["[4L]Notification"]:addNotification(hitElement,"Baraye Forooshe Sang Az Dokme [E] Estefade Konid","info")
		else
			exports["[4L]Notification"]:addNotification(hitElement,"Shoma Sangi Baraye Foroosh Nadarid","error")
		end
	end
end)
addEventHandler("onMarkerLeave",getRootElement(),function(hitElement)
	if source == MarkerJobMineri[1] then
		if bindKey(hitElement,"E","down",ForoosheSang) == true then
			unbindKey(hitElement,"E","down",ForoosheSang)
		end
	end
end)

function ForoosheSang(thePlayer)
	if pJobMineri[thePlayer] >= 1 then
		unbindKey(thePlayer,"E","down",ForoosheSang)
		Money = math.random(2000,3000)
		givePlayerMoney(thePlayer,pJobMineri[thePlayer]*Money)
		exports["[4L]Notification"]:addNotification(thePlayer,"Shoma Sang Haye Khod Ra Forokhtid "..pJobMineri[thePlayer]*Money.."$ Gereftid","success")
		pJobMineri[thePlayer] = 0
	else
		exports["[4L]Notification"]:addNotification(thePlayer,"Shoma Sang Nadarid!","error")
	end
end

ColShapeMineri = createColSphere(595,900,-44,325)

addEventHandler("onColShapeLeave",ColShapeMineri,function(thePlayer)
	if JobPlayer[thePlayer] == 2 then
		exports["[4L]Notification"]:addNotification(thePlayer,"Shoma Az Makan Mineri Dor Shodid Va Az Job Kharej Shodid","error")
		if VehJobMineri[thePlayer] ~= nil then
			destroyElement(VehJobMineri[thePlayer])
			destroyElement(MarkerLocJobMineri[thePlayer])
			destroyElement(ObjectLocJobMineri[thePlayer])
			destroyElement(BlipLocJobMineri[thePlayer])
		end
		JobPlayer[thePlayer] = 0
		setElementData(thePlayer,"inJobMineri",false)
		if tonumber(accSys:GetPlayerData(thePlayer,"pFaction")) >= 1 then
			setElementModel(thePlayer,tonumber(accSys:GetPlayerData(thePlayer,"pFactionSkin")))
		else
			setElementModel(thePlayer,tonumber(accSys:GetPlayerData(thePlayer,"pSkin")))
		end
	end
end)

-------------------------------------------------------- Mineri --------------------------------------------------------

-------------------------------------------------------- Raffin --------------------------------------------------------

local VehJobRaffin = {}
local TrainerJobRaffin = {}
local MarkerLocJobRaffin = {}
local BlipLocJobRaffin = {}
local MarkerJobRaffinForOil = {
	{628.2,1352.9,12},
	{491,1304.75,9},
	{601,1497.95,8},
	{578.6,1423.2,11.3},
	{534.85,1469.85,4.6},
}
local MarkerJobRaffinForRaffin = {}
MarkerJobRaffinForRaffin[1] = createMarker(258.7,1453.3,9.5,"cylinder",5,255,0,0,25)
MarkerJobRaffinForRaffin[2] = createMarker(-983.6,-704.8,31,"cylinder",5,255,0,0,25)

function StartJobRaffin(thePlayer)
    if JobPlayer[thePlayer] == 3 then
		unbindKey(thePlayer,"E","down",StartJobRaffin)
        setElementData(thePlayer,"inJobRaffin",true)
		setElementModel(thePlayer,202)
		takeAllWeapons(thePlayer)
        VehJobRaffin[thePlayer] = createVehicle(403,-1031,-math.random(650,680),31,0,0,270)
        TrainerJobRaffin[thePlayer] = createVehicle(584,-1004,-math.random(650,680),32.5,0,0,90)
        warpPedIntoVehicle(thePlayer,VehJobRaffin[thePlayer])
		setVehicleDamageProof(VehJobRaffin[thePlayer],true)
		setVehicleDamageProof(TrainerJobRaffin[thePlayer],true)
		setElementData(VehJobRaffin[thePlayer],"VehJob",true)
    elseif JobPlayer[thePlayer] == 0 then
        JobPlayer[thePlayer] = 3
        exports["[4L]Notification"]:addNotification(thePlayer,"Shoma Vared Job Raffin Shodid, Mojadad [E] Ra Bezanid","success")
    elseif JobPlayer[thePlayer] == 1 or JobPlayer[thePlayer] >= 3 then
        exports["[4L]Notification"]:addNotification(thePlayer,"Shoma Dar Job Digari Hastid, Az /estefa Estefade Konid","error")
    end
end

addEventHandler("onTrailerAttach",getRootElement(),function(theTruck)
	local thePlayer = getVehicleController(theTruck)
	if JobPlayer[thePlayer] ~= nil and JobPlayer[thePlayer] == 3 then
		if getElementModel(source) == 584 then
			if TrainerJobRaffin[thePlayer] ~= nil and source == TrainerJobRaffin[thePlayer] then
				exports["[4L]Notification"]:addNotification(thePlayer,"Trailer Be Kamion Shoma Motasel Shod, Be Maghsad Beravid","success")
				ShansLoc = math.random(1,5)
				MarkerLocJobRaffin[thePlayer] = createMarker(MarkerJobRaffinForOil[ShansLoc][1],MarkerJobRaffinForOil[ShansLoc][2],MarkerJobRaffinForOil[ShansLoc][3],"cylinder",5,0,255,0,25,thePlayer)
				BlipLocJobRaffin[thePlayer] = createBlipAttachedTo(MarkerLocJobRaffin[thePlayer],0,2,0,255,0,255,0,99999.0,thePlayer)
				addEventHandler("onMarkerHit",getRootElement(),function(hitElement)
					if hitElement then
						if source == MarkerLocJobRaffin[hitElement] then
							if not isPedInVehicle(hitElement) then
								bindKey(hitElement,"E","down",BardashtOil)
								exports["[4L]Notification"]:addNotification(hitElement,"Baraye Bardasht Oil Az Dokme [E] Estefade Konid","info")
							end
						end
					end
				end)
				addEventHandler("onMarkerLeave",getRootElement(),function(hitElement)
					if hitElement then
						if source == MarkerLocJobRaffin[hitElement] then
							if not isPedInVehicle(hitElement) then
								unbindKey(hitElement,"E","down",BardashtOil)
							end
						end
					end
				end)
			end
		end
	end
end)

addEventHandler("onTrailerDetach",getRootElement(),function(theTruck)
	local thePlayer = getVehicleController(theTruck)
	if JobPlayer[thePlayer] ~= nil and JobPlayer[thePlayer] == 3 then
		if getElementModel(source) == 584 then
			if TrainerJobRaffin[thePlayer] ~= nil and source == TrainerJobRaffin[thePlayer] then
				exports["[4L]Notification"]:addNotification(thePlayer,"Trailer Az Kamion Joda Shod, Dobare Motasel Konid","info")
				if MarkerLocJobRaffin[thePlayer] ~= nil then
					destroyElement(MarkerLocJobRaffin[thePlayer])
					destroyElement(BlipLocJobRaffin[thePlayer])
					MarkerLocJobRaffin[thePlayer] = nil
					BlipLocJobRaffin[thePlayer] = nil
				end
			end
		end
	end
end)

function BardashtOil(thePlayer)
	if JobTimerFix[thePlayer] then
		return 
	end	
	JobTimerFix[thePlayer] = setTimer(function(thePlayer)
		JobTimerFix[thePlayer] = nil
	end,3000,1,thePlayer)
	if bindKey(thePlayer,"E","down",BardashtOil) then
		unbindKey(thePlayer,"E","down",BardashtOil)
	end
	if pJobOil[thePlayer] == nil then
		pJobOil[thePlayer] = 0
	end
	if pJobOil[thePlayer] <= 9 then
		destroyElement(MarkerLocJobRaffin[thePlayer])
		destroyElement(BlipLocJobRaffin[thePlayer])
		MarkerLocJobRaffin[thePlayer] = nil
		BlipLocJobRaffin[thePlayer] = nil
		pJobOil[thePlayer] = pJobOil[thePlayer] + 1
		exports["[4L]Notification"]:addNotification(thePlayer,"Shoma Yek Oil Bardashtid","success")
		ShansLoc = math.random(1,5)
		MarkerLocJobRaffin[thePlayer] = createMarker(MarkerJobRaffinForOil[ShansLoc][1],MarkerJobRaffinForOil[ShansLoc][2],MarkerJobRaffinForOil[ShansLoc][3],"cylinder",5,0,255,0,25,thePlayer)
		BlipLocJobRaffin[thePlayer] = createBlipAttachedTo(MarkerLocJobRaffin[thePlayer],0,2,0,255,0,255,0,99999.0,thePlayer)
	else
		exports["[4L]Notification"]:addNotification(thePlayer,"Shoma Nemitavanid Bishtar Az 10 Oil Haml Konid!","error")
		destroyElement(MarkerLocJobRaffin[thePlayer])
		destroyElement(BlipLocJobRaffin[thePlayer])
		MarkerLocJobRaffin[thePlayer] = nil
		BlipLocJobRaffin[thePlayer] = nil
	end
end

addEventHandler("onMarkerHit",getRootElement(),function(hitElement)
	if hitElement then
		if source == MarkerJobRaffinForRaffin[1] then
			if not isPedInVehicle(hitElement) then
				bindKey(hitElement,"E","down",BardashtRaffin)
				exports["[4L]Notification"]:addNotification(hitElement,"Baraye Bardasht Raffin Az Dokme [E] Estefade Konid","info")
			end
		end
	end
end)
addEventHandler("onMarkerLeave",getRootElement(),function(hitElement)
	if hitElement then
		if source == MarkerJobRaffinForRaffin[1] then
			if not isPedInVehicle(hitElement) then
				unbindKey(hitElement,"E","down",BardashtRaffin)
			end
		end
	end
end)

function BardashtRaffin(thePlayer)
	if JobTimerFix[thePlayer] then
		return 
	end	
	JobTimerFix[thePlayer] = setTimer(function(thePlayer)
		JobTimerFix[thePlayer] = nil
	end,3000,1,thePlayer)
	if bindKey(thePlayer,"E","down",BardashtRaffin) then
		unbindKey(thePlayer,"E","down",BardashtRaffin)
	end
	if pJobRaffin[thePlayer] == nil then
		pJobRaffin[thePlayer] = 0
	end
	if pJobOil[thePlayer] ~= nil and pJobOil[thePlayer] >= 1 then
		if MarkerLocJobRaffin[thePlayer] ~= nil then
			destroyElement(MarkerLocJobRaffin[thePlayer])
			destroyElement(BlipLocJobRaffin[thePlayer])
			MarkerLocJobRaffin[thePlayer] = nil
			BlipLocJobRaffin[thePlayer] = nil
		end
		pJobOil[thePlayer] = pJobOil[thePlayer] - 1
		pJobRaffin[thePlayer] = pJobRaffin[thePlayer] + 1
		exports["[4L]Notification"]:addNotification(thePlayer,"Shoma Yek Raffin Bardashtid","success")
	else
		exports["[4L]Notification"]:addNotification(thePlayer,"Shoma Oil Nadarid!","error")
	end
end

addEventHandler("onMarkerHit",getRootElement(),function(hitElement)
	if source == MarkerJobRaffinForRaffin[2] then
		if pJobRaffin[hitElement] ~= nil and pJobRaffin[hitElement] >= 1 then
			bindKey(hitElement,"E","down",ForoosheRaffin)
			exports["[4L]Notification"]:addNotification(hitElement,"Baraye Forooshe Raffin Az Dokme [E] Estefade Konid","info")
		else
			exports["[4L]Notification"]:addNotification(hitElement,"Shoma Raffin Baraye Foroosh Nadarid","error")
		end
	end
end)
addEventHandler("onMarkerLeave",getRootElement(),function(hitElement)
	if source == MarkerJobRaffinForRaffin[1] then
		if bindKey(hitElement,"E","down",ForoosheRaffin) == true then
			unbindKey(hitElement,"E","down",ForoosheRaffin)
		end
	end
end)

function ForoosheRaffin(thePlayer)
	if pJobRaffin[thePlayer] >= 1 then
		unbindKey(thePlayer,"E","down",ForoosheRaffin)
		Money = math.random(4000,10000)
		givePlayerMoney(thePlayer,pJobRaffin[thePlayer]*Money)
		exports["[4L]Notification"]:addNotification(thePlayer,"Shoma Raffin Haye Khod Ra Forokhtid "..pJobRaffin[thePlayer]*Money.."$ Gereftid","success")
		pJobRaffin[thePlayer] = 0
		if VehJobRaffin[thePlayer] ~= nil then
			destroyElement(VehJobRaffin[thePlayer])
			destroyElement(TrainerJobRaffin[thePlayer])
			VehJobRaffin[thePlayer] = nil
			TrainerJobRaffin[thePlayer] = nil
		end
		if MarkerLocJobRaffin[thePlayer] ~= nil then
			destroyElement(MarkerLocJobRaffin[thePlayer])
			destroyElement(BlipLocJobRaffin[thePlayer])
			MarkerLocJobRaffin[thePlayer] = nil
			BlipLocJobRaffin[thePlayer] = nil
		end
	else
		exports["[4L]Notification"]:addNotification(thePlayer,"Shoma Raffin Nadarid!","error")
	end
end

-------------------------------------------------------- Raffin --------------------------------------------------------

addEventHandler("onPlayerQuit",getRootElement(),function()
	if JobPlayer[source] ~= nil and JobPlayer[source] >= 0 then
		accSys:SetPlayerData(source,"pJob",JobPlayer[source])
	end
	if pJobMineri[source] ~= nil and pJobMineri[source] >= 0 then
		accSys:SetPlayerData(source,"pJobMineri",pJobMineri[source])
		if VehJobMineri[source] ~= nil then
			destroyElement(VehJobMineri[source])
			destroyElement(MarkerLocJobMineri[source])
			destroyElement(ObjectLocJobMineri[source])
			destroyElement(BlipLocJobMineri[source])
		end
	end
	if pJobYaqigari[source] ~= nil and pJobYaqigari[source] >= 0 then
		accSys:SetPlayerData(source,"pJobYaqigari",pJobYaqigari[source])
		if VehJobYaqi[source] ~= nil then
			destroyElement(VehJobYaqi[source])
			destroyElement(MarkerLocJobYaqi[source])
			destroyElement(ObjectLocJobYaqi[source])
			destroyElement(BlipLocJobYaqi[source])
		end
	end
	if pJobOil[source] ~= nil and pJobOil[source] >= 0 then
		accSys:SetPlayerData(source,"pJobOil",pJobOil[source])
		if VehJobRaffin[source] ~= nil then
			destroyElement(VehJobRaffin[source])
			destroyElement(TrainerJobRaffin[source])
		end
		if MarkerLocJobRaffin[source] ~= nil then
			destroyElement(MarkerLocJobRaffin[source])
			destroyElement(BlipLocJobRaffin[source])
		end
	end
	if pJobRaffin[source] ~= nil and pJobRaffin[source] >= 0 then
		accSys:SetPlayerData(source,"pJobRaffin",pJobRaffin[source])
		if VehJobRaffin[source] ~= nil then
			destroyElement(VehJobRaffin[source])
			destroyElement(TrainerJobRaffin[source])
		end
		if MarkerLocJobRaffin[source] ~= nil then
			destroyElement(MarkerLocJobRaffin[source])
			destroyElement(BlipLocJobRaffin[source])
		end
	end
end)

addCommandHandler("estefa",function(thePlayer)
    if JobPlayer[thePlayer] >= 1 then
		JobPlayer[thePlayer] = 0
		if VehJobYaqi[thePlayer] ~= nil then
			destroyElement(VehJobYaqi[thePlayer])
			destroyElement(MarkerLocJobYaqi[thePlayer])
			destroyElement(ObjectLocJobYaqi[thePlayer])
			destroyElement(BlipLocJobYaqi[thePlayer])
		end
		if VehJobMineri[thePlayer] ~= nil then
			destroyElement(VehJobMineri[thePlayer])
			destroyElement(MarkerLocJobMineri[thePlayer])
			destroyElement(ObjectLocJobMineri[thePlayer])
			destroyElement(BlipLocJobMineri[thePlayer])
		end
		if VehJobRaffin[thePlayer] ~= nil then
			destroyElement(VehJobRaffin[thePlayer])
			destroyElement(TrainerJobRaffin[thePlayer])
			VehJobRaffin[thePlayer] = nil
			TrainerJobRaffin[thePlayer] = nil
			if MarkerLocJobRaffin[thePlayer] ~= nil then
				destroyElement(MarkerLocJobRaffin[thePlayer])
				destroyElement(BlipLocJobRaffin[thePlayer])
				MarkerLocJobRaffin[thePlayer] = nil
				BlipLocJobRaffin[thePlayer] = nil
			end
		end
		if tonumber(accSys:GetPlayerData(thePlayer,"pFaction")) >= 1 then
			setElementModel(thePlayer,tonumber(accSys:GetPlayerData(thePlayer,"pFactionSkin")))
		else
			setElementModel(thePlayer,tonumber(accSys:GetPlayerData(thePlayer,"pSkin")))
		end
		exports["[4L]Notification"]:addNotification(thePlayer,"Shoma Az Job Kharej Shodid","success")
    else
        exports["[4L]Notification"]:addNotification(thePlayer,"Shoma Dar Jobi Nistid","error")
    end
end)

addEventHandler("onVehicleStartEnter",getRootElement(),function(thePlayer,seat,jacked)
	if jacked then
		if getElementData(jacked,"inJobMineri") == true then
			if getPedOccupiedVehicle(jacked) == VehJobMineri[thePlayer] then
			else
				exports["[4L]Notification"]:addNotification(thePlayer,"(Job-System) In Mashin Shoma Nist!","error")
				cancelEvent()
			end
		elseif getElementData(jacked,"inJobYaqigari") == true then
			if getPedOccupiedVehicle(jacked) == VehJobYaqi[thePlayer] then
			else
				exports["[4L]Notification"]:addNotification(thePlayer,"(Job-System) In Mashin Shoma Nist!","error")
				cancelEvent()
			end
		elseif getElementData(jacked,"inJobRaffin") == true then
			if getPedOccupiedVehicle(jacked) == VehJobRaffin[thePlayer] then
			else
				exports["[4L]Notification"]:addNotification(thePlayer,"(Job-System) In Mashin Shoma Nist!","error")
				cancelEvent()
			end
		else
			if getElementData(getPedOccupiedVehicle(thePlayer),"VehJob") == true then
				exports["[4L]Notification"]:addNotification(thePlayer,"(Job-System) Shoma Nemitavanid Savar In Mashin Shavid!","error")
				cancelEvent()
			end
		end
	else
		if getElementData(thePlayer,"inJobMineri") == true then
			if getPedOccupiedVehicle(thePlayer) == VehJobMineri[thePlayer] then
			else
				exports["[4L]Notification"]:addNotification(thePlayer,"(Job-System) In Mashin Shoma Nist!","error")
				cancelEvent()
			end
		elseif getElementData(thePlayer,"inJobYaqigari") == true then
			if getPedOccupiedVehicle(thePlayer) == VehJobYaqi[thePlayer] then
			else
				exports["[4L]Notification"]:addNotification(thePlayer,"(Job-System) In Mashin Shoma Nist!","error")
				cancelEvent()
			end
		elseif getElementData(thePlayer,"inJobRaffin") == true then
			if getPedOccupiedVehicle(thePlayer) == VehJobRaffin[thePlayer] then
			else
				exports["[4L]Notification"]:addNotification(thePlayer,"(Job-System) In Mashin Shoma Nist!","error")
				cancelEvent()
			end
		else
			if getElementData(getPedOccupiedVehicle(thePlayer),"VehJob") == true then
				exports["[4L]Notification"]:addNotification(thePlayer,"(Job-System) Shoma Nemitavanid Savar In Mashin Shavid!","error")
				cancelEvent()
			end
		end
	end
end)