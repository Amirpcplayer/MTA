
-- -- -- -- -- -- -- -- -- -- -- -- [Thunderking] -- -- -- -- -- -- -- -- -- -- -- --

local accSys = exports["[4L]Accounts"]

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

local ObjectMarket = {
	{createObject(1900,602.3,-1510.2,15.9-0.075,0,0,90), -- Shop 1
	createObject(1903,606.4,-1507.1,15.9-0.075,0,0,90),
	createObject(956,609.4,-1513.1,15.2-0.075,0,0,90),
	createObject(956,613.2,-1517,15.2-0.075,0,0,180),
	createObject(956,614.3,-1503.1,15.2-0.075,0,0,0),
	createObject(2346,617.2,-1505.9,14.1-0.075,0,0,180),
	createObject(2346,615.9,-1505.9,14.1-0.075,0,0,180),
	createObject(2346,614.6,-1505.9,14.1-0.075,0,0,180),
	createObject(2346,613.3,-1505.9,14.1-0.075,0,0,180),
	createObject(2346,612.62,-1505.4,14.1-0.075,0,0,90),
	createObject(2346,612.62,-1505.4,14.6-0.075,0,0,90),
	createObject(2346,617.2,-1505.9,14.6-0.075,0,0,180),
	createObject(2346,615.9,-1505.9,14.6-0.075,0,0,180),
	createObject(2346,614.6,-1505.9,14.6-0.075,0,0,180),
	createObject(2346,613.3,-1505.9,14.6-0.075,0,0,180),
	createObject(1885,616.9,-1511.8,14.1-0.075,0,0,90),
	createObject(2369,615.6,-1505.6,15.1-0.075,0,0,0),
	createObject(1649,617.47,-1513.9,15.8-0.075,0,0,90),
	createObject(1649,617.47,-1506,15.8-0.075,0,0,90),
	createObject(1502,617.5,-1508.6,14.1-0.075,0,0,90),
	createObject(1502,617.43,-1511.3,14.1-0.075,0,0,270),
	createObject(2395,617.5,-1511,16.54-0.075,0,0,90)},
	
	{createObject(1900,602.3+1219.25,-1510.2+113,15.9-1.5,0,0,90), -- Shop 2
	createObject(1903,606.4+1219.25,-1507.1+113,15.9-1.5,0,0,90),
	createObject(956,609.4+1219.25,-1513.1+113,15.2-1.5,0,0,90),
	createObject(956,613.2+1219.25,-1517+113,15.2-1.5,0,0,180),
	createObject(956,614.3+1219.25,-1503.1+113,15.2-1.5,0,0,0),
	createObject(2346,617.2+1219.25,-1505.9+113,14.1-1.5,0,0,180),
	createObject(2346,615.9+1219.25,-1505.9+113,14.1-1.5,0,0,180),
	createObject(2346,614.6+1219.25,-1505.9+113,14.1-1.5,0,0,180),
	createObject(2346,613.3+1219.25,-1505.9+113,14.1-1.5,0,0,180),
	createObject(2346,612.62+1219.25,-1505.4+113,14.1-1.5,0,0,90),
	createObject(2346,612.62+1219.25,-1505.4+113,14.6-1.5,0,0,90),
	createObject(2346,617.2+1219.25,-1505.9+113,14.6-1.5,0,0,180),
	createObject(2346,615.9+1219.25,-1505.9+113,14.6-1.5,0,0,180),
	createObject(2346,614.6+1219.25,-1505.9+113,14.6-1.5,0,0,180),
	createObject(2346,613.3+1219.25,-1505.9+113,14.6-1.5,0,0,180),
	createObject(1885,616.9+1219.25,-1511.8+113,14.1-1.5,0,0,90),
	createObject(2369,615.6+1219.25,-1505.6+113,15.1-1.5,0,0,0),
	createObject(1649,617.47+1219.25,-1513.9+113,15.8-1.5,0,0,90),
	createObject(1649,617.47+1219.25,-1506+113,15.8-1.5,0,0,90),
	createObject(1502,617.5+1219.25,-1508.6+113,14.1-1.5,0,0,90),
	createObject(1502,617.43+1219.25,-1511.3+113,14.1-1.5,0,0,270),
	createObject(2395,617.5+1219.25,-1511+113,16.54-1.5,0,0,90)},
	
	{createObject(1900,602.3+1405,-1510.2+2675,15.9-4.3,0,0,90), -- Shop 3
	createObject(1903,606.4+1405,-1507.1+2675,15.9-4.3,0,0,90),
	createObject(956,609.4+1405,-1513.1+2675,15.2-4.3,0,0,90),
	createObject(956,613.2+1405,-1517+2675,15.2-4.3,0,0,180),
	createObject(956,614.3+1405,-1503.1+2675,15.2-4.3,0,0,0),
	createObject(2346,617.2+1405,-1505.9+2675,14.1-4.3,0,0,180),
	createObject(2346,615.9+1405,-1505.9+2675,14.1-4.3,0,0,180),
	createObject(2346,614.6+1405,-1505.9+2675,14.1-4.3,0,0,180),
	createObject(2346,613.3+1405,-1505.9+2675,14.1-4.3,0,0,180),
	createObject(2346,612.62+1405,-1505.4+2675,14.1-4.3,0,0,90),
	createObject(2346,612.62+1405,-1505.4+2675,14.6-4.3,0,0,90),
	createObject(2346,617.2+1405,-1505.9+2675,14.6-4.3,0,0,180),
	createObject(2346,615.9+1405,-1505.9+2675,14.6-4.3,0,0,180),
	createObject(2346,614.6+1405,-1505.9+2675,14.6-4.3,0,0,180),
	createObject(2346,613.3+1405,-1505.9+2675,14.6-4.3,0,0,180),
	createObject(1885,616.9+1405,-1511.8+2675,14.1-4.3,0,0,90),
	createObject(2369,615.6+1405,-1505.6+2675,15.1-4.3,0,0,0),
	createObject(1649,617.47+1405,-1513.9+2675,15.8-4.3,0,0,90),
	createObject(1649,617.47+1405,-1506+2675,15.8-4.3,0,0,90),
	createObject(1502,617.5+1405,-1508.6+2675,14.1-4.3,0,0,90),
	createObject(1502,617.43+1405,-1511.3+2675,14.1-4.3,0,0,270),
	createObject(2395,617.5+1405,-1511+2675,16.54-4.3,0,0,90)},
}
for i=1,#ObjectMarket do
	setElementDoubleSided(ObjectMarket[i][1],true)
	setElementDoubleSided(ObjectMarket[i][2],true)
	setElementDoubleSided(ObjectMarket[i][3],true)
	setElementDoubleSided(ObjectMarket[i][4],true)
	setElementDoubleSided(ObjectMarket[i][5],true)
	setElementDoubleSided(ObjectMarket[i][6],true)
	setElementDoubleSided(ObjectMarket[i][7],true)
	setElementDoubleSided(ObjectMarket[i][8],true)
	setElementDoubleSided(ObjectMarket[i][9],true)
	setElementDoubleSided(ObjectMarket[i][10],true)
	setElementDoubleSided(ObjectMarket[i][11],true)
	setElementDoubleSided(ObjectMarket[i][12],true)
	setElementDoubleSided(ObjectMarket[i][13],true)
	setElementDoubleSided(ObjectMarket[i][14],true)
	setElementDoubleSided(ObjectMarket[i][15],true)
	setElementDoubleSided(ObjectMarket[i][16],true)
	setElementDoubleSided(ObjectMarket[i][17],true)
	setElementDoubleSided(ObjectMarket[i][18],true)
	setElementDoubleSided(ObjectMarket[i][19],true)
	setElementDoubleSided(ObjectMarket[i][20],true)
	setElementDoubleSided(ObjectMarket[i][21],true)
	setElementDoubleSided(ObjectMarket[i][22],true)
	setObjectScale(ObjectMarket[i][20],1.07)
	setObjectScale(ObjectMarket[i][21],1.07)
	setObjectScale(ObjectMarket[i][22],0.8)
