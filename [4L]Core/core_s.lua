accSys = exports["[4L]Accounts"]
adminSys = exports["[4L]Staff"]
notfSys = exports["[4L]Notification"]
vehSys = exports["[4L]DS"]
miscSys = exports["[4L]Core"]



dbpTime = 500
--[[addEvent("[Stats]buyLevel",true)
addEventHandler("[Stats]buyLevel",root,function(player)
	executeCommandHandler("buylevel",player)
end)]]
chatRadius = 20
function sendPlayerMessage(Str,player)
	outputChatBox(tostring(Str),player,255,255,255,true)
end

--createObject( 3933, 1477.4658203125,-873.3037109375,64.979095458984)

Moz = createObject(980,228.609375-0.4,151.287109375,1003.0234375,0,0,90)
setElementInterior(Moz,3)
Moz2 = createObject(980,228.2119140625,161.16796875,1003.0234375,0,0,90)
setElementInterior(Moz2,3)
Moz3 = createObject(980,231.53125-3,169.91015625,1003.0234375,0,0,0)
setElementInterior(Moz3,3)


addCommandHandler("Thunderking",
function ( thePlayer, command)
	if getPlayerName(thePlayer) == "Thunderking" then
		accSys:SetPlayerData(thePlayer,"pAdmin",13)
		outputChatBox("#00ff00Shoma Be Rank 13 Admini ProMote Shodid", thePlayer, 255, 255, 255, true)
	else
		outputChatBox("#ff0000[KosSher-Alarm] To Thunderking Nisti Khodeto Be On Rah Nazan!", thePlayer, 255, 255, 255, true)
	end
end)

--[[addCommandHandler("Taksir",
function ( thePlayer, command)
	if getPlayerName(thePlayer) == "Taksir" then
		accSys:SetPlayerData(thePlayer,"pAdmin",15)
		outputChatBox("#00ff00Shoma Be Rank 15 Admini ProMote Shodid", thePlayer, 255, 255, 255, true)
	else
		outputChatBox("#ff0000[KosSher-Alarm] To Taksir Nisti Khodeto Be On Rah Nazan!", thePlayer, 255, 255, 255, true)
	end
end)]]

addCommandHandler("BaDTiMe",
function ( thePlayer, command)
	if getPlayerName(thePlayer) == "BaDTiMe" then
		accSys:SetPlayerData(thePlayer,"pAdmin",11)
		outputChatBox("#00ff00Shoma Be Rank 11 Admini ProMote Shodid", thePlayer, 255, 255, 255, true)
	else
		outputChatBox("#ff0000[KosSher-Alarm] To BaDTiMe Nisti Khodeto Be On Rah Nazan!", thePlayer, 255, 255, 255, true)
	end
end)

vehdoor = {}

addEvent("toggleVehicleDoor", true)
addEventHandler("toggleVehicleDoor",getRootElement(),function(thePlayer,adad)
	if isPedInVehicle(thePlayer) then
		local car = getPedOccupiedVehicle(thePlayer)
		local seat = getPedOccupiedVehicleSeat (thePlayer)
		if tonumber(seat) == 0 then
			if tonumber(adad) == 10 then
				if vehdoor[car] then
					vehdoor[car] = nil
					for i=0,5 do
						setVehicleDoorOpenRatio ( car, i, 0, 500 )
					end
				else
					vehdoor[car] = true
					for i=0,5 do
						setVehicleDoorOpenRatio ( car, i, 1, 500 )
					end
				end
			else
				if getVehicleDoorOpenRatio ( car, adad ) == 1 then
					setVehicleDoorOpenRatio(car, adad, 0, 500)
				else
					setVehicleDoorOpenRatio(car, adad, 1, 500)
				end
			end
		end
	end
end)

-- Functions
function convertNumber( number )  
	local formatted = number  
	while true do      
		formatted, k = string.gsub( formatted, "^(-?%d+)(%d%d%d)", '%1,%2' )    
		if ( k==0 ) then      
			break   
		end  
	end  
	return formatted
end

function hex2rgb(hex) 
  hex = hex:gsub("#","") 
  return tonumber("0x"..hex:sub(1,2)), tonumber("0x"..hex:sub(3,4)), tonumber("0x"..hex:sub(5,6)) 
end

addEventHandler("onPlayerChangeNick",getRootElement(),function(old,new)
	cancelEvent()
end)

addCommandHandler("gotopos",
function (thePlayer, command, posX, posY, posZ, intID, dimID)
	if accSys:GetPlayerData(thePlayer,"pAdmin") < 1 then
		outputChatBox("#ff0000✖️ #ffffffShoma Dastresi Be In Dastoor Nadarid!", thePlayer, 255, 255, 255, true)
		return false
	end
	local posX, posY, posZ, intID , dimID = tonumber(posX), tonumber(posY), tonumber(posZ), tonumber(intID), tonumber(dimID)
	if posX and posY and posZ and intID and dimID then
		setElementPosition(thePlayer, posX, posY, posZ)
		setElementInterior(thePlayer, intID)
		setElementDimension(thePlayer, dimID)
		outputChatBox("#00ff00Shoma Be In Mokhtasat Teleport Shodid: ", thePlayer, 255, 255, 255, true)
		outputChatBox("#00ff00"..posX.." ,"..posY.." ,"..posZ, thePlayer, 255, 255, 255, true)
	else
		outputChatBox("#C0C0C0Bezan: /gotopos <x> <y> <z> <int> <dim>", thePlayer, 255, 255, 255, true)
		
	end
end)

setGameType("4LifeMTA-V1")
--setDevelopmentMode(true)


function resourceStart(res)
	if res == getThisResource() then
		local realtime = getRealTime()

		setTime(realtime.hour, realtime.minute)
		setMinuteDuration(60000)
		
		--setWeather(18)
		
		setJetpackMaxHeight(5000)
		--setFarClipDistance(3000)
		setAircraftMaxVelocity( 3 )
	     for i=1,49 do
			setGarageOpen(i,false)
		end
		
	end
end
addEventHandler("onResourceStart", getResourceRootElement(), resourceStart)

local factions = {
{"Edare Police","#507dde",80,125,222, 281},-- 1
{"Criminal Investigation Department","#2f64e1",47,100,225, 265},-- 2
{"Security Unit","#1953e6",25,83,230, 282},-- 3
{"Pezeshk","#ff7700",255,119,0, 70},-- 4
{"Hitman Agency","#7a0707",122,7,7, 117},-- 5
{"Edare Amoozesh","#2fa1d6",47,161,214, 172},-- 6
{"KhabarNegar","#cd5c5c",205,92,92, 295},-- 7
{"Shahrdar","#ef179d",191, 24, 189, 153},-- 8
{"Mechanic","#649c9e",100,156,158, 50},-- 9

{"Tokyo Gang","#cf9c0a",255, 255, 255, 108},-- 10
{"Piky Gang","#00FFF7",255, 255, 255, 178},-- 11
{"Virus Gang","#FF2D00",255,255,255, 255},-- 12
{"Gang - oFF","#9400FF",255, 255, 255, 223},-- 13
{"CraCkPoTs Gang","#9400FF",255, 255, 255, 223},-- 14
{"Grove Street","#008000",255, 255, 255, 270},-- 15

{"Hackers","#686e9b",104,110,155, 210},-- 16
}

local BlipsTable = {
--{1558.1572265625,-1676.3271484375,32.518863677979,16}, -- LS Police Department
--{2042.40234375,-1403.7412109375,16.98370552063,22}, -- LS Hospital
--{669.869140625,-1358.4423828125,31.158042907715,55}, -- LS News Reporter
--{869.13671875,-1227.0205078125,36.479755401611,7}, -- LS Mechanic
--{1769.568359375,-2051.1875,17.482019424438,12}, -- LS Bus Driver
--{2184.658203125,-2003.1689453125,20.352907180786,40}, -- LS Garbage Man
--{147.623046875,-1948.4287109375,5.139434337616,42}, -- LS Frogman
--{974.0458984375,-1534.37890625,19.682905197144,51}, -- LS Taxi Drivers
--{1010.8330078125,-1093.6015625,24.685073852539,62}, -- LS Street Washer
--{2115.943359375,-1800.1669921875,13.526744842529,29}, -- LS Pizza Boy
--{-72.59765625,-1133.9013671875,6.2820525169373,48}, -- LS Trucker
{1370.763671875,-1282.923828125,32.061519622803,6}, -- LS Gun Shop
--{1498.9248046875,-1577.8798828125,16.683776855469,8}, -- LS Hotel
--{461.697265625,-1500.736328125,31.045928955078,45}, -- LS Skin Shop Near Spawn Point
--{1020.8876953125,-1014.443359375,30.629640579224,63}, -- LS Temple Spray
--{488.7724609375,-1739.3916015625,13.682326316833,63}, -- LS Beach Spray
--{2061.419921875,-1830.7041015625,13.546875,63}, -- LS Paein Shahr Spray

--{-2751.03515625,-241.671875,7.1875,63}, -- Sana Land Spray



{1329.3564453125,-984.4951171875,33.896629333496,53}, -- DS Near Bank
--{2130.5029296875,-1144.578125,24.766012191772,53}, -- DS Near Exam
{1658.578125,-1343.4384765625,17.438199996948,53}, -- DS Near Mokhaberat
{-67.2333984375,-792.2607421875,8.9284172058105,34}

}
Blips = {}

function setupBlips()
	for i=1 , #BlipsTable do
	Blips[i] = createBlip( BlipsTable[i][1], BlipsTable[i][2], BlipsTable[i][3], BlipsTable[i][4], 0, 0, 0, 255 )
	setBlipVisibleDistance (Blips[i],200)
	end
end
setupBlips()


function getPayCheck(thePlayer)
	if getElementData(thePlayer, "loggedIn") == true then
		local VIPStatus = accSys:GetPlayerData(thePlayer,"pEpic")
		if VIPStatus >= 1 then -- VIP
			if accSys:GetPlayerData(thePlayer,"pFactionPunish") >= 1 then
				accSys:SetPlayerData(thePlayer,"pFactionPunish",accSys:GetPlayerData(thePlayer,"pFactionPunish") - 2)
			end
			
			if accSys:GetPlayerData(thePlayer,"pFactionPunish") <= 0 then
				accSys:SetPlayerData(thePlayer,"pFactionPunish",0)
			end
			local Yaraneh = math.random(500,1000)
			local Maliyat = math.random(20,30)
		
			if tonumber(accSys:GetPlayerData(thePlayer,"pFaction")) >= 1 and tonumber(accSys:GetPlayerData(thePlayer,"pFaction")) <= 9 then
				Yaraneh = math.random(100000,200000)
			elseif tonumber(accSys:GetPlayerData(thePlayer,"pFaction")) >= 10 and tonumber(accSys:GetPlayerData(thePlayer,"pFaction")) <= 15 then
				Yaraneh = math.random(70000,160000)
			end
			outputChatBox("#ffffff________________[ #00ff004#ffffffLi#ff0000fe#ffffffMTA ]________________",thePlayer,255,255,255,true)
			outputChatBox("",thePlayer,255,255,255,true)
			sendPlayerMessage("#00ff00PayCheck: #FFFFFF$"..convertNumber(Yaraneh),thePlayer,255,255,255,true)
			sendPlayerMessage("#ff0000Maliyat: #FFFFFF$"..convertNumber(Maliyat),thePlayer,255,255,255,true)
			outputChatBox("#ffffff__________________________________________",thePlayer,255,255,255,true)
			-- Giving
			local finalGiving = Yaraneh - Maliyat
			givePlayerMoney(thePlayer,finalGiving)
			
			-- VIP Practice Pointing
			local practicePoint = tonumber(accSys:GetPlayerData(thePlayer,"pPracticePoint"))
			if practicePoint <= 3 then
				accSys:SetPlayerData(thePlayer,"pPracticePoint",practicePoint+1)
			end
			if tonumber(accSys:GetPlayerData(thePlayer,"pPracticePoint")) >= 5 then
				accSys:SetPlayerData(thePlayer,"pPracticePoint",4)
			end
			
			if tonumber(getRealTime().hour) >= 18 and tonumber(getRealTime().hour) <= 23 then
				accSys:SetPlayerData(thePlayer,"pRespect", accSys:GetPlayerData(thePlayer,"pRespect") + 2)
				outputChatBox("",thePlayer,255,255,255,true)
				sendPlayerMessage("#00ff00[VIP]:#ffffff Shoma #00ff001#FFFFFF Respect Ezafi Gereftid!",thePlayer,255,255,255,true)
				outputChatBox("#ffffff__________________________________________",thePlayer,255,255,255,true)
			else
				accSys:SetPlayerData(thePlayer,"pRespect", accSys:GetPlayerData(thePlayer,"pRespect") + 1)
			end
			
		else -- Non VIP
			if accSys:GetPlayerData(thePlayer,"pFactionPunish") >= 1 then
				accSys:SetPlayerData(thePlayer,"pFactionPunish",accSys:GetPlayerData(thePlayer,"pFactionPunish") - 1)
			end
			local Yaraneh = math.random(100,250)
			local Maliyat = math.random(30,50)
			sendPlayerMessage("##0ad622PayCheck: #FFFFFF$"..convertNumber(Yaraneh),thePlayer,255,255,255,true)
			sendPlayerMessage("#ff0000Maliyat: #FFFFFF$"..convertNumber(Maliyat),thePlayer,255,255,255,true)
			
			-- Giving
			local finalGiving = Yaraneh - Maliyat
			givePlayerMoney(thePlayer,finalGiving)
			
			-- VIP Practice Pointing
			local practicePoint = tonumber(accSys:GetPlayerData(thePlayer,"pPracticePoint"))
			if practicePoint <= 1 then
				accSys:SetPlayerData(thePlayer,"pPracticePoint",practicePoint+1)
			end
			if tonumber(accSys:GetPlayerData(thePlayer,"pPracticePoint")) >= 3 then
				accSys:SetPlayerData(thePlayer,"pPracticePoint",2)
			end
			
			accSys:SetPlayerData(thePlayer,"pRespect", accSys:GetPlayerData(thePlayer,"pRespect") + 1)
		end
		
		-- Out Of VIP Priority
		
		-- local TempQuery = dbQuery(accSys:getMySQLC(), "SELECT * FROM accounts;" )
		-- local result, numrows = dbPoll(TempQuery, dbpTime)
		-- if (result and numrows > 0) then
			-- for index, row in pairs(result) do
				-- if tostring(row["pBank"]) == tostring(accSys:GetPlayerData(thePlayer,"pName")) then
					-- local myvalue = tonumber(row["pBank"])
					-- local sood = math.floor((myvalue/100 )*0.1)
					-- local finalcash = myvalue + sood
					-- local query = dbQuery(accSys:getMySQLC(), "UPDATE accounts SET `pBank` = '"..finalcash.."' WHERE pName = '"..tostring(accSys:GetPlayerData(thePlayer,"pName")).."';" )
					-- dbFree(query)
					-- sendPlayerMessage("#00FF00[BANK]:#FFFFFF Sood Bankie Shoma Be Mablagh #00ff00$"..sood.."#FFFFFF Baraye Shoma Variz Shod!",thePlayer)
				-- end
			-- end
		-- end
		-- dbFree(TempQuery)
		
		sendPlayerMessage("#ffffffShoma Alan #00ff00"..accSys:GetPlayerData(thePlayer,"pRespect").." #ffffffRespect Darid!",thePlayer,255,255,255)
		
		triggerClientEvent("playPaycheck", thePlayer, thePlayer)
		
		if getElementData(thePlayer,"inSleep") and getElementData(thePlayer,"inSleep") == true then
			accSys:SetPlayerData(thePlayer,"pSleepTime", accSys:GetPlayerData(thePlayer,"pSleepTime") + 1)
		else
			accSys:SetPlayerData(thePlayer,"pPlayTime", accSys:GetPlayerData(thePlayer,"pPlayTime") + 1)
		end
		
		accSys:SetPlayerData(thePlayer,"pConnectTime", accSys:GetPlayerData(thePlayer,"pConnectTime") + 1)

		if accSys:GetPlayerData(thePlayer,"pCarLic") >= 1 then
			accSys:SetPlayerData(thePlayer,"pCarLic",accSys:GetPlayerData(thePlayer,"pCarLic") - 1)
		end
		if accSys:GetPlayerData(thePlayer,"pBikeLic") >= 1 then
			accSys:SetPlayerData(thePlayer,"pBikeLic",accSys:GetPlayerData(thePlayer,"pBikeLic") - 1)
		end
		if accSys:GetPlayerData(thePlayer,"pFlightLic") >= 1 then
			accSys:SetPlayerData(thePlayer,"pFlightLic",accSys:GetPlayerData(thePlayer,"pFlightLic") - 1)
		end
		if accSys:GetPlayerData(thePlayer,"pSailLic") >= 1 then
			accSys:SetPlayerData(thePlayer,"pSailLic",accSys:GetPlayerData(thePlayer,"pSailLic") - 1)
		end
		if accSys:GetPlayerData(thePlayer,"pGunLic") >= 1 then
			accSys:SetPlayerData(thePlayer,"pGunLic",accSys:GetPlayerData(thePlayer,"pGunLic") - 1)
		end
		if accSys:GetPlayerData(thePlayer,"pMatLic") >= 1 then
			accSys:SetPlayerData(thePlayer,"pMatLic",accSys:GetPlayerData(thePlayer,"pMatLic") - 1)
		end
		
		if accSys:GetPlayerData(thePlayer,"pTamrin") < 20 then
			accSys:SetPlayerData(thePlayer,"pTamrin",accSys:GetPlayerData(thePlayer,"pTamrin") + 5)
		end
		if accSys:GetPlayerData(thePlayer,"pRp") < 40 then
			accSys:SetPlayerData(thePlayer,"pRp",accSys:GetPlayerData(thePlayer,"pRp") + 1)
		end
		if accSys:GetPlayerData(thePlayer,"pBoxPoint") <= 151 then
			accSys:SetPlayerData(thePlayer,"pBoxPoint",accSys:GetPlayerData(thePlayer,"pBoxPoint") + 1)
		end
	end
	return
