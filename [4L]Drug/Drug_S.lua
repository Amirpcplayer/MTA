---------- Code By Thunderking ----------
---------- Thunderking Always Is Here ----------
------------------------------------------------------

local accSys = exports["[4L]Accounts"]

local Drugs = {}
local DrugMarkers = {}
local DrugTimer = {}
local DrugSellMarkers = {}
local DrugSellPeds = {}
DrugSellMarkers[1] = createMarker(2153.6,-1810.8,13.5-1,"cylinder",3,255,0,0,0)
DrugSellPeds[1] = createPed(29,2153.6,-1810.8,13.5,270)
DrugSellMarkers[2] = createMarker(1980.9,-1147.8,21.2-1,"cylinder",3,255,0,0,0)
DrugSellPeds[2] = createPed(29,1980.9,-1147.8,21.2,270)

function AnimSetKon()
	setTimer(function()
		for i=1,#DrugSellPeds do
			setElementFrozen(DrugSellPeds[i],true)
			setElementData(DrugSellPeds[i],"PedGM",true)
			setPedAnimation(DrugSellPeds[i],"sunbathe","parksit_m_idleb",-1,false,false,false,true)
		end
	end,100,1)
	setTimer(AnimSetKon,math.random(600000,600000),1)
end
AnimSetKon()
local pDrugs = {}
local pDrugTime = {}

addEventHandler("onPlayerLoggedIn",getRootElement(),function()
    pDrugs[source] = tonumber(accSys:GetPlayerData(source,"pDrugs"))
    pDrugTime[source] = tonumber(accSys:GetPlayerData(source,"pDrugTime"))
end)

addEventHandler("onResourceStart",getRootElement(),function()
    for index,allpl in ipairs(getElementsByType("player")) do
        if getElementData(allpl,"loggedIn") == true then    
            pDrugs[allpl] = tonumber(accSys:GetPlayerData(allpl,"pDrugs"))
            pDrugTime[allpl] = tonumber(accSys:GetPlayerData(allpl,"pDrugTime"))
        end
    end
end)

addEventHandler("onPlayerQuit",getRootElement(),function()
	if pDrugs[source] ~= nil and pDrugs[source] >= 0 then
		accSys:SetPlayerData(source,"pDrugs",pDrugs[source])
	end
	if pDrugTime[source] ~= nil and pDrugTime[source] >= 0 then
		accSys:SetPlayerData(source,"pDrugTime",pDrugTime[source])
	end
end)

MantagheKashtDrug = createColSphere(-990.7,-1117.2,129,20)
BlipKashtDrug = createBlipAttachedTo(MantagheKashtDrug,60,2,255,0,0,255,0,99999.0,root)
setBlipVisibleDistance(BlipKashtDrug,200)

addEventHandler("onColShapeHit",getRootElement(),function(hitElement)
	if hitElement then
		if source == MantagheKashtDrug then
			if not isPedInVehicle(hitElement) then
				bindKey(hitElement,"E","down",KashtDrug)
				exports["[4L]Notification"]:addNotification(hitElement,"Baraye Kasht Drug Az Dokme [E] Estefade Konid","info")
			end
		end
	end
end)
addEventHandler("onColShapeLeave",getRootElement(),function(hitElement)
	if hitElement then
		if source == MantagheKashtDrug then
			unbindKey(hitElement,"E","down",KashtDrug)
		end
	end
end)

function KashtDrug(thePlayer)
	if DrugTimer[thePlayer] then
		exports["[4L]Notification"]:addNotification(thePlayer,"Lotfan Kami Sabr Konid!","error")
		return 
	end	
	DrugTimer[thePlayer] = setTimer(function(thePlayer)
		DrugTimer[thePlayer] = nil
	end,2000,1,thePlayer)
    if getElementData(thePlayer,"inDrugFarm") == false then
		if pDrugTime[thePlayer] >= 3 then
			exports["[4L]Notification"]:addNotification(thePlayer,"Shoma Faghat 3 Bar Dar Rooz Mitavanid Drug Bekarid!","error")
		else
			if not isPedInVehicle(thePlayer) then
				local x,y,z = getElementPosition(thePlayer)
				local dis = getDistanceBetweenPoints3D(-988,-1115,130,x,y,z)
				if dis <= 20 then
					if z >= 129 and z<= 130 then
						setElementData(thePlayer,"inDrugFarm",true)
						setPedAnimation(thePlayer, 'bomber', 'bom_plant', -1)
						setTimer(function()
							setPedAnimation(thePlayer)
						end,2000,1)
						Drugs[thePlayer] = createObject(804,x,y,z-10,0,0,0)
						moveObject(Drugs[thePlayer],59000,x,y,z,0,0,0,"InOutQuad")
						pDrugTime[thePlayer] = pDrugTime[thePlayer]+1
						setTimer(function()
							DrugMarkers[thePlayer] = createMarker(x,y,z-1,"cylinder",1.5,0,255,0,0)
							addEventHandler("onMarkerHit",getRootElement(),function(hitElement)
								if hitElement then
									if source == DrugMarkers[hitElement] then
										if not isPedInVehicle(hitElement) then
											unbindKey(hitElement,"E","down",KashtDrug)
											bindKey(hitElement,"E","down",BardashtDrug)
											exports["[4L]Notification"]:addNotification(hitElement,"Baraye Bardasht Drug Az Dokme [E] Estefade Konid","info")
										end
									end
								end
							end)
							addEventHandler("onMarkerLeave",getRootElement(),function(hitElement)
								if hitElement then
									if source == DrugMarkers[hitElement] then
										unbindKey(hitElement,"E","down",BardashtDrug)
									end
								end
							end)
						end,60000,1)
					else
						exports["[4L]Notification"]:addNotification(thePlayer,"Shoma Roye Zamin Nistid!","error")
					end
				else
					exports["[4L]Notification"]:addNotification(thePlayer,"Shoma Dar Makan Kasht Drug Nistid!","error")
				end
			else
				exports["[4L]Notification"]:addNotification(thePlayer,"Shoma Dar Khodro Nemitavanid Drug Bekarid!","error")
			end
		end
    else
		exports["[4L]Notification"]:addNotification(thePlayer,"Drug Shoma Dar Hal Roshd Kardan Ast Va Nemitavanid Drug Bekarid!","error")
    end