end
--[[createObject(1900,602.3,-1510.2,15.9,0,0,90)
createObject(1903,606.4,-1507.1,15.9,0,0,90)
createObject(956,609.4,-1513.1,15.2,0,0,90)
createObject(956,613.2,-1517,15.2,0,0,180)
createObject(956,614.3,-1503.1,15.2,0,0,0)
createObject(2346,617.2,-1505.9,14.1,0,0,180)
createObject(2346,615.9,1505.9,14.1,0,0,180)
createObject(2346,614.6,1505.9,14.1,0,0,180)
createObject(2346,613.3,1505.9,14.1,0,0,180)
createObject(2346,612.62,1505.4,14.1,0,0,90)
createObject(2346,612.62,1505.4,14.6,0,0,90)
createObject(2346,617.2,1505.9,14.6,0,0,180)
createObject(2346,615.9,1505.9,14.6,0,0,180)
createObject(2346,614.6,1505.9,14.6,0,0,180)
createObject(2346,613.3,1505.9,14.6,0,0,180)
createObject(1885,616.9,1511.8,14.1,0,0,90)
createObject(2369,615.6,1505.6,15.1,0,0,0)
createObject(1649,617.47,1513.9,15.8,0,0,90)
createObject(1649,617.47,1506,15.8,0,0,90)
createObject(1502,617.5,1508.6,14.1,0,0,90)
createObject(1502,617.43,1511.3,14.1,0,0,270)
createObject(2395,617.5,1511,16.54,0,0,90)]]