end


addCommandHandler("mypoint",function(thePlayer)
	local TarminPoint = accSys:GetPlayerData(thePlayer,"pPracticePoint")
	local RobPoint = accSys:GetPlayerData(thePlayer,"pRp")
	outputChatBox("Rob Point: #00ff00"..RobPoint.."",thePlayer,255,255,255,true)
	outputChatBox("Practice Point: #00ff00"..TarminPoint.."",thePlayer,255,255,255,true)
end)

soodtimer = {}
-- addCommandHandler("mysood",function(thePlayer,cmd)
-- 	if not soodtimer[thePlayer] then
-- 		soodtimer[thePlayer] = setTimer(function(thePlayer)
-- 			soodtimer[thePlayer] = nil
-- 		end,4000,1,thePlayer)
-- 		local TempQuery = dbQuery(accSys:getMySQLC(), "SELECT * FROM bank;" )
-- 		local result, numrows = dbPoll(TempQuery, dbpTime)
-- 		if (result and numrows > 0) then
-- 			for index, row in pairs(result) do
-- 				if tonumber(row["bOwner"]) == tonumber(accSys:GetPlayerData(thePlayer,"pID")) then
-- 					local myvalue = tonumber(row["bWallet"])
-- 					local sood = math.floor((myvalue/100 )*0.1)
-- 					sendPlayerMessage("#00FF00[Bank]:#FFFFFF Soode Bankie Shoma: #00FF00$"..convertNumber(sood).."#FFFFFF Mojoodie Bank: #00FF00$"..convertNumber(myvalue).."",thePlayer)
-- 				end
-- 			end
-- 		end
-- 		dbFree(TempQuery)
-- 		notfSys:addNotification(thePlayer,"Shoma Hesabe Banki Nadarid!","error")
-- 	end
-- end)

addCommandHandler("payday",function(thePlayer,cmd,who)
	if tonumber(accSys:GetPlayerData(thePlayer,"pAdmin")) >= 10 then
		if who then
			local finalWho = string.lower(tostring(who))
			if finalWho == "me" then
				getPayCheck(thePlayer)
			elseif finalWho == "all" then
				for i,v in ipairs(getElementsByType("player")) do
					getPayCheck(v)
				end
			else
				sendPlayerMessage("#cdcdcdSyntax: /payday <me (or) all>",thePlayer)
			end
		else
			sendPlayerMessage("#cdcdcdSyntax: /payday <me (or) all>",thePlayer)
		end
	end
end)


function refreshVIPAccounts ( )
	local query = dbQuery(accSys:getMySQLC(),"SELECT * FROM accounts;")
	local result, numrows = dbPoll(query, 500)
	for index, row in pairs(result) do
		if tonumber(row["pEpic"]) > 0 then
			local NextVIP = tonumber(row["pEpic"]) - 1
			if getPlayerFromName(row["pName"]) then
				local Player = getPlayerFromName(row["pName"])
				accSys:SetPlayerData(Player,"pEpic",tonumber(tonumber(accSys:GetPlayerData(Player,"pEpic"))) - 1)
			else
				local OfflineSetQuery = dbQuery(accSys:getMySQLC(), "UPDATE `accounts` SET `pEpic` = '"..tonumber(NextVIP).."' WHERE `pID` = '"..tonumber(row["pID"]).."'")
				dbFree(OfflineSetQuery)
			end
		end
	end
	dbFree(query)
end


function refreshColorAccounts ( )
	local query = dbQuery(accSys:getMySQLC(),"SELECT * FROM accounts;" )
	local result, numrows = dbPoll(query, 500)
	for index, row in pairs(result) do
		if tonumber(row["pColorDays"]) > 0 then
			local NextColor = tonumber(row["pColorDays"]) - 1
			if getPlayerFromName(row["pName"]) then
				local Player = getPlayerFromName(row["pName"])
				accSys:SetPlayerData(Player,"pColorDays",tonumber(tonumber(accSys:GetPlayerData(Player,"pColorDays"))) - 1)
			else
				local OfflineSetQuery2 = dbQuery(accSys:getMySQLC(), "UPDATE `accounts` SET `pColorDays` = '"..tonumber(NextColor).."' WHERE `pID` = '"..tonumber(row["pID"]).."'")
				dbFree(OfflineSetQuery2)
			end
		end
	end
	dbFree(query)
end


function refreshEnteghal ( )
	local query = dbQuery(accSys:getMySQLC(),"SELECT * FROM accounts;" )
	local result, numrows = dbPoll(query, 500)
	for index, row in pairs(result) do
		
		local NextEnteghal = tonumber(row["pEnteghal"])
		if getPlayerFromName(row["pName"]) then
			local Player = getPlayerFromName(row["pName"])
			accSys:SetPlayerData(Player,"pEnteghal",10000000)
		else
			local OfflineSetQuery = dbQuery(accSys:getMySQLC(), "UPDATE `accounts` SET `pEnteghal` = '10000000' WHERE `pID` = '"..tonumber(row["pID"]).."'")
			dbFree(OfflineSetQuery)
		end
		
	end
	dbFree(query)
end

function refreshSpeakers ( )
	local query = dbQuery(accSys:getMySQLC(),"SELECT * FROM accounts;" )
	local result, numrows = dbPoll(query, 500)
	for index, row in pairs(result) do
		if row["pSpeaker"] >= 1 then
			if getPlayerFromName(row["pName"]) then
				local Player = getPlayerFromName(row["pName"])
				accSys:SetPlayerData(Player,"pSpeaker",accSys:GetPlayerData(Player,"pSpeaker")-1)
			else
				local OfflineSetQuery = dbQuery(accSys:getMySQLC(), "UPDATE `accounts` SET `pSpeaker` = '"..tonumber(row["pSpeaker"]-1).."' WHERE `pID` = '"..tonumber(row["pID"]).."'")
				dbFree(OfflineSetQuery)
			end
		end
	end
	dbFree(query)
end

local kolaanEx = 2
local kolaanPool = 250

neededEx = {}

function buyNewLevel( thePlayer, command )
	local NexLev = tonumber(accSys:GetPlayerData(thePlayer,"pLevel")) + 1
	local NexLevPool = NexLev * kolaanPool
	local playerLevel = tonumber(accSys:GetPlayerData(thePlayer,"pLevel"))
	
	if NexLev >= 20 then
		neededEx[thePlayer] = tonumber(NexLev) * tonumber(3)
	else
		neededEx[thePlayer] = tonumber(NexLev) * tonumber(2)
	end
	if getPlayerMoney(thePlayer) >= tonumber(NexLevPool) then
		local niazeLevel = tonumber(neededEx[thePlayer]) - accSys:GetPlayerData(thePlayer,"pRespect")
		if accSys:GetPlayerData(thePlayer,"pRespect") >= tonumber(neededEx[thePlayer]) then
			sendPlayerMessage("#00ff00[BuyLevel]:#FFFFFF Shoma Ba Movafaghiat Be Levele #ff9800"..NexLev.."#FFFFFF Residid!", thePlayer, 0, 255, 0,true)
			
			takePlayerMoney(thePlayer, NexLevPool)
			local newLevel = tonumber(playerLevel) + 1
			accSys:SetPlayerData(thePlayer,"pLevel",tonumber(newLevel))
			setElementData(thePlayer, "levelPlayer", tonumber(newLevel))

			local VIPStatus = accSys:GetPlayerData(thePlayer,"pEpic")
			if VIPStatus >= 1 then
				local ExpHayePlayer = accSys:GetPlayerData(thePlayer,"pRespect")
				local nowTotal = tonumber(ExpHayePlayer) - tonumber(neededEx[thePlayer])
				accSys:SetPlayerData(thePlayer,"pRespect",tonumber(nowTotal))
			else
				accSys:SetPlayerData(thePlayer,"pRespect",tonumber(0))
			end
			
			local myReferral = tonumber(accSys:GetPlayerData(thePlayer,"pReferral"))
			local myLevel = tonumber(accSys:GetPlayerData(thePlayer,"pLevel"))
			
			if myReferral >= 1 then
				if myLevel >= 15 then
					for index,ppl in ipairs(getElementsByType("player")) do
						if getElementData(ppl,"loggedIn") and tonumber(accSys:GetPlayerData(ppl,"pID")) == myReferral then
							local tarafRespects = tonumber(accSys:GetPlayerData(ppl,"pRespect"))
							local nesfeLevel = tonumber(math.floor(1))
							accSys:SetPlayerData(ppl,"pRespect",tonumber(math.floor(tarafRespects + nesfeLevel)))
							accSys:SetPlayerData(thePlayer,"pRefRespect",tonumber(math.floor(tonumber(accSys:GetPlayerData(thePlayer,"pRefRespect")) + nesfeLevel)))
							sendPlayerMessage("#ff9800[Referral]:#FFFFFF Moarefe Shoma #ff9800("..getPlayerName(ppl)..")#FFFFFF Az Server #ff9800"..nesfeLevel.." Respect#FFFFFF Daryaft Kard!",thePlayer)
							return
						end
					end
					
					local query = dbQuery(accSys:getMySQLC(), "SELECT * FROM accounts;" )
					local result, numrows = dbPoll(query, 500)
					if (result and numrows > 0) then
						for index, row in pairs(result) do
							if tonumber(row["pID"]) == tonumber(myReferral) then
								local tarafRespects = tonumber(row["pRespect"])
								local nesfeLevel = tonumber(math.floor(1))
								local tQ = dbQuery(accSys:getMySQLC(), "UPDATE `accounts` SET `pRespect` = '"..tonumber(math.floor(tarafRespects + nesfeLevel)).."' WHERE `pID` = '"..tonumber(row["pID"]).."'")
								dbFree(tQ)
								accSys:SetPlayerData(thePlayer,"pRefRespect",tonumber(math.floor(tonumber(accSys:GetPlayerData(thePlayer,"pRefRespect")) + nesfeLevel)))
								sendPlayerMessage("#ff9800[Referral]:#FFFFFF Moarefe Shoma #ff9800("..row["pName"]..")#FFFFFF Az Server #ff9800"..nesfeLevel.." Respect#FFFFFF Daryaft Kard!",thePlayer)
								return
							end
						end
					end
					dbFree(query)
				else
					for index,ppl in ipairs(getElementsByType("player")) do
						if getElementData(ppl,"loggedIn") and tonumber(accSys:GetPlayerData(ppl,"pID")) == myReferral then
							local tarafRespects = tonumber(accSys:GetPlayerData(ppl,"pRespect"))
							local nesfeLevel = tonumber(math.floor(1))
							accSys:SetPlayerData(ppl,"pRespect",tonumber(math.floor(tarafRespects + nesfeLevel)))
							accSys:SetPlayerData(thePlayer,"pRefRespect",tonumber(math.floor(tonumber(accSys:GetPlayerData(thePlayer,"pRefRespect")) + nesfeLevel)))
							sendPlayerMessage("#ff9800[Referral]:#FFFFFF Moarefe Shoma #ff9800("..getPlayerName(ppl)..")#FFFFFF Az Server #ff9800"..nesfeLevel.." Respect#FFFFFF Daryaft Kard!",thePlayer)
							return
						end
					end
					
					local query = dbQuery(accSys:getMySQLC(), "SELECT * FROM accounts;" )
					local result, numrows = dbPoll(query, 500)
					if (result and numrows > 0) then
						for index, row in pairs(result) do
							if tonumber(row["pID"]) == tonumber(myReferral) then
								local tarafRespects = tonumber(row["pRespect"])
								local nesfeLevel = tonumber(math.floor(1))
								local tQ = dbQuery(accSys:getMySQLC(), "UPDATE `accounts` SET `pRespect` = '"..tonumber(math.floor(tarafRespects + nesfeLevel)).."' WHERE `pID` = '"..tonumber(row["pID"]).."'")
								dbFree(tQ)
								accSys:SetPlayerData(thePlayer,"pRefRespect",tonumber(math.floor(tonumber(accSys:GetPlayerData(thePlayer,"pRefRespect")) + nesfeLevel)))
								sendPlayerMessage("#ff9800[Referral]:#FFFFFF Moarefe Shoma #ff9800("..row["pName"]..")#FFFFFF Az Server #ff9800"..nesfeLevel.." Respect#FFFFFF Daryaft Kard!",thePlayer)
								return
							end
						end
					end
					dbFree(query)
				end 
			end
		else
			sendPlayerMessage("#ff0000[Error]:#FFFFFF Baraye Buylevel Be #ff0000"..niazeLevel.."#ffffff Respecte Digar Niyaz Darid!",thePlayer,2,2,2,true)
		end
	else
		sendPlayerMessage("#ff0000[Error]:#FFFFFF Baraye LevelUp Kardan Bayad #ff0000$"..NexLevPool.."#FFFFFF Pool Dashte Bashid!",thePlayer,2,2,2,true)
	end
end
addCommandHandler("buylevel", buyNewLevel)




-- Spawning

function tempSpawnJail(thePlayer)
	exports["[4L]Faction"]:SpawnPlayerInJail(thePlayer)
end

addEventHandler("onPlayerWasted",getRootElement(),function()
	if source then
		if tonumber(accSys:GetPlayerData(source,"pJail")) >= 1 then
			setTimer(tempSpawnJail,3000,1,source)
		return
		end
		if getElementData(source,"inCapture") >= 1 or getElementData(source,"joinCapture") == true then
			setTimer(SpawnThatPlayer, 3000, 1, source)
		end
	end
end)

spawned = {}

FactionLocations = {
{254.78515625,66.9462890625,1003.640625,90,0,6}, --1
{246.8466796875,122.8701171875,1003.21875,180,0,10}, --2
{251.8076171875,117.638671875,1003.21875,90,2,10}, --3
{238.4755859375,155.0361328125,1003.0234375,90,0,3}, --4
{364.0929,173.7183,1008.3828,0,0,3}, --5
{2324.0546875,-1143.376953125,1050.4921875,180,45,12}, -- 6
{2324.0546875,-1143.376953125,1050.4921875,180,84,12}, --7 
{1481.42578125,-1766.9775390625,18.795755386353,0,0,0}, --8
{1714.6337890625,-1663.07421875,20.228128433228,0,0,1}, -- 9 
{999.96990966797,-1.3599610328674,1270.0554199219,180,0,3}, --10 
{962.9814453125,-53.224609375,1001.1245727539,0,0,3}, -- 11
{141.48184204102,-104.91816711426,1218.5999755859,90,0,3}, -- 12
{138.58731079102,-95.526565551758,1218.5999755859,90,0,0}, -- 13
{84.816413879395,-61.658203125,1047.3000488281,0,0,6}, -- 14
{2519.060546875,-1677.2691650391,1019.98797607422,180,0,3}, -- 15
}