end

function BardashtDrug(thePlayer)
	destroyElement(DrugMarkers[thePlayer])
	destroyElement(Drugs[thePlayer])
	setPedAnimation(thePlayer, 'bomber', 'bom_plant', -1)
	unbindKey(thePlayer,"E","down",BardashtDrug)
	setTimer(function()
		setPedAnimation(thePlayer)
		setElementData(thePlayer,"inDrugFarm",false)
		RandDrug = math.random(5,30)
		pDrugs[thePlayer] = pDrugs[thePlayer]+RandDrug
		outputChatBox("#00ff00(Drug): #ffffffShoma Meghdar #00ff00"..RandDrug.." #ffffffDrug Daryaft Kardid",thePlayer,255,255,255,true)
		bindKey(thePlayer,"E","down",KashtDrug)
		exports["[4L]Notification"]:addNotification(thePlayer,"Baraye Kasht Drug Az Dokme [E] Estefade Konid","info")
	end,2000,1)
end

addEventHandler("onMarkerHit",getRootElement(),function(hitElement)
	if hitElement then
		if source == DrugSellMarkers[1] then
			if not isPedInVehicle(hitElement) then
				bindKey(hitElement,"E","down",SellDrug)
				exports["[4L]Notification"]:addNotification(hitElement,"Baraye Forooshe Drug Az Dokme [E] Estefade Konid","info")
			end
		elseif source == DrugSellMarkers[2] then
			if not isPedInVehicle(hitElement) then
				bindKey(hitElement,"E","down",SellDrug)
				exports["[4L]Notification"]:addNotification(hitElement,"Baraye Forooshe Drug Az Dokme [E] Estefade Konid","info")
			end
		end
	end
end)
addEventHandler("onMarkerLeave",getRootElement(),function(hitElement)
	if hitElement then
		if source == DrugSellMarkers[1] then
			unbindKey(hitElement,"E","down",SellDrug)
		elseif source == DrugSellMarkers[2] then
			unbindKey(hitElement,"E","down",SellDrug)
		end
	end
end)

function SellDrug(thePlayer)
	unbindKey(thePlayer,"E","down",SellDrug)
	if pDrugs[thePlayer] >= 1 then
		givePlayerMoney(thePlayer,pDrugs[thePlayer]*5000)
		outputChatBox("#00ff00(Drug): #ffffffShoma Tedad #00ff00"..pDrugs[thePlayer].." #ffffffDrug Be Ghayemat #00ff00"..tonumber(pDrugs[thePlayer]*5000).." #ffffffForookhtid",thePlayer,255,255,255,true)
		pDrugs[thePlayer] = 0
	else
		exports["[4L]Notification"]:addNotification(thePlayer,"Shoma Drug Nadarid!","error")
	end
end

addCommandHandler("mydrugs",function(thePlayer)
	if tonumber(pDrugs[thePlayer]) >= 1 then
		outputChatBox("#00ff00(Drug): #ffffffShoma Meghdar #00ff00"..tonumber(pDrugs[thePlayer]).." #ffffffDrug Darid",thePlayer,255,255,255,true)
	else
		outputChatBox("#ff0000(Drug): #ffffffShoma Drug Nadarid!",thePlayer,255,255,255,true)
	end
end)

for index,allpl in ipairs(getElementsByType("player")) do
	setElementData(allpl,"inDrugFarm",false)
	setElementData(allpl,"inDrug",false)
end

------------------------------------------------------
---------- Thunderking Always Is Here ----------
---------- Code By Thunderking ----------