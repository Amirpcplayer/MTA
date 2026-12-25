
-- -- -- -- -- -- -- -- -- -- -- -- [Thunderking] -- -- -- -- -- -- -- -- -- -- -- --

local accSys = exports["[4L]Accounts"]
local invSys = exports["[4L]Inventory"]

function SendDaM(Str)
	for index,allMafia in ipairs(getElementsByType("player")) do
		if getElementData(allMafia,"loggedIn") == true then
			local fac = tonumber(accSys:GetPlayerData(allMafia, "pFaction"))
			if fac >= 1 and fac <= 4 then
				outputChatBox(tostring(Str),allMafia,255,255,255,true)
			end
		end
	end
end

local MarkerRob = {}
local BlipRob = {}
local Peds = {}

function Robs()
	MarkerRob[1] = createMarker(1401.9,-1628.8,12.7,"cylinder",1.1,255,0,0,50)
	Peds[1] = createPed(298,1413.3,-1624,13.6,270)
	Peds[2] = createPed(295,1413.3,-1621.7,13.6,270)
	Peds[3] = createPed(187,1413.3,-1619.3,13.6,270)
	Peds[4] = createPed(147,1413.3,-1616.6,13.6,270)
	for i=1,#Peds do
		setElementFrozen(Peds[i],true)
		setElementData(Peds[i],"PedGM",true)
	end
	for i=1,#MarkerRob do
		BlipRob[i] = createBlipAttachedTo(MarkerRob[i],31,2,255,0,0,255,0,99999.0,root)
		setBlipVisibleDistance(BlipRob[i],200)
	end
	addEventHandler("onMarkerHit",MarkerRob[1],function(hitElement)
		if hitElement then
			bindKey(hitElement,"E","down",StartRobMiniBank)
			exports["[4L]Notification"]:addNotification(hitElement,"Baraye Start Rob Az Dokme [E] Estefade Konid","info")
		end
	end)
	addEventHandler("onMarkerLeave",MarkerRob[1],function(hitElement)
		if hitElement then
			unbindKey(hitElement,"E","down",StartRobMiniBank)
		end
	end)
end
Robs()

function StartRobMiniBank(thePlayer)
	if getPlayerWantedLevel(thePlayer) == 0 then
		if accSys:GetPlayerData(thePlayer,"pFaction") >= 1 and accSys:GetPlayerData(thePlayer,"pFaction") <= 3 then
			outputChatBox("#ff0000(Error): Shoma Ozv Department Hastid!",thePlayer,255,255,255,true)
		else
			if invSys:isPlayerHaveThisItem(thePlayer,9) then
				unbindKey(thePlayer,"E","down",StartRobMiniBank)
				local ItemID,ItemAmount = invSys:GetPlayerSlotInfo(thePlayer,invSys:GetPlayerFreeSlot(thePlayer,9))
				if tonumber(ItemID) >= 1 then
					if tonumber(ItemAmount) >= 1 then
						invSys:TakePlayerItem(thePlayer,9,1)
						setTimer(function()
							invSys:ReLoadInventoryForPlayer(thePlayer)
						end,1000,1)
					else
						invSys:RemovePlayerItem(thePlayer,9)
					end
				else
					invSys:ReLoadInventoryForPlayer(thePlayer)
				end
				destroyElement(MarkerRob[1])
				MarkerRob[1] = createMarker(1401.9,-1628.8,12.7,"cylinder",1.1,255,0,0,0)
				triggerClientEvent("RobMiniBankStarted",thePlayer,thePlayer,thePlayer)
				exports["[4L]Notification"]:addNotification(thePlayer,"Rob Start Shod","success")
				SendDaM("#ff0000(Rob-Log): #ffffffRob MiniBank #ff0000[1] #ffffffTavasot #c1c1c1"..getPlayerName(thePlayer).." #ffffffStart Shod")
				setTimer(function()
					destroyElement(Peds[1])
					destroyElement(Peds[2])
					destroyElement(Peds[3])
					destroyElement(Peds[4])
					Robs()
				end,1200000,1)
				for i=1,#Peds do
					setPedAnimation(Peds[i],"shop","shp_rob_handsup",-1,true,false)
				end
			else
				outputChatBox("#ff0000(Error): Shoma Item Mile Nadarid!",thePlayer,255,255,255,true)
			end
		end
	else
		outputChatBox("#ff0000(Error): Shoma Wanted Darid!",thePlayer,255,255,255,true)
	end
end

addEvent("RobMiniBankFinished",true)
addEventHandler("RobMiniBankFinished",getRootElement(),function()
	if getElementData(source,"inRobMiniBank") == true then
		x,y,z = getElementPosition(source)
		mx,my,mz = getElementPosition(MarkerRob[1])
		local dis = getDistanceBetweenPoints3D(mx,my,mz,x,y,z)
		if dis <= 40 then
			destroyElement(MarkerRob[1])
			Money = math.random(750000,2000000)
			exports["[4L]Notification"]:addNotification(source,"Rob Be Etmam Resid, $"..Money.."","success")
			givePlayerMoney(source,Money)
			SendDaM("#ff0000(Rob-Log): #ffffffRob MiniBank #ff0000[1] #ffffffBe Etmam Resid, Pool Daryafti : #00ff00$"..Money.."")
		else
			exports["[4L]Notification"]:addNotification(source,"Rob Be Etmam Resid, Shoma Dar Makan Rob Naboodid","error")
			destroyElement(MarkerRob[1])
		end
	end
end)

-- -- -- -- -- -- -- -- -- -- -- -- [Thunderking] -- -- -- -- -- -- -- -- -- -- -- --