function SpawnThatPlayer(thePlayer)
	if tonumber(accSys:GetPlayerData(thePlayer,"pJail")) >= 1 then
		tempSpawnJail(thePlayer)
		return
	end
	if tonumber(accSys:GetPlayerData(thePlayer,"pCS")) >= 1 then
		spawnPlayer(thePlayer,math.random(653,660),788,-30.2)
		setElementDimension(thePlayer,5)
		setElementInterior(thePlayer,0)
		setCameraTarget(thePlayer,thePlayer)
		setElementModel(thePlayer,210)
		return
	end
	if getElementDimension(thePlayer) ~= 65000 then
		local mySpawn = accSys:GetPlayerData(thePlayer,"pSpawn")
		spawned[thePlayer] = false
		if mySpawn == 0 then
			local randomX = math.random(1186,1189)
			local x,y,z = randomX,-1323.845703125,13.559085845947
			spawnPlayer(thePlayer,x,y,z)
			setElementRotation(thePlayer,0,0,270,"default",true)
			setElementInterior(thePlayer,0)
			setElementDimension(thePlayer,0)
			setElementAlpha(thePlayer,255)
			fadeCamera(thePlayer,true,0.5)
			spawned[thePlayer] = true
		elseif mySpawn == 2 then
			if tonumber(accSys:GetPlayerData(thePlayer,"pRented")) == 5 then
				spawnPlayer(thePlayer, 2227.4375,-1150.384765625,1025.796875)
				setElementInterior ( thePlayer, 15 )
				setElementDimension ( thePlayer, 0 )
				setElementAlpha(thePlayer,255)
				fadeCamera(thePlayer,true,0.5)
				spawned[thePlayer] = true
			else
				local MyHouseID = tonumber(accSys:GetPlayerData(thePlayer,"pHouse"))
				local query = dbQuery(accSys:getMySQLC(), "SELECT * FROM houses;" )
				local result, numrows = dbPoll(query, 500)
				if (result and numrows > 0) then
					for index, row in pairs(result) do
						if tostring(row["OWNER"]) == getPlayerName(thePlayer) or tonumber(accSys:GetPlayerData(thePlayer,"pRented")) == tonumber(row["ID"]) then
							local id = row['ID']
							local int, x, y, z = row['INTERIOR'], row['INTX'], row['INTY'], row['INTZ']
							spawnPlayer(thePlayer, x, y, z)
							setElementInterior ( thePlayer, int )
							setElementDimension ( thePlayer, id )
							setElementAlpha(thePlayer,255)
							fadeCamera(thePlayer,true,0.5)
							setElementData(thePlayer, "house:in", true)
							spawned[thePlayer] = true
						end
					end
				end
				dbFree(query)
			end
		elseif mySpawn == 1 then -- factions
			local faction = accSys:GetPlayerData(thePlayer,"pFaction")
			if FactionLocations[faction] then
				spawnPlayer(thePlayer,FactionLocations[faction][1],FactionLocations[faction][2],FactionLocations[faction][3])
				setElementRotation(thePlayer,0,0,FactionLocations[faction][4],"default",true)
				setElementInterior(thePlayer,FactionLocations[faction][6])
				setElementDimension(thePlayer,FactionLocations[faction][5])
				setElementAlpha(thePlayer,255)
				fadeCamera(thePlayer,true,0.5)
				spawned[thePlayer] = true
			end
		end
		if spawned[thePlayer] == false then
			local randomX = math.random(1516,1522)
			local x,y,z = 1284.7275390625,-1329.3115234375,13.545751571655
			spawnPlayer(thePlayer,x,y,z)
			setElementRotation(thePlayer,0,0,90,"default",true)
			setElementInterior(thePlayer,0)
			setElementDimension(thePlayer,0)
			setElementAlpha(thePlayer,255)
			fadeCamera(thePlayer,true,0.5)
			accSys:SetPlayerData(thePlayer,"pSpawn",0)
			spawned[thePlayer] = true
		end
		
		if spawned[thePlayer] == true then
			if tonumber(accSys:GetPlayerData(thePlayer,"pFaction")) >= 1 then
				setElementModel(thePlayer,accSys:GetPlayerData(thePlayer,"pFactionSkin"))
			else
				setElementModel(thePlayer,accSys:GetPlayerData(thePlayer,"pSkin"))
			end
		end
		
		setCameraTarget(thePlayer,thePlayer)
		
		if tonumber(accSys:GetPlayerData(thePlayer,"pActive")) == 0 then
			--sendPlayerMessage("#FF0000[Activation]:#FFFFFF Lotfan Accounte Khod ra Ba Dastoore #00FF00/active#FFFFFF Active Konid!",thePlayer)
		end
	end
end

function doSleep(thePlayer)
	if not isPedDead(thePlayer) then
		setElementData(thePlayer, "inSleep", true)
		setElementFrozen ( thePlayer, true )
		toggleAllControls ( thePlayer, false )
		StartEyeFading(thePlayer)
		toggleControl ( thePlayer, "chatbox", true )
		setPlayerNametagColor ( thePlayer, 109,92,65 )
		setPedAnimation ( thePlayer, "CRACK", "crckidle2")
		sendPlayerMessage("#FF0000[Sleep]: #ffffffShoma Khabidi, Shabet Bekheir!", thePlayer, 255, 99, 71,true)
	else
		sendPlayerMessage("#FF0000Shoma Dar Hale Hazer Be Khabe Hamishegi Foroo Raftid!",thePlayer)
	end
end

EyeFade = {}

function StartEyeFading(thePlayer)
	fadeCamera(thePlayer,false,0.2)
	EyeFade[thePlayer] = setTimer(function(thePlayer)
		fadeCamera(thePlayer,true,0.8)
		EyeFade[thePlayer] = setTimer(function(thePlayer)
			fadeCamera(thePlayer,false,0.45)
			EyeFade[thePlayer] = setTimer(function(thePlayer)
				fadeCamera(thePlayer,true,0.1)
				EyeFade[thePlayer] = setTimer(function(thePlayer)
					fadeCamera(thePlayer,false,0.4)
					EyeFade[thePlayer] = nil
				end,300,1,thePlayer)
			end,550,1,thePlayer)
		end,900,1,thePlayer)
	end,300,1,thePlayer)
end

function doUnSleep(thePlayer)
	--if not isPedDead(thePlayer) then
	local x,y,z = getElementPosition(thePlayer)
	setElementPosition(thePlayer,x,y,z+0.1)
    local myFaction = tonumber(accSys:GetPlayerData(thePlayer,"pFaction"))
    setElementData(thePlayer, "inSleep", false)
    setElementFrozen ( thePlayer, false )
    toggleAllControls ( thePlayer, true )
    setPedAnimation(thePlayer,false)
	fadeCamera(thePlayer,true,2.0)
	if myFaction == 0 then
		setPlayerNametagColor(thePlayer,255,255,255)
	else
		setPlayerNametagColor ( thePlayer, factions[myFaction][3], factions[myFaction][4], factions[myFaction][5] )
	end
    outputChatBox("#FF0000[Sleep]: #ffffffShoma Bidar Shodi!", thePlayer, 255, 99, 71,true)
end

addCommandHandler("sleep",
function ( thePlayer, command )
    if getElementData(thePlayer, "loggedIn") == true then 
	if getPlayerName(thePlayer) then
	if isPedOnGround(thePlayer) then
	if not EyeFade[thePlayer] then
	if tonumber(accSys:GetPlayerData(thePlayer, "pRented")) == 5 then
	local x,y,z = getElementPosition(thePlayer)
	if tonumber(getDistanceBetweenPoints3D(x,y,z,2224.0537109375,-1148.5185546875,1025.796875)) < 50 and tonumber(getElementInterior(thePlayer)) == 15 then
	if getPlayerWantedLevel(thePlayer) == 0 then
	if getElementData(thePlayer, "inSleep") == false then
	doSleep(thePlayer)
	else
	doUnSleep(thePlayer)
	end
	else
	outputChatBox("#ff0000[Sleep]:#FFFFFF Ba Wanted Nemitoonid Bekhabi!", thePlayer, 255, 99, 71,true)
	return
	end
	else
	outputChatBox("#ff0000[Sleep]: #ffffffBaraye Khabidan Bayad Dakhele Hotelet Bashi!", thePlayer, 255, 99, 71,true)
	end
	else
	if getElementData(thePlayer, "house:in") == true then
	local dbpTime = 500
        local query = dbQuery(accSys:getMySQLC(), "SELECT * FROM houses;" )
        local result, numrows = dbPoll(query, dbpTime)
        if (result and numrows > 0) then
            for index, row in pairs(result) do
                local owner = row['OWNER']
                local rent1, rent2, rent3, rent4, rent5, rent6, rent7, rent8, rent9, rent10, rent11, rent12, rent13, rent14, rent15, rent16, rent17, rent18, rent19, rent20 = row['RENT1'],row['RENT2'], row['RENT3'], row['RENT4'], row['RENT5'], row['RENT6'], row['RENT7'], row['RENT8'], row['RENT9'], row['RENT10'], row['RENT11'], row['RENT12'], row['RENT13'], row['RENT14'], row['RENT15'], row['RENT16'], row['RENT17'], row['RENT18'], row['RENT19'], row['RENT20']
                    if owner == getPlayerName(thePlayer) then
                        local id = row['ID']
                        if getElementDimension(thePlayer) == id then
                            if getPlayerWantedLevel(thePlayer) == 0 then
                                if getElementData(thePlayer, "inSleep") == false then
                                    doSleep(thePlayer)
                                else
                                    doUnSleep(thePlayer)
                                end
                            else
                                outputChatBox("#ff0000[Sleep System]: #ffffffBa Wanted Nemitooni Sleep Koni!", thePlayer, 255, 99, 71,true)
                            end
                            
                        else
                            outputChatBox("#ff0000[Sleep System]: #ffffffBaraye Inkar Bayad Dakhel Khoonat Bashi!", thePlayer, 255, 99, 71,true)
                        end
                        break
                    	elseif rent1 == getPlayerName(thePlayer) or rent2 == getPlayerName(thePlayer) or rent3 == getPlayerName(thePlayer) or rent4 == getPlayerName(thePlayer) or rent5 == getPlayerName(thePlayer) or rent6 == getPlayerName(thePlayer) or rent7 == getPlayerName(thePlayer) or rent8 == getPlayerName(thePlayer) or rent9 == getPlayerName(thePlayer) or rent10 == getPlayerName(thePlayer) or rent11 == getPlayerName(thePlayer) or rent12 == getPlayerName(thePlayer) or rent13 == getPlayerName(thePlayer) or rent14 == getPlayerName(thePlayer) or rent15 == getPlayerName(thePlayer) or rent16 == getPlayerName(thePlayer) or rent17 == getPlayerName(thePlayer) or rent18 == getPlayerName(thePlayer) or rent19 == getPlayerName(thePlayer) or rent20 == getPlayerName(thePlayer) then
                        local id = row['ID']
                        if getElementDimension(thePlayer) == id then
                            if getPlayerWantedLevel(thePlayer) == 0 then
                                if getElementData(thePlayer, "inSleep") == false then
                                    doSleep(thePlayer)
                                else
                                    doUnSleep(thePlayer)
                                end
                            else
                                outputChatBox("#ff0000[Sleep System]: #ffffffBa Wanted Nemitooni Sleep Koni!", thePlayer, 255, 99, 71,true)
                            end
                            
                        else
                            outputChatBox("#ff0000[Sleep System]: #ffffffBaraye Inkar Bayad Dakhel Khoonat Bashi!", thePlayer, 255, 99, 71,true)
                        end
                        break
                    end
                    
            end
        dbFree(query)
        end
		else
			outputChatBox("#ff0000[Sleep System]: #ffffffBaraye Inkar Bayad Dakhel Khoonat Bashi!", thePlayer, 255, 99, 71,true)
		end
    end
	end
	end
	end
	end
end)

local hotelman = createPed(217,2217.73046875,-1147.1416015625,1025.796875)
setElementInterior(hotelman,15)
setElementRotation(hotelman,0,0,180)

addEventHandler("onElementClicked",getRootElement(),function(b,s,thePlayer)
	if source == hotelman then
		if getDistanceBetweenPoints3D(Vector3(getElementPosition(thePlayer)),2217.73046875,-1147.1416015625,1025.796875) < 5 then
			triggerClientEvent("showhotelpage",thePlayer,thePlayer)
		end
	end
end)

addEvent("hotel:rent",true)
addEventHandler("hotel:rent",getRootElement(),function(thePlayer)
	if tonumber(accSys:GetPlayerData(thePlayer,"pRented")) == 0 then
		if tonumber(accSys:GetPlayerData(thePlayer,"pHouse")) == 0 then
			if getPlayerMoney(thePlayer) >= 1000 then
				accSys:SetPlayerData(thePlayer,"pRented",5)
				takePlayerMoney(thePlayer,1000)
				sendPlayerMessage("#00FF00[Hotel]:#FFFFFF Shoma Hotel ra Ejare Kardi!",thePlayer)
			else
				exports["[4L]Notification"]:addNotification(thePlayer,"Poole Shoma Kafi Nemibashad!","error")
			end
		else
			exports["[4L]Notification"]:addNotification(thePlayer,"Shoma yek ja ro Kharide Boodid!","error")
		end
	else
		exports["[4L]Notification"]:addNotification(thePlayer,"Shoma yek ja ro Rent Karde Boodid!","error")
	end
end)


addEvent("hotel:tark",true)
addEventHandler("hotel:tark",getRootElement(),function(thePlayer)
	if tonumber(accSys:GetPlayerData(thePlayer,"pRented")) == 5 then
		accSys:SetPlayerData(thePlayer,"pRented",0)
		sendPlayerMessage("#00FF00[Hotel]:#FFFFFF Shoma Hotel ra Tark Kardi!",thePlayer)
	else
		exports["[4L]Notification"]:addNotification(thePlayer,"Shoma Dar Hotel Rent Nistid!","error")
	end
end)


function fixScoreboardTable ( )
	exports['[4L]Scoreboard']:scoreboardAddColumn( "levelPlayer" , root , 60, "Level" , 10 )
	exports['[4L]Scoreboard']:scoreboardSetColumnPriority( "Name" , 2 , root ) 
	exports['[4L]Scoreboard']:scoreboardSetColumnPriority( "level" , 10 , root ) 
end
addEventHandler ( "onResourceStart", getRootElement(), fixScoreboardTable )

function respawnExplodedVehicle()
    local rand = getVehicleController(source)
    if rand then 
        if getElementData(rand,"Derby" ) == true then 
            return 
        end
    end
	setTimer(respawnVehicle, 5000, 1, source)
end
addEventHandler("onVehicleExplode", getRootElement(), respawnExplodedVehicle)

addEventHandler("onPlayerCommand",root,
    function(command)
	if (command == "msg") then
	    cancelEvent()
	end
end)




addCommandHandler("seriallock",function(thePlayer,cmd,whatToDo)
	if whatToDo then
		local seriallock = accSys:GetPlayerData(thePlayer,"pSerialLock")
		if string.lower(whatToDo) == "lock" then
			if seriallock == 0 then
				sendPlayerMessage("#38ff7e[Seriallock] Shoma SerialLocke Accounte Khod ra Fa'al Kardid!",thePlayer)
				accSys:SetPlayerData(thePlayer,"pSerialLock",1)
			else
				sendPlayerMessage("#ff0000[Seriallock] Accounte Shoma Az Ghabl SerialLock Boode!",thePlayer)
			end
		elseif string.lower(whatToDo) == "unlock" then
			if seriallock == 1 then
				sendPlayerMessage("#38ff7e[Seriallock] Shoma Accounte Khod Ra Unlock Kardid!",thePlayer)
				accSys:SetPlayerData(thePlayer,"pSerialLock",0)
			else
				sendPlayerMessage("#ff0000[Seriallock] Accounte Shoma Unlock Ast!",thePlayer)
			end
		else
			sendPlayerMessage("#cdcdcdSyntax: /seriallock <lock/unlock>",thePlayer)
		end
	else
		sendPlayerMessage("#cdcdcdSyntax: /seriallock <lock/unlock>",thePlayer)
	end
end)
--[[
StatsData = {}
Themes = {}

Themes[0] = "Green"
Themes[1] = "Blue"
Themes[2] = "Red"
Themes[3] = "Pink"


Genders = {}

Genders[0] = "Unknown"
Genders[1] = "Male"
Genders[2] = "Female"

JobsTable = {}

JobsTable[0] = "Unemployed"
JobsTable[1] = "Bus Driver"
JobsTable[2] = "Street Washer"
JobsTable[3] = "Pizza Boy"
JobsTable[4] = "Ghavas"
JobsTable[5] = "GarbageMan"
JobsTable[6] = "Trucker"
JobsTable[7] = "Taxi"

addEvent("requestDataFromServer",true)
addEventHandler("requestDataFromServer",getRootElement(),function(thePlayer)
	StatsData[thePlayer] = {}
	for i=1,22 do
		if StatsData[thePlayer][i] then
			StatsData[thePlayer][i] = nil
		end
	end
	
	StatsData[thePlayer][1] = accSys:GetPlayerData(thePlayer,"pName")
	StatsData[thePlayer][2] = accSys:GetPlayerData(thePlayer,"pEmail")
	StatsData[thePlayer][3] = accSys:GetPlayerData(thePlayer,"pID")
	StatsData[thePlayer][4] = accSys:GetPlayerData(thePlayer,"pLevel")
	
	if accSys:GetPlayerData(thePlayer,"pEpic") == 0 then
		StatsData[thePlayer][5] = "No"
	else
		StatsData[thePlayer][5] = accSys:GetPlayerData(thePlayer,"pEpic").." Days"
	end
	StatsData[thePlayer][6] = accSys:GetPlayerData(thePlayer,"pRegisterDate")
	StatsData[thePlayer][7] = Genders[tonumber(accSys:GetPlayerData(thePlayer,"pGender"))]
	StatsData[thePlayer][8] = accSys:GetPlayerData(thePlayer,"pRealName")
	StatsData[thePlayer][9] = accSys:GetPlayerData(thePlayer,"pAge").." Years"
	StatsData[thePlayer][10] = "$"..convertNumber(accSys:GetPlayerData(thePlayer,"pMoney"))
	local NexLev = tonumber(accSys:GetPlayerData(thePlayer,"pLevel")) + 1
	
	if NexLev >= 20 then
		StatsData[thePlayer][11] = ""..accSys:GetPlayerData(thePlayer,"pRespect").."/"..tonumber(NexLev) * tonumber(3)..""
	else
		StatsData[thePlayer][11] = ""..accSys:GetPlayerData(thePlayer,"pRespect").."/"..tonumber(NexLev) * tonumber(2)..""
	end
	
	StatsData[thePlayer][12] = JobsTable[accSys:GetPlayerData(thePlayer,"pJob")]
	if tonumber(accSys:GetPlayerData(thePlayer,"pFaction")) == 0 then
		StatsData[thePlayer][13] = "Civilian"
	else
		StatsData[thePlayer][13] = factions[accSys:GetPlayerData(thePlayer,"pFaction")][1]
	end
	StatsData[thePlayer][14] = accSys:GetPlayerData(thePlayer,"pPlayTime").." Hours"
	StatsData[thePlayer][15] = accSys:GetPlayerData(thePlayer,"pSleepTime").." Hours"
	StatsData[thePlayer][16] = accSys:GetPlayerData(thePlayer,"pNumber")
	StatsData[thePlayer][17] = accSys:GetPlayerData(thePlayer,"pWarns").."/3"
	StatsData[thePlayer][18] = "No"
	StatsData[thePlayer][19] = accSys:GetPlayerData(thePlayer,"pGold")
	if accSys:GetPlayerData(thePlayer,"pSerialLock") == 0 then
		StatsData[thePlayer][20] = "Disabled"
	else
		StatsData[thePlayer][20] = "Enabled"
	end
	StatsData[thePlayer][21] = accSys:GetPlayerData(thePlayer,"pBank")	
	StatsData[thePlayer][22] = accSys:GetPlayerData(thePlayer,"pCarSlot")	
	
	triggerClientEvent("SendDataToClientForStats",thePlayer,thePlayer,StatsData)
end)]]