local MarkerRob = {}
local BlipRob = {}
local PedRob = {}
local StartRobPlayer = {}

function Robs()
	MarkerRob[1] = createMarker(605.15,-1507.2,14.1,"cylinder",1.1,255,0,0,50)
	PedRob[1] = createPed(5,615.4,-1505,15,180)
	MarkerRob[2] = createMarker(605.15+1219.25,-1507.2+113,14.1-1.5,"cylinder",1.1,255,0,0,50)
	PedRob[2] = createPed(5,615.4+1219.25,-1505+113,15-1.5,180)
	MarkerRob[3] = createMarker(605.15+1405,-1507.2+2675,14.1-4.3,"cylinder",1.1,255,0,0,50)
	PedRob[3] = createPed(5,615.4+1405,-1505+2675,15-4.3,180)
	
	BlipRob[1] = createBlipAttachedTo(MarkerRob[1],48,2,255,0,0,255,0,99999.0,root)
	setBlipVisibleDistance(BlipRob[1],200)
	setElementFrozen(PedRob[1],true)
	setElementData(PedRob[1],"PedGM",true)
	
	BlipRob[2] = createBlipAttachedTo(MarkerRob[2],48,2,255,0,0,255,0,99999.0,root)
	setBlipVisibleDistance(BlipRob[2],200)
	setElementFrozen(PedRob[2],true)
	setElementData(PedRob[2],"PedGM",true)
	
	BlipRob[3] = createBlipAttachedTo(MarkerRob[3],48,2,255,0,0,255,0,99999.0,root)
	setBlipVisibleDistance(BlipRob[3],200)
	setElementFrozen(PedRob[3],true)
	setElementData(PedRob[3],"PedGM",true)
	
	addEventHandler("onMarkerHit",getRootElement(),function(hitElement)
		if hitElement then
			if source == MarkerRob[1] then
				bindKey(hitElement,"E","down",StartRobShop)
				exports["[4L]Notification"]:addNotification(hitElement,"Baraye Start Rob Az Dokme [E] Estefade Konid","info")
				StartRobPlayer[hitElement] = 1
			elseif source == MarkerRob[2] then
				bindKey(hitElement,"E","down",StartRobShop)
				exports["[4L]Notification"]:addNotification(hitElement,"Baraye Start Rob Az Dokme [E] Estefade Konid","info")
				StartRobPlayer[hitElement] = 2
			elseif source == MarkerRob[3] then
				bindKey(hitElement,"E","down",StartRobShop)
				exports["[4L]Notification"]:addNotification(hitElement,"Baraye Start Rob Az Dokme [E] Estefade Konid","info")
				StartRobPlayer[hitElement] = 3
			end
		end
	end)
	addEventHandler("onMarkerLeave",getRootElement(),function(hitElement)
		if hitElement then
			if source == MarkerRob[1] then
				unbindKey(hitElement,"E","down",StartRobShop)
			elseif source == MarkerRob[2] then
				unbindKey(hitElement,"E","down",StartRobShop)
			elseif source == MarkerRob[3] then
				unbindKey(hitElement,"E","down",StartRobShop)
			end
		end
	end)