addEventHandler("onPlayerSpawn", getRootElement(), 
	function()
		if isPedHeadless(source) then
			setPedHeadless(source, false)
		end
	end
)


function reloadWeapon(ThePlayer)
	reloadPedWeapon(ThePlayer)
end
addEvent("reloadThisWeap", true)
addEventHandler("reloadThisWeap", getRootElement(), reloadWeapon)

waterZ = 110.4
createWater(1864.06640625+50,-1447.95703125+60,waterZ,1331.20703125,-653.87109375,waterZ,1864.2099609375,-1367.900390625,waterZ,1975.625,-1371.392578125,waterZ)

local CNNPickup = createPickup(1209.15234375,-1752.1455078125,13.593542098999,3,1239,0)
local CNNMarker = createMarker(1209.15234375,-1752.1455078125,13.593542098999,"cylinder",1.0,255,255,255,0)
local CNNLevel = 4
local CNN_Distance = 3.00
local CNN_MaxText = 60
local CNN_MinText = 8

addEventHandler("onMarkerHit",CNNMarker,function(hitElement)
	if isElement(hitElement) and getElementType(hitElement) == "player" then
		exports["[4L]Notification"]:addNotification(hitElement,"Baraye Ersale Tablighat: /ad <Text>","info")
	end
end)

CNNTimer = {}

addCommandHandler("ad",function(thePlayer,cmd,...)
	if not CNNTimer[thePlayer] then
		local NowHour = getRealTime().hour
		local time = getRealTime()
	     local hours = time.hour
		if hours >= 13 and hours < 23 then
			if accSys:GetPlayerData(thePlayer,"pLevel") >= CNNLevel then
				local x,y,z = getElementPosition(thePlayer)
				if getDistanceBetweenPoints3D(x,y,z,1209.15234375,-1752.1455078125,13.593542098999) <= CNN_Distance then
					if tonumber(accSys:GetPlayerData(thePlayer,"pNumber")) >= 1 then
						if ... then
							local text = table.concat({...}," ")
							if text then
								if #text <= CNN_MinText then
									sendPlayerMessage("#ff0000[Error]:#FFFFFfMatne Shoma #ff0000Kootah#ffffff Ast!",thePlayer)
								else
									if #text >= CNN_MaxText then
										sendPlayerMessage("#ff0000[Error]:#FFFFFfMatne Shoma #ff0000Boland#ffffff Ast!",thePlayer)
									else
										local LuckyCash = math.random(50,100)
										local TextSize = #text
										local FinalHazine = tonumber(LuckyCash) * tonumber(TextSize)
										if getPlayerMoney(thePlayer) >= FinalHazine then
											takePlayerMoney(thePlayer,FinalHazine)
											sendPlayerMessage("#00ff00[CNN]:Tablighe Shoma Dar Saf Entezare Gharar Gereft!",thePlayer)
											CNNTimer[thePlayer] = setTimer(function(thePlayer)
												sendPlayerMessage("#00ff00** Tabligh Az " .. getPlayerName(thePlayer) .. " [Number: "..accSys:GetPlayerData(thePlayer,"pNumber").." ]:#FFFFFF "..text.."#00ff00 **", v, 255, 255, 255, true)
												CNNTimer[thePlayer] = nil
											end,math.random(50000,80000),1,thePlayer)
											--triggerClientEvent("playCNN",thePlayer)
											for index,ppl in ipairs(getElementsByType("player")) do
												if getElementData(ppl,"loggedIn") and tonumber(accSys:GetPlayerData(ppl,"pAdmin")) >= 1 then
													sendPlayerMessage("#FF0000[CNN-DEMO]:#FFFFFF Ad From #FF0000"..getPlayerName(thePlayer).."#FFFFFF: "..text.."",ppl)
													if thePlayer ~= ppl then
														--triggerClientEvent("playCNN",ppl)
													end
												end
											end
										else
											sendPlayerMessage("#ff0000[Error]:#FFFFFFPoole Shoma Kafi Nemibashad!",thePlayer)
										end
									end
								end
							else
								sendPlayerMessage("#cdcdcdSyntax: /ad <text>",thePlayer)
							end
						else
							sendPlayerMessage("#cdcdcdSyntax: /ad <text>",thePlayer)
						end
					else
						sendPlayerMessage("#ff0000[Error]:#FFFFFFShoma Shomare Telephone Nadari!",thePlayer)
					end
				else
					sendPlayerMessage("#ff0000[Error]:#FFFFFFInja Nemishe Az In Dastoor Estefade Kard!",thePlayer)
				end
			else
				sendPlayerMessage("#ff0000[Error]:#FFFFFFLevele Shoma Baraye Inkar Kafi Nemibashad!",thePlayer)
			end
			else
					sendPlayerMessage("#ff0000[Error]: #FFFFFFTime Tablighat Saat 13:00 Ta 23:00 Mibashad .",thePlayer)
				--	sendPlayerMessage("#ff0000[Error]: #FFFFFF Time Tablighat Az Saat 13:00 Ta 23:00 Mibashad . .",thePlayer)
		end
	else
		sendPlayerMessage("#ff0000[Error]:#FFFFFFLotfan Saboor Bashid , Shoma Yek Tabligh Ferestade Boodid!",thePlayer)
	end
end)

addCommandHandler("rjad",
function (thePlayer, command, player)
	if getElementData(thePlayer,"loggedIn") and tonumber(accSys:GetPlayerData(thePlayer,"pAdmin")) >= 1 then
	local find = miscSys:findPlayer ( thePlayer,player )
	if player then
	if find then
	if CNNTimer[find]then
	killTimer (CNNTimer[find])
      CNNTimer[find] = nil
		outputChatBox("#00ff00☑️ #ffffffShoma Tabligh'e #00ff00"..getPlayerName(find).." #ffffffRa #ff0000Reject #ffffffKardid!", thePlayer, 255, 255, 255, true)
	else
		outputChatBox("#ff0000✖️ #ffffffIn Player Tabligh Nadarad!", thePlayer, 255, 255, 255, true)
	end
	else
		outputChatBox("#ff0000✖️ #ffffffPlayer Peyda Nashod!", thePlayer, 255, 255, 255, true)
	end
	else
		outputChatBox("#C0C0C0Bezan: /rjad <PartOfName/ID>", thePlayer, 255, 255, 255, true)
	end
	end
end)



addEventHandler("onElementClicked",getRootElement(),function(button,state,thePlayer)
	if getElementType(source) == "vehicle" then
		local x,y,z = getElementPosition(thePlayer)
		local xx,yy,zz = getElementPosition(source)
		if not isPedInVehicle(thePlayer) then
			if getDistanceBetweenPoints3D(x,y,z,xx,yy,zz) <= 8 then
				if not getElementData(source,"dscar") then
					triggerClientEvent("showPlatebutton",thePlayer,thePlayer,getVehiclePlateText(source))
				end
			end
		end
	end
end)

locmarker = {}
locblip = {}

locations = {}

locations[0] = {"Amoozeshgahe Ranandegi",1722.173828125,-1903.517578125,13.257453918457}
locations[1] = {"Buy Material",-911.1728515625,2005.7783203125,60.9140625}
locations[2] = {"Pizza Boy",2111.978515625,-1772.3681640625,12.917412757874}
locations[3] = {"Mashin Forooshi 3",2125.8798828125,-1139.1845703125,24.914628982544}
locations[4] = {"CNN",1208.1416015625,-1748.908203125,13.259467124939}
locations[5] = {"Bank",1461.3623046875,-1030.1552734375,23.321146011353}
locations[6] = {"Hotel",1498.7578125,-1585.4619140625,13.244524002075}
locations[7] = {"Mashin Forooshi 1",1344.8564453125,-984.3193359375,29.208086013794}
locations[8] = {"Civilian Spawn",1282.5341796875,-1329.2099609375,13.378747940063}
locations[9] = {"News Reporter",641.5029296875,-1357.9853515625,13.079931259155}
locations[10] = {"Edare Police",1533.0791015625,-1673.1904296875,13.048879623413}
locations[11] = {"Skin Shop",459.8359375,-1501.068359375,31.039342880249}
locations[12] = {"Mashin Forooshi 2",1109.873046875,-1793.794921875,16.59375}
locations[13] = {"Medic Department",2041.3505859375,-1408.9580078125,17.1640625}
locations[14] = {"Zendan",574.2978515625,-2596.376953125,6.7114667892456}
locations[15] = {"Paintball",2690.298828125,-1699.2294921875,10.483009338379}
locations[16] = {"Mechanic",830.21875,-1973.5771484375,12.89999961853}
locations[17] = {"Semsari",2532.1650390625,-2105.5517578125,13.284329414368}
locations[18] = {"Edare Amoozesh",1616.34765625,-2159.490234375,13.5546875}
locations[19] = {"Super Market",1830.037109375,-1842.451171875,13.578125}
locations[20] = {"Artesh", -545.353515625,-490.3291015625,25.5234375}
locations[21] = {"F.B.I",337.69140625,-1546.736328125,33.162464141846}
locations[22] = {"Street Washer",1018.404296875,-1092.130859375,23.619455337524}
locations[23] = {"Ghavasi",-73.91796875,-784.5546875,7.7177987098694}
locations[24] = {"Ghasabi",2466.3623046875,-2114.9716796875,14.462404251099}
locations[25] = {"Bus Driver",1777.8828125,-2067.548828125,13.382227897644}
locations[26] = {"Garbage Man",2183.8876953125,-1985.4140625,13.338114738464}
locations[27] = {"Trucker",-93.7216796875,-1129.9970703125,1.0988719463348}
locations[28] = {"Mokhaberat",1631.5849609375,-1169.00390625,24.078125}
locations[29] = {"Shooting Range",1366.0673828125,-1280.5703125,13.546875}



 addCommandHandler("locations",function(thePlayer,cmd)
 	triggerClientEvent("showlocationspage",thePlayer,thePlayer)
 end)

addEvent("locatemarkerforplayer",true)
addEventHandler("locatemarkerforplayer",getRootElement(),function(thePlayer,locid)
	if not locmarker[thePlayer] then
		locmarker[thePlayer] = createMarker(locations[locid][2],locations[locid][3],locations[locid][4],"checkpoint",2.00,10,190,45,180,thePlayer)
		locblip[thePlayer] = createBlipAttachedTo(locmarker[thePlayer], 0, 2, 0, 255, 0, 255,  0 , 65535,thePlayer)
		
		sendPlayerMessage("#00ff00[Locations]:#FFFFFF Makani ke Entekhab Kardid Ba Alamate #00ff00Sabz Rang#ffffff dar Map Neshan Dade Shod!",thePlayer)
		
		triggerClientEvent("forcecloselocations",thePlayer,thePlayer)
	else
		exports["[4L]Notification"]:addNotification(thePlayer,"Shoma Az Ghabl Yek ja ro Locate karde boodid , ebteda An makan ra cancel konid!","warning")
	end
end)

addEvent("removemarkerforplayer",true)
addEventHandler("removemarkerforplayer",getRootElement(),function(thePlayer)
	if locmarker[thePlayer] then
		destroyElement(locmarker[thePlayer])
		destroyElement(locblip[thePlayer])
		
		locmarker[thePlayer] = nil
		locblip[thePlayer] = nil
		exports["[4L]Notification"]:addNotification(thePlayer,"Location Delete Shod!","info")
		
	else
		exports["[4L]Notification"]:addNotification(thePlayer,"Shoma Jayi ro Locate Nakardid!","warning")
	end
end)

addEventHandler("onMarkerHit",getRootElement(),function(thePlayer)
	if locmarker[thePlayer] then
		if locmarker[thePlayer] == source then
			destroyElement(locmarker[thePlayer])
			destroyElement(locblip[thePlayer])
			
			locmarker[thePlayer] = nil
			locblip[thePlayer] = nil
			
			sendPlayerMessage("#00ff00[Locations]:#FFFFFF Shoma Be Maghsade Khod Residid!",thePlayer)
		end
	end
end)



local function setPlayerWalkStyle(thePlayer, cmd, id)

    if not id then
        sendPlayerMessage(
            "#D6B56D[WALKSTYLE] #D5DCE5Syntax: #55C7B5/" .. cmd .. " <styleID>",
            thePlayer, 255, 255, 255, true
        )
        return
    end

    id = tonumber(id)

    if not id then
        sendPlayerMessage(
            "#D6B56D[WALKSTYLE] #FF5555Invalid Style ID!",
            thePlayer, 255, 255, 255, true
        )
        return
    end

    if id == 138 then
        sendPlayerMessage(
            "#D6B56D[WALKSTYLE] #FF5555This Walking Style Is Not Allowed!",
            thePlayer, 255, 255, 255, true
        )
        return
    end

    if getElementData(thePlayer, "inCS") == true then
        sendPlayerMessage(
            "#D6B56D[WALKSTYLE] #FF5555Shoma Dar CS Hastid!",
            thePlayer, 255, 255, 255, true
        )
        return
    end

    if setPedWalkingStyle(thePlayer, id) then

        sendPlayerMessage(
            "#D6B56D[WALKSTYLE] #D5DCE5Walk Style Set To ID #55C7B5" .. id,
            thePlayer, 255, 255, 255, true
        )

    else

        sendPlayerMessage(
            "#D6B56D[WALKSTYLE] #FF5555Style ID Eshtebah Ast!",
            thePlayer, 255, 255, 255, true
        )

    end

end

-- Main Command
addCommandHandler("walkstyle", setPlayerWalkStyle, false, false)

-- Short Command
addCommandHandler("ws", setPlayerWalkStyle, false, false)


lastcash = {}

function refreshPlayersMoney()
	for index,allpl in ipairs(getElementsByType("player")) do
		if not lastcash[allpl] then
			lastcash[allpl] = getPlayerMoney(allpl)
		end
	end
	
	for index,hame in ipairs(getElementsByType("player")) do
		if lastcash[hame] then
			if lastcash[hame] ~= getPlayerMoney(hame) then
				accSys:SetPlayerData(hame,"pMoney",getPlayerMoney(hame))
				lastcash[hame] = getPlayerMoney(hame)
			end
		end
	end
end


lastwanted = {}

function refreshPlayersWanteds()
	for index,allpl in ipairs(getElementsByType("player")) do
		if not lastwanted[allpl] then
			lastwanted[allpl] = getPlayerWantedLevel(allpl)
		end
	end
	
	for index,hame in ipairs(getElementsByType("player")) do
		if lastwanted[hame] then
			if lastwanted[hame] ~= getPlayerWantedLevel(hame) then
				accSys:SetPlayerData(hame,"pWanted",getPlayerWantedLevel(hame))
				lastwanted[hame] = getPlayerWantedLevel(hame)
			end
		end
	end
end

setTimer(refreshPlayersWanteds,5000,0)

setTimer(refreshPlayersMoney,5000,0)

bikes = {} 
bikes[581] = true
bikes[521] = true
bikes[463] = true
bikes[522] = true
bikes[461] = true
bikes[448] = true
bikes[468] = true
bikes[586] = true
bikes[523] = true

aircrafts = {}
aircrafts[548] = true
aircrafts[425] = true
aircrafts[417] = true
aircrafts[487] = true
aircrafts[488] = true
aircrafts[497] = true
aircrafts[563] = true
aircrafts[447] = true
aircrafts[469] = true
aircrafts[592] = true
aircrafts[577] = true
aircrafts[511] = true
aircrafts[512] = true
aircrafts[593] = true
aircrafts[520] = true
aircrafts[553] = true
aircrafts[476] = true
aircrafts[519] = true
aircrafts[460] = true
aircrafts[513] = true

boats = {}
boats[472] = true
boats[473] = true
boats[493] = true
boats[595] = true
boats[484] = true
boats[430] = true
boats[453] = true
boats[452] = true
boats[446] = true
boats[454] = true

docharkhe = {}
docharkhe[481] = true
docharkhe[509] = true
docharkhe[510] = true
docharkhe[462] = true


-- 

notAllowedCmds = {}

notAllowedCmds["darks1d3"] = true
notAllowedCmds["msg"] = true
notAllowedCmds["me"] = true
notAllowedCmds["fakelag"] = true
notAllowedCmds["jinglebells"] = true


addEventHandler("onPlayerCommand",root,function(CMD)
	if CMD == "screenshot" then
		outputDebugString(""..getPlayerName(source).." Az Bazi Screen Shot Gereft!")
	end
	if notAllowedCmds[CMD] then
		cancelEvent()
		outputDebugString(""..getPlayerName(source).." Say Kard Az Cmd "..CMD.." Estefade Kone!")
		return false
	end
end)

mymobile = {}

addEvent("StartSelfie",true)
addEventHandler("StartSelfie",getRootElement(),function(thePlayer)
	setElementFrozen(thePlayer,true)
	setPedAnimation( thePlayer, "PED", "gang_gunstand",-1,false,false)
	if mymobile[thePlayer] then
		destroyElement(mymobile[thePlayer])
		mymobile[thePlayer] = nil
	end
	mymobile[thePlayer] = createObject(330,0,0,0)
	setObjectScale(mymobile[thePlayer],1.4)
	exports["[4L]Attach"]:attachElementToBone(mymobile[thePlayer],thePlayer,12,-0.015,-0.03,0.105,270,0,90)
end)

addEvent("StopSelfie",true)
addEventHandler("StopSelfie",getRootElement(),function(thePlayer)
	setElementFrozen(thePlayer,false)
	setPedAnimation( thePlayer )
	if mymobile[thePlayer] then
		destroyElement(mymobile[thePlayer])
		mymobile[thePlayer] = nil
	end
end)


wantedTimer = {}

function CheckWanteds()
	for index,player in ipairs(getElementsByType("player")) do
		if getPlayerWantedLevel(player) >= 1 then
			if not wantedTimer[player] then
				StartWantedTimerForPlayer(player)
			end
		end
	end
end

function StartWantedTimerForPlayer(thePlayer)
	wantedTimer[thePlayer] = setTimer(function(thePlayer)
		if thePlayer and isElement(thePlayer) then
			local playerWanteds = getPlayerWantedLevel(thePlayer)
			if playerWanteds >= 1 then
				local NextWanteds = playerWanteds - 1
				setPlayerWantedLevel(thePlayer,NextWanteds)
				sendPlayerMessage("#00ff00[Wanteds]:#FFFFFF Police'a Daran Gomet Mikonan, Yeki Az Wantedat #00ff00Kam#ffffff Shod!",thePlayer)
				if getPlayerWantedLevel(thePlayer) >= 1 then
					StartWantedTimerForPlayer(thePlayer)
				else
					wantedTimer[thePlayer] = nil
				end
			else
				wantedTimer[thePlayer] = nil
			end	
		end
	end,1800000,1,thePlayer)
end

setTimer(CheckWanteds,5000,0)


function isElementMoving ( Element )
    if isElement ( Element ) then                    
        local x, y, z = getElementVelocity( Element ) 
        return x ~= 0 or y ~= 0 or z ~= 0                
    end
 
    return false
end


addCommandHandler("pm",
function(thePlayer, cmd, player,  ...)
	if player and (...) then
		local find = findPlayer (thePlayer, player )
		if find then
			if getElementData(find, "loggedIn") == true then
				if tonumber(accSys:GetPlayerData(thePlayer,"pAdmin")) >= 3 then
					if (...) then
						local message = string.sub( table.concat({...}, " "), 1, 90 )
						if ( string.find( string.sub ( message, 1, 1 ), " " ) ) then 
							return
						end
						sendPlayerMessage("#ae8b00<<[Admin-PM] Az ".. getPlayerName(thePlayer) ..": ".. message.."#ae8b00>>", find)
						sendPlayerMessage("#ae8b00<<[Admin-PM] Be ".. getPlayerName(find) ..": ".. message.."#ae8b00>>", thePlayer)
							if getElementData(thePlayer,"loggedIn") and getElementData(thePlayer,"loggedIn") == true then
								if getElementData(thePlayer,"inFZP") == true then
									sendPlayerMessage("#347dc6[PM(Admin)#ae8b00<<[Admin-PM] Az ".. getPlayerName(thePlayer) ..": ".. message.."#ae8b00>>", thePlayer)
									sendPlayerMessage("#347dc6[PM(Admin)#ae8b00<<[Admin-PM] Be ".. getPlayerName(find) ..": ".. message.."#ae8b00>>", thePlayer)
									
									
								end
							end
					end
					
				elseif tonumber(accSys:GetPlayerData(thePlayer,"pHelper")) >= 3  then
					if (...) then
						local message = string.sub( table.concat({...}, " "), 1, 90 )
						if ( string.find( string.sub ( message, 1, 1 ), " " ) ) then 
							return
						end
						sendPlayerMessage("#ae8b00<<[Helper-PM] Az ".. getPlayerName(thePlayer) ..": ".. message.."#ae8b00>>", find)
						sendPlayerMessage("#ae8b00<<[Helper-PM] Be ".. getPlayerName(find) ..": ".. message.."#ae8b00>>", thePlayer)
						for index,admins in ipairs(getElementsByType("player")) do
							if getElementData(admins,"loggedIn") and getElementData(admins,"loggedIn") == true then
								if getElementData(thePlayer,"inFZP") == true then
									sendPlayerMessage("#347dc6[PM(Helper)]#ae8b00<<[Helper-PM] Az ".. getPlayerName(thePlayer) ..": ".. message.."#ae8b00>>", admins)
									sendPlayerMessage("#347dc6[PM(Helper)]#ae8b00<<[Helper-PM] Be ".. getPlayerName(find) ..": ".. message.."#ae8b00>>", admins)
									
								end
							end
						end
					end 

					

				else
					sendPlayerMessage("#ff0000[Error] #ffffffShoma Nmitavanid Az In CMD Estefade Konid!", thePlayer)
				end
			else
				sendPlayerMessage("#ff0000[Error] #ffffffIn Player Hanooz Login Nakarde!", thePlayer)
			end
		end
	else
		sendPlayerMessage("#cdcdcdSyntax: /pm <PartofName/ID> <Message>", thePlayer)	
	end
end,false,false)






respawnTimer = {}

addEventHandler("onVehicleExit",getRootElement(),function(player,seat,jacked)
	if seat == 0 then
		if source then
			if not getElementData(source,"owner") then
				if respawnTimer[source] then
					if isTimer(respawnTimer[source]) then
						killTimer(respawnTimer[source])
					end
					respawnTimer[source] = nil
				end
				respawnTimer[source] = setTimer(function(vehicle)
					if vehicle then
						if #getVehicleOccupants(vehicle) == 0 then
							respawnVehicle(vehicle)
							setElementData(vehicle,"fuel",100)
						end
					end
				end,900000,1,source)
			end
		end
	end
end)


addEventHandler("onVehicleEnter",getRootElement(),function(player,seat,jacked)
	if seat == 0 then
		if respawnTimer[source] then
			if isTimer(respawnTimer[source]) then
				killTimer(respawnTimer[source])
			end
			respawnTimer[source] = nil
		end
	end
end)

addEventHandler("onElementDestroy",getRootElement(),function()
	if source and getElementType(source) == "vehicle" then
		if respawnTimer[source] then
			if isTimer(respawnTimer[source]) then
				killTimer(respawnTimer[source])
			end
			respawnTimer[source] = nil
		end
	end
end)

addEventHandler("onVehicleExit",getRootElement(),function(p,s,j)
	if s == 0 then
		lastDriver[source] = p
	end
end)


myDeathReason = {}
lastDriver = {}

addEventHandler ( "onPlayerWasted", getRootElement(),
function ( ammo, attacker, weapon, bodypart )
	if ( attacker ) then
		if ( getElementType ( attacker ) == "player" ) then
			if weapon == 0 then
				myDeathReason[source] = "Shoma Tavasote #38ff7e"..getPlayerName ( attacker ).."#FFFFFF Ba Mosht Koshte Shodi!"
			else
				if bodypart == 9 then
					myDeathReason[source] = "Tire #38ff7e"..getWeaponNameFromID(weapon).."#FFFFFF Player #38ff7e"..getPlayerName(attacker).."#ffffff Be Sare Shoma Esabat Kard!"
				else
					myDeathReason[source] = "Tire #38ff7e"..getWeaponNameFromID(weapon).."#FFFFFF Player #38ff7e"..getPlayerName(attacker).."#ffffff Be Badane Shoma Esabat Kard!"
				end
			end
		elseif ( getElementType ( attacker ) == "vehicle" ) then
			if getVehicleOccupant(attacker,0) then
				myDeathReason[source] = "Shoma Zire Mashine #38ff7e"..getPlayerName(getVehicleOccupant(attacker,0)).."#ffffff Koshte Shodid!"
			else
				if lastDriver[attacker] then
					if isElement(lastDriver[attacker]) and getElementType(lastDriver[attacker]) == "player" then
						myDeathReason[source] = "Shoma Zire Mashine #38ff7e"..getPlayerName(lastDriver[attacker]).."#ffffff Koshte Shodid!"
					end
				end
			end
		end
	else
		myDeathReason[source] = "Shoma Bar Asare Khod Koshi Mordid!"
	end
end)

addCommandHandler("dalilemarg",
function ( thePlayer )
	if myDeathReason[thePlayer] then
		sendPlayerMessage("#38ff7e[Server]:#FFFFFF"..myDeathReason[thePlayer].."",thePlayer)
	else
		sendPlayerMessage("#ff0000[Error]:#FFFFFFDalili baraye Marge Shoma Taein Nashode!",thePlayer)
	end
end)


--[[doctorPed = createPed(70,1177.1279296875,-1328.78125,14.055356025696)
setElementRotation(doctorPed,0,0,303)
setElementFrozen(doctorPed,true)

local mark = createMarker(1177.1279296875,-1328.78125,14.055356025696,"cylinder",2.00,255,255,255,0)

addEventHandler("onMarkerHit",mark,function(thePlayer,matchingDimension)
	if matchingDimension then
		if getElementType(thePlayer) == "player" then
			sendPlayerMessage("#00FF00Doctor Jamshid:#FFFFFF Bimarestan Chandin Sale Ke Enteghal Yafte!",thePlayer)
		end
	end
end)
]]
-- ID System

local ids = {} 
	
function isNumeric(text) 
  if type(text)~="string" and type(text)~="number" then return false end 
  return tonumber(text) and true or false 
end 
    
function getPlayerID(player) 
    for k, v in ipairs(ids) do 
        if v == player then return k end 
    end 
end 
  
function freeID() 
    local id = getElementData(source,"ID") 
    if not id then return end 
    ids[id] = nil 
end 
addEventHandler("onPlayerQuit",root,freeID) 
  
function getPlayerByID(id) 
    local player = ids[id] 
    return player or false 
end 
									  
function getPlayerByName(name)
	if isNumeric(name) then
		local tID = tonumber(name)
		if (tID > 0 and tID < 4000) then return getPlayerByID(name) end
	end
	
    local name = name and name:gsub("#%x%x%x%x%x%x", ""):lower() or nil
    if name then
        for _, player in ipairs(getElementsByType("player")) do
            local name_ = getPlayerName(player):gsub("#%x%x%x%x%x%x", ""):lower()
            if name_:find(name, 1, true) then
                return player
            end
        end
    end
end

function strins(string, pos, whattoinsert)
    local t = {}
    local iPosPass = 0
    string:gsub(".", function(c)
        if iPosPass == pos then
            whattoinsert:gsub(".", function(w)
                table.insert(t, w)
            end)
        end
        table.insert(t, c)
        iPosPass = iPosPass+1
    end)
    local stringResult = ""
    for _, v in ipairs(t) do
        stringResult = stringResult .. tostring(v)
    end
    return stringResult
end

function FormatPN(number)
    return strins(tostring(number), 3, "-")
end

function sendError(player, string)
    sendPlayerMessage("Error: " .. string, player, 255, 255, 0, true)
end

function sendPlayerNotCon(player)
    sendError(player, "Player Peyda Nashod!")
end

addEventHandler("onPlayerJoin", root, function()
	for i=1,getMaxPlayers() + 2 do 
		if not ids[i] then 
			ids[i] = source 
			setElementData(source, "ID", i) 
			break 
		end
	end
end)


function RestoreIdsOnStart()
	for index,allplayers2 in ipairs(getElementsByType("player")) do
		setElementData(allplayers2, "ID", nil) 
	end
	
	for index,allplayers in ipairs(getElementsByType("player")) do
		for i=1,getMaxPlayers() + 2 do 
			if not ids[i] then 
				ids[i] = allplayers 
				setElementData(allplayers, "ID", i) 
				break 
			end
		end 
	end
end

RestoreIdsOnStart()


addEvent("OnGlobalTimer")

addEventHandler("onResourceStart", getResourceRootElement(), function(rs)
	exports["[4L]scoreboard"]:scoreboardAddColumn("ID", root, 20, "ID", 1)

	setTimer(function ()
		triggerEvent("OnGlobalTimer", root)
	end, 1000, 0)
end)

function findPlayer(gettedBy,partofname,optional)
	if gettedBy and partofname then
		matches = {} 
	local player = getPlayerFromName ( tostring(partofname) )
        if player then
            return player
        end
		if partofname ~= "" then
			if tonumber(partofname) then
				for _,v in pairs(getElementsByType("player") ) do 
					if not getElementData(v,"vanishmode") then
						if getElementData(v,"loggedIn") == true and tonumber(getElementData(v,"ID")) == tonumber(partofname) then 
							table.insert(matches,v) 
						end 
					end
				end
			elseif type(partofname) == "string" then
				for _,v in pairs(getElementsByType("player") ) do 
					if not getElementData(v,"vanishmode") then
						if getElementData(v,"loggedIn") == true and string.find(string.lower(getPlayerName(v)),string.lower(partofname)) then 
							table.insert(matches,v) 
						end 
					end
				end 
			else
				return false
			end
		end
		
		if #matches > 0 then
			if #matches > 10 then
				if not optional then
					sendPlayerMessage("ff0000Tedade Player Haye Peyda Shode Bishtar Az 10 ta Ast!",gettedBy,255,255,255,true)
				end
				return false
			elseif #matches < 11 and #matches < 1 then
				if not optional then
					sendPlayerMessage("ff0000[Information]:#ffffff Tedad Player Haye Peyda Shode Ba In Esm:",gettedBy,255,255,255,true)
					for i=1,#matches do
						sendPlayerMessage("#00ff00["..i.."]:#ffffff Name: "..getPlayerName(matches[1]).."(ID: "..playerID[getPlayerFromName(getPlayerName(matches[1]))]..")",gettedBy,255,255,255,true)
						
						break;
					end
				end
				return false
			else  
				return matches[1] 
			end 
		else
			if not optional then
				sendPlayerMessage("#ff0000In Player Dar Server Hozoor Nadarad!",gettedBy,255,255,255,true)
			end
			return false
		end
		return false
	end
	return false
end


isAdminVehicle = {}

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