end
Robs()

function StartRobShop(thePlayer)
	if getPlayerWantedLevel(thePlayer) == 0 then
		if accSys:GetPlayerData(thePlayer,"pFaction") >= 1 and accSys:GetPlayerData(thePlayer,"pFaction") <= 3 then
			outputChatBox("#ff0000(Error): Shoma Ozv Department Hastid!",thePlayer,255,255,255,true)
			StartRobPlayer[thePlayer] = nil
		else
			unbindKey(thePlayer,"E","down",StartRobShop)
			destroyElement(MarkerRob[StartRobPlayer[thePlayer]])
			triggerClientEvent("RobShopStarted",thePlayer,thePlayer,StartRobPlayer[thePlayer])
			exports["[4L]Notification"]:addNotification(thePlayer,"Rob Start Shod","success")
			SendDaM("#ff0000(Rob-Log): #ffffffRob Shop #ff0000["..StartRobPlayer[thePlayer].."] #ffffffTavasot #c1c1c1"..getPlayerName(thePlayer).." #ffffffStart Shod")
			setTimer(function()
				if StartRobPlayer[thePlayer] == 1 then
					MarkerRob[1] = createMarker(605.15,-1507.2,14.1,"cylinder",1.1,255,0,0,50)
					setPedAnimation(PedRob[1])
				elseif StartRobPlayer[thePlayer] == 2 then
					MarkerRob[2] = createMarker(605.15+1219.25,-1507.2+113,14.1-1.5,"cylinder",1.1,255,0,0,50)
					setPedAnimation(PedRob[2])
				elseif StartRobPlayer[thePlayer] == 3 then
					MarkerRob[3] = createMarker(605.15+1405,-1507.2+2675,14.1-4.3,"cylinder",1.1,255,0,0,50)
					setPedAnimation(PedRob[3])
				end
			end,1200000,1)
			setPedAnimation(PedRob[StartRobPlayer[thePlayer]],"shop","shp_rob_handsup",-1,true,false)
		end
	else
		outputChatBox("#ff0000(Error): Shoma Wanted Darid!",thePlayer,255,255,255,true)
		StartRobPlayer[thePlayer] = nil
	end
end

addEvent("RobShopFinished",true)
addEventHandler("RobShopFinished",getRootElement(),function()
	if getElementData(source,"inRobShop") == true then
		x,y,z = getElementPosition(source)
		mx,my,mz = getElementPosition(MarkerRob[StartRobPlayer[source]])
		local dis = getDistanceBetweenPoints3D(mx,my,mz,x,y,z)
		if dis <= 30 then
			Money = math.random(350000,500000)
			exports["[4L]Notification"]:addNotification(source,"Rob Be Etmam Resid, $"..Money.."","success")
			givePlayerMoney(source,Money)
			SendDaM("#ff0000(Rob-Log): #ffffffRob Shop #ff0000["..StartRobPlayer[source].."] #ffffffBe Etmam Resid, Pool Daryafti : #00ff00$"..Money.."")
			StartRobPlayer[source] = nil
		else
			exports["[4L]Notification"]:addNotification(source,"Rob Be Etmam Resid, Shoma Dar Makan Rob Naboodid","error")
			destroyElement(MarkerRob[StartRobPlayer[source]])
			StartRobPlayer[source] = nil
		end
	end
end)

-- -- -- -- -- -- -- -- -- -- -- -- [Thunderking] -- -- -- -- -- -- -- -- -- -- -- --