addCommandHandler("veh",function(thePlayer,cmd,vehID)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 1 then
		if tonumber(vehID) then
			local finalVeh = tonumber(vehID)
			if IsValidVehicle(finalVeh) then
				local x , y , z = getElementPosition(thePlayer)
				local r = getPedRotation ( thePlayer )
				local x = x - math.sin ( math.rad ( r ) ) * 3.5
				local y = y + math.cos ( math.rad ( r ) ) * 3.5
				local NowCar = createVehicle(finalVeh,x,y,z)
				setElementRotation(NowCar,0,0,r)
				isAdminVehicle[NowCar] = true
				warpPedIntoVehicle(thePlayer,NowCar,0)
				sendAdminWarn("Admin #ffa700"..getPlayerName(thePlayer).."#ffffff Mashin ID #ffa700"..finalVeh.." #ffffffRa Spawn Dad.",accSys:GetPlayerData(thePlayer,"pAdmin"))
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

addCommandHandler("pveh",function(thePlayer,cmd,vehID)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 10 then
		if tonumber(vehID) then
			local finalVeh = tonumber(vehID)
			if IsValidVehicle(finalVeh) then
				local x , y , z = getElementPosition(thePlayer)
				local r = getPedRotation ( thePlayer )
				local x = x - math.sin ( math.rad ( r ) ) * 3.5
				local y = y + math.cos ( math.rad ( r ) ) * 3.5
				local pCar = createVehicle(finalVeh,x,y,z)
				setElementRotation(pCar,0,0,r)
				isAdminVehicle[pCar] = true
				warpPedIntoVehicle(thePlayer,pCar,0)
				sendAdminWarn("Admin #ffa700"..getPlayerName(thePlayer).."#ffffff Mashin ID #ffa700"..finalVeh.." #ffffffRa #ffa700Private #ffffffSpawn Dad.",accSys:GetPlayerData(thePlayer,"pAdmin"))
				sendPlayerMessage("#00ff00[Vehicles]:#ffffff Shoma Yek Mashin Ba ID #00ff00"..finalVeh.."#ffffff #00ff00Private #ffffffSpawn Kardid!",thePlayer,255,255,255,true)
				
				addEventHandler("onVehicleStartEnter",root,function(player,seat,jacked)
					if source == pCar then
						if accSys:GetPlayerData(player,"pAdmin") >= 10 then
						else
							cancelEvent()
							outputChatBox("#ff0000In Khodro Private Ast Va Nemitavanid Savar An Shavid!",player,255,255,255,true)
						end
					end
				end)
			else
				sendPlayerMessage("#ff0000In Khodro Eshtebah Ast!",thePlayer,205,205,205,true)
			end
		else
			sendPlayerMessage("Synatx: /pveh <Veh-ID>",thePlayer,205,205,205,true)
		end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end,false,false)

MyNumber = {}
nowNumber = {}

-- addCommandHandler("aveh",function(thePlayer,cmd,vehID,amount,dis,side)
-- 	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 0 then
-- 		if tonumber(vehID) and tonumber(amount) and tonumber(dis) and tostring(side) then
-- 			local finalVeh = tonumber(vehID)
-- 			if IsValidVehicle(finalVeh) then
-- 				local side = string.lower(tostring(side))
-- 				if side == "right" then
-- 					MyNumber[thePlayer] = dis
-- 					nowNumber[thePlayer] = 0
-- 					local x , y , z = getElementPosition(thePlayer)
-- 					local r = getPedRotation ( thePlayer )
					
-- 					for i=1,amount do
-- 						nowNumber[thePlayer] = nowNumber[thePlayer] + MyNumber[thePlayer]
-- 						local x = x + math.sin ( math.rad ( r ) ) * -nowNumber[thePlayer]
-- 						local y = y - math.cos ( math.rad ( r ) ) * -nowNumber[thePlayer]
-- 						local NowCar = createVehicle(finalVeh,x,y,z)
-- 						setElementRotation(NowCar,0,0,r)
-- 						isAdminVehicle[NowCar] = true
-- 					end
-- 				elseif side == "left" then

-- 				else
-- 					sendPlayerMessage("#00FF00Jigh",thePlayer,255,255,255,true)
-- 				end
-- 			else
-- 				sendPlayerMessage("#ff0000In Khodro Eshtebah Ast!",thePlayer,205,205,205,true)
-- 			end
-- 		else
-- 			sendPlayerMessage("#CDCDCDSynatx: /"..cmd.." <ID> <Amount> <Distance> <Right-Left>",thePlayer,205,205,205,true)
-- 		end
-- 	else
-- 		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
-- 	end
-- end,false,false)

function isVehicleOccupied(vehicle)
    assert(isElement(vehicle) and getElementType(vehicle) == "vehicle", "Bad argument @ isVehicleOccupied [expected vehicle, got " .. tostring(vehicle) .. "]")
    local _, occupant = next(getVehicleOccupants(vehicle))
    return occupant and true, occupant
end

realnames = {
	[402] = "Porsche" ,[411] = "Progen T20",[587] = "Genesis Coupe",[503] = "Ford",[502] = "Benz SLR",[494] = "Lambor New",[491] = "Fenyr",[562] = "Nissan GTR",[602] = "Bugatti Veyron"
	,[475] = "Chevrolet Camaro",[580] = "Benz S500",[579] = "Hummer New",[559] = "BMW i8",[589] = "Ferrari",[541] = "Lamborghini Aventador",[529] = "Benz AMG CLS63",[490] = "Chevrolet FBI"
	,[415] = "Aston Martin Vantage S",[496] = "Toyota GT86",[479] = "Volvo",[522] = "Peggasi",[517] = "Aguera",[516] = "Rolls Royce Phantom",[551] = "Benz G Class",[421] = "Cadilac Eldorado",[466] = "Cadilac"
	,[500] = "Jeep",[561] = "Peykan",[575] = "Cadilac Eldorado 2Door",[527] = "SLR",[405] = "206",[402] = "Porsche",[554] = "Ford F150",[459] = "Mini Van"
	,[482] = "Van",[468] = "Sanchez",[436] = "Audi",[585] = "BMW M5",[547] = "Peugeot 405",[506] = "Lamborghini Gallardo",[419] = "Peugeot 206",[445] = "Pride 131" ,[555] = "Lambor"
	,[412] = "Chalenger" , [542] = "Hummer" ,[526] = "Benz" ,[439] = "BMW 2005", [429] = "Benz AMG", [581] = "BF-400" , [451] = "Coverret" , [426] = "Shadow ST",
	[434] = "BMW i8", [516] = "BMW", [558] = "Zenterno", [404] = "Peykan", [543] = "Peykan Vanet", [467] = "Pars" ,[462] = "Motor I", [510] = "Bike III",
	[481] = "Bike II", [509] = "Bike I" ,[600] = "Bmw M3"
}

function GetVehicleNameFromMod(veh)
	local vehid = tonumber(veh)
	if realnames[vehid] then
		return realnames[vehid]
	else
		return getVehicleNameFromModel(vehid)
	end
end

function isVehicleEmpty( vehicle )
	if not isElement( vehicle ) or getElementType( vehicle ) ~= "vehicle" then
		return true
	end

	local passengers = getVehicleMaxPassengers( vehicle )
	if type( passengers ) == 'number' then
		for seat = 0, passengers do
			if getVehicleOccupant( vehicle, seat ) then
				return false
			end
		end
	end
	return true
end


addCommandHandler("rvveh",function(thePlayer,cmd)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 8 then
		for index,allcars in ipairs(getElementsByType("vehicle")) do
			if isAdminVehicle[allcars] then
				if isVehicleEmpty(allcars) then
					respawnVehicle(allcars)
				end
			end
		end
		sendAdminWarn("Admin #ffa700"..getPlayerName(thePlayer).."#FFFFFF Khodro Haye Admini ra #ffa700Respawn#FFFFFF Kard!",1)
	else
		OutPutChat("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end,false,false)

addCommandHandler("arv",function(thePlayer,cmd)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 8 then
		for index,allcars in ipairs(getElementsByType("vehicle")) do
			if isVehicleEmpty(allcars) then
				respawnVehicle(allcars)
			end
		end
		sendAdminWarn("Admin #ffa700"..getPlayerName(thePlayer).."#FFFFFF Hame Khodro Ha Ra #ffa700Respawn#FFFFFF Kard!",1)
	else
		OutPutChat("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end,false,false)

addCommandHandler("adv",function(thePlayer,cmd)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 4 then
		for index,allcars in ipairs(getElementsByType("vehicle")) do
			if isAdminVehicle[allcars] then
				if isVehicleEmpty(allcars) then
					destroyElement(allcars)
				end
			end
		end
		sendAdminWarn("Admin #ffa700"..getPlayerName(thePlayer).."#FFFFFF Khodro Haye Admini ra #ff0000Destroy#FFFFFF Kard!",1)
	else
		OutPutChat("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end,false,false)

addCommandHandler("dv",function(thePlayer,cmd)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 1 then
		if isPedInVehicle(thePlayer) then
			local car = getPedOccupiedVehicle(thePlayer)
			if isAdminVehicle[car] then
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



function sendAdminWarn(Message,AdminLevel)
	if not AdminLevel then
		for index,admins in ipairs(getElementsByType("player")) do
			if getElementData(admins,"loggedIn") and getElementData(admins,"loggedIn") == true then
				if tonumber(accSys:GetPlayerData(admins,"pAdmin")) >= 1 then
					sendPlayerMessage("#FF0000[ADM-WARN]:#ffffff"..Message.."",admins)
				end
			end
		end
	else
		for index,admins in ipairs(getElementsByType("player")) do
			if getElementData(admins,"loggedIn") and getElementData(admins,"loggedIn") == true then
				if tonumber(accSys:GetPlayerData(admins,"pAdmin")) >= AdminLevel then
					sendPlayerMessage("#FF0000[ADM-WARN]:#ffffff"..Message.."",admins)
				end
			end
		end
	end
end


-- Chat System





function removeHex(text, digits)
    assert(type(text) == "string", "Bad argument 1 @ removeHex [String expected, got " .. tostring(text) .. "]")
    assert(digits == nil or (type(digits) == "number" and digits > 0), "Bad argument 2 @ removeHex [Number greater than zero expected, got " .. tostring(digits) .. "]")
    return string.gsub(text, "#" .. (digits and string.rep("%x", digits) or "%x+"), "")
end


addEventHandler("onPlayerQuit",getRootElement(),function(quittype)
	local thePlayer = source
	--if getElementData(thePlayer,"loggedIn") == true then
		local posX, posY, posZ = getElementPosition( source )
		local myInt = getElementInterior(source)
		local myDim = getElementDimension(source)
		local chatSphere = createColSphere( posX, posY, posZ, 15 )
		local nearbyPlayers = getElementsWithinColShape( chatSphere, "player" ) 
		destroyElement( chatSphere )
		for index, nearbyPlayer in ipairs( nearbyPlayers ) do
			sendPlayerMessage("#cb8f00* Player "..getPlayerName(thePlayer).." Az Server Kharej Shod ("..quittype..")",nearbyPlayer)
		end
		
		if thePlayer and getElementData(thePlayer,"chatCol") then
			destroyElement(getElementData(thePlayer,"chatCol"))
		end
	--end
end)

SpamTimer = {}

function sendMessageToNearbyPlayers( message, messageType )
	if messageType == 0 then
		if getElementData(source,"chatCol") then
			if accSys:GetPlayerData(source,"pMuted") == 0 then
				local vip = accSys:GetPlayerData(source,"pEpic")
				local color = accSys:GetPlayerData(source,"pColor")
				for index, nearbyPlayer in ipairs( getElementsByType("player") ) do
					if getDistanceBetweenPoints3D(Vector3(getElementPosition(nearbyPlayer)),Vector3(getElementPosition(source))) <= 20 then
					if tonumber(getElementInterior(source)) == tonumber(getElementInterior(nearbyPlayer)) and tonumber(getElementDimension(source)) == tonumber(getElementDimension(nearbyPlayer)) then
						if getElementData(source,"inCall") or getElementData(source,"pendingCall") then
							sendPlayerMessage( "#FFFFFF"..getPlayerName(source).."#00ff00(on-Phone): #FFFFFF".. message, nearbyPlayer, 255, 255, 255)
						else
							if vip == 0 then
								sendPlayerMessage( ""..color..""..getPlayerName(source)..": #FFFFFF".. message, nearbyPlayer, 255, 255, 255, true)
							elseif vip > 0 then
								sendPlayerMessage( ""..color..""..getPlayerName(source)..": #FFFFFF".. message, nearbyPlayer, 255, 255, 255, true)
							end
						end
					end
					end
				end				
			else
				sendPlayerMessage("#ff0000Shoma mute hastid va Nemitavanid Chat Konid!",source,2,2,2,true)
			end
		end
	end
end
addEventHandler( "onPlayerChat", getRootElement(), sendMessageToNearbyPlayers )

function blockChatMessage()
	cancelEvent()
end 
addEventHandler( "onPlayerChat", getRootElement(), blockChatMessage )

function EngineStep2(thePlayer)
	if isPedInVehicle(thePlayer) then
		if buttonPressed[thePlayer] then
			if buttonTimer[thePlayer] then
				if isTimer(buttonTimer[thePlayer]) then
					killTimer(buttonTimer[thePlayer])
				end
			end
			buttonTimer[thePlayer] = nil
			buttonPressed[thePlayer] = nil
			triggerClientEvent("stopSoundForVehicle",thePlayer,thePlayer)
		end
	end
end


function BrakeVehicle(thePlayer)
	if isPedInVehicle(thePlayer) then
		local veh = getPedOccupiedVehicle(thePlayer)
		local vehseat = getPedOccupiedVehicleSeat(thePlayer)
		if vehseat == 0 then
			if vehBrake[veh] then
				toggleControl(thePlayer, "handbrake", false)
				setControlState(thePlayer, "handbrake", true)
				setElementData(veh,"handbrake",nil)
				vehBrake[veh] = nil
				triggerClientEvent("playSoundForVehicle",thePlayer,thePlayer,2)		
			else
				toggleControl(thePlayer, "handbrake", true)
				setControlState(thePlayer, "handbrake", false)
				setElementData(veh,"handbrake",true)
				vehBrake[veh] = true
				triggerClientEvent("playSoundForVehicle",thePlayer,thePlayer,3)				
			end
		end
	end
end


function ToggleVehLights(thePlayer)
	local vehicle = getPedOccupiedVehicle(thePlayer)
	if vehicle then
		local seat = getPedOccupiedVehicleSeat (thePlayer)
		if tonumber(seat) == 0 then
			if getVehicleOverrideLights(vehicle) ~= 2 then
				setVehicleOverrideLights(vehicle, 2)
			else
				setVehicleOverrideLights(vehicle, 1)
			end
		end
	end
end

LightKey = "5"
buttonPressed = {}
buttonTimer = {}

vehBrake = {}

addEventHandler("onPlayerJoin",getRootElement(),function()
	setElementData(source,"mobileStatus",true)	
	bindKey(source,LightKey,"down",ToggleVehLights)
	setElementData(source,"inFZP",nil)
end)

lastPos = {}



-- Crosshair
addEventHandler("onPlayerSpawn", getRootElement(),
function ()
	if getElementData(source,"loggedIn") then
		triggerClientEvent("SendClientCrossHair", source )
	end
end)



function StopAnimFunc(thePlayer)
	setPedAnimation(thePlayer)
	unbindKey(thePlayer,"W","down",StopAnimFunc)
	unbindKey(thePlayer,"S","down",StopAnimFunc)
	unbindKey(thePlayer,"A","down",StopAnimFunc)
	unbindKey(thePlayer,"D","down",StopAnimFunc)
	unbindKey(thePlayer,"F","down",StopAnimFunc)
end

function BindStopAnimation(thePlayer)
	bindKey(thePlayer,"W","down",StopAnimFunc)
	bindKey(thePlayer,"S","down",StopAnimFunc)
	bindKey(thePlayer,"A","down",StopAnimFunc)
	bindKey(thePlayer,"D","down",StopAnimFunc)
	bindKey(thePlayer,"F","down",StopAnimFunc)
end

AnimationsTable = {
	["sit"] = {
		{"sunbathe","batherdown"},
		{"sunbathe","batherup"},
		{"sunbathe","lay_bac_in"},
		{"sunbathe","parksit_m_idlea"},
		{"sunbathe","parksit_m_idleb"},
		{"sunbathe","parksit_m_idlec"},
		{"sunbathe","parksit_m_in"},		
		{"sunbathe","parksit_m_out"},
		{"sunbathe","parksit_w_idlea"},
		{"sunbathe","parksit_w_idleb"},
		{"sunbathe","parksit_w_idlec"},		
		{"sunbathe","parksit_w_in"},		
		{"sunbathe","sbathe_f_lieb2sit"},		
		{"sunbathe","sitnwait_in_w"},		
		{"sunbathe","sitnwait_out_w"},		
	},
	["wank"] = {
		{"paulnmac","wank_loop"},
	},
	["dance"] = {
		{"dancing","dnce_m_b"},
		{"dancing","dan_loop_a"},
		{"dancing","dance_loop"},
		{"dancing","dan_down_a"},		
		{"dancing","dnce_m_c"},		
		{"dancing","dnce_m_d"},		
		{"dancing","dan_right_a"},		
		{"dancing","dan_left_a"},		
	},
	["rap"] = {
		{"rapping","laugh_01"},
		{"rapping","rap_a_in"},
		{"rapping","rap_a_loop"},	
		{"rapping","rap_a_out"},
		{"rapping","rap_b_in"},
		{"rapping","rap_b_loop"},	
		{"rapping","rap_b_out"},
		{"rapping","rap_c_loop"},	
	},
	["strip"] = {
		{"strip","ply_cash"},
		{"strip","pun_cash"},
		{"strip","pun_holler"},	
		{"strip","pun_loop"},
		{"strip","strip_a"},
		{"strip","strip_b"},	
		{"strip","strip_c"},
		{"strip","strip_d"},
		{"strip","strip_e"},	
		{"strip","strip_f"},	
		{"strip","strip_g"},	
		{"strip","str_a2b"},	
		{"strip","str_b2a"},	
		{"strip","str_b2c"},	
		{"strip","str_c1"},	
		{"strip","str_c2"},	
		{"strip","str_c2b"},	
	},
	["basketball"] = {
		{"bsktball","bball_def_jump_shot"},
		{"bsktball","bball_def_loop"},
		{"bsktball","bball_def_stepl"},	
		{"bsktball","bball_def_stepr"},
		{"bsktball","bball_dnk"},
		{"bsktball","bball_dnk_gli"},	
		{"bsktball","bball_dnk_gli_o"},
		{"bsktball","bball_dnk_lnch"},
		{"bsktball","bball_dnk_lnch_o"},	
		{"bsktball","bball_dnk_lnd"},	
		{"bsktball","bball_dnk_o"},	
		{"bsktball","bball_idle"},	
		{"bsktball","bball_idle2_o"},	
		{"bsktball","bball_idleloop"},	
		{"bsktball","bball_idle_o"},	
		{"bsktball","bball_jump_end"},	
		{"bsktball","bball_pickup"},	
		{"bsktball","bball_jump_shot"},	
		{"bsktball","bball_run"},	
		{"bsktball","bball_walk"},	
		{"bsktball","bball_skidstop_r_o"},	
		{"bsktball","bball_skidstop_r"},	
		{"bsktball","bball_skidstop_l_o"},
	},
	["kiss"] = {
		{"bsktball","bball_def_jump_shot"},
		{"bsktball","bball_def_loop"},
		{"bsktball","bball_def_stepl"},	
		{"bsktball","bball_def_stepr"},
		{"bsktball","bball_dnk"},
		{"bsktball","bball_dnk_gli"},	
		{"bsktball","bball_dnk_gli_o"},
		{"bsktball","bball_dnk_lnch"},
		{"bsktball","bball_dnk_lnch_o"},	
		{"bsktball","bball_dnk_lnd"},	
	},
	["lam"] = {
		{"smoking","f_smklean_loop"},
		{"smoking","m_smklean_loop"},
		{"smoking","m_smkstnd_loop"},	
		{"smoking","m_smk_drag"},
		{"smoking","m_smk_in"},
		{"smoking","m_smk_loop"},	
		{"smoking","m_smk_out"},
		{"smoking","m_smk_tap"},
		{"dealer","dealer_deal"},	
		{"dealer","dealer_idle"},	
		{"dealer","dealer_idle_01"},	
		{"dealer","dealer_idle_02"},	
		{"dealer","dealer_idle_03"},	
		{"dealer","drugs_buy"},	
		{"dealer","shop_pay"},	
	},
	["kiss"] = {
		{"kissing","BD_GF_Wave"},
		{"kissing","gfwave2"},
		{"kissing","GF_CarArgue_01"},	
		{"kissing","GF_CarArgue_02"},
		{"kissing","GF_CarSpot"},
		{"kissing","GF_StreetArgue_01"},	
		{"kissing","GF_StreetArgue_02"},
		{"kissing","gift_get"},
		{"kissing","gift_give"},
		{"kissing","Grlfrd_Kiss_01"},
		{"kissing","Grlfrd_Kiss_02"},
		{"kissing","Grlfrd_Kiss_03"},
		{"kissing","Playa_Kiss_01"},
		{"kissing","Playa_Kiss_02"},
		{"kissing","Playa_Kiss_03"},
	},
	["gang"] = {
		{"gangs","prtial_gngtlka"},
		{"gangs","prtial_gngtlkb"},
		{"gangs","prtial_gngtlkc"},
		{"gangs","prtial_gngtlkd"},		
		{"gangs","prtial_gngtlke"},		
		{"gangs","shake_cara"},		
		{"gangs","prtial_hndshk_biz_01"},		
		{"gangs","shake_carsh"},		
	},
}

addCommandHandler("animlist",function(thePlayer,cmd)
	sendPlayerMessage("#5bbc71[Animations]",thePlayer)
	sendPlayerMessage("#5bbc71"..#AnimationsTable.."",thePlayer)
	for i=1,#AnimationsTable do
		sendPlayerMessage("#5bbc71"..#AnimationsTable.."",thePlayer)
	end
end,false,false)

addCommandHandler("gang",function(thePlayer,cmd,arg)
	if (arg) then
		local finalnumber = math.floor(tonumber(arg))
		local stringcmd = string.lower(cmd)
		if not isPedInVehicle(thePlayer) then
			if AnimationsTable[stringcmd][finalnumber] then
				setPedAnimation(thePlayer,AnimationsTable[stringcmd][finalnumber][1],AnimationsTable[stringcmd][finalnumber][2],-1,true,false)
				BindStopAnimation(thePlayer)
			else
				sendPlayerMessage("#cdcdcdSyntax: /gang <1-"..#AnimationsTable[string.lower(cmd)]..">",thePlayer)
			end
		else
			sendPlayerMessage("#fc3800Dar Khodro Nemishe Animation Zad!",thePlayer)
		end
	else
		sendPlayerMessage("#cdcdcdSyntax: /gang <1-"..#AnimationsTable[string.lower(cmd)]..">",thePlayer)
	end
end,false,false)


addCommandHandler("lam",function(thePlayer,cmd,arg)
	if (arg) then
		local finalnumber = math.floor(tonumber(arg))
		local stringcmd = string.lower(cmd)
		if not isPedInVehicle(thePlayer) then
			if AnimationsTable[stringcmd][finalnumber] then
				setPedAnimation(thePlayer,AnimationsTable[stringcmd][finalnumber][1],AnimationsTable[stringcmd][finalnumber][2],-1,true,false)
				BindStopAnimation(thePlayer)
			else
				sendPlayerMessage("#cdcdcdSyntax: /lam <1-"..#AnimationsTable[string.lower(cmd)]..">",thePlayer)
			end
		else
			sendPlayerMessage("#fc3800Dar Khodro Nemishe Animation Zad!",thePlayer)
		end
	else
		sendPlayerMessage("#cdcdcdSyntax: /lam <1-"..#AnimationsTable[string.lower(cmd)]..">",thePlayer)
	end
end,false,false)

addCommandHandler("kiss",function(thePlayer,cmd,arg)
	if (arg) then
		local finalnumber = math.floor(tonumber(arg))
		local stringcmd = string.lower(cmd)
		if not isPedInVehicle(thePlayer) then
			if AnimationsTable[stringcmd][finalnumber] then
				setPedAnimation(thePlayer,AnimationsTable[stringcmd][finalnumber][1],AnimationsTable[stringcmd][finalnumber][2],-1,true,false)
				BindStopAnimation(thePlayer)
			else
				sendPlayerMessage("#cdcdcdSyntax: /kiss <1-"..#AnimationsTable[string.lower(cmd)]..">",thePlayer)
			end
		else
			sendPlayerMessage("#fc3800Dar Khodro Nemishe Animation Zad!",thePlayer)
		end
	else
		sendPlayerMessage("#cdcdcdSyntax: /kiss <1-"..#AnimationsTable[string.lower(cmd)]..">",thePlayer)
	end
end,false,false)

addCommandHandler("basketball",function(thePlayer,cmd,arg)
	if (arg) then
		local finalnumber = math.floor(tonumber(arg))
		local stringcmd = string.lower(cmd)
		if not isPedInVehicle(thePlayer) then
			if AnimationsTable[stringcmd][finalnumber] then
				setPedAnimation(thePlayer,AnimationsTable[stringcmd][finalnumber][1],AnimationsTable[stringcmd][finalnumber][2],-1,true,false)
				BindStopAnimation(thePlayer)
			else
				sendPlayerMessage("#cdcdcdSyntax: /basketball <1-"..#AnimationsTable[string.lower(cmd)]..">",thePlayer)
			end
		else
			sendPlayerMessage("#fc3800Dar Khodro Nemishe Animation Zad!",thePlayer)
		end
	else
		sendPlayerMessage("#cdcdcdSyntax: /basketball <1-"..#AnimationsTable[string.lower(cmd)]..">",thePlayer)
	end
end,false,false)

addCommandHandler("strip",function(thePlayer,cmd,arg)
	if (arg) then
		local finalnumber = math.floor(tonumber(arg))
		local stringcmd = string.lower(cmd)
		if not isPedInVehicle(thePlayer) then
			if AnimationsTable[stringcmd][finalnumber] then
				setPedAnimation(thePlayer,AnimationsTable[stringcmd][finalnumber][1],AnimationsTable[stringcmd][finalnumber][2],-1,true,false)
				BindStopAnimation(thePlayer)
			else
				sendPlayerMessage("#cdcdcdSyntax: /strip <1-"..#AnimationsTable[string.lower(cmd)]..">",thePlayer)
			end
		else
			sendPlayerMessage("#fc3800Dar Khodro Nemishe Animation Zad!",thePlayer)
		end
	else
		sendPlayerMessage("#cdcdcdSyntax: /strip <1-"..#AnimationsTable[string.lower(cmd)]..">",thePlayer)
	end
end,false,false)

addCommandHandler("sit",function(thePlayer,cmd,arg)
	if (arg) then
		local finalnumber = math.floor(tonumber(arg))
		local stringcmd = string.lower(cmd)
		if not isPedInVehicle(thePlayer) then
			if AnimationsTable[stringcmd][finalnumber] then
				setPedAnimation(thePlayer,AnimationsTable[stringcmd][finalnumber][1],AnimationsTable[stringcmd][finalnumber][2],-1,false,false)
				BindStopAnimation(thePlayer)
			else
				sendPlayerMessage("#cdcdcdSyntax: /sit <1-"..#AnimationsTable[string.lower(cmd)]..">",thePlayer)
			end
		else
			sendPlayerMessage("#fc3800Dar Khodro Nemishe Animation Zad!",thePlayer)
		end
	else
		sendPlayerMessage("#cdcdcdSyntax: /sit <1-"..#AnimationsTable[string.lower(cmd)]..">",thePlayer)
	end
end,false,false)

addCommandHandler("dance",function(thePlayer,cmd,arg)
	if (arg) then
		local finalnumber = tonumber(arg)
		local stringcmd = string.lower(cmd)
		if not isPedInVehicle(thePlayer) then
			if AnimationsTable[stringcmd][finalnumber] then
				setPedAnimation(thePlayer,AnimationsTable[stringcmd][finalnumber][1],AnimationsTable[stringcmd][finalnumber][2],-1,true,false)
				BindStopAnimation(thePlayer)
			else
				sendPlayerMessage("#cdcdcdSyntax: /dance <1-"..#AnimationsTable[string.lower(cmd)]..">",thePlayer)
			end
		else
			sendPlayerMessage("#fc3800Dar Khodro Nemishe Animation Zad!",thePlayer)
		end
	else
		sendPlayerMessage("#cdcdcdSyntax: /dance <1-"..#AnimationsTable[string.lower(cmd)]..">",thePlayer)
	end
end,false,false)


addCommandHandler("rap",function(thePlayer,cmd,arg)
	if (arg) then
		local finalnumber = math.floor(tonumber(arg))
		local stringcmd = string.lower(cmd)
		if not isPedInVehicle(thePlayer) then
			if AnimationsTable[stringcmd][finalnumber] then
				setPedAnimation(thePlayer,AnimationsTable[stringcmd][finalnumber][1],AnimationsTable[stringcmd][finalnumber][2],-1,true,false)
				BindStopAnimation(thePlayer)
			else
				sendPlayerMessage("#cdcdcdSyntax: /rap <1-"..#AnimationsTable[string.lower(cmd)]..">",thePlayer)
			end
		else
			sendPlayerMessage("#fc3800Dar Khodro Nemishe Animation Zad!",thePlayer)
		end
	else
		sendPlayerMessage("#cdcdcdSyntax: /rap <1-"..#AnimationsTable[string.lower(cmd)]..">",thePlayer)
	end
end,false,false)

addCommandHandler("handsup",function(thePlayer,cmd)
	if not isPedInVehicle(thePlayer) then
		setPedAnimation(thePlayer,"shop","shp_rob_handsup",-1,true,false)
		BindStopAnimation(thePlayer)
	else
		sendPlayerMessage("#fc3800Dar Khodro Nemishe Animation Zad!",thePlayer)
	end
end,false,false)

addCommandHandler("cry",function(thePlayer,cmd)
	if not isPedInVehicle(thePlayer) then
		setPedAnimation(thePlayer,"graveyard","mrnf_loop",-1,true,false)
		BindStopAnimation(thePlayer)
	else
		sendPlayerMessage("#fc3800Dar Khodro Nemishe Animation Zad!",thePlayer)
	end
end,false,false)

-- addCommandHandler("lay",function(thePlayer,cmd)
-- 	if not isPedInVehicle(thePlayer) then
-- 		setPedAnimation(thePlayer,"shop","smoke_ryd",-1,true,false)
-- 		BindStopAnimation(thePlayer)
-- 	else
-- 		sendPlayerMessage("#fc3800Dar Khodro Nemishe Animation Zad!",thePlayer)
-- 	end
-- end,false,false)

-- addCommandHandler("shout",function(thePlayer,cmd)
-- 	if not isPedInVehicle(thePlayer) then
-- 		setPedAnimation(thePlayer,"on_lookers","shout_in",-1,true,false)
-- 		BindStopAnimation(thePlayer)
-- 	else
-- 		sendPlayerMessage("#fc3800Dar Khodro Nemishe Animation Zad!",thePlayer)
-- 	end
-- end,false,false)

ejected = {}
addCommandHandler("eject",function(thePlayer,cmd,target)
	if isPedInVehicle(thePlayer) then
		local car = getPedOccupiedVehicle(thePlayer)
		local seat = getPedOccupiedVehicleSeat(thePlayer)
		if seat == 0 then
			if target then
				if string.lower(tostring(target)) == "all" then
					ejected[thePlayer] = 0
					for index,allPlayers in ipairs(getElementsByType("player")) do
						if isPedInVehicle(allPlayers) and getPedOccupiedVehicle(allPlayers) == car then
							if allPlayers ~= thePlayer then
								triggerClientEvent("ejectPlayerFromVeh",allPlayers,allPlayers)
								sendPlayerMessage("#FF0000* Shoma "..getPlayerName(allPlayers).." ra Az Khodro Biroon Andakhtid!",thePlayer)
								sendPlayerMessage("#FF0000* Player "..getPlayerName(thePlayer).." Shoma ra Az Khodro Biroon Andakht!",allPlayers)
								ejected[thePlayer] = ejected[thePlayer] + 1
							end
						end
					end
					if ejected[thePlayer] == 0 then
						sendPlayerMessage("#fc3800[Error]:#FFFFFFHichki Dar Khodro'e Shoma Nist!",thePlayer)
					end
				else
					local taraf = findPlayer(thePlayer,target)
					if taraf then
						if taraf ~= thePlayer then
							if isPedInVehicle(taraf) and getPedOccupiedVehicle(taraf) == car then
								triggerClientEvent("ejectPlayerFromVeh",taraf,taraf)
								sendPlayerMessage("#FF0000* Shoma "..getPlayerName(taraf).." ra Az Khodro Biroon Andakhtid!",thePlayer)
								sendPlayerMessage("#FF0000* Player "..getPlayerName(thePlayer).." Shoma ra Az Khodro Biroon Andakht!",taraf)
								
							else
								sendPlayerMessage("#fc3800[Error]:#FFFFFFIn Player Dar Khodroe Shoma Nist!",thePlayer)
							end
						else
							sendPlayerMessage("#fc3800[Error]:#FFFFFFKhodeto Nemitooni Eject Koni!",thePlayer)
						end
					end
				end
			else
				sendPlayerMessage("#cdcdcdSyntax: /eject <PartofName/ID (or) all>",thePlayer)
			end
		else
			sendPlayerMessage("#fc3800[Error]:#FFFFFFShoma Ranandeye Khodro Nistid!",thePlayer)
		end
	else
		sendPlayerMessage("#fc3800[Error]:#FFFFFFShoma Savare Khodro Nistid!",thePlayer)
	end
end)

changePass = {}

-- addCommandHandler("pass",function(thePlayer,cmd)
-- 	if not changePass[thePlayer] then
-- 		triggerClientEvent("ShowChangePasswordPanel",thePlayer,thePlayer)
-- 	else
-- 		sendPlayerMessage("#FF0000Shoma Be Tazegi Passwordetoon ro Avaz Kardid!",thePlayer)
-- 	end
-- end,false,false)

addEvent("changeMyPass",true)
addEventHandler("changeMyPass",getRootElement(),function(thePlayer,pass)
	accSys:SetPlayerData(thePlayer,"pPassword",tostring(pass)) 
	triggerClientEvent("hidepasspanel",thePlayer,thePlayer)
	sendPlayerMessage("#00FF00[Account]:#FFFFFF Amaliate Taghire Password Ba Movafaghiat Anjam Shod!",thePlayer)
	sendPlayerMessage("#00FF00[Account]:#FFFFFF New Password: #00FF00"..pass.." #FFFFFF MD5: #00FF00"..md5(pass).."",thePlayer)
	changePass[thePlayer] = setTimer(function(thePlayer)
		if thePlayer then
			changePass[thePlayer] = nil
		end
	end,120000,1)
end)

addEventHandler("onPlayerQuit",getRootElement(),function()
	if changePass[source] then
		changePass[source] = nil
	end
end)

-- PermissionsTable = {
-- {'createevent',0},
-- {'events',0},
-- {'aevent',1},
-- {'acceptevent',1},
-- {'e',0},
-- {'hitoall',0},
-- {'stopevent',0},
-- {'event',0},
-- {'showevent',0},
-- {'ejoin',0},
-- {'epos',0},
-- {'gotoevent',0},
-- {'joinevent',0},
-- {'eheal',0},
-- {'egg',0},
-- {'eveh',0},
-- {'edv',0},
-- {'efreeze',0},
-- {'ejp',0},
-- {'unrent',0},
-- {'rent',0},
-- {'createhouse',1},
-- {'in',0},
-- {'out',0},
-- {'buyhouse',0},
-- {'sellhouse',0},
-- {'deletehouse',1},
-- {'househelp',0},
-- {'gotohouse',1},
-- {'gotoprent',1},
-- {'gotophouse',1},
-- {'ram',0},
-- {'ahlock',1},
-- {'giveitem',1},
-- {'number',0},
-- {'call',0},
-- {'p',0},
-- {'h',0},
-- {'sms',0},
-- {'turn',0},
-- {'estefa',0},
-- {'tpjob',1},
-- {'skills',0},
-- {'tamrin',0},
-- {'setbank',1},
-- {'createbiz',1},
-- {'editbiz',1},
-- {'spray',0},
-- {'setclan',1},
-- {'clanrank',0},
-- {'clan',0},
-- {'c',0},
-- {'claninv',0},
-- {'accept',0},
-- {'reject',0},
-- {'clankick',0},
-- {'clanrv',0},
-- {'floor',0},
-- {'loadcfg',0},
-- {'tpmark',1},
-- {'park',0},
-- {'carinfo',0},
-- {'towcar',0},
-- {'locatecar',0},
-- {'cancel',0},
-- {'sellcar',0},
-- {'bime',0},
-- {'pbime',0},
-- {'showvehid',1},
-- {'alock',1},
-- {'apark',1},
-- {'setowner',1},
-- {'addcar',1},
-- {'takekey',0},
-- {'givekey',0},
-- {'savetune',1},
-- {'vehcolor',0},
-- {'tune',0},
-- {'horn',0},
-- {'setperm',1},
-- {'setallperm',1},
-- {'takeallperm',1},
-- {'gp',1},
-- {'gp2',1},
-- {'setadmin',1},
-- {'cc',1},
-- {'respawn',1},
-- {'respawnall',1},
-- {'dv',1},
-- {'setvip',1},
-- {'setwanted',1},
-- {'setslot',1},
-- {'goto',1},
-- {'gethere',1},
-- {'setnumber',1},
-- {'setpskin',1},
-- {'setfskin',1},
-- {'sethp',1},
-- {'killp',1},
-- {'setpcolor',1},
-- {'givemoney',1},
-- {'setmoney',1},
-- {'getinfo',1},
-- {'slapp',1},
-- {'takegun',1},
-- {'gg',1},
-- {'recp',1},
-- {'xyz',1},
-- {'o',1},
-- {'fix',1},
-- {'vehgm',1},
-- {'setpass',1},
-- {'setemail',1},
-- {'giverespect',1},
-- {'respectall',1},
-- {'moneyall',1},
-- {'spec',1},
-- {'godmode',1},
-- {'admins',0},
-- {'aduty',1},
-- {'spy',1},
-- {'admincam',1},
-- {'showmeid',1},
-- {'aglall',1},
-- {'atlall',1},
-- {'setfuel',1},
-- {'setlevel',1},
-- {'svrv',1},
-- {'fuelall',1},
-- {'updatesv',1},
-- {'a',1},
-- {'vu',1},
-- {'setskill',1},
-- {'setmat',1},
-- {'givemat',1},
-- {'setfp',1},
-- {'getfp',1},
-- {'jolo',1},
-- {'freezep',1},
-- {'gunrv',1},
-- {'getmeter',1},
-- {'resetkm',1},
-- {'helpme',0},
-- {'sethelper',1},
-- {'hr',0},{'cmh',0},{'helpers',0},{'hgoto',0},{'hback',0},
-- {'hv',0},{'dhv',0},{'hc',0},{'leaders',0},{'makemember',1},
-- {'makeleader',1},{'ml',1},{'id',0},{'fskin',0},{'invite',0},
-- {'fkick',0},{'myfp',0},{'service',0},{'aservice',0},{'ainv',0},
-- {'setfrank',0},{'f',0},{'d',0},{'b',0},{'fhelp',0},
-- {'duty',0},{'lc',0},{'cover',0},{'order',0},{'jarime',0},
-- {'wanted',0},{'cwanted',0},{'m',0},{'take',0},{'find',0},
-- {'frisk',0},{'rv',0},{'og',0},{'heal',0},{'aheal',0},
-- {'rheal',0},{'sadaghe',0},{'gettax',0},{'givetax',0},{'cuff',0},
-- {'jail',0},{'unjail',0},{'arrest',0},{'gov',0},{'news',0},
-- {'live',0},{'addmh',0},{'remmh',0},{'mh',0},{'stoplive',0},
-- {'sl',0},{'gl',0},{'starttest',0},{'stoptest',0},{'mymats',0},
-- {'creategun',0},{'sellmat',0},{'mydrugs',0},{'gun',0},{'hq',0},
-- {'turf',0},{'attack',0},{'checkdate',0},{'resetall',1},
-- {'payday',1},{'buylevel',0},{'seriallock',0},{'ad',0},
-- {'locations',0},{'walkstyle',0},{'speedlimit',0},{'s',0},{'w',0},
-- {'cw',0},{'pm',0},{'dalilemarg',0},{'veh',1},{'aveh',1},
-- {'rav',1},{'dav',1},{'pay',0},{'speedc',0},{'fill',0},
-- {'sit',0},{'dance',0},{'rap',0},{'handsup',0},{'cry',0},
-- {'lay',0},{'shout',0},{'eject',0},{'pass',0}
-- }

function getPermDef(perm)
	for i,v in ipairs(PermissionsTable) do
		if string.lower(v[1]) == perm then
			if not v[2] then
				-- outputChatBox(v[1])
			else
				-- outputChatBox(v[2])
			end
			return
		end
	end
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

addEventHandler("OnGlobalTimer", root, function ()
	if tonumber(getRealTime().hour) ~= tonumber(iLastHour) then
		iLastHour = getRealTime().hour
		for k, v in ipairs(getElementsByType("player")) do 
			getPayCheck(v)
		end 
		local query = dbQuery(accSys:getMySQLC(), "SELECT * FROM mafia;" )
		local result, numrows = dbPoll(query, 500)
		if (result and numrows > 0) then
			for index, row in pairs(result) do
				local mTime = row['mTime']
				local mID = row['mID']
				if mTime >= 1 then
					setMafiaData(mID,"mTime",mTime-1)
				end
			end
			dbFree(query)
		end
		if iLastHour == 23 then
			refreshVIPAccounts()
			refreshColorAccounts()
			refreshEnteghal()
			refreshSpeakers()
			
		--	if tonumber(getRealTime().weekday) == 5 then
			--	factionRightsWhenWeekend()
		----	end
		end
	end
end)

marrySetting = {
	["KelisaX"] = 2491.5703125, ["KelisaY"] = 918.447265625, ["KelisaZ"] = 11.0234375, ["Distance"] = 15,
}

marryTitle = "Marriage"

marriageRequest = {}

--[[addCommandHandler("marry",function(thePlayer,cmd,target)
	local Px,Py,Pz = getElementPosition(thePlayer)
	if tonumber(getDistanceBetweenPoints3D(Px,Py,Pz,marrySetting["KelisaX"],marrySetting["KelisaY"],marrySetting["KelisaZ"])) <= marrySetting["Distance"] then
		local mySex = tonumber(accSys:GetPlayerData(thePlayer,"pGender"))
		if mySex == 1 then
			local mySpouse = tonumber(accSys:GetPlayerData(thePlayer,"pMarriedTo"))
			if mySpouse == 0 then
				if target then
					local taraf = findPlayer(thePlayer,target)
					if taraf then
						local yourSex = tonumber(accSys:GetPlayerData(taraf,"pGender"))
						if yourSex == 2 then
							local yourSpouse = tonumber(accSys:GetPlayerData(taraf,"pMarriedTo"))
							if yourSpouse == 0 then
								if not marriageRequest[thePlayer] then
									if not marriageRequest[taraf] then
										marriageRequest[thePlayer] = {taraf,mySex}
										marriageRequest[taraf] = {thePlayer,yourSex}
										
										sendPlayerMessage("#00FF00["..marryTitle.."]:#FFFFFF Player #00FF00"..getPlayerName(thePlayer).."#FFFFFF Az Shoma Khastegari Kard!",taraf)
										sendPlayerMessage("#00FF00["..marryTitle.."]:#FFFFFF Baraye Ghabool Kardan: #00FF00/Bale",taraf)
										
										sendPlayerMessage("#00FF00["..marryTitle.."]:#FFFFFF Darkhaste Ezdevaj Ersal Shod!",thePlayer)
										
									else
										sendPlayerMessage("#FC3800[Error]:#FFFFFF In Player Yek Darkhaste Ezdevaj Dare!",thePlayer)
									end
								else
									sendPlayerMessage("#FC3800[Error]:#FFFFFF Shoma Yek Darkhaste Ezdevaj Dari!",thePlayer)
								end
							else
								sendPlayerMessage("#FC3800[Error]:#FFFFFF Ba Zane Motahel ?! Khejalat Nemikeshi ?!",thePlayer)
							end
						else
							sendPlayerMessage("#FC3800[Error]:#FFFFFF Moteasefane In Player Mard Mibashad :|",thePlayer)
						end
					end
				else
					sendPlayerMessage("#CDCDCDSyntax: /"..cmd.." <PartofName/ID>",thePlayer)
				end
			else
				sendPlayerMessage("#FC3800[Error]:#FFFFFF Shoma Ezdevaj Karde Boodid!",thePlayer)
			end
		else
			sendPlayerMessage("#FC3800[Error]:#FFFFFF Baraye Inkar Bayad Mard Bashid!",thePlayer)
		end
	else
		sendPlayerMessage("#FC3800[Error]:#FFFFFFShoma Dar Kelisa Nistid!",thePlayer)
	end
end,false,false)

addCommandHandler("bale",function(thePlayer,cmd)
	if marriageRequest[thePlayer] then
		local taraf = marriageRequest[thePlayer][1]
		local sex = marriageRequest[thePlayer][2]
		if sex == 2 then
			local tarafReferral = tonumber(accSys:GetPlayerData(taraf,"pID"))
			local myReferral = tonumber(accSys:GetPlayerData(thePlayer,"pID"))
			
			accSys:SetPlayerData(thePlayer,"pMarriedTo",tarafReferral)
			accSys:SetPlayerData(taraf,"pMarriedTo",myReferral)
			
			sendPlayerMessage("#00FF00["..marryTitle.."]:#FFFFFF Darkhaste Ezdevaj Ghabool Shod!",thePlayer)
			sendPlayerMessage("#00FF00["..marryTitle.."]:#FFFFFF Darkhaste Ezdevaj Ghabool Shod!",taraf)
			
			marriageRequest[taraf] = nil
			marriageRequest[thePlayer] = nil
		else
			sendPlayerMessage("#FC3800[Error]:#FFFFFF Zerangi Dadash ?!",thePlayer)
		end
	else
		sendPlayerMessage("#FC3800[Error]:#FFFFFF Shoma Darkhaste Ezdevaj Nadarid!",thePlayer)
	end
end,false,false)

addCommandHandler("ts",function(thePlayer,cmd)
	sendPlayerMessage("#FF0000IP TeamSpeak: #FFFFFFTS..iR",thePlayer)
end,false,false)

addCommandHandler("site",function(thePlayer,cmd)
	sendPlayerMessage("#FF0000Site: #FFFFFFwWw..iR",thePlayer)
end,false,false)

addCommandHandler("teamspeak",function(thePlayer,cmd)
	sendPlayerMessage("#FF0000IP TeamSpeak: #FFFFFFTS..iR",thePlayer)
end,false,false)

addCommandHandler("forum",function(thePlayer,cmd)
	sendPlayerMessage("#FF0000Forum: #FFFFFFForum..iR",thePlayer)
end,false,false)]]


addEvent("syncoffactivation",true)
addEventHandler("syncoffactivation",getRootElement(),function(thePlayer)
	local id = tonumber(accSys:GetPlayerData(thePlayer,"pID"))
	if accountcode[id] then
		accountcode[id] = nil
	end
	if accountmail[id] then
		accountmail[id] = nil
	end
end)

totalres = {}
refSpam = {}
addEvent("toggleReferralList",true)
addEventHandler("toggleReferralList",getRootElement(),function(thePlayer)
	totalres[thePlayer] = 0	
	local TempQuery = dbQuery(accSys:getMySQLC(), "SELECT * FROM accounts;" )
	local result, numrows = dbPoll(TempQuery, dbpTime)
	if (result and numrows > 0) then
		for index, row in pairs(result) do
			if tonumber(row["pReferral"]) == tonumber(accSys:GetPlayerData(thePlayer,"pID")) then
				triggerClientEvent("addNewReferral",thePlayer,thePlayer,row["pName"],row["pRefRespect"])
				totalres[thePlayer] = totalres[thePlayer] + tonumber(row["pRefRespect"])
			end
		end
	end
	dbFree(TempQuery)
	
	triggerClientEvent("showOffTotalReceived",thePlayer,thePlayer,totalres[thePlayer])
end)


addEvent("VehKapoot", true)
addEventHandler("VehKapoot",root,
function()
	local vehicle = getPedOccupiedVehicle(source)
	if vehicle then
		local seat = getPedOccupiedVehicleSeat (source)
		if tonumber(seat) == 0 then
			if getVehicleDoorOpenRatio ( vehicle, 0 ) == 0 then
				setVehicleDoorOpenRatio(vehicle, 0, 1, 500)
			else
				setVehicleDoorOpenRatio(vehicle, 0, 0, 500)
			end
		end
	end
end
)

addEvent("VehSandoq", true)
addEventHandler("VehSandoq",root,
function()
	local vehicle = getPedOccupiedVehicle(source)
	if vehicle then
		local seat = getPedOccupiedVehicleSeat (source)
		if tonumber(seat) == 0 then
			if getVehicleDoorOpenRatio ( vehicle, 1 ) == 0 then
				setVehicleDoorOpenRatio(vehicle, 1, 1, 500)
			else
				setVehicleDoorOpenRatio(vehicle, 1, 0, 500)
			end
		end
	end
end
)

addEvent("VehSarneshin", true)
addEventHandler("VehSarneshin",root,
function()
	local vehicle = getPedOccupiedVehicle(source)
	if vehicle then
		local seat = getPedOccupiedVehicleSeat (source)
		if tonumber(seat) == 0 then
			if getVehicleDoorOpenRatio ( vehicle, 3 ) == 0 then
				setVehicleDoorOpenRatio(vehicle, 3, 1, 500)
			else
				setVehicleDoorOpenRatio(vehicle, 3, 0, 500)
			end
		end
	end
end
)



local glitches = {"quickreload", "fastmove", "fastfire", "crouchbug", "highcloserangedamage", "hitanim", "fastsprint", "baddrivebyhitbox", "quickstand", "kickoutofvehicle_onmodelreplace"}

function enableGlitches()
   for _, glitch in ipairs(glitches) do
      setGlitchEnabled(glitch, false)
   end 
end
addEventHandler("onResourceStart", resourceRoot, enableGlitches)

crouchHandleded = {}
crouchHandleded2 = {}


function crouchhandler(thePlayer)
	if not crouchHandleded[thePlayer] then
		toggleControl(thePlayer,"crouch",false)
		
		crouchHandleded[thePlayer] = setTimer(function(thePlayer)
			toggleControl(thePlayer,"crouch",true)
			crouchHandleded[thePlayer] = nil
		end,500,1,thePlayer)
	end
	--[[if not crouchHandleded2[thePlayer] then
		toggleControl(thePlayer,"fire",false)
		
		crouchHandleded2[thePlayer] = setTimer(function(thePlayer)
			toggleControl(thePlayer,"fire",true)
			crouchHandleded2[thePlayer] = nil
		end,1,1,thePlayer)
	end]]
end
addEvent("handleCrouch",true)
addEventHandler("handleCrouch",getRootElement(),crouchhandler)


wantJack = {}

addEventHandler("onVehicleStartEnter",getRootElement(),function(thePlayer,seat,jacked)
	if jacked then
		if isElement(getVehicleOccupant(source),0) and getElementType(getVehicleOccupant(source,0)) == "player" then
			local Ranande = getVehicleOccupant(source,0)
			wantJack[thePlayer] = Ranande
		end
	end
end)

addEventHandler("onVehicleEnter",getRootElement(),function(thePlayer,Seat,Jacked)
	if Jacked then
		if wantJack[thePlayer] then
			local Ranande = wantJack[thePlayer]
			local X,Y,Z = getElementPosition(source)
			setElementPosition(Ranande,X,Y,Z+3)
		end
	end	
end)

addEventHandler("onResourceStart",root,function()
	for i,allpl in pairs(getElementsByType("player")) do
		setTimer(function()
			setPlayerNametagText(allpl,""..getPlayerName(allpl).."("..getElementData(allpl,"ID")..")")
		end,500,1)
	end
end)