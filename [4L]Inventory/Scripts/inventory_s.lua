local accSys = exports["[4L]Accounts"]
local adminSys = exports["[4L]Staff"]
local notfSys = exports["[4L]Notification"]
local miscSys = exports["[4L]Core"]
DaeemiGuns = {22,5,1}

dbpTime = 500
function sendPlayerMessage(Str,player)
	outputChatBox(tostring(Str),player,255,255,255,true)
end
logs = {}
--

sendOptions = {}

EnableLog = true



-- Inventory Tables
InvTimer = {}
InventoryData = {}

-- Other Tables
DropObjects = {}
DropMark = {}
MarkID = {}
MarkItem = {}

ItemsTable = {
	[0] = {"Nothing"},
	[1] = {"Bandage"},
	[2] = {"Cocaine"},
	[3] = {"Explosive Bullet"},
	[4] = {"Mahie Sefid"},
	[5] = {"Freezer Bullet"},
	[6] = {"Jerrycan"},
	[7] = {"Invisible"},
	[8] = {"Approval"},
	[9] = {"Mile"},
	[10] = {"Med Kit"},
	[11] = {"Jewels"},
	[12] = {"Vehicle Nitro"},
	[13] = {"Pizza"},
	[14] = {"Cuff"},
	[15] = {"Random Box"},
	[16] = {"Repair Kit"},
	[17] = {"Suicide"},
	[18] = {"Water"},
	[19] = {"Marijuana"},
	[20] = {"Lighter"},
	[21] = {"Cigarettes"},
	[22] = {"SimCard"},
	[23] = {"Special Box"},
	[24] = {"Special Bullet"},
	[25] = {"Poison Bullet"},
	[26] = {"Fire Bullet"},
	[27] = {"Extra Jump"},
	[28] = {"Healer"},
	[29] = {"Fire Extinguisher"},
	[30] = {"Khaviar"},
	[31] = {"Mahie Ghermez"},
	[32] = {"Mahie Kapoor"},
	[33] = {"Ghezel Ala"},
	[34] = {"Mahie Oscar"},
	[35] = {"Meygoo"},
	[36] = {"Setare Daryaei"},
	[37] = {"Norooz Box"},
	[38] = {"Dildo"},
	[39] = {"DVD"},
	[40] = {"Gold"},
	[41] = {"Shamshir"},
	[42] = {"Einak"},
	[43] = {"Spray"},
	[44] = {"Khodkar"},
	[45] = {"Dampai"},
	[46] = {"ShisheShir"},
	[47] = {"Pich"},
	[48] = {"Achar"},
	[49] = {"Ahan"},
	[50] = {"DropD 1000",1000,1},
	[51] = {"DropD 2000",2000,1},
	[52] = {"DropD 3000",3000,1},
	[53] = {"DropM 15000",15000,2},
	[54] = {"DropM 20000",20000,2},
	[55] = {"DropM 25000",25000,2},
	[56] = {"Fire Works"},
	[57] = {"Fire Works"},
	[58] = {"Fire Works"},
	[59] = {"Fire Works"},
	[60] = {"FeshFeshe"},
	[61] = {"Bomb"},
	[62] = {"Gun Daem"},
	[63] = {"Gun Daem"},
	[64] = {"Gun Daem"},
}


Inv = {}
function inventoryStart()
	for _,thePlayer in pairs(getElementsByType("player")) do
		if getElementData(thePlayer,"loggedIn") then
			dbQuery(function(Query,ppl)
				local result = dbPoll(Query,0)
				Inv[ppl] = {}
				for i=1,21 do
					Inv[ppl][i] = {}
					Inv[ppl][i]["Item"] = {}
					Inv[ppl][i]["Amount"] = {}
				end
				for index, row in pairs(result) do
					for i=1,21 do
						Inv[ppl][i]["Item"] = row["Item"..i..""]
						Inv[ppl][i]["Amount"] = row["Amount"..i..""]
					end
				end
			end,{thePlayer},accSys:getMySQLC(),"SELECT * FROM inventory WHERE `InvOwner` = ?",accSys:GetPlayerData(thePlayer,"pID"))
		end
	end
end
inventoryStart()

addEventHandler("onPlayerLoggedIn",root,function()
	local thePlayer = source
	dbQuery(function(Query,ppl)
		local result = dbPoll(Query,0)
		Inv[ppl] = {}
		for i=1,21 do
			Inv[ppl][i] = {}
			Inv[ppl][i]["Item"] = {}
			Inv[ppl][i]["Amount"] = {}
		end
		for index, row in pairs(result) do
			for i=1,21 do
				Inv[ppl][i]["Item"] = row["Item"..i..""]
				Inv[ppl][i]["Amount"] = row["Amount"..i..""]
			end
		end
	end,{thePlayer},accSys:getMySQLC(),"SELECT * FROM inventory WHERE `InvOwner` = ?",accSys:GetPlayerData(thePlayer,"pID"))
end)

addEvent("RequestShowInventory",true)
addEventHandler("RequestShowInventory",getRootElement(),function(thePlayer)
	if not InvTimer[thePlayer] then
		if getElementData(thePlayer,"loggedIn") == true and Inv[thePlayer] then
			InvTimer[thePlayer] = setTimer(function(thePlayer)
				InvTimer[thePlayer] = nil
			end,4000,1,thePlayer)
			local SendTBL = {}
			SendTBL[thePlayer] = Inv[thePlayer]
			triggerClientEvent("ShowInventoryForPlayer",thePlayer,thePlayer,SendTBL)
		end
	else
		notfSys:addNotification(thePlayer,"Lotfan Spam Nakonid!","warning")
	end
end)

addEvent("BazKonPanelInv",true)
addEventHandler("BazKonPanelInv",getRootElement(),function(thePlayer)
	triggerClientEvent("OpenInv",root,root)
end)

function ReLoadInventoryForPlayer(thePlayer)
	local SendTBL = {}
	SendTBL[thePlayer] = Inv[thePlayer]
	triggerClientEvent("ShowInventoryForPlayer",thePlayer,thePlayer,SendTBL,1)
end


addEvent("updateInventorySlot",true) 
addEventHandler("updateInventorySlot",getRootElement(),function(thePlayer,PreviousSlot,NextSlot,PreviousItem,NextItem) -- ArLixx Editaion
	iprint(thePlayer,PreviousSlot,NextSlot,PreviousItem,NextItem)
	-- local InventoryQuery = dbQuery(accSys:getMySQLC(), "SELECT * FROM inventory WHERE `InvOwner` = ?",accSys:GetPlayerData(thePlayer,"pID") )
	-- local result, numrows = dbPoll(InventoryQuery, dbpTime)
	-- if (result and numrows > 0) then
	-- 	for index, row in pairs(result) do
	-- 		local secQuery = dbQuery(accSys:getMySQLC(), "UPDATE `inventory` SET `Item"..tostring(PreviousSlot).."` = '0', `Item"..tostring(NextSlot).."` = '"..NextItem.."' WHERE `InvOwner` = '"..accSys:GetPlayerData(thePlayer,"pID").."'")
	-- 		local SyncAmounts = dbQuery(accSys:getMySQLC(), "UPDATE `inventory` SET `Amount"..tostring(PreviousSlot).."` = '0', `Amount"..tostring(NextSlot).."` = '"..row["Amount"..PreviousSlot].."' WHERE `InvOwner` = '"..accSys:GetPlayerData(thePlayer,"pID").."'")
			
	-- 		dbFree(SyncAmounts)
	-- 		dbFree(secQuery)
	-- 	end
	-- end
	-- dbFree(InventoryQuery)
	-- ReLoadInventoryForPlayer(thePlayer)
end)

function TakePlayerItem(thePlayer,ItemSlot,Amounts) -- ArLixx Editaion
	Inv[thePlayer][ItemSlot].Amount = Inv[thePlayer][ItemSlot].Amount - Amounts
	if Inv[thePlayer][ItemSlot].Amount <= 0 then
		Inv[thePlayer][ItemSlot].Item = 0
		Inv[thePlayer][ItemSlot].Amount = 0
	end
	dbExec(accSys:getMySQLC(),"UPDATE inventory SET `Item"..tostring(ItemSlot).."` = ?, `Amount"..tostring(ItemSlot).."` = ? WHERE InvOwner = ?",Inv[thePlayer][ItemSlot].Item,Inv[thePlayer][ItemSlot].Amount,accSys:GetPlayerData(thePlayer,"pID"))
	ReLoadInventoryForPlayer(thePlayer)
end

function GetPlayerSlotInfo(thePlayer,ItemSlot) -- ArLixx Editaion
	return Inv[thePlayer][ItemSlot].Item , Inv[thePlayer][ItemSlot].Amount 
end

function RemovePlayerItem(thePlayer,ItemSlot) -- ArLixx Editaion
	Inv[thePlayer][ItemSlot].Item = 0
	Inv[thePlayer][ItemSlot].Amount = 0
	dbExec(accSys:getMySQLC(),"UPDATE inventory SET `Item"..tostring(ItemSlot).."` = 0, `Amount"..tostring(ItemSlot).."` = 0 WHERE InvOwner = ?",accSys:GetPlayerData(thePlayer,"pID"))
	ReLoadInventoryForPlayer(thePlayer)
	return true
end


function GivePlayerItem(thePlayer,ItemID,Amounts,ItemSlot) -- ArLixx Editaion
	for slot,data in pairs(Inv[thePlayer]) do
		if data.Item == ItemID then
			data.Amount = data.Amount + Amounts
			dbExec(accSys:getMySQLC(),"UPDATE inventory SET `Amount"..tostring(slot).."` = ? WHERE InvOwner = ?",data.Amount,accSys:GetPlayerData(thePlayer,"pID"))
			ReLoadInventoryForPlayer(thePlayer)
			return true
		end
	end
	Inv[thePlayer][ItemSlot].Item = ItemID
	Inv[thePlayer][ItemSlot].Amount = Inv[thePlayer][ItemSlot].Amount + Amounts
	dbExec(accSys:getMySQLC(),"UPDATE inventory SET `Amount"..tostring(ItemSlot).."` = ?, `Item"..tostring(ItemSlot).."`= ? WHERE InvOwner = ?",Inv[thePlayer][ItemSlot].Amount,ItemID,accSys:GetPlayerData(thePlayer,"pID"))
	ReLoadInventoryForPlayer(thePlayer)
	return true
end

function GetPlayerFreeSlot(thePlayer,itemID) -- ArLixx Editaion
	for slot,data in pairs(Inv[thePlayer]) do
		if data.Item == 0 then
			return slot
		elseif data.Item == itemID then
			return slot
		end
	end
	return 0
end


function isPlayerHaveThisItem(thePlayer,itemID)  -- ArLixx Editaion
	for slot,data in pairs(Inv[thePlayer]) do
		if data.Item == itemID and data.Amount > 0 then
			return true
		end
	end
	return false
end

function getPlayerItemSlotInfo(thePlayer,itemID) -- ArLixx Editaion
	for slot,data in pairs(Inv[thePlayer]) do
		if data.Item == itemID then
			return slot,data.Amount
		end
	end
	return 0
end

function GetPlayerItemSlot(thePlayer,Item) -- ArLixx Editaion
	for slot,data in pairs(Inv[thePlayer]) do
		if data.Item == Item then
			return slot,data.Amount
		end
	end
	return 0
end


addEvent("RequestDropItem",true)
addEventHandler("RequestDropItem",getRootElement(),function(thePlayer,ItemSlot)
	local ItemID,ItemAmount = GetPlayerSlotInfo(thePlayer,ItemSlot)
	if tonumber(ItemID) >= 1 then
		if tonumber(ItemAmount) >= 1 then
			if not isPedInVehicle(thePlayer) then
				--if isPedOnGround(thePlayer) then
					local x , y , z = getElementPosition(thePlayer)
					local r = getPedRotation ( thePlayer )
					local x = x - math.sin ( math.rad ( r ) ) * 2
					local y = y + math.cos ( math.rad ( r ) ) * 2
					if InjaMisheDropKard(x,y,z) then
						TakePlayerItem(thePlayer,ItemSlot,1)
						sendPlayerMessage("#00ff00Dropped!",thePlayer)
						DropItem(thePlayer,x,y,z,ItemID)
					else
						sendPlayerMessage("#ff0000[Error]:#FFFFFF Inja Nemishe Item Drop Kard!",thePlayer)
					end
				--else
					--sendPlayerMessage("#ff0000[Error]:#FFFFFF Bayad Rooye Zamin Bashid!",thePlayer)
				--end
			else
				sendPlayerMessage("#ff0000[Error]:#FFFFFF Az Khodro Piade Shavid!",thePlayer)
			end
		else
			RemovePlayerItem(thePlayer,ItemSlot)
		end
	else
		ReLoadInventoryForPlayer(thePlayer)
	end
end)

addEvent("RequestDeleteItem",true)
addEventHandler("RequestDeleteItem",getRootElement(),function(thePlayer,ItemSlot)
	local ItemID,ItemAmount = GetPlayerSlotInfo(thePlayer,ItemSlot)
	if tonumber(ItemID) >= 1 then
		if tonumber(ItemAmount) >= 1 then
			TakePlayerItem(thePlayer,ItemSlot,1)
		else
			RemovePlayerItem(thePlayer,ItemSlot)
		end
	else
		ReLoadInventoryForPlayer(thePlayer)
	end
end)

useObject = {}
useTimer = {}

cashprizes = {
	[1] = 70000,
	[2] = 80000,
	[3] = 90000,
	[4] = 100000,
	[5] = 110000,
	[6] = 120000,
	[7] = 130000,
	[8] = 140000,
	[9] = 200000,
	[10] = 170000,
	[11] = 190000,
	[12] = 300000,
}

goldprizes = {
	[1] = 50,
	[2] = 55,
	[3] = 60,
	[4] = 65,
	[5] = 70,
	[6] = 75,
	[7] = 80,
	[8] = 85,
	[9] = 90,
	[10] = 95,
	[11] = 100,
	[12] = 45,
	[13] = 50,
	[14] = 50,
	[15] = 60,
	[16] = 50,
	[17] = 55,
	[18] = 70,
}


--
cashprizes2 = {
	[1] = 70000,
	[2] = 80000,
	[3] = 90000,
	[4] = 100000,
	[5] = 110000,
	[6] = 120000,
	[7] = 130000,
	[8] = 140000,
	[9] = 200000,
	[10] = 170000,
	[11] = 190000,
	[12] = 300000,
}

goldprizes2 = {
	[1] = 50,
	[2] = 55,
	[3] = 60,
	[4] = 65,
	[5] = 70,
	[6] = 75,
	[7] = 80,
	[8] = 85,
	[9] = 90,
	[10] = 95,
	[11] = 100,
	[12] = 45,
	[13] = 50,
	[14] = 50,
	[15] = 60,
	[16] = 50,
	[17] = 55,
	[18] = 70,
}


function getBoxPrize(thePlayer,types)
	if tostring(types) == "default" then
			local randomrespect = math.random(4,8)
			local myRespects = accSys:GetPlayerData(thePlayer,"pRespect")
			accSys:SetPlayerData(thePlayer,"pRespect",myRespects + randomrespect)
			sendPlayerMessage("#ff66d3[Respect-Box]:#FFFFFF Player #ff66d3"..getPlayerName(thePlayer).."#ffffff Az Box #ff66d3"..randomrespect.." Respect#ffffff Daryaft Kard!",getRootElement())	
	elseif tostring(types) == "special" then
	
			local randomcash = math.random(1,#cashprizes)
			
			givePlayerMoney(thePlayer,cashprizes[randomcash])
			
			sendPlayerMessage("#6c04f4[Money-Box]:#FFFFFF Player #6c04f4"..getPlayerName(thePlayer).."#ffffff Az Box #6c04f4$"..convertNumber(cashprizes[randomcash]).."#ffffff Daryaft Kard!",getRootElement())
	elseif tostring(types) == "Norooz" then
			local rand = math.random(1,#goldprizes2)
			local golds = accSys:GetPlayerData(thePlayer,"pGold")
			accSys:SetPlayerData(thePlayer,"pGold",golds + goldprizes2[rand])
			
			sendPlayerMessage("#96ffcb[Norooz-Box]:#FFFFFF Player #96ffcb"..getPlayerName(thePlayer).."#ffffff Az Box #96ffcb"..convertNumber(goldprizes2[rand]).." Gold#ffffff Daryaft Kard!",getRootElement())

	end
end

elementID = {}

addEvent("onItemUse",true)

addEventHandler("onItemUse",getRootElement(),function(thePlayer,ItemID,SlotID)
	if elementID[source] == 15 then
		local x , y , z = getElementPosition(thePlayer)
		local v,h,r = getElementRotation ( thePlayer )
		local x = x - math.sin ( math.rad ( r ) ) * 3
		local y = y + math.cos ( math.rad ( r ) ) * 3
		local z = z - 0.4
		useObject[thePlayer] = createObject(1856,x,y,z)
		--triggerClientEvent("playChest",thePlayer,thePlayer)
		moveObject(useObject[thePlayer],4000,x,y,z,360,360,360,"OutInElastic")
		
		useTimer[thePlayer] = setTimer(function(thePlayer)
			if useObject[thePlayer] then
				local x , y , z = getElementPosition(useObject[thePlayer])
				triggerClientEvent("createEffectForMe",thePlayer,thePlayer,x,y,z,"box")
				destroyElement(useObject[thePlayer])
				useObject[thePlayer] = nil
				useTimer[thePlayer] = nil
				getBoxPrize(thePlayer,"default")
			end
		end,3700,1,thePlayer)
		TakePlayerItem(thePlayer,SlotID,1)
	end
	
	if elementID[source] == 23 then
		local x , y , z = getElementPosition(thePlayer)
		local v,h,r = getElementRotation ( thePlayer )
		local x = x - math.sin ( math.rad ( r ) ) * 3
		local y = y + math.cos ( math.rad ( r ) ) * 3
		local z = z - 0.4
		useObject[thePlayer] = createObject(1856,x,y,z)
		--triggerClientEvent("playChest",thePlayer,thePlayer)
		moveObject(useObject[thePlayer],4000,x,y,z,360,360,360,"OutInElastic")
		
		useTimer[thePlayer] = setTimer(function(thePlayer)
			if useObject[thePlayer] then
				local x , y , z = getElementPosition(useObject[thePlayer])
				triggerClientEvent("createEffectForMe",thePlayer,thePlayer,x,y,z,"box")
				destroyElement(useObject[thePlayer])
				useObject[thePlayer] = nil
				useTimer[thePlayer] = nil
				getBoxPrize(thePlayer,"special")
			end
		end,3700,1,thePlayer)
		TakePlayerItem(thePlayer,SlotID,1)
	end
	
	if elementID[source] == 9 then
		exports["[4L]Prison"]:TheUseMile( thePlayer )
		exports["[4L]Notification"]:addNotification(thePlayer, "Mile Shoma Use Shod! Tanha 5 Bar Forsat Darid!", 'success')
		TakePlayerItem(thePlayer,SlotID,1)
	end
	
	if elementID[source] == 37 then
		local x , y , z = getElementPosition(thePlayer)
		local v,h,r = getElementRotation ( thePlayer )
		local x = x - math.sin ( math.rad ( r ) ) * 3
		local y = y + math.cos ( math.rad ( r ) ) * 3
		local z = z - 0.4
		useObject[thePlayer] = createObject(1856,x,y,z)
		--triggerClientEvent("playChest",thePlayer,thePlayer)
		moveObject(useObject[thePlayer],4000,x,y,z,360,360,360,"OutInElastic")
		
		useTimer[thePlayer] = setTimer(function(thePlayer)
			if useObject[thePlayer] then
				local x , y , z = getElementPosition(useObject[thePlayer])
				triggerClientEvent("createEffectForMe",thePlayer,thePlayer,x,y,z,"box")
				destroyElement(useObject[thePlayer])
				useObject[thePlayer] = nil
				useTimer[thePlayer] = nil
				getBoxPrize(thePlayer,"Norooz")
			end
		end,3700,1,thePlayer)
		TakePlayerItem(thePlayer,SlotID,1)
	end
end)

Gens = {
	[39] = {"DVD",2000},
	[40] = {"Gold",4000},
	[41] = {"Shamshir",950},
	[42] = {"Einak",1044},
	[43] = {"Spray",1500},
	[44] = {"Khodkar",1333},
	[45] = {"Dampai",700},
	[46] = {"Shishe Shir",1750},
	[47] = {"Pich",1900},
	[48] = {"Achar",1100},
	[49] = {"Ahan",850},
}


addEvent("RequestSellGens",true)
addEventHandler("RequestSellGens",getRootElement(),function(thePlayer,ItemSlot)
	local ItemID,ItemAmount = GetPlayerSlotInfo(thePlayer,ItemSlot)
	if tonumber(ItemID) >= 1 then
		if tonumber(ItemAmount) >= 1 then
			if not isPedInVehicle(thePlayer) then
				if isPedOnGround(thePlayer) then
					if not useObject[thePlayer] and not useTimer[thePlayer] then
						if tonumber(ItemID) >= 1 then
							if getDistanceBetweenPoints3D(Vector3(getElementPosition(thePlayer)),2535.654296875,-2103.6337890625,13.584868431091) <= 10 then
								local gheymat = Gens[tonumber(ItemID)][2]
								local price = math.floor(gheymat * ItemAmount)
							
								givePlayerMoney(thePlayer,tonumber(price))
							
								TakePlayerItem(thePlayer,ItemSlot,ItemAmount)
							
								sendPlayerMessage("[Semsari]:#FFFFFF Shoma #00FF00"..ItemAmount.." Adad "..Gens[tonumber(ItemID)][1].."#FFFFFF Be Gheymate #00FF00$"..convertNumber(price).."#FFFFFF Forookhtid!",thePlayer)
								if tonumber(accSys:GetPlayerData(thePlayer,"pEpic")) >= 1 then
									givePlayerMoney(thePlayer,(tonumber(price) * 2)/100)
									
									sendPlayerMessage("#00FF00[VIP-Account]:#FFFFFF Extra Money: #00FF00$"..(tonumber(price) * 2)/100 .."",thePlayer)
								end								
							else
								sendPlayerMessage("#fc3600[Error]:#FFFFFF Baraye Foroosh Bayad Dar Semsari Bashid!",thePlayer)
							end
						end
					end
				else
					sendPlayerMessage("#ff0000[Error]:#FFFFFF Baraye Inkar Bayad Rooye Zamin Bashid!",thePlayer)
				end
			else
				sendPlayerMessage("#ff0000[Error]:#FFFFFF Baraye In Kar Bayad Az Khodro Piade Shavid!",thePlayer)
			end
		else
			RemovePlayerItem(thePlayer,ItemSlot)
		end
	else
		ReLoadInventoryForPlayer(thePlayer)
	end
end)


fishes = {
	[4] = {"Mahie Sefid",0.001,9500},
	[30] = {"Khaviar",0.05,24000},
	[31] = {"Mahie Ghermez",0.008,7500},
	[32] = {"Mahie Kapoor",0.001,9000},
	[33] = {"Ghezel Ala",0.01,17000},
	[34] = {"Mahie Oscar",0.007,12000},
	[35] = {"Meygoo",0.03,9000},
	[36] = {"Setare Daryaei",0.008,15000},
}

addEvent("RequestSellItem",true)
addEventHandler("RequestSellItem",getRootElement(),function(thePlayer,ItemSlot)
	local ItemID,ItemAmount = GetPlayerSlotInfo(thePlayer,ItemSlot)
	if tonumber(ItemID) >= 1 then
		if tonumber(ItemAmount) >= 1 then
			if not isPedInVehicle(thePlayer) then
				if isPedOnGround(thePlayer) then
					if not useObject[thePlayer] and not useTimer[thePlayer] then
						if tonumber(ItemID) >= 1 then
							if getDistanceBetweenPoints3D(Vector3(getElementPosition(thePlayer)),2463.7717285156,-2115.2680664063,14.76406288147) <= 10 then
								local gheymat = fishes[tonumber(ItemID)][3]
								local price = math.floor(gheymat * ItemAmount)
							
								givePlayerMoney(thePlayer,tonumber(price))
							
								TakePlayerItem(thePlayer,ItemSlot,ItemAmount)
							
								sendPlayerMessage("[Ghasab]:#FFFFFF Shoma #00FF00"..ItemAmount.." Adad "..fishes[tonumber(ItemID)][1].."#FFFFFF Be Gheymate #00FF00$"..convertNumber(price).."#FFFFFF Forookhtid!",thePlayer)
								if tonumber(accSys:GetPlayerData(thePlayer,"pEpic")) >= 1 then
									givePlayerMoney(thePlayer,(tonumber(price) * 2)/100)
									
									sendPlayerMessage("#00FF00[VIP-Account]:#FFFFFF Extra Money: #00FF00$"..(tonumber(price) * 2)/100 .."",thePlayer)
								end								
							else
								sendPlayerMessage("#fc3600[Error]:#FFFFFF Baraye Foroosh Bayad Dar Ghasabi Bashid!",thePlayer)
							end
						end
					end
				else
					sendPlayerMessage("#ff0000[Error]:#FFFFFF Bayad Rooye Zamin Bashid!",thePlayer)
				end
			else
				sendPlayerMessage("#ff0000[Error]:#FFFFFF Az Khodro Piade Shavid!",thePlayer)
			end
		else
			RemovePlayerItem(thePlayer,ItemSlot)
		end
	else
		ReLoadInventoryForPlayer(thePlayer)
	end
end)

addEvent("RequestUseItem",true)
addEventHandler("RequestUseItem",getRootElement(),function(thePlayer,ItemSlot)
	local ItemID,ItemAmount = GetPlayerSlotInfo(thePlayer,ItemSlot)
	if tonumber(ItemID) >= 1 then
		if tonumber(ItemAmount) >= 1 then
			--if not isPedInVehicle(thePlayer) then
				--if isPedOnGround(thePlayer) then
					if not useObject[thePlayer] and not useTimer[thePlayer] then
						if tonumber(ItemID) >= 1 then -- Random Box
							
							local temp = createElement("CustomItem")
							elementID[temp] = tonumber(ItemID)
							
							triggerEvent("onItemUse",temp,thePlayer,ItemID,ItemSlot)
							
							elementID[temp] = nil
							destroyElement(temp)
						end
					end
				--else
					--sendPlayerMessage("#ff0000[Error]:#FFFFFF Bayad Rooye Zamin Bashid!",thePlayer)
				--end
			--else
				--sendPlayerMessage("#ff0000[Error]:#FFFFFF Az Khodro Piade Shavid!",thePlayer)
			--end
		else
			RemovePlayerItem(thePlayer,ItemSlot)
		end
	else
		ReLoadInventoryForPlayer(thePlayer)
	end
end)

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

MileLoc = {
	{2000.7587890625,1522.3134765625,16.068162918091},
	{2075.46875,1912.7353515625,12.974702835083},
	{2019.8427734375,2351.494140625,9.8203125},
	{2160.537109375,2467.9033203125,14.65625},
	{2491.0712890625,2397.7216796875,9.8203125},
	{-1617.3359375,730.07421875,-6.2421875},
	{-1336.1865234375,499.7548828125,10.3046875},
	{-2659.4677734375,1527.705078125,53.763847351074},
	{1623.318359375,-1782.8916015625,12.533743858337},
	{2112.8466796875,-1498.1025390625,9.421875},
}

IsMove = false
IsCreate = false
function SpawnMile (thePlayer)
	local SpawnShans = math.random(1,10)
    x,y,z = MileLoc[SpawnShans][1], MileLoc[SpawnShans][2], MileLoc[SpawnShans][3]
    taraf2 = createObject(1271,x,y,z)
	PlayerMarker = createMarker(x,y,z,"cylinder",2.00,255,255,255,0)
    IsCreate = true
    outputChatBox("#ff0000[Mile]: #ffffffYek Mile Create Shod! #ff0000(( Baraye Find ==> [/findmile] ))",src,255,255,255,true)
	addEventHandler("onMarkerHit",PlayerMarker,InMarkerFind)
	setTimer(function()
		if destroyElement(taraf2) == false and destroyElement(PlayerMarker) == false then
			destroyElement(taraf2)
			destroyElement(PlayerMarker)
		end
	end,7100000,1)
end

addCommandHandler("spawnbedemile",function(thePlayer)
	if getPlayerName(thePlayer) == "Thunderking" then
		SpawnMile()
		outputChatBox("#ff0000[Mile]: #ffffffSpawn Shod Honey!",thePlayer,255,255,255,true)
	end
end)

addEvent("onMileTimer")

addEventHandler("onResourceStart", getResourceRootElement(), function(rs)
	setTimer(function ()
		triggerEvent("onMileTimer", root)
	end, 1000, 0)
end)

local SpawnSaat14 = 14
addEventHandler("onMileTimer", root, function ()
	if tonumber(getRealTime().hour) ~= tonumber(SpawnSaat14) then
		SpawnSaat14 = getRealTime().hour
		if SpawnSaat14 == 14 then
			SpawnMile()
		end
	end
end)
local SpawnSaat16 = 16
addEventHandler("onMileTimer", root, function ()
	if tonumber(getRealTime().hour) ~= tonumber(SpawnSaat16) then
		SpawnSaat16 = getRealTime().hour
		if SpawnSaat16 == 16 then
			SpawnMile()
		end
	end
end)
local SpawnSaat18 = 18
addEventHandler("onMileTimer", root, function ()
	if tonumber(getRealTime().hour) ~= tonumber(SpawnSaat18) then
		SpawnSaat18 = getRealTime().hour
		if SpawnSaat18 == 18 then
			SpawnMile()
		end
	end
end)
local SpawnSaat20 = 20
addEventHandler("onMileTimer", root, function ()
	if tonumber(getRealTime().hour) ~= tonumber(SpawnSaat20) then
		SpawnSaat20 = getRealTime().hour
		if SpawnSaat20 == 20 then
			SpawnMile()
		end
	end
end)


local findMilePlayers = {}

-- Find Mile
addCommandHandler("findmile", function(thePlayer)

    if getElementData(thePlayer, "loggedIn") ~= true then
        return
    end

    if not IsCreate or not isElement(taraf2) then
        outputChatBox(
            "#D6B56D[MILE] #FF5555Dar Hal Hazer Mile Create Nashode Ast!",
            thePlayer, 255, 255, 255, true
        )
        return
    end

    if findMilePlayers[thePlayer] then
        outputChatBox(
            "#D6B56D[MILE] #55C7B5GPS Shoma Ghablan Faal Ast! Baraye Khamoosh Kardan Az /cfindmile Estefade Konid.",
            thePlayer, 255, 255, 255, true
        )
        return
    end

    findMilePlayers[thePlayer] = true

    triggerClientEvent("On", thePlayer, thePlayer, taraf2)

    outputChatBox(
        "#D6B56D[MILE] #55C7B5Mile GPS Activated! #D5DCE5Baraye Gheyre Faal Kardan Az #55C7B5/cfindmile #D5DCE5Estefade Konid.",
        thePlayer, 255, 255, 255, true
    )

end)


-- Cancel Find Mile
addCommandHandler("cfindmile", function(thePlayer)

    if getElementData(thePlayer, "loggedIn") ~= true then
        return
    end

    if not findMilePlayers[thePlayer] then
        outputChatBox(
            "#D6B56D[MILE] #FF5555GPS Shoma Faal Nist!",
            thePlayer, 255, 255, 255, true
        )
        return
    end

    findMilePlayers[thePlayer] = nil

    triggerClientEvent("Off", thePlayer, thePlayer)

    outputChatBox(
        "#D6B56D[MILE] #55C7B5GPS Mile Ba Movafaghiat Gheyre Faal Shod!",
        thePlayer, 255, 255, 255, true
    )

end)


-- Cleanup when player quits
addEventHandler("onPlayerQuit", root, function()
    findMilePlayers[source] = nil
end)




TakeMile = false

function InMarkerFind(thePlayer)
	if (thePlayer and getElementType(thePlayer)) == "player" then
		if PlayerMarker then
			if IsCreate == true then
				local FreeSlot = GetPlayerFreeSlot(thePlayer,38)
				if FreeSlot >= 1 then
					GivePlayerItem(thePlayer,9,1,FreeSlot)
					sendPlayerMessage("#ff0000[Mile]: #ffffffShoma Mile Ra Zamin Bardashtid!",thePlayer)
					outputChatBox("#ff0000[Mile]: #ffffffMile Tavasot Player #ff0000"..getPlayerName(thePlayer).." #ffffffBardashte Shod!",src,255,255,255,true)
					destroyElement(taraf2)
					destroyElement(PlayerMarker)
					for index,allplayers in ipairs(getElementsByType("player")) do
						if getElementData(allplayers,"loggedIn") == true then
							triggerClientEvent("Off",allplayers)
						end 
					end 
					IsCreate = false
				end

			end
		end
			
		

		
	end
end
--[[
--Box System 

local BoxMan = createPed(1,1360.787109375,-1017.9375,26.762645721436,180)
setElementFrozen(BoxMan,true)
setElementData(BoxMan,"PedGM",true)
local BoxMarker = createMarker(1360.787109375,-1019.2375,25.562645721436,"cylinder",1.3,0,150,170,150)



function GiveBox (thePlayer)
	if (thePlayer and getElementType(thePlayer)) == "player" then
		if accSys:GetPlayerData(thePlayer,"pBoxPoint") > 1 then
			
			local FreeSlot = GetPlayerFreeSlot(thePlayer,1)
			if FreeSlot >= 1 then
					
				GivePlayerItem(thePlayer,23,1,FreeSlot)
				sendPlayerMessage("#ff0000[Tabrik]#00ff00Shoma Yek Box Daryaft Kardid , Mitavanid Az f6 An Ra Use Konid!",thePlayer)
				
				
				accSys:SetPlayerData(thePlayer,"pBoxPoint",accSys:GetPlayerData(thePlayer,"pBoxPoint") - 2)
			else 
				notfSys:addNotification(thePlayer,"Shoma Dar Inventory Jaye Khali Nadarid!","error")
			end
		
		else 
			notfSys:addNotification(thePlayer,"Baraye Gereftan Box Be 2 Box Point Niaz Darid [/boxpoint]!","error")
		end
		

		
	end
end
addEventHandler("onMarkerHit",BoxMarker, GiveBox)--]]
--[[
addCommandHandler("setbox",function(thePlayer)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 12 then
		accSys:SetPlayerData(thePlayer,"pBoxPoint",2)
		outputChatBox("Set Shod",thePlayer,255,255,255,true)
	end 
end)
--]]

--[[
addCommandHandler("boxpoint",function(thePlayer)
	if getElementData(thePlayer, "loggedIn") == true then 
		local BoxPoint = accSys:GetPlayerData(thePlayer,"pBoxPoint")
		outputChatBox("#00ff00Box Point : #ff0000"..BoxPoint.."#ffffff/2",thePlayer,255,255,255,true)
	end
end)--]]

addCommandHandler("mysharj",function(thePlayer)
	if getElementData(thePlayer, "loggedIn") == true then 
		local mysharj = accSys:GetPlayerData(thePlayer,"pSharj")
		outputChatBox("#00ff00Sharj Shoma : #ff0000"..mysharj.."",thePlayer,255,255,255,true)
	end
end)


addCommandHandler("giveitem",function(thePlayer,cmd,target,item,tedad)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 11 then
		if target and tonumber(item) and tonumber(tedad) then
			local taraf = miscSys:findPlayer(thePlayer,target)
			local IDNum = tonumber(item)
			local TedadNum = tonumber(tedad)
			if taraf then
				local FreeSlot = GetPlayerFreeSlot(taraf,IDNum)
				if FreeSlot >= 1 then
					if ItemsTable[IDNum] then
						GivePlayerItem(taraf,IDNum,TedadNum,FreeSlot)
						sendPlayerMessage("#00FF00(Item-System):#FFFFFF Shoma Be Player "..getPlayerName(taraf).." Az Iteme "..ItemsTable[IDNum][1].." Meghdare "..TedadNum.." Adad Dadid!",thePlayer)
						
						if thePlayer ~= taraf then
							sendPlayerMessage("#00FF00(Item-System):#FFFFFF Admin "..getPlayerName(thePlayer).." Be Shoma Az Iteme "..ItemsTable[IDNum][1].." Meghdare "..TedadNum.." Adad Dad!",taraf)
						end
						
						outputServerLog("#GiveItem - "..getPlayerName(thePlayer).." - "..getPlayerName(taraf).." - "..IDNum.." - "..TedadNum.."")
					else
						sendPlayerMessage("#FF0000(Error):#FFFFFF In Item Vojood Nadarad ("..IDNum..")",thePlayer)
					end
				else
					sendPlayerMessage("#FF0000(Error):#FFFFFF In Player Free Slot Nadare!",thePlayer)
				end
			end
		else
			sendPlayerMessage("#cdcdcdSyntax: /giveitem <PartOfName/ID> <ItemID> <Amount>",thePlayer)
		end
	end
end)

addCommandHandler("giveitemall",function(thePlayer,cmd,item,tedad)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 12 then
		if tonumber(item) and tonumber(tedad) then
			local IDNum = tonumber(item)
			local TedadNum = tonumber(tedad)
			for index,allplayers in ipairs(getElementsByType("player")) do
				local FreeSlot = GetPlayerFreeSlot(allplayers,IDNum)
				if FreeSlot >= 1 then
					if ItemsTable[IDNum] then
						GivePlayerItem(allplayers,IDNum,TedadNum,FreeSlot)
						sendPlayerMessage("#00FF00(Item-System):#FFFFFF Shoma Be Player "..getPlayerName(allplayers).." Az Iteme "..ItemsTable[IDNum][1].." Meghdare "..TedadNum.." Adad Dadid!",thePlayer)
						
						sendPlayerMessage("#00FF00(Item-System):#FFFFFF Admin "..getPlayerName(thePlayer).." Be Shoma Az Iteme "..ItemsTable[IDNum][1].." Meghdare "..TedadNum.." Adad Dad!",allplayers)
					else
						sendPlayerMessage("#FF0000(Error):#FFFFFF In Item Vojood Nadarad ("..IDNum..")",thePlayer)
					end
				else
					sendPlayerMessage("#FF0000(Error):#FFFFFF In Player Free Slot Nadare!",thePlayer)
				end
			end
		else
			sendPlayerMessage("#cdcdcdSyntax: /giveitemall <ItemID> <Amount>",thePlayer)
		end
	end
end)

function InjaMisheDropKard(x,y,z)
	for i=1,#DropObjects do
		if DropObjects[i] and isElement(DropObjects[i]) then
			local xx,yy,zz = getElementPosition(DropObjects[i])
			if getDistanceBetweenPoints3D(xx,yy,zz,x,y,z) <= 2.5 then
				return false
			end
		end
	end
	return true
end

function DropItem(thePlayer,x,y,z,ItemID)
	local KolID = #DropObjects + 2
	for i=1,KolID do
		if not DropObjects[i] then
			DropObjects[i] = createObject(2912,x,y,z-0.99)
			setElementCollisionsEnabled(DropObjects[i],false)
			DropMark[i] = createMarker(x,y,z,"cylinder",1.00,255,255,255,0)
			MarkID[DropMark[i]] = i
			MarkItem[DropMark[i]] = ItemID
			
			setElementInterior(DropObjects[i],getElementInterior(thePlayer))
			setElementDimension(DropObjects[i],getElementDimension(thePlayer))
			
			setElementInterior(DropMark[i],getElementInterior(thePlayer))
			setElementDimension(DropMark[i],getElementDimension(thePlayer))
			
			return true
		end
	end
end


addEventHandler("onMarkerHit",getRootElement(),function(hitElement,matchingDimension)
	if isElement(hitElement) then
		if getElementType(hitElement) == "player" then
			--if matchingDimension then
				if MarkID[source] then
					local FreeSlot = GetPlayerFreeSlot(hitElement,tonumber(MarkItem[source]))
					if FreeSlot >= 1 then
						--local ItemID,ItemAmount = GetPlayerSlotInfo(hitElement,FreeSlot)
						--if tonumber(ItemID) == 0 then
							--if tonumber(ItemAmount) == 0 then
								local DropID = MarkID[source]
								
								GivePlayerItem(hitElement,MarkItem[source],1,FreeSlot)
								
								MarkID[source] = nil
								MarkItem[source] = nil
								destroyElement(DropObjects[DropID])
								destroyElement(DropMark[DropID])
								DropMark[DropID] = nil
								DropObjects[DropID] = nil
								
								sendPlayerMessage("#00ff00Shoma In Object Ra Az Rooye Zamin Bardashtid!",hitElement)	
							--end
						--end
					end
				end
			--end
		end
	end
end)

function isFreePhoneNumber(Number)
	local query = dbQuery(accSys:getMySQLC(), "SELECT * FROM accounts;" )
	local result, numrows = dbPoll(query, 500)
	if (result and numrows > 0) then
		for index, row in pairs(result) do
			if row["pNumber"] == Number then
				return false
			end
		end
	end
	dbFree(query)
	return true
end

function isAvailableNumber(Number)
	for index,allplayers in ipairs(getElementsByType("player")) do
		if getElementData(allplayers,"loggedIn") == true then
			if tonumber(accSys:GetPlayerData(allplayers,"pNumber")) == tonumber(Number) then
				return true
			end
		end
	end
	return false
end

function getPlayerFromNumber(Number)
	for index,allplayers in ipairs(getElementsByType("player")) do
		if getElementData(allplayers,"loggedIn") == true then
			if tonumber(accSys:GetPlayerData(allplayers,"pNumber")) == tonumber(Number) then
				return allplayers
			end
		end
	end
	return false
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

function DepartmentMessage(Message)
	for k, Bisim in ipairs (getElementsByType("player")) do
		if getElementData(Bisim , "loggedIn") == true then
			if accSys:GetPlayerData(Bisim,"pFaction") >= 1 and accSys:GetPlayerData(Bisim,"pFaction") <= 4 then
				sendPlayerMessage("#4286f4** [Department]: #97bbf4"..Message.." #4286f4**", Bisim, 54, 181, 75,true)
			end
		end
	end
end


addCommandHandler("number",function(thePlayer,cmd,target)
	if target then
		local taraf = miscSys:findPlayer(thePlayer,target)
		if taraf then
			local tarafNumber = tonumber(accSys:GetPlayerData(taraf,"pNumber"))
			if tarafNumber == 0 then
				sendPlayerMessage("#00ff00"..getPlayerName(taraf).."'s Number: Shomare Nadare",thePlayer)
			else
				sendPlayerMessage("#00ff00"..getPlayerName(taraf).."'s Number: "..FormatPN(tarafNumber).."",thePlayer)
			end
		end
	else
		sendPlayerMessage("#cdcdcdSyntax: /number <PartOfName/ID>",thePlayer)
	end
end,false,false)


emstimer = {}
isCaller = {}
addCommandHandler("call",function(thePlayer,cmd,number)
	if tonumber(accSys:GetPlayerData(thePlayer,"pNumber")) >= 1 then
	if tonumber(number) then
		local pnumber = math.floor(tonumber(number))
		if pnumber then
			if pnumber == 110 then
				if canCall[thePlayer] then
if getElementData(thePlayer, "inpaintball") then
	return 
end
if getElementData(thePlayer, "Derby") then
	return 
end
if getElementData(thePlayer, "inPUBG") then
	return 
end
					if canCall[thePlayer] and isElement(canCall[thePlayer]) and getElementType(canCall[thePlayer]) == "player" then
						local Tarafe = canCall[thePlayer]
						local KolanWanteds = getPlayerWantedLevel(Tarafe) + 1
						if KolanWanteds <= 6 then
							if accSys:GetPlayerData(thePlayer,"pMafia") >= 1 and accSys:GetPlayerData(Tarafe,"pMafia") >= 1 then
								sendPlayerMessage("#ff0000Shoma Nemitavanid Az "..getPlayerName(Tarafe).." Shekayat Konid, O Mafia Ast!",thePlayer,255,255,255,true)
							else
							setPlayerWantedLevel(Tarafe,KolanWanteds)
							accSys:SetPlayerData(Tarafe,"pWanted",KolanWanteds)
							sendPlayerMessage("#ff0000"..getPlayerName(thePlayer).." Az Shoma Shekayat Kard!",Tarafe,255,255,255,true)
							sendPlayerMessage("#ff0000Az "..getPlayerName(Tarafe).." Shekayat Kardid!",thePlayer,255,255,255,true)
							
							DepartmentMessage("Player "..getPlayerName(Tarafe).." Tedade 1 Wanted Daryaft Kard (Call 110)")
							if mytimer[thePlayer] then
								if isTimer(mytimer[thePlayer]) then
									killTimer(mytimer[thePlayer])
								end
								mytimer[thePlayer] = nil
							end
							
							if canCall[thePlayer] then
								canCall[thePlayer] = nil
							end
							end
						else
							sendPlayerMessage("#ff0000In Player Wanted'esh 6 Hast!",thePlayer,255,255,255,true)
						end
					end
					
				else
					sendPlayerMessage("#ff0000[Error]:#FFFFFF Shoma Nemitavanid Az Kasi Shekayat Konid!",thePlayer,255,255,255,true)
				end

			 elseif tonumber(pnumber) == 115 then
				if not emstimer[thePlayer] then
					emstimer[thePlayer] = setTimer(function(thePlayer)
						emstimer[thePlayer] = nil
					end,60000,1,thePlayer)
					
					setElementData(thePlayer,"emergencyCall",4)
					outputDebugString(getElementData(thePlayer,"emergencyCall"))
					sendPlayerMessage("#00FF00[Mokhaberat]:#FFFFFF Darkhaste Shoma Baraye Emergency Team Ersal Shod!",thePlayer)
					
					for index,ems in ipairs(getElementsByType("player")) do
						if getElementData(ems,"loggedIn") == true and tonumber(accSys:GetPlayerData(ems,"pFaction")) == 4 and exports["[4L]Faction"]:getPlayerDutyStatus(ems) then
							sendPlayerMessage("#FF0000[Emergency-Call]:#FFFFFF Player #ff0000"..getPlayerName(thePlayer).."#FFFFFF Darkhaste Komak Karde Ast!",ems)
						end
					end
				else
					sendPlayerMessage("#FF0000[Error]:#FFFFFF Lotfan Spam Nakonid!",thePlayer)
				end
			elseif tonumber(pnumber) == 112 then
				if not emstimer[thePlayer] then
					emstimer[thePlayer] = setTimer(function(thePlayer)
						emstimer[thePlayer] = nil
					end,60000,1,thePlayer)
					
					setElementData(thePlayer,"emergencyCall",9)
					outputDebugString(getElementData(thePlayer,"emergencyCall"))
					sendPlayerMessage("#00FF00[Mokhaberat]:#FFFFFF Darkhaste Shoma Baraye Emergency Team Ersal Shod!",thePlayer)
					
					for index,ems in ipairs(getElementsByType("player")) do
						if getElementData(ems,"loggedIn") == true and tonumber(accSys:GetPlayerData(ems,"pFaction")) == 9 and exports["[4L]Faction"]:getPlayerDutyStatus(ems) then
							sendPlayerMessage("#FF0000[Emergency-Call]:#FFFFFF Player #ff0000"..getPlayerName(thePlayer).."#FFFFFF Darkhaste Komak Karde Ast!",ems)
						end
					end
				else
					sendPlayerMessage("#FF0000[Error]:#FFFFFF Lotfan Spam Nakonid!",thePlayer)
				end
			else
				if getElementData(thePlayer,"mobileStatus") == true then
					if not getElementData(thePlayer,"inCall") and not getElementData(thePlayer,"pendingCall") then
						if isAvailableNumber(pnumber) then
							local taraf = getPlayerFromNumber(pnumber)
							if thePlayer ~= taraf then
								if getElementData(taraf,"mobileStatus") == true then
									if not getElementData(taraf,"inCall") and not getElementData(taraf,"pendingCall") then
										local mysharj = tonumber(accSys:GetPlayerData(thePlayer,"pSharj"))
										if mysharj >= 5 then
											setElementData(thePlayer,"pendingCall",taraf)
											setElementData(taraf,"pendingCall",thePlayer)
											isCaller[thePlayer] = true
											sendPlayerMessage("#00ff00Dar Hale Zang Zadan Be "..getPlayerName(taraf).." , Lotfan Saboor Bashid!",thePlayer)
											sendPlayerMessage("#00ff00[Call]:#FFFFFF "..getPlayerName(thePlayer).." Ba Shoma Tamas Gerefte , Baraye Pasokh: #ffffff/p#00ff00 Rad Kardan: #ffffff/h",taraf)
											triggerClientEvent("playRingtone",taraf,taraf,accSys:GetPlayerData(taraf,"pRingtone"))
										else
											sendPlayerMessage("#FF0000[Error] Mojoodie Shoma Baraye BarQararie Ertebat Kafi Nemibashad!",thePlayer)
										end
									else
										sendPlayerMessage("#FF0000[Error] Moshtarake Morede Nazar Mashghool Mibashad!",thePlayer)
									end
								else
									sendPlayerMessage("#FF0000[Error] Dastgahe Moshtarake Morede Nazar Khamoosh Mibashad!",thePlayer)
								end
							else
								sendPlayerMessage("#FF0000[Error] Be Khodet Nemitooni call Bedi!",thePlayer)
							end
						else
							sendPlayerMessage("#FF0000[Error] Moshtarake Morede Nazar Dar Dastres Nemibashad!",thePlayer)
						end
					else
						sendPlayerMessage("#FF0000[Error] Shoma Alan Dar Tamas Hastid!",thePlayer)
					end
				else
					sendPlayerMessage("#FF0000[Error] Mobilet Khamooshe: [/turn on]",thePlayer)
				end
			end
		else
			sendPlayerMessage("#cdcdcdSyntax: /call <Phone-Number>",thePlayer)
		end
	else
		sendPlayerMessage("#cdcdcdSyntax: /call <Phone-Number>",thePlayer)
	end
	else
		sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Simcart nadari!",thePlayer)
	end
end,false,false)

kolankamshod = {}
sharjex = 60

function phoneCreditHandler()
	for i,v in ipairs(getElementsByType("player")) do
		if isCaller[v] == true then
			if getElementData(v,"inCall") then
				local hisSharj = tonumber(accSys:GetPlayerData(v,"pSharj"))
				local nextsharj = hisSharj - sharjex
				accSys:SetPlayerData(v,"pSharj",tonumber(nextsharj))
				if not kolankamshod[v] then
					kolankamshod[v] = sharjex
				else
					kolankamshod[v] = tonumber(kolankamshod[v]) + sharjex
				end
				
				if tonumber(accSys:GetPlayerData(v,"pSharj")) <= 1 then
					accSys:SetPlayerData(v,"pSharj",tonumber(0))
					local taraf = getElementData(v,"inCall")
					setElementData(v,"inCall",nil)
					setElementData(taraf,"inCall",nil)
					isCaller[v] = nil
					isCaller[taraf] = nil					
					setElementData(v,"pendingCall",nil)
					setElementData(taraf,"pendingCall",nil)
					sendPlayerMessage("#fc3600Tamas Ghat Shod!",v)
					sendPlayerMessage("#fc3600- $"..kolankamshod[v].."",v)
					sendPlayerMessage("#fc3600Tamas Ghat Shod!",taraf)
					triggerClientEvent("stopRingtone",v,v)
					triggerClientEvent("stopRingtone",taraf,taraf)
				end
			end
		end
	end
end

setTimer(phoneCreditHandler,5000,0)




function phoneDebugHandler()
	for i,v in ipairs(getElementsByType("player")) do
		if not getElementData(v,"inCall") then
			if not getElementData(v,"pendingCall") then
				isCaller[v] = nil
				if kolankamshod[v] then
					kolankamshod[v] = nil
				end
			end
		end
	end
end

setTimer(phoneDebugHandler,5000,0)

addCommandHandler("p",function(thePlayer,cmd)
	if not getElementData(thePlayer,"inCall") then
		if getElementData(thePlayer,"pendingCall") then
			if ( isCaller[thePlayer] ~= true ) then
				local taraf = getElementData(thePlayer,"pendingCall")
				setElementData(thePlayer,"inCall",taraf)
				setElementData(taraf,"inCall",thePlayer)
				
				setElementData(thePlayer,"pendingCall",nil)
				setElementData(taraf,"pendingCall",nil)
				sendPlayerMessage("#38ff7e[Call] Pasokh Dadi!",thePlayer)
				sendPlayerMessage("#38ff7e[Call] Taraf Javab Dad!",taraf)
				triggerClientEvent("stopRingtone",thePlayer,thePlayer)
				triggerClientEvent("stopRingtone",taraf,taraf)
				
				kolankamshod[taraf] = 2
				accSys:SetPlayerData(taraf,"pSharj",tonumber(accSys:GetPlayerData(taraf,"pSharj")) - 2)
			else
				sendPlayerMessage("#FF0000** Kheyli Zerangi ?!",thePlayer)
			end
		else
			sendPlayerMessage("#FF0000** Kasi Ba Shoma Tamas Nagerefte!",thePlayer)
		end
	else
		sendPlayerMessage("#FF0000** Shoma Alan Dar Tamas Hastid!",thePlayer)
	end
end,false,false)

addCommandHandler("h",function(thePlayer,cmd)
	if getElementData(thePlayer,"inCall") then
		local taraf = getElementData(thePlayer,"inCall")
		setElementData(thePlayer,"inCall",nil)
		setElementData(taraf,"inCall",nil)
	
		
		setElementData(thePlayer,"pendingCall",nil)
		setElementData(taraf,"pendingCall",nil)
		sendPlayerMessage("#fc3600Ghat Kardi!",thePlayer)
		sendPlayerMessage("#fc3600Tamas Ghat Shod!",taraf)
		
		if isCaller[thePlayer] == true then
			sendPlayerMessage("#fc3600- $"..kolankamshod[thePlayer].."",thePlayer)
		else
			sendPlayerMessage("#fc3600- $"..kolankamshod[taraf].."",taraf)
		end
		
		triggerClientEvent("stopRingtone",thePlayer,thePlayer)
		triggerClientEvent("stopRingtone",taraf,taraf)
		
		isCaller[thePlayer] = nil
		isCaller[taraf] = nil
		
	elseif getElementData(thePlayer,"pendingCall") then
		local taraf = getElementData(thePlayer,"pendingCall")
		setElementData(thePlayer,"inCall",nil)
		setElementData(taraf,"inCall",nil)
		
		isCaller[thePlayer] = nil
		isCaller[taraf] = nil
		
		setElementData(thePlayer,"pendingCall",nil)
		setElementData(taraf,"pendingCall",nil)
		sendPlayerMessage("#fc3600Tamas Reject Shod!",thePlayer)
		sendPlayerMessage("#fc3600Taraf Tamas Ro Reject Kard!",taraf)
		triggerClientEvent("stopRingtone",thePlayer,thePlayer)
		triggerClientEvent("stopRingtone",taraf,taraf)
	else
		sendPlayerMessage("#FF0000** Shoma Dar Tamas Nisti!",thePlayer)
	end
end,false,false)




addEventHandler("onPlayerQuit",getRootElement(),function(quitType)
	if getElementData(source,"pendingCall") then
		local taraf = getElementData(source,"pendingCall")
		setElementData(source,"inCall",nil)
		setElementData(taraf,"inCall",nil)
		setElementData(source,"pendingCall",nil)
		setElementData(taraf,"pendingCall",nil)
		sendPlayerMessage("#fc3600Tamas Ghat Shod!",taraf)
		triggerClientEvent("stopRingtone",source,source)
		triggerClientEvent("stopRingtone",taraf,taraf)
	end
	
	if getElementData(source,"inCall") then
		local taraf = getElementData(source,"inCall")
		setElementData(source,"inCall",nil)
		setElementData(taraf,"inCall",nil)
		setElementData(source,"pendingCall",nil)
		setElementData(taraf,"pendingCall",nil)
		sendPlayerMessage("#fc3600Tamas Ghat Shod!",taraf)
		triggerClientEvent("stopRingtone",source,source)
		triggerClientEvent("stopRingtone",taraf,taraf)
	end
end)



function ersalSohbatHa( message, messageType )
	if messageType == 0 then
		if getElementData(source,"inCall") then
			local taraf = getElementData(source, "inCall")
			if taraf then
				if getElementData(taraf, "inCall") == source then
					outputChatBox(getPlayerName(source).."#FFFFFF (on-Phone): #FFFFFF".. message, taraf, 0, 255, 0, true)
				end
		end
		end
	end
end
addEventHandler( "onPlayerChat", getRootElement(), ersalSohbatHa )

addCommandHandler("sms",function(thePlayer,cmd,number,...)
	if tonumber(accSys:GetPlayerData(thePlayer,"pNumber")) >= 1 then
	if tonumber(number) and ...then
		local pnumber = math.floor(tonumber(number))
		local txt = table.concat({...}," ")
		if pnumber and pnumber >= 1 then
			if getElementData(thePlayer,"mobileStatus") == true then
				if isAvailableNumber(pnumber) then
					local taraf = getPlayerFromNumber(pnumber)
					if thePlayer ~= taraf then
						if getElementData(taraf,"mobileStatus") == true then
							local hazine = #txt * 1
							local totalhazine = tonumber(math.floor(hazine))
							if tonumber(accSys:GetPlayerData(thePlayer,"pSharj")) >= tonumber(totalhazine) then
								accSys:SetPlayerData(thePlayer,"pSharj", tonumber(accSys:GetPlayerData(thePlayer,"pSharj")) - tonumber(totalhazine))
								sendPlayerMessage("#FFF000**[SMS] Be "..getPlayerName(taraf).."("..FormatPN(pnumber).."): #FFFFFF"..txt.."#FFF000**",thePlayer)
								sendPlayerMessage("#FF0000- $"..totalhazine.."",thePlayer)
								sendPlayerMessage("#FFF000**[SMS] Az "..getPlayerName(thePlayer).."("..FormatPN(tonumber(accSys:GetPlayerData(thePlayer,"pNumber"))).."): #FFFFFF"..txt.."#FFF000**",taraf)
								
								--SendDiscordMessage("[SMS] From ["..getPlayerName(thePlayer).."] To ["..getPlayerName(taraf).."] Text: "..txt.."","sms",0)
								exports["[4L]Log"]:newLog("SMS Az "..getPlayerName(thePlayer).." Be "..getPlayerName(taraf)..": "..txt.." (Hazine: "..hazine..")","sms")
							
								for index,admins in ipairs(getElementsByType("player")) do
									if getElementData(admins,"loggedIn") and getElementData(admins,"loggedIn") == true then
										if tonumber(accSys:GetPlayerData(admins,"pAdmin")) >= 1 then
											sendPlayerMessage("#347dc6[SMS-WARN]:#34a5c6"..getPlayerName(thePlayer).."#ffffff To#34a5c6 "..getPlayerName(taraf)..": #34a5c6"..txt.."",admins)
										end
									end
								end
							else
								sendPlayerMessage("#FF0000[Error]#fc3800 Mojoodie Simcarte Shoma Baraye Sms Kafi Nemibashad!",thePlayer)
							end
						else
							sendPlayerMessage("#FF0000[Error]#fc3800 Dastgahe Moshtarake Morede Nazar Khamoosh Mibashad!",thePlayer)
						end
					else
						sendPlayerMessage("#FF0000[Error]#fc3800 Be Khodet Nemitooni Sms Bedi!",thePlayer)
					end
				else
					sendPlayerMessage("#FF0000[Error]#fc3800 Moshtarake Morede Nazar Dar Dastres Nemibashad!",thePlayer)
				end
			else
				sendPlayerMessage("#FF0000[Error]#fc3800 Mobilet Khamooshe: [/turn on]",thePlayer)
			end
		else
			sendPlayerMessage("#cdcdcdSyntax: /sms <Phone-Number> <Text>",thePlayer)
		end
	else
		sendPlayerMessage("#cdcdcdSyntax: /sms <Phone-Number> <Text>",thePlayer)
	end
	else
		sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Simcart Nadari!",thePlayer)
	end
end,false,false)


canCall = {}
mytimer = {}

addEventHandler("onPlayerWasted",getRootElement(),function(Ammo,Attacker,Weapon,Bodypart)
	if Attacker and isElement(Attacker) then
		if getElementDimension(source) == 65000 then
			return
		end
		
		if getElementDimension(Attacker) == 65000 then
			return
		end
		if getElementData(source, "inpaintball") then
	    return 
        end
        if getElementData(source, "Derby") then
	    return 
        end
        if getElementData(source, "inPUBG") then
	    return 
        end
		if getElementData(source, "inDeathMatchTime") then
			return 
		end
		if getElementData(Attacker, "inDeathMatchTime") then
			return 
		end
		
		if getElementData(source,"eventMember") then
			if not getElementData(source,"organizer") then
				setElementData(source,"eventMember",nil)
				toggleAllControls(source,true)
				takeAllWeapons(source)
			end
			return
		end
		
		if getElementData(Attacker,"eventMember") then
			if not getElementData(source,"organizer") then
				setElementData(source,"eventMember",nil)
				toggleAllControls(source,true)
				takeAllWeapons(source)
			end
			return
		end
		
		if getElementType(Attacker) == "player" then
			if Attacker ~= source then
				if tonumber(accSys:GetPlayerData(source,"pJail")) >= 1 then
					return
				end
				if tonumber(accSys:GetPlayerData(Attacker,"pJail")) >= 1 then
					return
				end
				if accSys:GetPlayerData(Attacker,"pFaction") >= 10 and accSys:GetPlayerData(Attacker,"pFaction") <= 15 then
					if accSys:GetPlayerData(source,"pFaction") >= 10 and accSys:GetPlayerData(source,"pFaction") <= 15 then
						return false
					end
				end
				if accSys:GetPlayerData(Attacker,"pFaction") == 0 or accSys:GetPlayerData(Attacker,"pFaction") >= 4 then
					if accSys:GetPlayerData(source,"pFaction") == 0 or accSys:GetPlayerData(source,"pFaction") >= 4 then
						if accSys:GetPlayerData(source,"pMafia") >= 1 and accSys:GetPlayerData(Attacker,"pMafia") >= 1 then
							sendPlayerMessage("#ff0000Shoma Nemitavanid Az "..getPlayerName(Attacker).." Shekayat Konid, O Mafia Ast!",source,255,255,255,true)
						else
						sendPlayerMessage("#ff0000[Call110]:#FC0000 Shoma Tavasote #ff0000"..getPlayerName(Attacker).."#FC0000 Koshte Shodid, Agar Shekayat Darid Az [/call 110] Estefade Konid!",source,255,255,255,true)
						canCall[source] = Attacker
						StartCallTimer(source)
						end
					end
				end
			end
		elseif getElementType(Attacker) == "vehicle" then
			if isElement(getVehicleOccupant(Attacker),0) and getElementType(getVehicleOccupant(Attacker,0)) == "player" then
				local Killer = getVehicleOccupant(Attacker,0)
				if accSys:GetPlayerData(Killer,"pFaction") == 0 or accSys:GetPlayerData(Killer,"pFaction") >= 4 then
					if accSys:GetPlayerData(source,"pFaction") == 0 or accSys:GetPlayerData(source,"pFaction") >= 4 then
						if accSys:GetPlayerData(source,"pMafia") >= 1 and accSys:GetPlayerData(Killer,"pMafia") >= 1 then
							sendPlayerMessage("#ff0000Shoma Nemitavanid Az "..getPlayerName(Killer).." Shekayat Konid, O Mafia Ast!",source,255,255,255,true)
						else
						sendPlayerMessage("#ff0000[Call110]:#FC0000 Shoma Tavasote #ff0000"..getPlayerName(Killer).."#FC0000 Koshte Shodid, Agar Shekayat Darid Az [/call 110] Estefade Konid!",source,255,255,255,true)
						canCall[source] = Killer
						StartCallTimer(source)
						end
					end
				end
			end
		end
	end
end)

wantJack = {}

addEventHandler("onVehicleStartEnter",getRootElement(),function(thePlayer,seat,jacked)
	if jacked then
		if isElement(getVehicleOccupant(source),0) and getElementType(getVehicleOccupant(source,0)) == "player" then
			local Ranande = getVehicleOccupant(source,0)
			wantJack[thePlayer] = getPlayerName(Ranande)
		end
	end
end)

addEventHandler("onVehicleEnter",getRootElement(),function(thePlayer,Seat,Jacked)
	if getElementData(thePlayer,"inDeathMatchTime") == true then
		return
	end
	if Jacked then
		if wantJack[thePlayer] then
			local Ranande = getPlayerFromName(wantJack[thePlayer])
			if accSys:GetPlayerData(Ranande,"pFaction") == 0 or accSys:GetPlayerData(Ranande,"pFaction") >= 4 then
				sendPlayerMessage("#ff0000[Wasted]:#FC0000 Player #ff0000"..getPlayerName(thePlayer).."#FC0000 Khodro Shoma Ra Dozdid , Baraye Shekayat: /call 110",Ranande,255,255,255,true)
				canCall[Ranande] = thePlayer
				StartCallTimer(Ranande)
				wantJack[thePlayer] = nil
			end
		end
	end	
end)

function StartCallTimer(thePlayer)
	if mytimer[thePlayer] then
		if isTimer(mytimer[thePlayer]) then
			killTimer(mytimer[thePlayer])
		end
		mytimer[thePlayer] = nil
	end
	
	mytimer[thePlayer] = setTimer(function(thePlayer)
		if mytimer[thePlayer] then
			mytimer[thePlayer] = nil
		end
		
		if canCall[thePlayer] then
			canCall[thePlayer] = nil
		end
	end,60000,1,thePlayer)
end

addCommandHandler("turn",function(thePlayer,cmd,whatToDo)
	local myNumber = tonumber(accSys:GetPlayerData(thePlayer,"pNumber"))
	if myNumber >= 1 then
		local finalwhat = string.lower(tostring(whatToDo))
		if finalwhat == "on" then
			if getElementData(thePlayer,"mobileStatus") == true then
				sendPlayerMessage("#FF0000[Error]:#FFFFFF Dar Hale Hazer Mobile Shoma Roshane!",thePlayer)
			else
				setElementData(thePlayer,"mobileStatus",true)
				local posX, posY, posZ = getElementPosition( thePlayer )
				local myInt = getElementInterior(thePlayer)
				local myDim = getElementDimension(thePlayer)
				local chatSphere = createColSphere( posX, posY, posZ, 15 )
				local nearbyPlayers = getElementsWithinColShape( chatSphere, "player" ) 
				destroyElement( chatSphere )
				for index, nearbyPlayer in ipairs( nearbyPlayers ) do 
					if myInt == getElementInterior(nearbyPlayer) and myDim == getElementDimension(nearbyPlayer) then
						sendPlayerMessage("#00ff00"..getPlayerName(thePlayer).." #ffffffMobile Khod Ra #00FF00Roshan#ffffff Kard!",nearbyPlayer)
					end
				end
			end
		elseif finalwhat == "off" then
			if getElementData(thePlayer,"mobileStatus") == true then
				setElementData(thePlayer,"mobileStatus",nil)
				local posX, posY, posZ = getElementPosition( thePlayer )
				local myInt = getElementInterior(thePlayer)
				local myDim = getElementDimension(thePlayer)
				local chatSphere = createColSphere( posX, posY, posZ, 15 )
				local nearbyPlayers = getElementsWithinColShape( chatSphere, "player" ) 
				destroyElement( chatSphere )
				for index, nearbyPlayer in ipairs( nearbyPlayers ) do 
					if myInt == getElementInterior(nearbyPlayer) and myDim == getElementDimension(nearbyPlayer) then
						sendPlayerMessage("#00ff00"..getPlayerName(thePlayer).." #ffffffMobile Khod Ra #ff0000Khamosh#ffffff Kard!",nearbyPlayer)
					end
				end
			else
				sendPlayerMessage("#FF0000[Error]:#FFFFFF Dar Hale Hazer Mobile Shoma Khamoshe!",thePlayer)
			end
		else
			sendPlayerMessage("#cdcdcdSyntax: /"..cmd.." <on-off>",thePlayer)
		end
	else
		sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Shomare Telephone Nadarid!",thePlayer)
	end
end,false,false)
fishingAreas = {
	[1] = {-770,350,200,200,fishes = {4,4,4,30,31,30,32,36,33,33,36,30}}, -- Pol Khaviar
	[2] = {287.2,-2328.4,200,200,fishes = {4,4,4,4,31,32,32,36,33,33,36,31}}, -- LS
}

fishingArea = {}
isFishingArea = {}
canFishing = {}

areaData = {}

function setupFishingAreas()
	for i=1,#fishingAreas do
		fishingArea[i] = createColRectangle(fishingAreas[i][1],fishingAreas[i][2],fishingAreas[i][3],fishingAreas[i][4])
		
		--createRadarArea(fishingAreas[i][1],fishingAreas[i][2],fishingAreas[i][3],fishingAreas[i][4],255,0,0,255)
		areaData[fishingArea[i]] = {}
		areaData[fishingArea[i]]["ID"] = tonumber(i)
		
		isFishingArea[fishingArea[i]] = true
	end
end


addEventHandler ( "onColShapeHit", getRootElement(),function(thePlayer)
	if isFishingArea[source] then
		sendPlayerMessage("#00ffff[GPS]: #ffffffShoma Vared Mantaghe Mahigiri Shodid (/fish)",thePlayer)
		canFishing[thePlayer] = source
	end
end)

addEventHandler ( "onColShapeLeave", getRootElement(),function(thePlayer)
	if isFishingArea[source] then
		if canFishing[thePlayer] then
			sendPlayerMessage("#00ffff[GPS]: #ffffffShoma Az Mantaghe Mahigiri Kharej Shodid",thePlayer)
			canFishing[thePlayer] = nil
		end
	end
end)


function setPlayerFishingAnimation (ped,animation,tiempo,repetir,mover,interrumpible)
	if isElement(ped) then
		for i = 1,3 do
			triggerClientEvent ( root, "fishing:syncAnimation", root, ped,animation,tiempo,repetir,mover,interrumpible )
			if tiempo > 1 then
				setTimer(setPedAnimation,tiempo,1,ped,false)
				setTimer(setPedAnimation,tiempo+100,1,ped,false)
			end
		end
	end
end

fishing = {}
fishingSpam = {}
fishingTimer = {}

function getRandomKey()
	randomKeys = {"K","J","K","O","N","B","H","G","U"}
	return randomKeys[math.random(1,#randomKeys)]
end
addCommandHandler("fish",function(thePlayer,cmd)
	if canFishing[thePlayer] then
		if not isPedInVehicle(thePlayer) then
			if not fishing[thePlayer] then
				if not fishingSpam[thePlayer] then
						toggleAllControls(thePlayer,false)
						setPlayerFishingAnimation(thePlayer,"fish3",1,false,false,false,true)
						local Rod = createObject(1246, 0,0,0)
						exports["[4L]Attach"]:attachElementToBone(Rod,thePlayer,12,0,0,0,0,270,0)
						triggerClientEvent("takeoffFishingRod", getRootElement(),thePlayer)
						
						fishing[thePlayer] = {Rod,tonumber(areaData[canFishing[thePlayer]]["ID"])}
						
						fishingTimer[thePlayer] = setTimer(function(thePlayer)
							if thePlayer then
								triggerClientEvent("fishingAFishSound", resourceRoot, thePlayer)
								setPlayerFishingAnimation(thePlayer,"fish5",-1,true,false,false,false)
								local areaid = fishing[thePlayer][2]
								local shansFish = math.random(1,#fishingAreas[areaid].fishes)
								notfSys:addNotification(thePlayer,"Yechizi Be Gholabe Mahigiri Gir Karde!","info")
								triggerClientEvent("toggleFishingWindow",thePlayer,thePlayer,true,getRandomKey(),tonumber(fishingAreas[areaid].fishes[shansFish]))
								fishingTimer[thePlayer] = nil
							end
						end,math.random(15000,30000),1,thePlayer)
				else
					sendPlayerMessage("#fc3600[Error]:#FFFFFF Shoma Be Tazegi Mahi Gereftid , Saboor Bashid!",thePlayer)
				end
			else
				sendPlayerMessage("#fc3600[Error]:#FFFFFF Shoma Darhale Mahigiri Hastid , Havasetoon ro be Karetoon Jam Konid!",thePlayer)
			end
		else
			sendPlayerMessage("#fc3600[Error]:#FFFFFF Lotfan Piade Shavid!",thePlayer)
		end
	else
		sendPlayerMessage("#fc3600[Error]:#FFFFFF Inja Nemitoonid Mahigiri Konid!",thePlayer)
	end
end,false,false)

addEvent("onFishingLoose",true)
addEventHandler("onFishingLoose",getRootElement(),function(thePlayer,chejoori)
	if chejoori == 1 then
		sendPlayerMessage("#ff0000[Mahigiri]:#FFFFFF Rahe Farar Baraye Mahi Baz Shod Va Farar Kard!", thePlayer, 255, 255, 255, true)
		destroyElement (fishing[thePlayer][1])
		toggleAllControls ( thePlayer, true )   
		setPedAnimation(thePlayer)
		triggerClientEvent("stopFishingSound", resourceRoot, thePlayer)
		fishing[thePlayer] = nil
		
		fishingSpam[thePlayer] = setTimer(function(thePlayer)
			fishingSpam[thePlayer] = nil
		end,3500,1,thePlayer)
	elseif chejoori == 0 then
		sendPlayerMessage("#ff0000[Mahigiri]:#FFFFFF Cancel Shod!", thePlayer, 255, 255, 255, true)
		destroyElement (fishing[thePlayer][1])
		toggleAllControls ( thePlayer, true )   
		setPedAnimation(thePlayer)
		triggerClientEvent("stopFishingSound", resourceRoot, thePlayer)
		fishing[thePlayer] = nil
		
		fishingSpam[thePlayer] = setTimer(function(thePlayer)
			fishingSpam[thePlayer] = nil
		end,3500,1,thePlayer)
	elseif chejoori == 2 then
		sendPlayerMessage("#ff0000[Mahigiri]:#FFFFFF Shoma Natoonesti Mahi ro Begiri va Liz khord!", thePlayer, 255, 255, 255, true)
		destroyElement (fishing[thePlayer][1])
		toggleAllControls ( thePlayer, true )   
		setPedAnimation(thePlayer)
		triggerClientEvent("stopFishingSound", resourceRoot, thePlayer)
		fishing[thePlayer] = nil
		
		fishingSpam[thePlayer] = setTimer(function(thePlayer)
			fishingSpam[thePlayer] = nil
		end,3500,1,thePlayer)
	end
end)

addEvent("onFishingWin",true)
addEventHandler("onFishingWin",getRootElement(),function(thePlayer,myFish)
	destroyElement (fishing[thePlayer][1])
	toggleAllControls ( thePlayer, true )   
	setPedAnimation(thePlayer)
	triggerClientEvent("stopFishingSound", resourceRoot, thePlayer)
	fishing[thePlayer] = nil
	
	fishingSpam[thePlayer] = setTimer(function(thePlayer)
		fishingSpam[thePlayer] = nil
	end,3500,1,thePlayer)
	
	local FreeSlot = GetPlayerFreeSlot(thePlayer,tonumber(myFish))
	local itemslot,meghdar = GetPlayerItemSlot(thePlayer,tonumber(myFish))
	if FreeSlot >= 1 then
		GivePlayerItem(thePlayer,tonumber(myFish),1,FreeSlot)
		sendPlayerMessage("#00FF00[Mahigiri]:#FFFFFF Shoma Ba Movafaghiat Yek #00ff00"..ItemsTable[myFish][1].."#FFFFFF Seyd Kardid!", thePlayer, 255, 255, 255, true)
		
		--outputServerLog("#Fishing - "..getPlayerName(thePlayer).." - "..myFish.."")
	else
		sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Dar Inventory (F6) Jaye Khali Nadarid!",thePlayer)
	end
end)
function cancelFishingTables()
	if fishing[source] then
		--sendPlayerMessage("#ff0000[Mahigiri]:#FFFFFF Rahe Farar Baraye Mahi Baz Shod Va Farar Kard!", source, 255, 255, 255, true)
		destroyElement (fishing[source][1])
		setPedAnimation(source)
		toggleAllControls ( source, true )   
		triggerClientEvent("stopFishingSound", resourceRoot, source)
		fishing[source] = nil
		if(fishingTimer[source]) then
		killTimer(fishingTimer[source])
		end
		fishingSpam[source] = setTimer(function(source)
			fishingSpam[source] = nil
		end,3500,1,source)
	end
end
addEventHandler("onPlayerQuit",getRootElement(),cancelFishingTables)
addEventHandler("onPlayerWasted",getRootElement(),cancelFishingTables)



setupFishingAreas()





local ghasab = createPed(30,2458.3010253906,-2115.5444335938,14.76406288147,270)
setElementFrozen(ghasab,true)
setElementData(ghasab,"PedGM",true)

local semsar = createPed(31,2536.32421875,-2106.5146484375,13.584868431091)
setElementFrozen(semsar,true)
setElementData(semsar,"PedGM",true)



addEventHandler("onItemUse",getRootElement(),function(thePlayer,ItemID,slot)
	if elementID[source] == 1 then
		local hp = getElementHealth(thePlayer)
		
		setElementHealth(thePlayer,hp+50)
		
		sendPlayerMessage("#00FF00* Shoma Az Bandage Estefade Kardid! +50 HP",thePlayer)
		TakePlayerItem(thePlayer,slot,1)
	end
	
	if elementID[source] == 3 then
		
		setElementData(thePlayer,"explosiveBullet",true)
		TakePlayerItem(thePlayer,slot,1)
		sendPlayerMessage("#00FF00* Shoma Az Explosive Bullet Estefade Kardid!",thePlayer)
	end
	
	if elementID[source] == 5 then
		
		setElementData(thePlayer,"freezeBullet",true)
		TakePlayerItem(thePlayer,slot,1)
		sendPlayerMessage("#00FF00* Shoma Az Freezer Bullet Estefade Kardid!",thePlayer)
	end
	
	if elementID[source] == 6 then
		if isPedInVehicle(thePlayer) then
			setElementData(getPedOccupiedVehicle(thePlayer),"fuel",100)
			sendPlayerMessage("#00FF00* Benzine Khodro Ba Jerrycan Por Shod!",thePlayer)
			TakePlayerItem(thePlayer,slot,1)
		else
			sendPlayerMessage("#ff0000[Error]:#FFFFFF Bayad Dakhele Yek Mashin Bashid!",thePlayer)
		end
	end
	
	if elementID[source] == 7 then
		if not invis[thePlayer] then
			setElementAlpha(thePlayer,0)
			sendPlayerMessage("#00FF00* Shoma Baraye 30 Sanie Invisible Shodid!",thePlayer)
			invis[thePlayer] = setTimer(function(thePlayer)
				invis[thePlayer] = nil
				setElementAlpha(thePlayer,255)
			end,30000,1,thePlayer)
			TakePlayerItem(thePlayer,slot,1)
		end
	end
	
	if elementID[source] == 8 then
		if tonumber(accSys:GetPlayerData(thePlayer,"pJail")) >= 1 then
			exports["[4L]Faction"]:UnjailPlayer(thePlayer)
			TakePlayerItem(thePlayer,slot,1)
		else
			sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Dar Zendan Nisti!",thePlayer)
		end
	end
	
	if elementID[source] == 16 then
		if isPedInVehicle(thePlayer) then
			fixVehicle(getPedOccupiedVehicle(thePlayer))
			sendPlayerMessage("#00FF00* Khodro Ba Movafaghiat Fix Shod!",thePlayer)
			TakePlayerItem(thePlayer,slot,1)
		else
			sendPlayerMessage("#ff0000[Error]:#FFFFFF Bayad Dakhele Yek Mashin Bashid!",thePlayer)
		end
	end
	
	if elementID[source] == 17 then
		killPed(thePlayer)
		sendPlayerMessage("#00FF00* Shoma Khodkoshi Kardi!",thePlayer)
		TakePlayerItem(thePlayer,slot,1)
	end
	
	if elementID[source] == 22 then
		local randomNumber = math.random(1000000,9999999)
		
		if isFreePhoneNumber(randomNumber) then
			accSys:SetPlayerData(thePlayer,"pNumber",randomNumber)
			TakePlayerItem(thePlayer,slot,1)
			sendPlayerMessage("#00FF00[Done]:#FFFFFF Shoma Simcard Ro Estefade Kardid!",thePlayer)
			sendPlayerMessage("#00FF00[Done]:#FFFFFF Shomare Telephone Jadide Shoma: "..FormatPN(randomNumber),thePlayer)
		else
			local randomNumber2 = math.random(1000000,9999999)
			if isFreePhoneNumber(randomNumber2) then
				accSys:SetPlayerData(thePlayer,"pNumber",randomNumber2)
				TakePlayerItem(thePlayer,slot,1)
				sendPlayerMessage("#00FF00[Done]:#FFFFFF Shoma Simcard Ro Estefade Kardid!",thePlayer)
				sendPlayerMessage("#00FF00[Done]:#FFFFFF Shomare Telephone Jadide Shoma: "..FormatPN(randomNumber2),thePlayer)
			else
				local randomNumber3 = math.random(1000000,9999999)
				if isFreePhoneNumber(randomNumber3) then
					accSys:SetPlayerData(thePlayer,"pNumber",randomNumber3)
					TakePlayerItem(thePlayer,slot,1)
					sendPlayerMessage("#00FF00[Done]:#FFFFFF Shoma Simcard Ro Estefade Kardid!",thePlayer)
					sendPlayerMessage("#00FF00[Done]:#FFFFFF Shomare Telephone Jadide Shoma: "..FormatPN(randomNumber3),thePlayer)
				else
					local randomNumber4 = math.random(1000000,9999999)
					if isFreePhoneNumber(randomNumber4) then
						accSys:SetPlayerData(thePlayer,"pNumber",randomNumber4)
						TakePlayerItem(thePlayer,slot,1)
						sendPlayerMessage("#00FF00[Done]:#FFFFFF Shoma Simcard Ro Estefade Kardid!",thePlayer)
						sendPlayerMessage("#00FF00[Done]:#FFFFFF Shomare Telephone Jadide Shoma: "..FormatPN(randomNumber4),thePlayer)
					else
						sendPlayerMessage("#ff0000[Error]:#FFFFFF Lotfan Dobare Talash Konid!",thePlayer)
					end
				end
			end
		end
	end
	
	if elementID[source] == 24 then
		
		setElementData(thePlayer,"specialBullet",true)
		TakePlayerItem(thePlayer,slot,1)
		sendPlayerMessage("#00FF00* Shoma Az Special Bullet Estefade Kardid!",thePlayer)
	end
	
	if elementID[source] == 25 then
		TakePlayerItem(thePlayer,slot,1)
		setElementData(thePlayer,"poisonBullet",true)
		
		sendPlayerMessage("#00FF00* Shoma Az Poison Bullet Estefade Kardid!",thePlayer)
	end
	
	if elementID[source] == 21 then
		smokePlayer(thePlayer,slot)
	end
	if elementID[source] == 56 then
		TakePlayerItem(thePlayer,slot,1)
        exports["[4L]staff"]:CreateCrClient( thePlayer , 1 )
	end 
		if elementID[source] == 57 then
		TakePlayerItem(thePlayer,slot,1)
        exports["[4L]staff"]:CreateCrClient( thePlayer , 2 )
	end 
		if elementID[source] == 58 then
		TakePlayerItem(thePlayer,slot,1)
        exports["[4L]staff"]:CreateCrClient( thePlayer , 3 )
	end 
		if elementID[source] == 59 then
		TakePlayerItem(thePlayer,slot,1)
        exports["[4L]staff"]:CreateCrClient( thePlayer , 4 )
	end 
	if elementID[source] == 60 then
		TakePlayerItem(thePlayer,slot,1)
        triggerClientEvent("UseItem:Jashn", thePlayer,thePlayer)
	end 
	if elementID[source] == 61 then
		TakePlayerItem(thePlayer,slot,1)
        triggerClientEvent("UseItem:Bomb", thePlayer,thePlayer)
		end 		
	if elementID[source] == 29 then
		TakePlayerItem(thePlayer,slot,1)
		giveWeapon(thePlayer,42,2000000,true)
	end 

	if elementID[source] == 62 then
	DaeemiGuns = accSys:GetPlayerData(thePlayer, "pDguns")
	RandomGun = 22
	DaeemiGunsT = fromJSON(DaeemiGuns)
	table.insert(DaeemiGunsT,{RandomGun})
	DaeemiGunsS = toJSON(DaeemiGunsT)
	accSys:SetPlayerData(thePlayer, "pDguns",DaeemiGunsS)
	TakePlayerItem( thePlayer ,slot,1)
	outputChatBox("#9c9c9c[Weapon-System]: #ffffffPlayer "..getPlayerName(thePlayer).." Yek #9c9c9c"..getWeaponNameFromID(RandomGun).." #ffffffDaeemi Daryaft Kard !",root,0,0,0,true)
	DaeemiGuns , RandomGun , DaeemiGunsT , DaeemiGunsS = nil , nil , nil , nil 
	end
	if elementID[source] == 63 then
	DaeemiGuns = accSys:GetPlayerData(thePlayer, "pDguns")
	RandomGun = 1
	DaeemiGunsT = fromJSON(DaeemiGuns)
	table.insert(DaeemiGunsT,{RandomGun})
	DaeemiGunsS = toJSON(DaeemiGunsT)
	accSys:SetPlayerData(thePlayer, "pDguns",DaeemiGunsS)
	TakePlayerItem( thePlayer ,slot,1)
	outputChatBox("#9c9c9c[Weapon-System]: #ffffffPlayer "..getPlayerName(thePlayer).." Yek #9c9c9c"..getWeaponNameFromID(RandomGun).." #ffffffDaeemi Daryaft Kard !",root,0,0,0,true)
	DaeemiGuns , RandomGun , DaeemiGunsT , DaeemiGunsS = nil , nil , nil , nil 
	end
	if elementID[source] == 64 then
	DaeemiGuns = accSys:GetPlayerData(thePlayer, "pDguns")
	RandomGun = 5
	DaeemiGunsT = fromJSON(DaeemiGuns)
	table.insert(DaeemiGunsT,{RandomGun})
	DaeemiGunsS = toJSON(DaeemiGunsT)
	accSys:SetPlayerData(thePlayer, "pDguns",DaeemiGunsS)
	TakePlayerItem( thePlayer ,slot,1)
	outputChatBox("#9c9c9c[Weapon-System]: #ffffffPlayer "..getPlayerName(thePlayer).." Yek #9c9c9c"..getWeaponNameFromID(RandomGun).." #ffffffDaeemi Daryaft Kard !",root,0,0,0,true)
	DaeemiGuns , RandomGun , DaeemiGunsT , DaeemiGunsS = nil , nil , nil , nil 
	end
	if elementID[source] >= 50 and elementID[source] <=55 then 
	createNewDrugerAndMatBox(thePlayer,elementID[source])
	TakePlayerItem( thePlayer ,slot,1)
	end
	end)
	addEventHandler("onPlayerSpawn",root,function()
	if accSys:GetPlayerData(source,"pJailTime") > 5 then return end
	SpawnG = accSys:GetPlayerData(source, "pDguns")
	SpawnT = fromJSON(SpawnG)
	for i=1,#SpawnT do 
		giveWeapon(source,SpawnT[i][1],350)
	end
	SpawnG,SpawnT = nil , nil
end)
createNewDrugerAndMatBoxElement = {
	Obj = {},
}
function createNewDrugerAndMatBox(Player,ItemID)
	positionPlayer = {getElementPosition(Player)}
	createNewDrugerAndMatBoxElement.Obj[Player] = createObject(1271,positionPlayer[1],positionPlayer[2],positionPlayer[3])
	setElementData(createNewDrugerAndMatBoxElement.Obj[Player],"Item:Value",ItemsTable[ItemID][2])
	setElementData(createNewDrugerAndMatBoxElement.Obj[Player],"Item:Type",ItemsTable[ItemID][3])
end

function repairClickedVehicle( button, state, player )
	if getElementModel(source) == 1271 then 
		if getElementData(source,"Item:Value") ~= false then 
			if tonumber(getElementData(source,"Item:Value")) == 0 then 
				setElementData(source,"Item:Value",false)
				setElementData(source,"Item:Type",false)
				destroyElement(source)
			else
				setElementData(source,"Item:Value",tonumber(getElementData(source,"Item:Value"))-1000)
				if getElementData(source,"Item:Type") == 1 then 
					accSys:SetPlayerData(player,"pDrugs",tonumber(accSys:GetPlayerData(player,"pDrugs"))+1000)
					outputChatBox("Shoma Az Dakhel In Jabe Meghdar 1000 Geram Drug Bardshtin !",player,255,255,0,true)
				else
					accSys:SetPlayerData(player,"pMats",tonumber(accSys:GetPlayerData(player,"pMats"))+1000)
					outputChatBox("Shoma Az Dakhel In Jabe Meghdar 1000 Geram Material Bardshtin !",player,255,255,0,true)
				end
			end
		end	
	end
end
addEventHandler( "onElementClicked", root, repairClickedVehicle )

invis = {}
itemTimer = {}

poison = {}

addEvent("syncWeaponItem",true)
addEventHandler("syncWeaponItem",getRootElement(),function(thePlayer,weapon,x,y,z,hit)
	if not itemTimer[hit] then
		if getElementData(thePlayer,"explosiveBullet") == true then
			if x and y and z then
				createExplosion(x,y,z,10,thePlayer)
				setElementData(thePlayer,"explosiveBullet",nil)
			end
		end
		if getElementType(hit) == "player" or getElementType(hit) == "vehicle" then
			if getElementData(thePlayer,"freezeBullet") == true then
				setElementFrozen(hit,true)
				triggerClientEvent("playItemSound",thePlayer,thePlayer,5)
				itemTimer[hit] = setTimer(function(hit)
					setElementFrozen(hit,false)
					itemTimer[hit] = nil
				end,3000,1,hit)
				
				setElementData(thePlayer,"freezeBullet",nil)
			end
		end
		if getElementType(hit) == "player" then
			if getElementData(thePlayer,"specialBullet") == true then
				setElementHealth(hit,math.random(5,10))
				setElementData(thePlayer,"specialBullet",nil)
			end
		end
		if getElementType(hit) == "player" then
			if getElementData(thePlayer,"poisonBullet") == true then
				if not poison[hit] then
					poison[hit] = setTimer(poisoning,1000,5,hit)
					setElementData(thePlayer,"poisonBullet",nil)
					sendPlayerMessage("#ff0000* Shoma Tire Zahr alood Khordid!",hit)
				end
			end
		end
	end
end)

addEventHandler ("onPlayerWeaponFire", root, function (weapon, endX, endY, endZ, hit, startX, startY, startZ)
	local thePlayer = source
	if not itemTimer[hit] then
		if hit then
		if getElementData(thePlayer,"explosiveBullet") == true then
			if endX and endY and endZ then
				createExplosion(endX, endY, endZ,10,thePlayer)
				setElementData(thePlayer,"explosiveBullet",nil)
			end
		end
		if getElementType(hit) == "player" or getElementType(hit) == "vehicle" then
			if getElementData(thePlayer,"freezeBullet") == true then
				setElementFrozen(hit,true)
				triggerClientEvent("playItemSound",thePlayer,thePlayer,5)
				itemTimer[hit] = setTimer(function(hit)
					setElementFrozen(hit,false)
					itemTimer[hit] = nil
				end,3000,1,hit)
				
				setElementData(thePlayer,"freezeBullet",nil)
			end
		end
		if getElementType(hit) == "player" then
			if getElementData(thePlayer,"specialBullet") == true then
				setElementHealth(hit,math.random(5,10))
				setElementData(thePlayer,"specialBullet",nil)
			end
		end
		if getElementType(hit) == "player" then
			if getElementData(thePlayer,"poisonBullet") == true then
				if poison[hit] then
					if isTimer(poison[hit]) then
						killTimer(poison[hit])
					end
					poison[hit] = nil
				end
				poison[hit] = setTimer(poisoning,1000,5,hit)
				setElementData(thePlayer,"poisonBullet",nil)
				sendPlayerMessage("#ff0000* Shoma Tire Zahr alood Khordid!",hit)
			end
		end
		end
	end
end)

function poisoning(thePlayer)
	local hp = getElementHealth(thePlayer)
	setElementHealth(thePlayer,hp-5)
end

smoking = {}
smokesyncer = {}
smokespam = {}
smokenumber = {}
function smokePlayer(thePlayer,slot)
	if not smokespam[thePlayer] then
		smokespam[thePlayer] = setTimer(function(thePlayer)
			smokespam[thePlayer] = nil
		end,2000,1,thePlayer)
		if not smoking[thePlayer] then
			if isPlayerHaveThisItem(thePlayer,20) then
				TakePlayerItem(thePlayer,slot,1)
				smoking[thePlayer] = createObject(1485,0,0,0)
				exports["[4L]Attach"]:attachElementToBone(smoking[thePlayer],thePlayer,11,0.15,0.1,0.15,0,180,30)

				smokesyncer[thePlayer] = setTimer(function(thePlayer)
					if thePlayer then
						if smoking[thePlayer] then
							setElementInterior( smoking[thePlayer], getElementInterior(thePlayer))
							setElementDimension( smoking[thePlayer], getElementDimension(thePlayer))
						end
					end
				end, 1000, 0,thePlayer)

				smokenumber[thePlayer] = 0
				
				setPedAnimation( thePlayer, "SMOKING", "M_smk_in", -1, false, false )
				
				sendPlayerMessage("#00FF00[Smoke]:#FFFFFF Shoma Cigar ro Dar Avardid va Shoro Be Keshidan Kardid!",thePlayer)
				sendPlayerMessage("#00FF00[Smoke]:#FFFFFF Baraye Keshidan:#00ff00 Dokme 'Z'#FFFFFF Baraye Endakhtane Cigar:#00ff00 Dokme 'D'",thePlayer)
				
				bindKey(thePlayer,"Z","down",smokecigar)
				bindKey(thePlayer,"D","down",takeoffcigar)
				
			else
				sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Lighter Be Hamrah nadarid!",thePlayer)
			end
		else
			sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Darhale Cigar Keshidan Hastid!",thePlayer)
		end
	end
end

addEventHandler("onPlayerWasted",getRootElement(),function()
	local thePlayer = source
	
	if smokesyncer[thePlayer] then
		killTimer(smokesyncer[thePlayer])
		smokesyncer[thePlayer] = nil
	end
	
	if smoking[thePlayer] then
		destroyElement(smoking[thePlayer])
	end
	
	setPedAnimation( thePlayer, "SMOKING", "M_smk_out", -1, false, false )
	
	smokespam[thePlayer] = setTimer(function(thePlayer)
		setPedAnimation(thePlayer)
		smokespam[thePlayer] = nil
	end,3000,1,thePlayer)
	
	unbindKey(thePlayer,"Z","down",smokecigar)
	unbindKey(thePlayer,"D","down",takeoffcigar)
end)

addEventHandler("onPlayerQuit",getRootElement(),function()
	local thePlayer = source
	
	if smokesyncer[thePlayer] then
		killTimer(smokesyncer[thePlayer])
		smokesyncer[thePlayer] = nil
	end
	
	if smoking[thePlayer] then
		destroyElement(smoking[thePlayer])
	end
	
	unbindKey(thePlayer,"Z","down",smokecigar)
	unbindKey(thePlayer,"D","down",takeoffcigar)
end)

function takeoffcigar(thePlayer)
	if not smokespam[thePlayer] then
		sendPlayerMessage("#FF0000Shoma Cigar ro Endakhtid!",thePlayer)
		if smokesyncer[thePlayer] then
			killTimer(smokesyncer[thePlayer])
			smokesyncer[thePlayer] = nil
		end
		
		if smoking[thePlayer] then
			destroyElement(smoking[thePlayer])
			smoking[thePlayer] = nil
		end
		
		setPedAnimation( thePlayer, "SMOKING", "M_smk_out", -1, false, false )
		
		smokespam[thePlayer] = setTimer(function(thePlayer)
			setPedAnimation(thePlayer)
			smokespam[thePlayer] = nil
		end,3000,1,thePlayer)
		
		unbindKey(thePlayer,"Z","down",smokecigar)
		unbindKey(thePlayer,"D","down",takeoffcigar)
	end
end

function smokecigar(thePlayer)
	if not smokespam[thePlayer] then
		smokenumber[thePlayer] = smokenumber[thePlayer] + 1
		
		setPedAnimation( thePlayer, "SMOKING", "M_smkstnd_loop", -1, false, false )
	
		
		if smokenumber[thePlayer] >= 5 then
			sendPlayerMessage("#FF0000Cigaret Tamoom Shod",thePlayer)
			
			if smokesyncer[thePlayer] then
				killTimer(smokesyncer[thePlayer])
				smokesyncer[thePlayer] = nil
			end
			
			if smoking[thePlayer] then
				destroyElement(smoking[thePlayer])
			end
			
			setPedAnimation( thePlayer, "SMOKING", "M_smk_out", -1, false, false )
			
			smokespam[thePlayer] = setTimer(function(thePlayer)
				setPedAnimation(thePlayer)
				smokespam[thePlayer] = nil
			end,3000,1,thePlayer)
			
			unbindKey(thePlayer,"Z","down",smokecigar)
			unbindKey(thePlayer,"D","down",takeoffcigar)
		else
			smokespam[thePlayer] = setTimer(function(thePlayer)
				smokespam[thePlayer] = nil
			end,3000,1,thePlayer)
		end
	end
end

local mokhaberatmark = createMarker(754.90643310547,-74.266799926758,1007.6312255859,'cylinder',5,255,255,255,0)

setElementInterior(mokhaberatmark,3)

addEventHandler("onMarkerHit",mokhaberatmark,function(thePlayer,matchingDimension)
	if matchingDimension then
		if getElementType(thePlayer) == "player" then
			triggerClientEvent("toggleMokhaberatPage",thePlayer,thePlayer,true,tonumber(accSys:GetPlayerData(thePlayer,"pMoney")))
		end
	end
end)

addEvent("requestbuysharj",true)
addEventHandler("requestbuysharj",getRootElement(),function(thePlayer,sharj)
	local nsharj = tonumber(sharj)
	local qeymat = tonumber(sharj) + 1000
	
	if getPlayerMoney(thePlayer) >= qeymat then
		local mysharj = tonumber(accSys:GetPlayerData(thePlayer,"pSharj"))
		
		accSys:SetPlayerData(thePlayer,"pSharj",mysharj + nsharj)
		takePlayerMoney(thePlayer,qeymat)
		
		sendPlayerMessage("#00FF00[Done]:#FFFFFF Shoma Ba Movafaghiat Simcarte Khod ra #00FF00$"..nsharj.."#FFFFFF Sharj Kardid!",thePlayer)
		triggerClientEvent("toggleMokhaberatPage",thePlayer,thePlayer,true,tonumber(accSys:GetPlayerData(thePlayer,"pMoney")))
	else
		notfSys:addNotification(thePlayer,"Baraye Kharide In Sharj Be $"..qeymat.." Niaz Darid!","error")
	end
end)


function isFreeCreditCode(code)
	local creditQuery = dbQuery(accSys:getMySQLC(), "SELECT * FROM codes;" )
	local result, numrows = dbPoll(creditQuery, 500)
	if (result and numrows > 0) then
		for index, row in pairs(result) do
			if tonumber(row["cCode"]) == tonumber(code) then
				dbFree(creditQuery)
				return false
			end
		end
	end
	dbFree(creditQuery)
	return true
end

function convertCode( number )  
	local formatted = number  
	while true do      
		formatted, k = string.gsub( formatted, "^(-?%d+)(%d%d%d)", '%1-%2' )    
		if ( k==0 ) then      
			break   
		end  
	end  
	return formatted
end

addEvent("requestsharjcode",true)
addEventHandler("requestsharjcode",getRootElement(),function(thePlayer,sharj)
	local nsharj = tonumber(sharj)
	local qeymat = tonumber(sharj) + 1000
	
	if getPlayerMoney(thePlayer) >= qeymat then
		local randomsharj = math.random(100000000,999999999)
		if isFreeCreditCode(randomsharj) then
			takePlayerMoney(thePlayer,qeymat)
			
			local creditCreationQuery = dbQuery(accSys:getMySQLC(), "INSERT INTO `codes` SET `cCode` = ?, `cValue` = ?, `cUsed` = ? ",randomsharj,nsharj,0)
			dbFree(creditCreationQuery)
			
			sendPlayerMessage("#00FF00[Done]:#FFFFFF Sharj Kharidari Shod!",thePlayer)
			sendPlayerMessage("#00FF00[Done]:#FFFFFF Code: #00FF00"..convertCode(randomsharj).."",thePlayer)
			
			triggerClientEvent("toggleMokhaberatPage",thePlayer,thePlayer,true,tonumber(accSys:GetPlayerData(thePlayer,"pMoney")))
		else
			sendPlayerMessage("#FF0000[Error]:#FFFFFF Kharid Anjam Nashod , Lotfan Dobare Talash Konid!",thePlayer)
		end
	else
		notfSys:addNotification(thePlayer,"Baraye Kharide In Sharj Be $"..qeymat.." Niaz Darid!","error")
	end
end)

addCommandHandler("sharj",function(thePlayer,cmd)
	triggerClientEvent("togglesharjpanel",thePlayer,thePlayer,true)
end)

spamtimer2 = {}

addEvent("requestusesharj",true)
addEventHandler("requestusesharj",getRootElement(),function(thePlayer,code1)
	if not spamtimer2[thePlayer] then
		spamtimer2[thePlayer] = setTimer(function(thePlayer)
			spamtimer2[thePlayer] = nil
		end,5000,1,thePlayer)
		local nsharj = tostring(code1)
		local codewithoutlines = string.gsub(nsharj,"-","")
		-- outputDebugString(nsharj)
		-- outputDebugString(codewithoutlines)
		
		
		local creditQuery = dbQuery(accSys:getMySQLC(), "SELECT * FROM codes;" )
		local result, numrows = dbPoll(creditQuery, 500)
		if (result and numrows > 0) then
			for index, row in pairs(result) do
				if tonumber(row["cCode"]) == tonumber(codewithoutlines) then
					if tonumber(row["cUsed"]) == 0 then
						local mysharj = tonumber(accSys:GetPlayerData(thePlayer,"pSharj"))
			
						accSys:SetPlayerData(thePlayer,"pSharj",mysharj + tonumber(row["cValue"]))
						
						local tQ = dbQuery(accSys:getMySQLC(), "UPDATE `codes` SET `cUsed` = '"..tonumber(accSys:GetPlayerData(thePlayer,"pID")).."' WHERE `cID` = '"..tonumber(row["cID"]).."'")
						dbFree(tQ)
						dbFree(creditQuery)
						
						triggerClientEvent("togglesharjpanel",thePlayer,thePlayer,false)
						
						sendPlayerMessage("#00FF00[Success]:#FFFFFF Meghdare #00FF00$"..row["cValue"].."#FFFFFF Be Mojoodie Simcarte Shoma Afzoode Shod!",thePlayer)
						
						exports["[4L]Log"]:newLog("Player "..getPlayerName(thePlayer).." Az Code "..convertCode(tonumber(row["cCode"])).." Estefade Kard! (Sharj Az "..mysharj.." To "..tonumber(accSys:GetPlayerData(thePlayer,"pMoney"))..") (Code ID: "..row["cID"]..") (Code Value: "..row["cValue"]..")","credit_codes")
						return true
					else
						exports["[4L]Notification"]:addNotification(thePlayer,"In Code Az Ghabl Estefade Shode Bood!","error")
						return
					end
				end
			end
		end
		dbFree(creditQuery)
		exports["[4L]Notification"]:addNotification(thePlayer,"Code Vared Shode Dar Edare Mokhaberat Sabt Nashode!","error")
	end
end)



local accSys = exports["[4L]Accounts"]
local miscSys = exports["[4L]Core"]

local MarkerHit = createMarker(-67.679489135742,-767.53497314453,9.73281288146-1 , "cylinder", 2,255,255,255,0)
local pPickupStartJob = createPickup(-67.679489135742,-767.53497314453,9.73281288146, 3, 1275, 1, 1 )
local Ghavasi = false

addEventHandler("onMarkerHit",MarkerHit,
function(hitElement,matchingDimension)
	if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("ShowGhavasPanel", hitElement, hitElement)
		
	end
end)

function GhavasShoF()
    setElementModel(source, 301)
    --outputChatBox("Ghavas Shodi khkkhkh")
    Ghavasi = true

end

addEvent("GhavasSho",true)
addEventHandler("GhavasSho", root, GhavasShoF)

function GhavasNShoF()
    setElementModel(source, tonumber(accSys:GetPlayerData(source, "pSkin")))
    --outputChatBox("Ghavas Nisi Dige khkkhkh")
    Ghavasi = false

end

addEvent("GhavasNSho",true)
addEventHandler("GhavasNSho", root, GhavasNShoF)

Kapsol = 0
addEvent("Money",true)
addEventHandler("Money",root,function()

    if Ghavasi == true then 
        if Kapsol == 0 then
            triggerClientEvent("Capsol",thePlayer,thePlayer)
            exports["notf"]:addNotification(client, "In Account Dar Hale Hazer Online Ast!" , 'error')
            Kapsol = 1
        else 
            exports["notf"]:addNotification(client, "Isssss Ast!" , 'error')
        end 
    end



end)


Shift = false 
Shift2 = false
Shift3 = false 
Shift4 = false 
Shift5 = false 
Shift6 = false 
Shift7 = false 
Shift8 = false 
Shift9 = false 
Shift10 = false 
Shift11 = false 
Shift12 = false 
Shift13 = false 
Shift14 = false 
Shift15 = false 
Shift16 = false 
Shift17 = false 
Shift18 = false 
Shift19 = false 
Shift20 = false 
Shift21 = false 
Shift22 = false 
Shift23 = false 
Shift24 = false 
Shift25 = false 
Shift26 = false 
Shift27 = false 
Shift28 = false 
Shift29 = false 
Shift30 = false 
Shift31 = false 
Shift32 = false 
Shift33 = false 
Shift34 = false 
Shift35 = false 
Shift36 = false 
Shift37 = false 
Shift38 = false 
Shift39 = false 
Shift40 = false 
Shift41 = false 
Shift42 = false 
Shift43 = false 
Shift44 = false 
Shift45 = false 
Shift46 = false 
Shift47 = false 
Shift48 = false 
Shift49 = false 
Shift50 = false 
Shift51 = false 


local blip1 = createBlip(2532.3671875,-2099.6748046875,13.584868431091, 20)
setBlipVisibleDistance (blip1,200)
--local Semsar = createPed(48,1693.73828125 ,-1520.47265625 ,13.546875,270)








local pObject1 = createObject( 1271, -179.533203125 ,-807.7978515625 ,-2.8237457275391 )
local pObject2 = createObject( 1271, -183.7275390625 ,-800.9482421875 ,-2.6481628417969 )
local pObject3 = createObject( 1271, -214.744140625 ,-777.900390625 ,-2.9642696380615 )
local pObject4 = createObject( 1271, -206.537109375 ,-785.140625 ,-2.100399017334 )
local pObject5 = createObject( 1271, -198.041015625 ,-789.7275390625 ,-2.0292358398438 )
local pObject6 = createObject( 1271, -186.8583984375 ,-795.9189453125 ,-3.5907135009766 )
local pObject7 = createObject( 1271, -179.3369140625 ,-790.24609375 ,-9.5204238891602 )
local pObject8 = createObject( 1271, -182.837890625 ,-776.416015625 ,-12.836738586426 )
local pObject9 = createObject( 1271, -189.7490234375 ,-766.876953125 ,-12.786731719971 )
local pObject10 = createObject( 1271, -202.5068359375 ,-750.900390625 ,-12.437637329102 )
local pObject11 = createObject( 1271, -210.4140625 ,-738.513671875 ,-11.194400787354 )
local pObject12 = createObject( 1271, -213.2509765625 ,-719.74609375 ,-13.340503692627 )
local pObject13 = createObject( 1271, -229.232421875 ,-718.5400390625 ,-11.976440429688 )
local pObject14 = createObject( 1271, -253.083984375 ,-721.3681640625 ,-8.6816158294678 )
local pObject15 = createObject( 1271, -271.9716796875 ,-739.0419921875 ,-11.562982559204 )
--Samt KHod Khone Ghavas
local pObject16 = createObject( 1271, -143.615234375 ,-800.111328125 ,-9.5020771026611 )
local pObject17 = createObject( 1271, -135.8740234375 ,-789.83203125 ,-7.5873403549194 )
local pObject18 = createObject( 1271, -135.9599609375 ,-782.8369140625 ,-10.923352241516 )
local pObject19 = createObject( 1271, -132.224609375 ,-774.44140625 ,-11.554767608643 )
local pObject20 = createObject( 1271, -124.9365234375 ,-771.4306640625 ,-5.3756351470947 )
local pObject21 = createObject( 1271, -117.515625 ,-764.060546875 ,-3.339150428772 )
local pObject22 = createObject( 1271, -119.8603515625 ,-748.310546875 ,-7.550329208374 )
local pObject23 = createObject( 1271, -116.81640625 ,-734.3310546875 ,-8.8893985748291 )
local pObject24 = createObject( 1271, -105.6201171875 ,-729.953125 ,-3.9721412658691 )
local pObject25 = createObject( 1271, -106.97265625 ,-718.498046875 ,-7.1271343231201 )
local pObject26 = createObject( 1271, -101.6669921875 ,-714.7138671875 ,-5.2045564651489 )
local pObject27 = createObject( 1271, -69.6162109375 ,-653.359375 ,-4.1404228210449 )
local pObject28 = createObject( 1271, -89.2626953125 ,-679.9873046875 ,-4.6807737350464 )
local pObject29 = createObject( 1271, -81.873046875 ,-660.0517578125 ,-6.9214515686035 )
local pObject30 = createObject( 1271, -90.60546875 ,-666.8642578125 ,-8.9798498153687 )
--Samt Jelo
local pObject31 = createObject( 1271, -101.3876953125 ,-556.54296875 ,-2.5490646362305 )
local pObject32 = createObject( 1271, -95.0341796875 ,-563.5732421875 ,-2.1173248291016 )
local pObject33 = createObject( 1271, -90.2958984375 ,-569.533203125 ,-1.9729804992676 )
local pObject34 = createObject( 1271, -82.58203125 ,-579.1259765625 ,-1.7106151580811 )
local pObject35 = createObject( 1271, -74.1787109375 ,-591.208984375 ,-2.0192451477051 )
local pObject36 = createObject( 1271, -65.8984375 ,-592.4931640625 ,-1.9702568054199 )
local pObject37 = createObject( 1271, -49.5126953125 ,-586.591796875 ,-3.3350009918213 )
local pObject38 = createObject( 1271, -42.0029296875 ,-580.142578125 ,-2.4932823181152 )
local pObject39 = createObject( 1271, -33.0087890625 ,-573.046875 ,-2.7675113677979 )
local pObject40 = createObject( 1271, -153.873046875 ,-724.29296875 ,-13.722379684448 )
--Baghal
local pObject41 = createObject( 1271, 27.513671875 ,-574.7431640625 ,-6.2122917175293 )
local pObject42 = createObject( 1271, 21.1640625 ,-582.3798828125 ,-5.5039267539978 )
local pObject43 = createObject( 1271, 21.0966796875 ,-583.724609375 ,-3.494793176651 )
local pObject44 = createObject( 1271, 15.3134765625 ,-587.037109375 ,-6.5495223999023 )
local pObject45 = createObject( 1271, 14.791015625 ,-589.537109375 ,-3.5559892654419 )
local pObject46 = createObject( 1271, 11.6494140625 ,-595.427734375 ,1.3067798614502 )
local pObject47 = createObject( 1271, 4.1962890625 ,-597.751953125 ,-3.9719867706299 )
local pObject48 = createObject( 1271, 0.1015625 ,-600.19140625 ,-4.6964597702026 )
local pObject49 = createObject( 1271, -0.185546875 ,-602.72265625 ,-1.6017684936523 )
local pObject50 = createObject( 1271, -8.0908203125 ,-609.5224609375 ,-3.8183469772339 )
local pObject51 = createObject( 1271, -8.1689453125 ,-614.6259765625 ,0.090291023254395 )


--setWaterLevel(-20)




Marker1 = createMarker(-179.533203125 ,-807.7978515625 ,-2.8237457275391 , "corona", 2,255,215,0,70)
Marker2 = createMarker(-183.7275390625 ,-800.9482421875 ,-2.6481628417969 , "corona", 2,255,215,0,70)
Marker3 = createMarker(-214.744140625 ,-777.900390625 ,-2.9642696380615, "corona", 2,255,215,0,70)
Marker4 = createMarker(-206.537109375 ,-785.140625 ,-2.100399017334  , "corona", 2,255,215,0,70)

Marker5 = createMarker(-198.041015625 ,-789.7275390625 ,-2.0292358398438 , "corona", 2,255,215,0,70)
Marker6 = createMarker(-186.8583984375 ,-795.9189453125 ,-3.5907135009766 , "corona", 2,255,215,0,70)

Marker7 = createMarker(-179.3369140625 ,-790.24609375 ,-9.5204238891602 , "corona", 2,255,215,0,70)
Marker8 = createMarker(-182.837890625 ,-776.416015625 ,-12.836738586426 , "corona", 2,255,215,0,70)

Marker9 = createMarker(-189.7490234375 ,-766.876953125 ,-12.786731719971 , "corona", 2,255,215,0,70)
Marker10 = createMarker(-202.5068359375 ,-750.900390625 ,-12.437637329102 , "corona", 2,255,215,0,70)

Marker11 = createMarker(-210.4140625 ,-738.513671875 ,-11.194400787354 , "corona", 2,255,215,0,70)
Marker12 = createMarker(-213.2509765625 ,-719.74609375 ,-13.340503692627 , "corona", 2,255,215,0,70)
Marker13 = createMarker(-229.232421875 ,-718.5400390625 ,-11.976440429688 , "corona", 2,255,215,0,70)
Marker14 = createMarker(-253.083984375 ,-721.3681640625 ,-8.6816158294678  , "corona", 2,255,215,0,70)
Marker15 = createMarker(-271.9716796875 ,-739.0419921875 ,-11.562982559204 , "corona", 2,255,215,0,70)
Marker16 = createMarker(-143.615234375 ,-800.111328125 ,-9.5020771026611 , "corona", 2,255,215,0,70)
Marker17 = createMarker(-135.8740234375 ,-789.83203125 ,-7.5873403549194 , "corona", 2,255,215,0,70)
Marker18 = createMarker(-135.9599609375 ,-782.8369140625 ,-10.923352241516 , "corona", 2,255,215,0,70)
Marker19 = createMarker(-132.224609375 ,-774.44140625 ,-11.554767608643 , "corona", 2,255,215,0,70)
Marker20 = createMarker(-124.9365234375 ,-771.4306640625 ,-5.3756351470947 , "corona", 2,255,215,0,70)
Marker21 = createMarker(-117.515625 ,-764.060546875 ,-3.33915042877 , "corona", 2,255,215,0,70)
Marker22 = createMarker(-119.8603515625 ,-748.310546875 ,-7.550329208374 , "corona", 2,255,215,0,70)
Marker23 = createMarker(-116.81640625 ,-734.3310546875 ,-8.8893985748291 , "corona", 2,255,215,0,70)
Marker24 = createMarker(-105.6201171875 ,-729.953125 ,-3.9721412658691 , "corona", 2,255,215,0,70)
Marker25 = createMarker(-106.97265625 ,-718.498046875 ,-7.1271343231201 , "corona", 2,255,215,0,70)
Marker26 = createMarker(-101.6669921875 ,-714.7138671875 ,-5.2045564651489 , "corona", 2,255,215,0,70)
Marker27 = createMarker(-69.6162109375 ,-653.359375 ,-4.1404228210449 , "corona", 2,255,215,0,70)
Marker28 = createMarker(-89.2626953125 ,-679.9873046875 ,-4.6807737350464 , "corona", 2,255,215,0,70)
Marker29 = createMarker(-81.873046875 ,-660.0517578125 ,-6.9214515686035 , "corona", 2,255,215,0,70)
Marker30 = createMarker(-90.60546875 ,-666.8642578125 ,-8.9798498153687 , "corona", 2,255,215,0,70)
Marker31 = createMarker(-101.3876953125 ,-556.54296875 ,-2.5490646362305 , "corona", 2,255,215,0,70)
Marker32 = createMarker(-95.0341796875 ,-563.5732421875 ,-2.117324829101 , "corona", 2,255,215,0,70)
Marker33 = createMarker(-90.2958984375 ,-569.533203125 ,-1.9729804992676 , "corona", 2,255,215,0,70)
Marker34 = createMarker(-82.58203125 ,-579.1259765625 ,-1.7106151580811 , "corona", 2,255,215,0,70)
Marker35 = createMarker(-74.1787109375 ,-591.208984375 ,-2.0192451477051 , "corona", 2,255,215,0,70)
Marker36 = createMarker(-65.8984375 ,-592.4931640625 ,-1.9702568054199 , "corona", 2,255,215,0,70)
Marker37 = createMarker(-49.5126953125 ,-586.591796875 ,-3.3350009918213  , "corona", 2,255,215,0,70)
Marker38 = createMarker(-42.0029296875 ,-580.142578125 ,-2.4932823181152 , "corona", 2,255,215,0,70)
Marker39 = createMarker(-33.0087890625 ,-573.046875 ,-2.7675113677979 , "corona", 2,255,215,0,70)
Marker40 = createMarker(-153.873046875 ,-724.29296875 ,-13.722379684448 , "corona", 2,255,215,0,70)

Marker41 = createMarker(27.513671875 ,-574.7431640625 ,-6.2122917175293 , "corona", 2,255,215,0,70)
Marker42 = createMarker(21.1640625 ,-582.3798828125 ,-5.5039267539978 , "corona", 2,255,215,0,70)

Marker43 = createMarker(21.0966796875 ,-583.724609375 ,-3.494793176651 , "corona", 2,255,215,0,70)
Marker44 = createMarker(15.3134765625 ,-587.037109375 ,-6.5495223999023 , "corona", 2,255,215,0,70)

Marker45 = createMarker(14.791015625 ,-589.537109375 ,-3.5559892654419 , "corona", 2,255,215,0,70)
Marker46 = createMarker(11.6494140625 ,-595.427734375 ,1.3067798614502 , "corona", 2,255,215,0,70)

Marker47 = createMarker(4.1962890625 ,-597.751953125 ,-3.9719867706299 , "corona", 2,255,215,0,70)
Marker48 = createMarker(0.1015625 ,-600.19140625 ,-4.6964597702026 , "corona", 2,255,215,0,70)
Marker49 = createMarker(-0.185546875 ,-602.72265625 ,-1.6017684936523  , "corona", 2,255,215,0,70)
Marker50 = createMarker(-8.0908203125 ,-609.5224609375 ,-3.8183469772339  , "corona", 2,255,215,0,70)
Marker51 = createMarker(-8.1689453125 ,-614.6259765625 ,0.090291023254395 , "corona", 2,255,215,0,70)






--Login Car---------------------
--[[addEventHandler("onVehicleStartEnter",root,
	function (theVehicle)
        --local id = getElementModel ( thePlayer ) 
        if GhavasBodan == true then
		    if (getVehicleType(theVehicle) == "Boat") then
                outputChatBox("#ff0000Zamani Ke Ghavas Hastid Nemitavanid Ranandegi Konid!",thePlayer,255,0,0,true)
                cancelEvent()
            else 
                
			    
            end
		end
	end
)]]
-----------------------------
Ghayegh = { [473]=true,[493]=true,[452]=true,[595]=true }


--[[function enterVehicle ( player ) --when a player enters a vehicle
    if Ghavasi == true then
        if ( Ghayegh[getElementModel(thePlayer)] ) then --if the vehicle is one of 4 police cars, and the skin is not a police skin
         --and tell the player why
    
        else
            cancelEvent()
            outputChatBox("#ff0000Zamani Ke Ghavas Hastid Nemitavanid Ranandegi Konid!",player,255,0,0,true)
        end
    end
end
addEventHandler ( "onVehicleStartEnter", getRootElement(), enterVehicle )]]



addEventHandler("onMarkerHit",Marker1,
function(hitElement,matchingDimension)
	if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LoginMarker1", hitElement, hitElement)
		
	end
end)
addEventHandler("onMarkerLeave",Marker1,
function(hitElement,matchingDimension)
    if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LeaveMarker1", hitElement, hitElement)
		
	end


end)


addEventHandler("onMarkerHit",Marker2,
function(hitElement,matchingDimension)
	if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LoginMarker2", hitElement, hitElement)
		
	end
end)
addEventHandler("onMarkerLeave",Marker2,
function(hitElement,matchingDimension)
    if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LeaveMarker2", hitElement, hitElement)
		
	end


end)
----------------------------------
addEventHandler("onMarkerHit",Marker3,
function(hitElement,matchingDimension)
	if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LoginMarker3", hitElement, hitElement)
		
	end
end)
addEventHandler("onMarkerLeave",Marker3,
function(hitElement,matchingDimension)
    if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LeaveMarker3", hitElement, hitElement)
		
	end


end)


addEventHandler("onMarkerHit",Marker4,
function(hitElement,matchingDimension)
	if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LoginMarker4", hitElement, hitElement)
		
	end
end)
addEventHandler("onMarkerLeave",Marker4,
function(hitElement,matchingDimension)
    if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LeaveMarker4", hitElement, hitElement)
		
	end


end)
--------------------
addEventHandler("onMarkerHit",Marker5,
function(hitElement,matchingDimension)
	if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LoginMarker5", hitElement, hitElement)
		
	end
end)
addEventHandler("onMarkerLeave",Marker5,
function(hitElement,matchingDimension)
    if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LeaveMarker5", hitElement, hitElement)
		
	end


end)


addEventHandler("onMarkerHit",Marker6,
function(hitElement,matchingDimension)
	if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LoginMarker6", hitElement, hitElement)
		
	end
end)
addEventHandler("onMarkerLeave",Marker6,
function(hitElement,matchingDimension)
    if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LeaveMarker6", hitElement, hitElement)
		
	end


end)
-------------------
addEventHandler("onMarkerHit",Marker7,
function(hitElement,matchingDimension)
	if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LoginMarker7", hitElement, hitElement)
		
	end
end)
addEventHandler("onMarkerLeave",Marker7,
function(hitElement,matchingDimension)
    if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LeaveMarker7", hitElement, hitElement)
		
	end


end)


addEventHandler("onMarkerHit",Marker8,
function(hitElement,matchingDimension)
	if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LoginMarker8", hitElement, hitElement)
		
	end
end)
addEventHandler("onMarkerLeave",Marker8,
function(hitElement,matchingDimension)
    if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LeaveMarker8", hitElement, hitElement)
		
	end


end)
-----------
addEventHandler("onMarkerHit",Marker9,
function(hitElement,matchingDimension)
	if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LoginMarker9", hitElement, hitElement)
		
	end
end)
addEventHandler("onMarkerLeave",Marker9,
function(hitElement,matchingDimension)
    if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LeaveMarker9", hitElement, hitElement)
		
	end


end)


addEventHandler("onMarkerHit",Marker10,
function(hitElement,matchingDimension)
	if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LoginMarker10", hitElement, hitElement)
		
	end
end)
addEventHandler("onMarkerLeave",Marker10,
function(hitElement,matchingDimension)
    if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LeaveMarker10", hitElement, hitElement)
		
	end


end)
---------------------
addEventHandler("onMarkerHit",Marker11,
function(hitElement,matchingDimension)
	if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LoginMarker11", hitElement, hitElement)
		
	end
end)
addEventHandler("onMarkerLeave",Marker11,
function(hitElement,matchingDimension)
    if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LeaveMarker11", hitElement, hitElement)
		
	end


end)


addEventHandler("onMarkerHit",Marker12,
function(hitElement,matchingDimension)
	if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LoginMarker12", hitElement, hitElement)
		
	end
end)
addEventHandler("onMarkerLeave",Marker12,
function(hitElement,matchingDimension)
    if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LeaveMarker12", hitElement, hitElement)
		
	end


end)
----------------------
addEventHandler("onMarkerHit",Marker13,
function(hitElement,matchingDimension)
	if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LoginMarker13", hitElement, hitElement)
		
	end
end)
addEventHandler("onMarkerLeave",Marker13,
function(hitElement,matchingDimension)
    if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LeaveMarker13", hitElement, hitElement)
		
	end


end)


addEventHandler("onMarkerHit",Marker14,
function(hitElement,matchingDimension)
	if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LoginMarker14", hitElement, hitElement)
		
	end
end)
addEventHandler("onMarkerLeave",Marker14,
function(hitElement,matchingDimension)
    if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LeaveMarker14", hitElement, hitElement)
		
	end


end)
-------------------
addEventHandler("onMarkerHit",Marker15,
function(hitElement,matchingDimension)
	if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LoginMarker15", hitElement, hitElement)
		
	end
end)
addEventHandler("onMarkerLeave",Marker15,
function(hitElement,matchingDimension)
    if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LeaveMarker15", hitElement, hitElement)
		
	end


end)


addEventHandler("onMarkerHit",Marker16,
function(hitElement,matchingDimension)
	if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LoginMarker16", hitElement, hitElement)
		
	end
end)
addEventHandler("onMarkerLeave",Marker16,
function(hitElement,matchingDimension)
    if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LeaveMarker16", hitElement, hitElement)
		
	end


end)
--------------
addEventHandler("onMarkerHit",Marker17,
function(hitElement,matchingDimension)
	if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LoginMarker17", hitElement, hitElement)
		
	end
end)
addEventHandler("onMarkerLeave",Marker17,
function(hitElement,matchingDimension)
    if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LeaveMarker17", hitElement, hitElement)
		
	end


end)


addEventHandler("onMarkerHit",Marker18,
function(hitElement,matchingDimension)
	if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LoginMarker18", hitElement, hitElement)
		
	end
end)
addEventHandler("onMarkerLeave",Marker18,
function(hitElement,matchingDimension)
    if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LeaveMarker18", hitElement, hitElement)
		
	end


end)
-------
addEventHandler("onMarkerHit",Marker19,
function(hitElement,matchingDimension)
	if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LoginMarker19", hitElement, hitElement)
		
	end
end)
addEventHandler("onMarkerLeave",Marker19,
function(hitElement,matchingDimension)
    if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LeaveMarker19", hitElement, hitElement)
		
	end


end)


addEventHandler("onMarkerHit",Marker20,
function(hitElement,matchingDimension)
	if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LoginMarker20", hitElement, hitElement)
		
	end
end)
addEventHandler("onMarkerLeave",Marker20,
function(hitElement,matchingDimension)
    if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LeaveMarker20", hitElement, hitElement)
		
	end


end)
-------------
addEventHandler("onMarkerHit",Marker21,
function(hitElement,matchingDimension)
	if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LoginMarker21", hitElement, hitElement)
		
	end
end)
addEventHandler("onMarkerLeave",Marker21,
function(hitElement,matchingDimension)
    if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LeaveMarker21", hitElement, hitElement)
		
	end


end)


addEventHandler("onMarkerHit",Marker22,
function(hitElement,matchingDimension)
	if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LoginMarker22", hitElement, hitElement)
		
	end
end)
addEventHandler("onMarkerLeave",Marker22,
function(hitElement,matchingDimension)
    if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LeaveMarker22", hitElement, hitElement)
		
	end


end)
--------
addEventHandler("onMarkerHit",Marker23,
function(hitElement,matchingDimension)
	if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LoginMarker23", hitElement, hitElement)
		
	end
end)
addEventHandler("onMarkerLeave",Marker23,
function(hitElement,matchingDimension)
    if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LeaveMarker23", hitElement, hitElement)
		
	end


end)


addEventHandler("onMarkerHit",Marker24,
function(hitElement,matchingDimension)
	if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LoginMarker24", hitElement, hitElement)
		
	end
end)
addEventHandler("onMarkerLeave",Marker24,
function(hitElement,matchingDimension)
    if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LeaveMarker24", hitElement, hitElement)
		
	end


end)
-------
addEventHandler("onMarkerHit",Marker25,
function(hitElement,matchingDimension)
	if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LoginMarker25", hitElement, hitElement)
		
	end
end)
addEventHandler("onMarkerLeave",Marker25,
function(hitElement,matchingDimension)
    if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LeaveMarker25", hitElement, hitElement)
		
	end


end)


addEventHandler("onMarkerHit",Marker26,
function(hitElement,matchingDimension)
	if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LoginMarker26", hitElement, hitElement)
		
	end
end)
addEventHandler("onMarkerLeave",Marker26,
function(hitElement,matchingDimension)
    if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LeaveMarker26", hitElement, hitElement)
		
	end


end)
----------
addEventHandler("onMarkerHit",Marker27,
function(hitElement,matchingDimension)
	if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LoginMarker27", hitElement, hitElement)
		
	end
end)
addEventHandler("onMarkerLeave",Marker27,
function(hitElement,matchingDimension)
    if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LeaveMarker27", hitElement, hitElement)
		
	end


end)


addEventHandler("onMarkerHit",Marker28,
function(hitElement,matchingDimension)
	if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LoginMarker28", hitElement, hitElement)
		
	end
end)
addEventHandler("onMarkerLeave",Marker28,
function(hitElement,matchingDimension)
    if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LeaveMarker28", hitElement, hitElement)
		
	end


end)
----------
addEventHandler("onMarkerHit",Marker29,
function(hitElement,matchingDimension)
	if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LoginMarker29", hitElement, hitElement)
		
	end
end)
addEventHandler("onMarkerLeave",Marker29,
function(hitElement,matchingDimension)
    if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LeaveMarker29", hitElement, hitElement)
		
	end


end)


addEventHandler("onMarkerHit",Marker30,
function(hitElement,matchingDimension)
	if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LoginMarker30", hitElement, hitElement)
		
	end
end)
addEventHandler("onMarkerLeave",Marker30,
function(hitElement,matchingDimension)
    if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LeaveMarker30", hitElement, hitElement)
		
	end


end)
---------
addEventHandler("onMarkerHit",Marker31,
function(hitElement,matchingDimension)
	if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LoginMarker31", hitElement, hitElement)
		
	end
end)
addEventHandler("onMarkerLeave",Marker31,
function(hitElement,matchingDimension)
    if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LeaveMarker31", hitElement, hitElement)
		
	end


end)


addEventHandler("onMarkerHit",Marker32,
function(hitElement,matchingDimension)
	if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LoginMarker32", hitElement, hitElement)
		
	end
end)
addEventHandler("onMarkerLeave",Marker32,
function(hitElement,matchingDimension)
    if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LeaveMarker32", hitElement, hitElement)
		
	end


end)
--------
addEventHandler("onMarkerHit",Marker33,
function(hitElement,matchingDimension)
	if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LoginMarker33", hitElement, hitElement)
		
	end
end)
addEventHandler("onMarkerLeave",Marker33,
function(hitElement,matchingDimension)
    if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LeaveMarker33", hitElement, hitElement)
		
	end


end)


addEventHandler("onMarkerHit",Marker34,
function(hitElement,matchingDimension)
	if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LoginMarker34", hitElement, hitElement)
		
	end
end)
addEventHandler("onMarkerLeave",Marker34,
function(hitElement,matchingDimension)
    if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LeaveMarker34", hitElement, hitElement)
		
	end


end)
--------
addEventHandler("onMarkerHit",Marker35,
function(hitElement,matchingDimension)
	if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LoginMarker35", hitElement, hitElement)
		
	end
end)
addEventHandler("onMarkerLeave",Marker35,
function(hitElement,matchingDimension)
    if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LeaveMarker35", hitElement, hitElement)
		
	end


end)


addEventHandler("onMarkerHit",Marker36,
function(hitElement,matchingDimension)
	if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LoginMarker36", hitElement, hitElement)
		
	end
end)
addEventHandler("onMarkerLeave",Marker36,
function(hitElement,matchingDimension)
    if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LeaveMarker36", hitElement, hitElement)
		
	end


end)
-------
addEventHandler("onMarkerHit",Marker37,
function(hitElement,matchingDimension)
	if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LoginMarker37", hitElement, hitElement)
		
	end
end)
addEventHandler("onMarkerLeave",Marker37,
function(hitElement,matchingDimension)
    if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LeaveMarker37", hitElement, hitElement)
		
	end


end)


addEventHandler("onMarkerHit",Marker38,
function(hitElement,matchingDimension)
	if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LoginMarker38", hitElement, hitElement)
		
	end
end)
addEventHandler("onMarkerLeave",Marker38,
function(hitElement,matchingDimension)
    if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LeaveMarker38", hitElement, hitElement)
		
	end


end)
----------
addEventHandler("onMarkerHit",Marker39,
function(hitElement,matchingDimension)
	if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LoginMarker39", hitElement, hitElement)
		
	end
end)
addEventHandler("onMarkerLeave",Marker39,
function(hitElement,matchingDimension)
    if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LeaveMarker39", hitElement, hitElement)
		
	end


end)


addEventHandler("onMarkerHit",Marker40,
function(hitElement,matchingDimension)
	if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LoginMarker40", hitElement, hitElement)
		
	end
end)
addEventHandler("onMarkerLeave",Marker40,
function(hitElement,matchingDimension)
    if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LeaveMarker40", hitElement, hitElement)
		
	end


end)
-------
addEventHandler("onMarkerHit",Marker41,
function(hitElement,matchingDimension)
	if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LoginMarker41", hitElement, hitElement)
		
	end
end)
addEventHandler("onMarkerLeave",Marker41,
function(hitElement,matchingDimension)
    if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LeaveMarker41", hitElement, hitElement)
		
	end


end)


addEventHandler("onMarkerHit",Marker42,
function(hitElement,matchingDimension)
	if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LoginMarker42", hitElement, hitElement)
		
	end
end)
addEventHandler("onMarkerLeave",Marker42,
function(hitElement,matchingDimension)
    if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LeaveMarker42", hitElement, hitElement)
		
	end


end)
---------
addEventHandler("onMarkerHit",Marker43,
function(hitElement,matchingDimension)
	if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LoginMarker43", hitElement, hitElement)
		
	end
end)
addEventHandler("onMarkerLeave",Marker43,
function(hitElement,matchingDimension)
    if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LeaveMarker43", hitElement, hitElement)
		
	end


end)


addEventHandler("onMarkerHit",Marker44,
function(hitElement,matchingDimension)
	if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LoginMarker44", hitElement, hitElement)
		
	end
end)
addEventHandler("onMarkerLeave",Marker44,
function(hitElement,matchingDimension)
    if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LeaveMarker44", hitElement, hitElement)
		
	end


end)
---------
addEventHandler("onMarkerHit",Marker45,
function(hitElement,matchingDimension)
	if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LoginMarker45", hitElement, hitElement)
		
	end
end)
addEventHandler("onMarkerLeave",Marker45,
function(hitElement,matchingDimension)
    if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LeaveMarker45", hitElement, hitElement)
		
	end


end)


addEventHandler("onMarkerHit",Marker46,
function(hitElement,matchingDimension)
	if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LoginMarker46", hitElement, hitElement)
		
	end
end)
addEventHandler("onMarkerLeave",Marker46,
function(hitElement,matchingDimension)
    if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LeaveMarker46", hitElement, hitElement)
		
	end


end)
------------
addEventHandler("onMarkerHit",Marker47,
function(hitElement,matchingDimension)
	if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LoginMarker47", hitElement, hitElement)
		
	end
end)
addEventHandler("onMarkerLeave",Marker47,
function(hitElement,matchingDimension)
    if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LeaveMarker47", hitElement, hitElement)
		
	end


end)


addEventHandler("onMarkerHit",Marker48,
function(hitElement,matchingDimension)
	if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LoginMarker48", hitElement, hitElement)
		
	end
end)
addEventHandler("onMarkerLeave",Marker48,
function(hitElement,matchingDimension)
    if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LeaveMarker48", hitElement, hitElement)
		
	end


end)
-----------
addEventHandler("onMarkerHit",Marker49,
function(hitElement,matchingDimension)
	if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LoginMarker49", hitElement, hitElement)
		
	end
end)
addEventHandler("onMarkerLeave",Marker49,
function(hitElement,matchingDimension)
    if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LeaveMarker49", hitElement, hitElement)
		
	end


end)


addEventHandler("onMarkerHit",Marker50,
function(hitElement,matchingDimension)
	if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LoginMarker50", hitElement, hitElement)
		
	end
end)
addEventHandler("onMarkerLeave",Marker50,
function(hitElement,matchingDimension)
    if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LeaveMarker50", hitElement, hitElement)
		
	end


end)
----------
addEventHandler("onMarkerHit",Marker51,
function(hitElement,matchingDimension)
	if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LoginMarker51", hitElement, hitElement)
		
	end
end)
addEventHandler("onMarkerLeave",Marker51,
function(hitElement,matchingDimension)
    if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		
		triggerClientEvent("LeaveMarker51", hitElement, hitElement)
		
	end


end)




-------------------------------------------------------






-------------------------------------------------------






function Give1F(thePlayer)
    if Shift == false then
        
		--outputChatBox("#a5acefShoma Yek Shey'e Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
        destroyElement(pObject1)
        Shift = true
		local RandomItem = math.random(39,49)
		local FreeSlot = GetPlayerFreeSlot(thePlayer,1)
		local itemslot,meghdar = GetPlayerItemSlot(thePlayer,1)
		if FreeSlot >= 1 then
			GivePlayerItem(thePlayer,RandomItem,1,FreeSlot)
			--sendPlayerMessage("#00FF00[Ghavasi]:#FFFFFF Shoma Ba Movafaghiat Yek #00ff00"..ItemsTable[myFish][1].."#FFFFFF Seyd Kardid!", thePlayer, 255, 255, 255, true)
			
			if RandomItem == 39 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((DVD)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 40 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe Gold)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 41 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shamshir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 42 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Einak)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RnadomItem == 43 then
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Spray)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 44 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Khodkar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 45 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Dampai)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 46 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((ShisheShir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 47 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Pich)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 48 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Achar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			elseif RandomItem == 49 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe)) #FFDD00Ahan Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			
			end
			--outputServerLog("#Fishing - "..getPlayerName(thePlayer).." - "..myFish.."")
		else
			sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Slot Kafi Dar Inventory Nadarid!",thePlayer)
		end
        if pObject1 and isElement(pObject1) then destroyElement(pObject1) ; pObject1 = nil end

    end
    if Shift == true then 
        setTimer(function()
            pObject1 = createObject( 1271, -179.533203125 ,-807.7978515625 ,-2.8237457275391 )
            Shift = false 
        end, 40000, 1)
    end
end
addEvent("Give1", true)
addEventHandler("Give1", root, Give1F)

function Give2F(thePlayer)
    if Shift2 == false then
		local RandomItem = math.random(39,49)
		local FreeSlot = GetPlayerFreeSlot(thePlayer,1)
		local itemslot,meghdar = GetPlayerItemSlot(thePlayer,1)
		if FreeSlot >= 1 then
			GivePlayerItem(thePlayer,RandomItem,1,FreeSlot)
			--sendPlayerMessage("#00FF00[Ghavasi]:#FFFFFF Shoma Ba Movafaghiat Yek #00ff00"..ItemsTable[myFish][1].."#FFFFFF Seyd Kardid!", thePlayer, 255, 255, 255, true)
			
			if RandomItem == 39 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((DVD)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 40 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe Gold)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 41 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shamshir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 42 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Einak)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RnadomItem == 43 then
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Spray)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 44 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Khodkar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 45 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Dampai)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 46 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((ShisheShir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 47 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Pich)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 48 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Achar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			elseif RandomItem == 49 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe)) #FFDD00Ahan Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			
			end
			--outputServerLog("#Fishing - "..getPlayerName(thePlayer).." - "..myFish.."")
		else
			sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Slot Kafi Dar Inventory Nadarid!",thePlayer)
		end
        if pObject2 and isElement(pObject2) then destroyElement(pObject2) ; pObject2 = nil end
        Shift2 = true
    end
    if Shift2 == true then 
        setTimer(function()
            pObject2 = createObject( 1271, -183.7275390625 ,-800.9482421875 ,-2.6481628417969 )
            Shift2 = false
        end, 40000, 1)
    end
end
addEvent("Give2", true)
addEventHandler("Give2", root, Give2F)

function Give3F(thePlayer)
    if Shift3 == false then
		local RandomItem = math.random(39,49)
		local FreeSlot = GetPlayerFreeSlot(thePlayer,1)
		local itemslot,meghdar = GetPlayerItemSlot(thePlayer,1)
		if FreeSlot >= 1 then
			GivePlayerItem(thePlayer,RandomItem,1,FreeSlot)
			--sendPlayerMessage("#00FF00[Ghavasi]:#FFFFFF Shoma Ba Movafaghiat Yek #00ff00"..ItemsTable[myFish][1].."#FFFFFF Seyd Kardid!", thePlayer, 255, 255, 255, true)
			
			if RandomItem == 39 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((DVD)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 40 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe Gold)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 41 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shamshir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 42 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Einak)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RnadomItem == 43 then
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Spray)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 44 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Khodkar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 45 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Dampai)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 46 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((ShisheShir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 47 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Pich)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 48 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Achar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			elseif RandomItem == 49 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe)) #FFDD00Ahan Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			
			end
			--outputServerLog("#Fishing - "..getPlayerName(thePlayer).." - "..myFish.."")
		else
			sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Slot Kafi Dar Inventory Nadarid!",thePlayer)
		end
        destroyElement(pObject3)
        Shift3 = true
    end
    if Shift3 == true then 
        setTimer(function()
            pObject3 = createObject( 1271, -214.744140625 ,-777.900390625 ,-2.9642696380615 )
            Shift3 = false 
        end, 40000, 1)
    end
end
addEvent("Give3", true)
addEventHandler("Give3", root, Give3F)

function Give4F(thePlayer)
    if Shift4 == false then
		local RandomItem = math.random(39,49)
		local FreeSlot = GetPlayerFreeSlot(thePlayer,1)
		local itemslot,meghdar = GetPlayerItemSlot(thePlayer,1)
		if FreeSlot >= 1 then
			GivePlayerItem(thePlayer,RandomItem,1,FreeSlot)
			--sendPlayerMessage("#00FF00[Ghavasi]:#FFFFFF Shoma Ba Movafaghiat Yek #00ff00"..ItemsTable[myFish][1].."#FFFFFF Seyd Kardid!", thePlayer, 255, 255, 255, true)
			
			if RandomItem == 39 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((DVD)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 40 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe Gold)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 41 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shamshir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 42 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Einak)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RnadomItem == 43 then
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Spray)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 44 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Khodkar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 45 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Dampai)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 46 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((ShisheShir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 47 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Pich)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 48 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Achar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			elseif RandomItem == 49 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe)) #FFDD00Ahan Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			
			end
			--outputServerLog("#Fishing - "..getPlayerName(thePlayer).." - "..myFish.."")
		else
			sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Slot Kafi Dar Inventory Nadarid!",thePlayer)
		end
        destroyElement(pObject4)
        Shift4 = true
    end
    if Shift4 == true then 
        setTimer(function()
            pObject4 = createObject( 1271, -206.537109375 ,-785.140625 ,-2.100399017334 )
            Shift4 = false
        end, 40000, 1)
    end
end
addEvent("Give4", true)
addEventHandler("Give4", root, Give4F)
------------------------------

function Give5F(thePlayer)
    if Shift5 == false then
		local RandomItem = math.random(39,49)
		local FreeSlot = GetPlayerFreeSlot(thePlayer,1)
		local itemslot,meghdar = GetPlayerItemSlot(thePlayer,1)
		if FreeSlot >= 1 then
			GivePlayerItem(thePlayer,RandomItem,1,FreeSlot)
			--sendPlayerMessage("#00FF00[Ghavasi]:#FFFFFF Shoma Ba Movafaghiat Yek #00ff00"..ItemsTable[myFish][1].."#FFFFFF Seyd Kardid!", thePlayer, 255, 255, 255, true)
			
			if RandomItem == 39 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((DVD)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 40 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe Gold)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 41 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shamshir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 42 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Einak)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RnadomItem == 43 then
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Spray)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 44 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Khodkar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 45 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Dampai)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 46 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((ShisheShir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 47 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Pich)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 48 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Achar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			elseif RandomItem == 49 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe)) #FFDD00Ahan Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			
			end
			--outputServerLog("#Fishing - "..getPlayerName(thePlayer).." - "..myFish.."")
		else
			sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Slot Kafi Dar Inventory Nadarid!",thePlayer)
		end
        destroyElement(pObject5)
        Shift5 = true
    end
    if Shift5 == true then 
        setTimer(function()
            pObject5 = createObject( 1271, -198.041015625 ,-789.7275390625 ,-2.0292358398438 )
            Shift5 = false 
        end, 40000, 1)
    end
end
addEvent("Give5", true)
addEventHandler("Give5", root, Give5F)

function Give6F(thePlayer)
    if Shift6 == false then
		local RandomItem = math.random(39,49)
		local FreeSlot = GetPlayerFreeSlot(thePlayer,1)
		local itemslot,meghdar = GetPlayerItemSlot(thePlayer,1)
		if FreeSlot >= 1 then
			GivePlayerItem(thePlayer,RandomItem,1,FreeSlot)
			--sendPlayerMessage("#00FF00[Ghavasi]:#FFFFFF Shoma Ba Movafaghiat Yek #00ff00"..ItemsTable[myFish][1].."#FFFFFF Seyd Kardid!", thePlayer, 255, 255, 255, true)
			
			if RandomItem == 39 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((DVD)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 40 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe Gold)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 41 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shamshir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 42 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Einak)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RnadomItem == 43 then
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Spray)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 44 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Khodkar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 45 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Dampai)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 46 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((ShisheShir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 47 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Pich)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 48 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Achar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			elseif RandomItem == 49 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe)) #FFDD00Ahan Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			
			end
			--outputServerLog("#Fishing - "..getPlayerName(thePlayer).." - "..myFish.."")
		else
			sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Slot Kafi Dar Inventory Nadarid!",thePlayer)
		end
        destroyElement(pObject6)
        Shift6 = true
    end
    if Shift6 == true then 
        setTimer(function()
            pObject6 = createObject( 1271, -186.8583984375 ,-795.9189453125 ,-3.5907135009766 )
            Shift2 = false
        end, 40000, 1)
    end
end
addEvent("Give6", true)
addEventHandler("Give6", root, Give6F)

function Give7F(thePlayer)
    if Shift7 == false then
		local RandomItem = math.random(39,49)
		local FreeSlot = GetPlayerFreeSlot(thePlayer,1)
		local itemslot,meghdar = GetPlayerItemSlot(thePlayer,1)
		if FreeSlot >= 1 then
			GivePlayerItem(thePlayer,RandomItem,1,FreeSlot)
			--sendPlayerMessage("#00FF00[Ghavasi]:#FFFFFF Shoma Ba Movafaghiat Yek #00ff00"..ItemsTable[myFish][1].."#FFFFFF Seyd Kardid!", thePlayer, 255, 255, 255, true)
			
			if RandomItem == 39 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((DVD)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 40 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe Gold)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 41 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shamshir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 42 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Einak)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RnadomItem == 43 then
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Spray)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 44 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Khodkar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 45 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Dampai)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 46 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((ShisheShir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 47 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Pich)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 48 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Achar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			elseif RandomItem == 49 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe)) #FFDD00Ahan Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			
			end
			--outputServerLog("#Fishing - "..getPlayerName(thePlayer).." - "..myFish.."")
		else
			sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Slot Kafi Dar Inventory Nadarid!",thePlayer)
		end
        destroyElement(pObject7)
        Shift7 = true
    end
    if Shift7 == true then 
        setTimer(function()
            pObject7 = createObject( 1271, -179.3369140625 ,-790.24609375 ,-9.5204238891602 )
            Shift7 = false 
        end, 40000, 1)
    end
end
addEvent("Give7", true)
addEventHandler("Give7", root, Give7F)

function Give8F(thePlayer)
    if Shift8 == false then
		local RandomItem = math.random(39,49)
		local FreeSlot = GetPlayerFreeSlot(thePlayer,1)
		local itemslot,meghdar = GetPlayerItemSlot(thePlayer,1)
		if FreeSlot >= 1 then
			GivePlayerItem(thePlayer,RandomItem,1,FreeSlot)
			--sendPlayerMessage("#00FF00[Ghavasi]:#FFFFFF Shoma Ba Movafaghiat Yek #00ff00"..ItemsTable[myFish][1].."#FFFFFF Seyd Kardid!", thePlayer, 255, 255, 255, true)
			
			if RandomItem == 39 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((DVD)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 40 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe Gold)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 41 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shamshir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 42 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Einak)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RnadomItem == 43 then
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Spray)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 44 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Khodkar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 45 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Dampai)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 46 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((ShisheShir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 47 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Pich)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 48 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Achar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			elseif RandomItem == 49 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe)) #FFDD00Ahan Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			
			end
			--outputServerLog("#Fishing - "..getPlayerName(thePlayer).." - "..myFish.."")
		else
			sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Slot Kafi Dar Inventory Nadarid!",thePlayer)
		end
        destroyElement(pObject8)
        Shift8 = true
    end
    if Shift8 == true then 
        setTimer(function()
            pObject8 = createObject( 1271, -182.837890625 ,-776.416015625 ,-12.836738586426 )
            Shift8 = false
        end, 40000, 1)
    end
end
addEvent("Give8", true)
addEventHandler("Give8", root, Give8F)

---------------------------

function Give9F(thePlayer)
    if Shift9 == false then
		local RandomItem = math.random(39,49)
		local FreeSlot = GetPlayerFreeSlot(thePlayer,1)
		local itemslot,meghdar = GetPlayerItemSlot(thePlayer,1)
		if FreeSlot >= 1 then
			GivePlayerItem(thePlayer,RandomItem,1,FreeSlot)
			--sendPlayerMessage("#00FF00[Ghavasi]:#FFFFFF Shoma Ba Movafaghiat Yek #00ff00"..ItemsTable[myFish][1].."#FFFFFF Seyd Kardid!", thePlayer, 255, 255, 255, true)
			
			if RandomItem == 39 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((DVD)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 40 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe Gold)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 41 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shamshir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 42 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Einak)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RnadomItem == 43 then
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Spray)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 44 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Khodkar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 45 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Dampai)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 46 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((ShisheShir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 47 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Pich)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 48 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Achar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			elseif RandomItem == 49 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe)) #FFDD00Ahan Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			
			end
			--outputServerLog("#Fishing - "..getPlayerName(thePlayer).." - "..myFish.."")
		else
			sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Slot Kafi Dar Inventory Nadarid!",thePlayer)
		end
        destroyElement(pObject9)
        Shift9 = true
    end
    if Shift9 == true then 
        setTimer(function()
            pObject9 = createObject( 1271, -189.7490234375 ,-766.876953125 ,-12.786731719971 )
            Shift9 = false 
        end, 40000, 1)
    end
end
addEvent("Give9", true)
addEventHandler("Give9", root, Give9F)

function Give10F(thePlayer)
    if Shift10 == false then
		local RandomItem = math.random(39,49)
		local FreeSlot = GetPlayerFreeSlot(thePlayer,1)
		local itemslot,meghdar = GetPlayerItemSlot(thePlayer,1)
		if FreeSlot >= 1 then
			GivePlayerItem(thePlayer,RandomItem,1,FreeSlot)
			--sendPlayerMessage("#00FF00[Ghavasi]:#FFFFFF Shoma Ba Movafaghiat Yek #00ff00"..ItemsTable[myFish][1].."#FFFFFF Seyd Kardid!", thePlayer, 255, 255, 255, true)
			
			if RandomItem == 39 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((DVD)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 40 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe Gold)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 41 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shamshir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 42 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Einak)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RnadomItem == 43 then
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Spray)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 44 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Khodkar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 45 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Dampai)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 46 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((ShisheShir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 47 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Pich)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 48 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Achar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			elseif RandomItem == 49 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe)) #FFDD00Ahan Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			
			end
			--outputServerLog("#Fishing - "..getPlayerName(thePlayer).." - "..myFish.."")
		else
			sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Slot Kafi Dar Inventory Nadarid!",thePlayer)
		end
        destroyElement(pObject10)
        Shift10 = true
    end
    if Shift10 == true then 
        setTimer(function()
            pObject10 = createObject( 1271, -202.5068359375 ,-750.900390625 ,-12.437637329102 )
            Shift10 = false
        end, 40000, 1)
    end
end
addEvent("Give10", true)
addEventHandler("Give10", root, Give10F)

function Give11F(thePlayer)
    if Shift11 == false then
		local RandomItem = math.random(39,49)
		local FreeSlot = GetPlayerFreeSlot(thePlayer,1)
		local itemslot,meghdar = GetPlayerItemSlot(thePlayer,1)
		if FreeSlot >= 1 then
			GivePlayerItem(thePlayer,RandomItem,1,FreeSlot)
			--sendPlayerMessage("#00FF00[Ghavasi]:#FFFFFF Shoma Ba Movafaghiat Yek #00ff00"..ItemsTable[myFish][1].."#FFFFFF Seyd Kardid!", thePlayer, 255, 255, 255, true)
			
			if RandomItem == 39 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((DVD)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 40 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe Gold)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 41 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shamshir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 42 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Einak)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RnadomItem == 43 then
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Spray)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 44 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Khodkar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 45 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Dampai)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 46 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((ShisheShir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 47 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Pich)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 48 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Achar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			elseif RandomItem == 49 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe)) #FFDD00Ahan Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			
			end
			--outputServerLog("#Fishing - "..getPlayerName(thePlayer).." - "..myFish.."")
		else
			sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Slot Kafi Dar Inventory Nadarid!",thePlayer)
		end
        destroyElement(pObject11)
        Shift11 = true
    end
    if Shift11 == true then 
        setTimer(function()
            pObject11 = createObject( 1271, -210.4140625 ,-738.513671875 ,-11.194400787354 )
            Shift11 = false 
        end, 40000, 1)
    end
end
addEvent("Give11", true)
addEventHandler("Give11", root, Give11F)

function Give12F(thePlayer)
    if Shift12 == false then
		local RandomItem = math.random(39,49)
		local FreeSlot = GetPlayerFreeSlot(thePlayer,1)
		local itemslot,meghdar = GetPlayerItemSlot(thePlayer,1)
		if FreeSlot >= 1 then
			GivePlayerItem(thePlayer,RandomItem,1,FreeSlot)
			--sendPlayerMessage("#00FF00[Ghavasi]:#FFFFFF Shoma Ba Movafaghiat Yek #00ff00"..ItemsTable[myFish][1].."#FFFFFF Seyd Kardid!", thePlayer, 255, 255, 255, true)
			
			if RandomItem == 39 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((DVD)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 40 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe Gold)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 41 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shamshir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 42 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Einak)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RnadomItem == 43 then
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Spray)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 44 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Khodkar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 45 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Dampai)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 46 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((ShisheShir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 47 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Pich)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 48 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Achar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			elseif RandomItem == 49 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe)) #FFDD00Ahan Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			
			end
			--outputServerLog("#Fishing - "..getPlayerName(thePlayer).." - "..myFish.."")
		else
			sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Slot Kafi Dar Inventory Nadarid!",thePlayer)
		end
        if pObject2 and isElement(pObject2) then destroyElement(pObject2) ; pObject2 = nil end
        Shift12 = true
    end
    if Shift12 == true then 
        setTimer(function()
            pObject12 = createObject( 1271, -213.2509765625 ,-719.74609375 ,-13.340503692627 )
            Shift12 = false
        end, 40000, 1)
    end
end
addEvent("Give12", true)
addEventHandler("Give12", root, Give12F)

--------------------------

function Give13F(thePlayer)
    if Shift13 == false then
		local RandomItem = math.random(39,49)
		local FreeSlot = GetPlayerFreeSlot(thePlayer,1)
		local itemslot,meghdar = GetPlayerItemSlot(thePlayer,1)
		if FreeSlot >= 1 then
			GivePlayerItem(thePlayer,RandomItem,1,FreeSlot)
			--sendPlayerMessage("#00FF00[Ghavasi]:#FFFFFF Shoma Ba Movafaghiat Yek #00ff00"..ItemsTable[myFish][1].."#FFFFFF Seyd Kardid!", thePlayer, 255, 255, 255, true)
			
			if RandomItem == 39 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((DVD)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 40 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe Gold)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 41 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shamshir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 42 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Einak)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RnadomItem == 43 then
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Spray)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 44 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Khodkar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 45 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Dampai)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 46 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((ShisheShir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 47 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Pich)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 48 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Achar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			elseif RandomItem == 49 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe)) #FFDD00Ahan Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			
			end
			--outputServerLog("#Fishing - "..getPlayerName(thePlayer).." - "..myFish.."")
		else
			sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Slot Kafi Dar Inventory Nadarid!",thePlayer)
		end
        destroyElement(pObject13)
        Shift13 = true
    end
    if Shift13 == true then 
        setTimer(function()
            pObject13 = createObject( 1271, -229.232421875 ,-718.5400390625 ,-11.976440429688 )
            Shift13 = false 
        end, 40000, 1)
    end
end
addEvent("Give13", true)
addEventHandler("Give13", root, Give13F)

function Give14F(thePlayer)
    if Shift14 == false then
		local RandomItem = math.random(39,49)
		local FreeSlot = GetPlayerFreeSlot(thePlayer,1)
		local itemslot,meghdar = GetPlayerItemSlot(thePlayer,1)
		if FreeSlot >= 1 then
			GivePlayerItem(thePlayer,RandomItem,1,FreeSlot)
			--sendPlayerMessage("#00FF00[Ghavasi]:#FFFFFF Shoma Ba Movafaghiat Yek #00ff00"..ItemsTable[myFish][1].."#FFFFFF Seyd Kardid!", thePlayer, 255, 255, 255, true)
			
			if RandomItem == 39 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((DVD)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 40 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe Gold)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 41 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shamshir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 42 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Einak)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RnadomItem == 43 then
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Spray)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 44 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Khodkar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 45 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Dampai)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 46 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((ShisheShir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 47 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Pich)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 48 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Achar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			elseif RandomItem == 49 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe)) #FFDD00Ahan Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			
			end
			--outputServerLog("#Fishing - "..getPlayerName(thePlayer).." - "..myFish.."")
		else
			sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Slot Kafi Dar Inventory Nadarid!",thePlayer)
		end
        destroyElement(pObject14)
        Shift14 = true
    end
    if Shift14 == true then 
        setTimer(function()
            pObject14 = createObject( 1271, -253.083984375 ,-721.3681640625 ,-8.6816158294678 )
            Shift14 = false
        end, 40000, 1)
    end
end
addEvent("Give14", true)
addEventHandler("Give14", root, Give14F)

function Give15F(thePlayer)
    if Shift15 == false then
		local RandomItem = math.random(39,49)
		local FreeSlot = GetPlayerFreeSlot(thePlayer,1)
		local itemslot,meghdar = GetPlayerItemSlot(thePlayer,1)
		if FreeSlot >= 1 then
			GivePlayerItem(thePlayer,RandomItem,1,FreeSlot)
			--sendPlayerMessage("#00FF00[Ghavasi]:#FFFFFF Shoma Ba Movafaghiat Yek #00ff00"..ItemsTable[myFish][1].."#FFFFFF Seyd Kardid!", thePlayer, 255, 255, 255, true)
			
			if RandomItem == 39 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((DVD)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 40 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe Gold)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 41 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shamshir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 42 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Einak)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RnadomItem == 43 then
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Spray)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 44 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Khodkar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 45 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Dampai)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 46 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((ShisheShir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 47 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Pich)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 48 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Achar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			elseif RandomItem == 49 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe)) #FFDD00Ahan Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			
			end
			--outputServerLog("#Fishing - "..getPlayerName(thePlayer).." - "..myFish.."")
		else
			sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Slot Kafi Dar Inventory Nadarid!",thePlayer)
		end
        destroyElement(pObject15)
        Shift15 = true
    end
    if Shift15 == true then 
        setTimer(function()
            pObject15 = createObject( 1271, -271.9716796875 ,-739.0419921875 ,-11.562982559204 )
            Shift15 = false 
        end, 40000, 1)
    end
end
addEvent("Give15", true)
addEventHandler("Give15", root, Give15F)

function Give16F(thePlayer)
    if Shift16 == false then
		local RandomItem = math.random(39,49)
		local FreeSlot = GetPlayerFreeSlot(thePlayer,1)
		local itemslot,meghdar = GetPlayerItemSlot(thePlayer,1)
		if FreeSlot >= 1 then
			GivePlayerItem(thePlayer,RandomItem,1,FreeSlot)
			--sendPlayerMessage("#00FF00[Ghavasi]:#FFFFFF Shoma Ba Movafaghiat Yek #00ff00"..ItemsTable[myFish][1].."#FFFFFF Seyd Kardid!", thePlayer, 255, 255, 255, true)
			
			if RandomItem == 39 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((DVD)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 40 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe Gold)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 41 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shamshir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 42 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Einak)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RnadomItem == 43 then
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Spray)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 44 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Khodkar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 45 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Dampai)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 46 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((ShisheShir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 47 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Pich)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 48 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Achar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			elseif RandomItem == 49 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe)) #FFDD00Ahan Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			
			end
			--outputServerLog("#Fishing - "..getPlayerName(thePlayer).." - "..myFish.."")
		else
			sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Slot Kafi Dar Inventory Nadarid!",thePlayer)
		end
        destroyElement(pObject16)
        Shift16 = true
    end
    if Shift16 == true then 
        setTimer(function()
            pObject16 = createObject( 1271, -143.615234375 ,-800.111328125 ,-9.5020771026611 )
            Shift16 = false
        end, 40000, 1)
    end
end
addEvent("Give16", true)
addEventHandler("Give16", root, Give16F)

----------------------------------

function Give17F(thePlayer)
    if Shift17 == false then
		local RandomItem = math.random(39,49)
		local FreeSlot = GetPlayerFreeSlot(thePlayer,1)
		local itemslot,meghdar = GetPlayerItemSlot(thePlayer,1)
		if FreeSlot >= 1 then
			GivePlayerItem(thePlayer,RandomItem,1,FreeSlot)
			--sendPlayerMessage("#00FF00[Ghavasi]:#FFFFFF Shoma Ba Movafaghiat Yek #00ff00"..ItemsTable[myFish][1].."#FFFFFF Seyd Kardid!", thePlayer, 255, 255, 255, true)
			
			if RandomItem == 39 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((DVD)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 40 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe Gold)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 41 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shamshir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 42 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Einak)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RnadomItem == 43 then
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Spray)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 44 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Khodkar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 45 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Dampai)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 46 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((ShisheShir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 47 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Pich)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 48 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Achar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			elseif RandomItem == 49 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe)) #FFDD00Ahan Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			
			end
			--outputServerLog("#Fishing - "..getPlayerName(thePlayer).." - "..myFish.."")
		else
			sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Slot Kafi Dar Inventory Nadarid!",thePlayer)
		end
        destroyElement(pObject17)
        Shift17 = true
    end
    if Shift17 == true then 
        setTimer(function()
            pObject17 = createObject( 1271, -135.8740234375 ,-789.83203125 ,-7.5873403549194 )
            Shift17 = false 
        end, 40000, 1)
    end
end
addEvent("Give17", true)
addEventHandler("Give17", root, Give17F)

function Give18F(thePlayer)
    if Shift18 == false then
		local RandomItem = math.random(39,49)
		local FreeSlot = GetPlayerFreeSlot(thePlayer,1)
		local itemslot,meghdar = GetPlayerItemSlot(thePlayer,1)
		if FreeSlot >= 1 then
			GivePlayerItem(thePlayer,RandomItem,1,FreeSlot)
			--sendPlayerMessage("#00FF00[Ghavasi]:#FFFFFF Shoma Ba Movafaghiat Yek #00ff00"..ItemsTable[myFish][1].."#FFFFFF Seyd Kardid!", thePlayer, 255, 255, 255, true)
			
			if RandomItem == 39 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((DVD)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 40 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe Gold)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 41 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shamshir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 42 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Einak)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RnadomItem == 43 then
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Spray)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 44 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Khodkar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 45 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Dampai)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 46 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((ShisheShir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 47 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Pich)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 48 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Achar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			elseif RandomItem == 49 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe)) #FFDD00Ahan Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			
			end
			--outputServerLog("#Fishing - "..getPlayerName(thePlayer).." - "..myFish.."")
		else
			sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Slot Kafi Dar Inventory Nadarid!",thePlayer)
		end
        destroyElement(pObject18)
        Shift18 = true
    end
    if Shift18 == true then 
        setTimer(function()
            pObject18 = createObject( 1271, -135.9599609375 ,-782.8369140625 ,-10.923352241516 )
            Shift18 = false
        end, 40000, 1)
    end
end
addEvent("Give18", true)
addEventHandler("Give18", root, Give18F)

function Give19F(thePlayer)
    if Shift == false then
		local RandomItem = math.random(39,49)
		local FreeSlot = GetPlayerFreeSlot(thePlayer,1)
		local itemslot,meghdar = GetPlayerItemSlot(thePlayer,1)
		if FreeSlot >= 1 then
			GivePlayerItem(thePlayer,RandomItem,1,FreeSlot)
			--sendPlayerMessage("#00FF00[Ghavasi]:#FFFFFF Shoma Ba Movafaghiat Yek #00ff00"..ItemsTable[myFish][1].."#FFFFFF Seyd Kardid!", thePlayer, 255, 255, 255, true)
			
			if RandomItem == 39 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((DVD)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 40 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe Gold)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 41 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shamshir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 42 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Einak)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RnadomItem == 43 then
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Spray)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 44 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Khodkar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 45 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Dampai)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 46 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((ShisheShir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 47 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Pich)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 48 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Achar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			elseif RandomItem == 49 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe)) #FFDD00Ahan Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			
			end
			--outputServerLog("#Fishing - "..getPlayerName(thePlayer).." - "..myFish.."")
		else
			sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Slot Kafi Dar Inventory Nadarid!",thePlayer)
		end
        destroyElement(pObject19)
        Shift19 = true
    end
    if Shift19 == true then 
        setTimer(function()
            pObject19 = createObject( 1271, -132.224609375 ,-774.44140625 ,-11.554767608643 )
            Shift19 = false 
        end, 40000, 1)
    end
end
addEvent("Give19", true)
addEventHandler("Give19", root, Give19F)

function Give20F(thePlayer)
    if Shift20 == false then
		local RandomItem = math.random(39,49)
		local FreeSlot = GetPlayerFreeSlot(thePlayer,1)
		local itemslot,meghdar = GetPlayerItemSlot(thePlayer,1)
		if FreeSlot >= 1 then
			GivePlayerItem(thePlayer,RandomItem,1,FreeSlot)
			--sendPlayerMessage("#00FF00[Ghavasi]:#FFFFFF Shoma Ba Movafaghiat Yek #00ff00"..ItemsTable[myFish][1].."#FFFFFF Seyd Kardid!", thePlayer, 255, 255, 255, true)
			
			if RandomItem == 39 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((DVD)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 40 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe Gold)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 41 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shamshir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 42 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Einak)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RnadomItem == 43 then
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Spray)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 44 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Khodkar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 45 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Dampai)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 46 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((ShisheShir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 47 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Pich)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 48 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Achar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			elseif RandomItem == 49 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe)) #FFDD00Ahan Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			
			end
			--outputServerLog("#Fishing - "..getPlayerName(thePlayer).." - "..myFish.."")
		else
			sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Slot Kafi Dar Inventory Nadarid!",thePlayer)
		end
        if pObject20 and isElement(pObject20) then destroyElement(pObject20) ; pObject20 = nil end
        Shift20 = true
    end
    if Shift20 == true then 
        setTimer(function()
            pObject20 = createObject( 1271, -124.9365234375 ,-771.4306640625 ,-5.3756351470947 )
            Shift20 = false
        end, 40000, 1)
    end
end
addEvent("Give20", true)
addEventHandler("Give20", root, Give20F)

----------------------------------------

function Give21F(thePlayer)
    if Shift21 == false then
		local RandomItem = math.random(39,49)
		local FreeSlot = GetPlayerFreeSlot(thePlayer,1)
		local itemslot,meghdar = GetPlayerItemSlot(thePlayer,1)
		if FreeSlot >= 1 then
			GivePlayerItem(thePlayer,RandomItem,1,FreeSlot)
			--sendPlayerMessage("#00FF00[Ghavasi]:#FFFFFF Shoma Ba Movafaghiat Yek #00ff00"..ItemsTable[myFish][1].."#FFFFFF Seyd Kardid!", thePlayer, 255, 255, 255, true)
			
			if RandomItem == 39 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((DVD)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 40 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe Gold)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 41 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shamshir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 42 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Einak)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RnadomItem == 43 then
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Spray)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 44 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Khodkar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 45 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Dampai)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 46 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((ShisheShir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 47 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Pich)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 48 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Achar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			elseif RandomItem == 49 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe)) #FFDD00Ahan Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			
			end
			--outputServerLog("#Fishing - "..getPlayerName(thePlayer).." - "..myFish.."")
		else
			sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Slot Kafi Dar Inventory Nadarid!",thePlayer)
		end
        if pObject21 and isElement(pObject21) then destroyElement(pObject21) ; pObject21 = nil end
        Shift21 = true
    end
    if Shift21 == true then 
        setTimer(function()
            pObject21 = createObject( 1271, -117.515625 ,-764.060546875 ,-3.339150428772 )
            Shift21 = false 
        end, 40000, 1)
    end
end
addEvent("Give21", true)
addEventHandler("Give21", root, Give21F)

function Give22F(thePlayer)
    if Shift22 == false then
		local RandomItem = math.random(39,49)
		local FreeSlot = GetPlayerFreeSlot(thePlayer,1)
		local itemslot,meghdar = GetPlayerItemSlot(thePlayer,1)
		if FreeSlot >= 1 then
			GivePlayerItem(thePlayer,RandomItem,1,FreeSlot)
			--sendPlayerMessage("#00FF00[Ghavasi]:#FFFFFF Shoma Ba Movafaghiat Yek #00ff00"..ItemsTable[myFish][1].."#FFFFFF Seyd Kardid!", thePlayer, 255, 255, 255, true)
			
			if RandomItem == 39 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((DVD)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 40 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe Gold)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 41 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shamshir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 42 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Einak)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RnadomItem == 43 then
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Spray)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 44 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Khodkar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 45 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Dampai)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 46 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((ShisheShir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 47 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Pich)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 48 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Achar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			elseif RandomItem == 49 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe)) #FFDD00Ahan Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			
			end
			--outputServerLog("#Fishing - "..getPlayerName(thePlayer).." - "..myFish.."")
		else
			sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Slot Kafi Dar Inventory Nadarid!",thePlayer)
		end
        if pObject22 and isElement(pObject22) then destroyElement(pObject22) ; pObject22 = nil end
        Shift22 = true
    end
    if Shift22 == true then 
        setTimer(function()
            pObject22 = createObject( 1271, -119.8603515625 ,-748.310546875 ,-7.550329208374 )
            Shift22 = false
        end, 40000, 1)
    end
end
addEvent("Give22", true)
addEventHandler("Give22", root, Give2F)

function Give23F(thePlayer)
    if Shift23 == false then
		local RandomItem = math.random(39,49)
		local FreeSlot = GetPlayerFreeSlot(thePlayer,1)
		local itemslot,meghdar = GetPlayerItemSlot(thePlayer,1)
		if FreeSlot >= 1 then
			GivePlayerItem(thePlayer,RandomItem,1,FreeSlot)
			--sendPlayerMessage("#00FF00[Ghavasi]:#FFFFFF Shoma Ba Movafaghiat Yek #00ff00"..ItemsTable[myFish][1].."#FFFFFF Seyd Kardid!", thePlayer, 255, 255, 255, true)
			
			if RandomItem == 39 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((DVD)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 40 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe Gold)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 41 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shamshir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 42 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Einak)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RnadomItem == 43 then
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Spray)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 44 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Khodkar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 45 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Dampai)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 46 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((ShisheShir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 47 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Pich)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 48 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Achar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			elseif RandomItem == 49 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe)) #FFDD00Ahan Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			
			end
			--outputServerLog("#Fishing - "..getPlayerName(thePlayer).." - "..myFish.."")
		else
			sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Slot Kafi Dar Inventory Nadarid!",thePlayer)
		end
        if pObject23 and isElement(pObject23) then destroyElement(pObject23) ; pObject23 = nil end
        Shift23 = true
    end
    if Shift23 == true then 
        setTimer(function()
            pObject23 = createObject( 1271, -116.81640625 ,-734.3310546875 ,-8.8893985748291 )
            Shift23 = false 
        end, 40000, 1)
    end
end
addEvent("Give23", true)
addEventHandler("Give23", root, Give23F)

function Give24F(thePlayer)
    if Shift24 == false then
		local RandomItem = math.random(39,49)
		local FreeSlot = GetPlayerFreeSlot(thePlayer,1)
		local itemslot,meghdar = GetPlayerItemSlot(thePlayer,1)
		if FreeSlot >= 1 then
			GivePlayerItem(thePlayer,RandomItem,1,FreeSlot)
			--sendPlayerMessage("#00FF00[Ghavasi]:#FFFFFF Shoma Ba Movafaghiat Yek #00ff00"..ItemsTable[myFish][1].."#FFFFFF Seyd Kardid!", thePlayer, 255, 255, 255, true)
			
			if RandomItem == 39 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((DVD)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 40 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe Gold)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 41 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shamshir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 42 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Einak)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RnadomItem == 43 then
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Spray)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 44 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Khodkar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 45 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Dampai)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 46 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((ShisheShir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 47 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Pich)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 48 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Achar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			elseif RandomItem == 49 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe)) #FFDD00Ahan Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			
			end
			--outputServerLog("#Fishing - "..getPlayerName(thePlayer).." - "..myFish.."")
		else
			sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Slot Kafi Dar Inventory Nadarid!",thePlayer)
		end
        if pObject24 and isElement(pObject24) then destroyElement(pObject24) ; pObject24 = nil end
        Shift24 = true
    end
    if Shift24 == true then 
        setTimer(function()
            pObject24 = createObject( 1271, -105.6201171875 ,-729.953125 ,-3.9721412658691 )
            Shift24 = false
        end, 40000, 1)
    end
end
addEvent("Give24", true)
addEventHandler("Give24", root, Give24F)

------------------------------------------

function Give25F(thePlayer)
    if Shift25 == false then
		local RandomItem = math.random(39,49)
		local FreeSlot = GetPlayerFreeSlot(thePlayer,1)
		local itemslot,meghdar = GetPlayerItemSlot(thePlayer,1)
		if FreeSlot >= 1 then
			GivePlayerItem(thePlayer,RandomItem,1,FreeSlot)
			--sendPlayerMessage("#00FF00[Ghavasi]:#FFFFFF Shoma Ba Movafaghiat Yek #00ff00"..ItemsTable[myFish][1].."#FFFFFF Seyd Kardid!", thePlayer, 255, 255, 255, true)
			
			if RandomItem == 39 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((DVD)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 40 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe Gold)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 41 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shamshir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 42 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Einak)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RnadomItem == 43 then
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Spray)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 44 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Khodkar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 45 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Dampai)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 46 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((ShisheShir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 47 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Pich)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 48 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Achar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			elseif RandomItem == 49 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe)) #FFDD00Ahan Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			
			end
			--outputServerLog("#Fishing - "..getPlayerName(thePlayer).." - "..myFish.."")
		else
			sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Slot Kafi Dar Inventory Nadarid!",thePlayer)
		end
        if pObject25 and isElement(pObject25) then destroyElement(pObject25) ; pObject25 = nil end
        Shift25 = true
    end
    if Shift25 == true then 
        setTimer(function()
            pObject25 = createObject( 1271, -106.97265625 ,-718.498046875 ,-7.1271343231201 )
            Shift25 = false 
        end, 40000, 1)
    end
end
addEvent("Give25", true)
addEventHandler("Give25", root, Give25F)

function Give26F(thePlayer)
    if Shift26 == false then
		local RandomItem = math.random(39,49)
		local FreeSlot = GetPlayerFreeSlot(thePlayer,1)
		local itemslot,meghdar = GetPlayerItemSlot(thePlayer,1)
		if FreeSlot >= 1 then
			GivePlayerItem(thePlayer,RandomItem,1,FreeSlot)
			--sendPlayerMessage("#00FF00[Ghavasi]:#FFFFFF Shoma Ba Movafaghiat Yek #00ff00"..ItemsTable[myFish][1].."#FFFFFF Seyd Kardid!", thePlayer, 255, 255, 255, true)
			
			if RandomItem == 39 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((DVD)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 40 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe Gold)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 41 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shamshir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 42 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Einak)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RnadomItem == 43 then
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Spray)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 44 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Khodkar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 45 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Dampai)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 46 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((ShisheShir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 47 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Pich)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 48 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Achar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			elseif RandomItem == 49 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe)) #FFDD00Ahan Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			
			end
			--outputServerLog("#Fishing - "..getPlayerName(thePlayer).." - "..myFish.."")
		else
			sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Slot Kafi Dar Inventory Nadarid!",thePlayer)
		end
        if pObject26 and isElement(pObject26) then destroyElement(pObject26) ; pObject26 = nil end
        Shift26 = true
    end
    if Shift26 == true then 
        setTimer(function()
            pObject26 = createObject( 1271, -101.6669921875 ,-714.7138671875 ,-5.2045564651489 )
            Shift26 = false
        end, 40000, 1)
    end
end
addEvent("Give26", true)
addEventHandler("Give26", root, Give26F)

function Give27F(thePlayer)
    if Shift27 == false then
		local RandomItem = math.random(39,49)
		local FreeSlot = GetPlayerFreeSlot(thePlayer,1)
		local itemslot,meghdar = GetPlayerItemSlot(thePlayer,1)
		if FreeSlot >= 1 then
			GivePlayerItem(thePlayer,RandomItem,1,FreeSlot)
			--sendPlayerMessage("#00FF00[Ghavasi]:#FFFFFF Shoma Ba Movafaghiat Yek #00ff00"..ItemsTable[myFish][1].."#FFFFFF Seyd Kardid!", thePlayer, 255, 255, 255, true)
			
			if RandomItem == 39 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((DVD)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 40 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe Gold)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 41 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shamshir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 42 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Einak)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RnadomItem == 43 then
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Spray)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 44 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Khodkar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 45 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Dampai)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 46 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((ShisheShir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 47 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Pich)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 48 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Achar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			elseif RandomItem == 49 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe)) #FFDD00Ahan Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			
			end
			--outputServerLog("#Fishing - "..getPlayerName(thePlayer).." - "..myFish.."")
		else
			sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Slot Kafi Dar Inventory Nadarid!",thePlayer)
		end
        if pObject27 and isElement(pObject27) then destroyElement(pObject27) ; pObject27 = nil end
		
        Shift27 = true
    end
    if Shift27 == true then 
        setTimer(function()
            pObject27 = createObject( 1271, -69.6162109375 ,-653.359375 ,-4.1404228210449 )
            Shift27 = false 
        end, 40000, 1)
    end
end
addEvent("Give27", true)
addEventHandler("Give27", root, Give27F)

function Give28F(thePlayer)
    if Shift28 == false then
		local RandomItem = math.random(39,49)
		local FreeSlot = GetPlayerFreeSlot(thePlayer,1)
		local itemslot,meghdar = GetPlayerItemSlot(thePlayer,1)
		if FreeSlot >= 1 then
			GivePlayerItem(thePlayer,RandomItem,1,FreeSlot)
			--sendPlayerMessage("#00FF00[Ghavasi]:#FFFFFF Shoma Ba Movafaghiat Yek #00ff00"..ItemsTable[myFish][1].."#FFFFFF Seyd Kardid!", thePlayer, 255, 255, 255, true)
			
			if RandomItem == 39 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((DVD)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 40 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe Gold)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 41 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shamshir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 42 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Einak)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RnadomItem == 43 then
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Spray)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 44 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Khodkar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 45 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Dampai)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 46 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((ShisheShir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 47 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Pich)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 48 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Achar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			elseif RandomItem == 49 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe)) #FFDD00Ahan Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			
			end
			--outputServerLog("#Fishing - "..getPlayerName(thePlayer).." - "..myFish.."")
		else
			sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Slot Kafi Dar Inventory Nadarid!",thePlayer)
		end
        if pObject28 and isElement(pObject28) then destroyElement(pObject28) ; pObject28 = nil end
        Shift28 = true
    end
    if Shift28 == true then 
        setTimer(function()
            pObject28 = createObject( 1271, -89.2626953125 ,-679.9873046875 ,-4.6807737350464 )
            Shift28 = false
        end, 40000, 1)
    end
end
addEvent("Give28", true)
addEventHandler("Give28", root, Give28F)

-------------------------------------

function Give29F(thePlayer)
    if Shift29 == false then
		local RandomItem = math.random(39,49)
		local FreeSlot = GetPlayerFreeSlot(thePlayer,1)
		local itemslot,meghdar = GetPlayerItemSlot(thePlayer,1)
		if FreeSlot >= 1 then
			GivePlayerItem(thePlayer,RandomItem,1,FreeSlot)
			--sendPlayerMessage("#00FF00[Ghavasi]:#FFFFFF Shoma Ba Movafaghiat Yek #00ff00"..ItemsTable[myFish][1].."#FFFFFF Seyd Kardid!", thePlayer, 255, 255, 255, true)
			
			if RandomItem == 39 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((DVD)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 40 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe Gold)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 41 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shamshir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 42 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Einak)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RnadomItem == 43 then
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Spray)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 44 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Khodkar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 45 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Dampai)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 46 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((ShisheShir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 47 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Pich)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 48 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Achar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			elseif RandomItem == 49 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe)) #FFDD00Ahan Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			
			end
			--outputServerLog("#Fishing - "..getPlayerName(thePlayer).." - "..myFish.."")
		else
			sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Slot Kafi Dar Inventory Nadarid!",thePlayer)
		end
        if pObject29 and isElement(pObject29) then destroyElement(pObject29) ; pObject29 = nil end
        Shift29 = true
    end
    if Shift29 == true then 
        setTimer(function()
            pObject29 = createObject( 1271, -81.873046875 ,-660.0517578125 ,-6.9214515686035 )
            Shift29 = false 
        end, 40000, 1)
    end
end
addEvent("Give29", true)
addEventHandler("Give29", root, Give29F)

function Give30F(thePlayer)
    if Shift30 == false then
		local RandomItem = math.random(39,49)
		local FreeSlot = GetPlayerFreeSlot(thePlayer,1)
		local itemslot,meghdar = GetPlayerItemSlot(thePlayer,1)
		if FreeSlot >= 1 then
			GivePlayerItem(thePlayer,RandomItem,1,FreeSlot)
			--sendPlayerMessage("#00FF00[Ghavasi]:#FFFFFF Shoma Ba Movafaghiat Yek #00ff00"..ItemsTable[myFish][1].."#FFFFFF Seyd Kardid!", thePlayer, 255, 255, 255, true)
			
			if RandomItem == 39 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((DVD)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 40 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe Gold)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 41 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shamshir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 42 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Einak)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RnadomItem == 43 then
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Spray)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 44 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Khodkar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 45 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Dampai)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 46 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((ShisheShir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 47 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Pich)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 48 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Achar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			elseif RandomItem == 49 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe)) #FFDD00Ahan Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			
			end
			--outputServerLog("#Fishing - "..getPlayerName(thePlayer).." - "..myFish.."")
		else
			sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Slot Kafi Dar Inventory Nadarid!",thePlayer)
		end
        if pObject30 and isElement(pObject30) then destroyElement(pObject30) ; pObject30 = nil end
        Shift30 = true
    end
    if Shift30 == true then 
        setTimer(function()
            pObject30 = createObject( 1271, -90.60546875 ,-666.8642578125 ,-8.9798498153687 )
            Shift30 = false
        end, 40000, 1)
    end
end
addEvent("Give30", true)
addEventHandler("Give30", root, Give30F)

function Give31F(thePlayer)
    if Shift31 == false then
		local RandomItem = math.random(39,49)
		local FreeSlot = GetPlayerFreeSlot(thePlayer,1)
		local itemslot,meghdar = GetPlayerItemSlot(thePlayer,1)
		if FreeSlot >= 1 then
			GivePlayerItem(thePlayer,RandomItem,1,FreeSlot)
			--sendPlayerMessage("#00FF00[Ghavasi]:#FFFFFF Shoma Ba Movafaghiat Yek #00ff00"..ItemsTable[myFish][1].."#FFFFFF Seyd Kardid!", thePlayer, 255, 255, 255, true)
			
			if RandomItem == 39 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((DVD)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 40 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe Gold)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 41 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shamshir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 42 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Einak)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RnadomItem == 43 then
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Spray)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 44 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Khodkar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 45 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Dampai)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 46 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((ShisheShir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 47 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Pich)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 48 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Achar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			elseif RandomItem == 49 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe)) #FFDD00Ahan Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			
			end
			--outputServerLog("#Fishing - "..getPlayerName(thePlayer).." - "..myFish.."")
		else
			sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Slot Kafi Dar Inventory Nadarid!",thePlayer)
		end
        if pObject31 and isElement(pObject31) then destroyElement(pObject31) ; pObject31 = nil end
        Shift31 = true
    end
    if Shift31 == true then 
        setTimer(function()
            pObject31 = createObject( 1271, -101.3876953125 ,-556.54296875 ,-2.5490646362305 )
            Shift31 = false 
        end, 40000, 1)
    end
end
addEvent("Give31", true)
addEventHandler("Give31", root, Give31F)

function Give32F(thePlayer)
    if Shift32 == false then
		local RandomItem = math.random(39,49)
		local FreeSlot = GetPlayerFreeSlot(thePlayer,1)
		local itemslot,meghdar = GetPlayerItemSlot(thePlayer,1)
		if FreeSlot >= 1 then
			GivePlayerItem(thePlayer,RandomItem,1,FreeSlot)
			--sendPlayerMessage("#00FF00[Ghavasi]:#FFFFFF Shoma Ba Movafaghiat Yek #00ff00"..ItemsTable[myFish][1].."#FFFFFF Seyd Kardid!", thePlayer, 255, 255, 255, true)
			
			if RandomItem == 39 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((DVD)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 40 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe Gold)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 41 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shamshir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 42 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Einak)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RnadomItem == 43 then
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Spray)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 44 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Khodkar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 45 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Dampai)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 46 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((ShisheShir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 47 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Pich)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 48 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Achar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			elseif RandomItem == 49 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe)) #FFDD00Ahan Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			
			end
			--outputServerLog("#Fishing - "..getPlayerName(thePlayer).." - "..myFish.."")
		else
			sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Slot Kafi Dar Inventory Nadarid!",thePlayer)
		end
        if pObject32 and isElement(pObject32) then destroyElement(pObject32) ; pObject32 = nil end
        Shift32 = true
    end
    if Shift32 == true then 
        setTimer(function()
            pObject32 = createObject( 1271, -95.0341796875 ,-563.5732421875 ,-2.1173248291016 )
            Shift32 = false
        end, 40000, 1)
    end
end
addEvent("Give32", true)
addEventHandler("Give32", root, Give32F)

------------------------------------
function Give33F(thePlayer)
    if Shift33 == false then
		local RandomItem = math.random(39,49)
		local FreeSlot = GetPlayerFreeSlot(thePlayer,1)
		local itemslot,meghdar = GetPlayerItemSlot(thePlayer,1)
		if FreeSlot >= 1 then
			GivePlayerItem(thePlayer,RandomItem,1,FreeSlot)
			--sendPlayerMessage("#00FF00[Ghavasi]:#FFFFFF Shoma Ba Movafaghiat Yek #00ff00"..ItemsTable[myFish][1].."#FFFFFF Seyd Kardid!", thePlayer, 255, 255, 255, true)
			
			if RandomItem == 39 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((DVD)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 40 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe Gold)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 41 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shamshir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 42 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Einak)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RnadomItem == 43 then
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Spray)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 44 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Khodkar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 45 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Dampai)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 46 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((ShisheShir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 47 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Pich)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 48 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Achar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			elseif RandomItem == 49 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe)) #FFDD00Ahan Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			
			end
			--outputServerLog("#Fishing - "..getPlayerName(thePlayer).." - "..myFish.."")
		else
			sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Slot Kafi Dar Inventory Nadarid!",thePlayer)
		end
        if pObject33 and isElement(pObject33) then destroyElement(pObject33) ; pObject33 = nil end
        Shift33 = true
    end
    if Shift33 == true then 
        setTimer(function()
            pObject33 = createObject( 1271, -90.2958984375 ,-569.533203125 ,-1.9729804992676 )
            Shift33 = false 
        end, 40000, 1)
    end
end
addEvent("Give33", true)
addEventHandler("Give33", root, Give33F)

function Give34F(thePlayer)
    if Shift34 == false then
		local RandomItem = math.random(39,49)
		local FreeSlot = GetPlayerFreeSlot(thePlayer,1)
		local itemslot,meghdar = GetPlayerItemSlot(thePlayer,1)
		if FreeSlot >= 1 then
			GivePlayerItem(thePlayer,RandomItem,1,FreeSlot)
			--sendPlayerMessage("#00FF00[Ghavasi]:#FFFFFF Shoma Ba Movafaghiat Yek #00ff00"..ItemsTable[myFish][1].."#FFFFFF Seyd Kardid!", thePlayer, 255, 255, 255, true)
			
			if RandomItem == 39 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((DVD)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 40 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe Gold)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 41 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shamshir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 42 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Einak)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RnadomItem == 43 then
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Spray)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 44 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Khodkar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 45 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Dampai)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 46 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((ShisheShir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 47 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Pich)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 48 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Achar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			elseif RandomItem == 49 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe)) #FFDD00Ahan Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			
			end
			--outputServerLog("#Fishing - "..getPlayerName(thePlayer).." - "..myFish.."")
		else
			sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Slot Kafi Dar Inventory Nadarid!",thePlayer)
		end
        if pObject34 and isElement(pObject34) then destroyElement(pObject34) ; pObject34 = nil end
        Shift34 = true
    end
    if Shift34 == true then 
        setTimer(function()
            pObject34 = createObject( 1271, -82.58203125 ,-579.1259765625 ,-1.7106151580811 )
            Shift34 = false
        end, 40000, 1)
    end
end
addEvent("Give34", true)
addEventHandler("Give34", root, Give34F)

function Give35F(thePlayer)
    if Shift35 == false then
		local RandomItem = math.random(39,49)
		local FreeSlot = GetPlayerFreeSlot(thePlayer,1)
		local itemslot,meghdar = GetPlayerItemSlot(thePlayer,1)
		if FreeSlot >= 1 then
			GivePlayerItem(thePlayer,RandomItem,1,FreeSlot)
			--sendPlayerMessage("#00FF00[Ghavasi]:#FFFFFF Shoma Ba Movafaghiat Yek #00ff00"..ItemsTable[myFish][1].."#FFFFFF Seyd Kardid!", thePlayer, 255, 255, 255, true)
			
			if RandomItem == 39 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((DVD)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 40 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe Gold)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 41 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shamshir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 42 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Einak)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RnadomItem == 43 then
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Spray)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 44 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Khodkar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 45 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Dampai)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 46 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((ShisheShir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 47 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Pich)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 48 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Achar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			elseif RandomItem == 49 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe)) #FFDD00Ahan Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			
			end
			--outputServerLog("#Fishing - "..getPlayerName(thePlayer).." - "..myFish.."")
		else
			sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Slot Kafi Dar Inventory Nadarid!",thePlayer)
		end
        if pObject35 and isElement(pObject35) then destroyElement(pObject35) ; pObject35 = nil end
        Shift35 = true
    end
    if Shift35 == true then 
        setTimer(function()
            pObject35 = createObject( 1271, -74.1787109375 ,-591.208984375 ,-2.0192451477051 )
            Shift35 = false 
        end, 40000, 1)
    end
end
addEvent("Give35", true)
addEventHandler("Give35", root, Give35F)

function Give36F(thePlayer)
    if Shift36 == false then
		local RandomItem = math.random(39,49)
		local FreeSlot = GetPlayerFreeSlot(thePlayer,1)
		local itemslot,meghdar = GetPlayerItemSlot(thePlayer,1)
		if FreeSlot >= 1 then
			GivePlayerItem(thePlayer,RandomItem,1,FreeSlot)
			--sendPlayerMessage("#00FF00[Ghavasi]:#FFFFFF Shoma Ba Movafaghiat Yek #00ff00"..ItemsTable[myFish][1].."#FFFFFF Seyd Kardid!", thePlayer, 255, 255, 255, true)
			
			if RandomItem == 39 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((DVD)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 40 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe Gold)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 41 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shamshir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 42 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Einak)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RnadomItem == 43 then
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Spray)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 44 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Khodkar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 45 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Dampai)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 46 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((ShisheShir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 47 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Pich)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 48 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Achar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			elseif RandomItem == 49 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe)) #FFDD00Ahan Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			
			end
			--outputServerLog("#Fishing - "..getPlayerName(thePlayer).." - "..myFish.."")
		else
			sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Slot Kafi Dar Inventory Nadarid!",thePlayer)
		end
        if pObject36 and isElement(pObject36) then destroyElement(pObject36) ; pObject36 = nil end
        Shift36 = true
    end
    if Shift36 == true then 
        setTimer(function()
            pObject36 = createObject( 1271, -65.8984375 ,-592.4931640625 ,-1.9702568054199 )
            Shift36 = false
        end, 40000, 1)
    end
end
addEvent("Give36", true)
addEventHandler("Give36", root, Give36F)

--------------------------------------

function Give37F(thePlayer)
    if Shift37 == false then
		local RandomItem = math.random(39,49)
		local FreeSlot = GetPlayerFreeSlot(thePlayer,1)
		local itemslot,meghdar = GetPlayerItemSlot(thePlayer,1)
		if FreeSlot >= 1 then
			GivePlayerItem(thePlayer,RandomItem,1,FreeSlot)
			--sendPlayerMessage("#00FF00[Ghavasi]:#FFFFFF Shoma Ba Movafaghiat Yek #00ff00"..ItemsTable[myFish][1].."#FFFFFF Seyd Kardid!", thePlayer, 255, 255, 255, true)
			
			if RandomItem == 39 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((DVD)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 40 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe Gold)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 41 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shamshir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 42 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Einak)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RnadomItem == 43 then
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Spray)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 44 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Khodkar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 45 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Dampai)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 46 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((ShisheShir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 47 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Pich)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 48 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Achar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			elseif RandomItem == 49 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe)) #FFDD00Ahan Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			
			end
			--outputServerLog("#Fishing - "..getPlayerName(thePlayer).." - "..myFish.."")
		else
			sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Slot Kafi Dar Inventory Nadarid!",thePlayer)
		end
        if pObject37 and isElement(pObject37) then destroyElement(pObject37) ; pObject37 = nil end
        Shift37 = true
    end
    if Shift37 == true then 
        setTimer(function()
            pObject37 = createObject( 1271, -49.5126953125 ,-586.591796875 ,-3.3350009918213 )
            Shift37 = false 
        end, 40000, 1)
    end
end
addEvent("Give37", true)
addEventHandler("Give37", root, Give37F)

function Give38F(thePlayer)
    if Shift38 == false then
		local RandomItem = math.random(39,49)
		local FreeSlot = GetPlayerFreeSlot(thePlayer,1)
		local itemslot,meghdar = GetPlayerItemSlot(thePlayer,1)
		if FreeSlot >= 1 then
			GivePlayerItem(thePlayer,RandomItem,1,FreeSlot)
			--sendPlayerMessage("#00FF00[Ghavasi]:#FFFFFF Shoma Ba Movafaghiat Yek #00ff00"..ItemsTable[myFish][1].."#FFFFFF Seyd Kardid!", thePlayer, 255, 255, 255, true)
			
			if RandomItem == 39 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((DVD)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 40 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe Gold)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 41 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shamshir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 42 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Einak)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RnadomItem == 43 then
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Spray)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 44 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Khodkar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 45 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Dampai)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 46 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((ShisheShir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 47 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Pich)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 48 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Achar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			elseif RandomItem == 49 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe)) #FFDD00Ahan Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			
			end
			--outputServerLog("#Fishing - "..getPlayerName(thePlayer).." - "..myFish.."")
		else
			sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Slot Kafi Dar Inventory Nadarid!",thePlayer)
		end
        if pObject38 and isElement(pObject38) then destroyElement(pObject38) ; pObject38 = nil end
        Shift38 = true
    end
    if Shift38 == true then 
        setTimer(function()
            pObject38 = createObject( 1271, -42.0029296875 ,-580.142578125 ,-2.4932823181152 )
            Shift38 = false
        end, 40000, 1)
    end
end
addEvent("Give38", true)
addEventHandler("Give38", root, Give38F)

function Give39F(thePlayer)
    if Shift39 == false then
		local RandomItem = math.random(39,49)
		local FreeSlot = GetPlayerFreeSlot(thePlayer,1)
		local itemslot,meghdar = GetPlayerItemSlot(thePlayer,1)
		if FreeSlot >= 1 then
			GivePlayerItem(thePlayer,RandomItem,1,FreeSlot)
			--sendPlayerMessage("#00FF00[Ghavasi]:#FFFFFF Shoma Ba Movafaghiat Yek #00ff00"..ItemsTable[myFish][1].."#FFFFFF Seyd Kardid!", thePlayer, 255, 255, 255, true)
			
			if RandomItem == 39 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((DVD)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 40 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe Gold)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 41 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shamshir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 42 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Einak)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RnadomItem == 43 then
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Spray)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 44 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Khodkar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 45 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Dampai)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 46 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((ShisheShir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 47 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Pich)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 48 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Achar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			elseif RandomItem == 49 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe)) #FFDD00Ahan Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			
			end
			--outputServerLog("#Fishing - "..getPlayerName(thePlayer).." - "..myFish.."")
		else
			sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Slot Kafi Dar Inventory Nadarid!",thePlayer)
		end
        if pObject39 and isElement(pObject39) then destroyElement(pObject39) ; pObject39 = nil end
        Shift39 = true
    end
    if Shift39 == true then 
        setTimer(function()
            pObject39 = createObject( 1271, -33.0087890625 ,-573.046875 ,-2.7675113677979 )
            Shift39 = false 
        end, 40000, 1)
    end
end
addEvent("Give39", true)
addEventHandler("Give39", root, Give39F)

function Give40F(thePlayer)
    if Shift40 == false then
		local RandomItem = math.random(39,49)
		local FreeSlot = GetPlayerFreeSlot(thePlayer,1)
		local itemslot,meghdar = GetPlayerItemSlot(thePlayer,1)
		if FreeSlot >= 1 then
			GivePlayerItem(thePlayer,RandomItem,1,FreeSlot)
			--sendPlayerMessage("#00FF00[Ghavasi]:#FFFFFF Shoma Ba Movafaghiat Yek #00ff00"..ItemsTable[myFish][1].."#FFFFFF Seyd Kardid!", thePlayer, 255, 255, 255, true)
			
			if RandomItem == 39 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((DVD)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 40 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe Gold)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 41 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shamshir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 42 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Einak)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RnadomItem == 43 then
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Spray)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 44 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Khodkar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 45 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Dampai)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 46 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((ShisheShir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 47 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Pich)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 48 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Achar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			elseif RandomItem == 49 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe)) #FFDD00Ahan Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			
			end
			--outputServerLog("#Fishing - "..getPlayerName(thePlayer).." - "..myFish.."")
		else
			sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Slot Kafi Dar Inventory Nadarid!",thePlayer)
		end
        if pObject40 and isElement(pObject40) then destroyElement(pObject40) ; pObject40 = nil end
        Shift40 = true
    end
    if Shift40 == true then 
        setTimer(function()
            pObject40 = createObject( 1271, -153.873046875 ,-724.29296875 ,-13.722379684448 )
            Shift40 = false
        end, 40000, 1)
    end
end
addEvent("Give40", true)
addEventHandler("Give40", root, Give40F)

------------------------------------

function Give41F(thePlayer)
    if Shift41 == false then
		local RandomItem = math.random(39,49)
		local FreeSlot = GetPlayerFreeSlot(thePlayer,1)
		local itemslot,meghdar = GetPlayerItemSlot(thePlayer,1)
		if FreeSlot >= 1 then
			GivePlayerItem(thePlayer,RandomItem,1,FreeSlot)
			--sendPlayerMessage("#00FF00[Ghavasi]:#FFFFFF Shoma Ba Movafaghiat Yek #00ff00"..ItemsTable[myFish][1].."#FFFFFF Seyd Kardid!", thePlayer, 255, 255, 255, true)
			
			if RandomItem == 39 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((DVD)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 40 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe Gold)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 41 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shamshir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 42 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Einak)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RnadomItem == 43 then
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Spray)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 44 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Khodkar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 45 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Dampai)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 46 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((ShisheShir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 47 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Pich)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 48 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Achar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			elseif RandomItem == 49 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe)) #FFDD00Ahan Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			
			end
			--outputServerLog("#Fishing - "..getPlayerName(thePlayer).." - "..myFish.."")
		else
			sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Slot Kafi Dar Inventory Nadarid!",thePlayer)
		end
        if pObject41 and isElement(pObject41) then destroyElement(pObject41) ; pObject41 = nil end
        Shift41 = true
    end
    if Shift41 == true then 
        setTimer(function()
            pObject41 = createObject( 1271, 27.513671875 ,-574.7431640625 ,-6.2122917175293 )
            Shift41 = false 
        end, 40000, 1)
    end
end
addEvent("Give41", true)
addEventHandler("Give41", root, Give41F)

function Give42F(thePlayer)
    if Shift42 == false then
		local RandomItem = math.random(39,49)
		local FreeSlot = GetPlayerFreeSlot(thePlayer,1)
		local itemslot,meghdar = GetPlayerItemSlot(thePlayer,1)
		if FreeSlot >= 1 then
			GivePlayerItem(thePlayer,RandomItem,1,FreeSlot)
			--sendPlayerMessage("#00FF00[Ghavasi]:#FFFFFF Shoma Ba Movafaghiat Yek #00ff00"..ItemsTable[myFish][1].."#FFFFFF Seyd Kardid!", thePlayer, 255, 255, 255, true)
			
			if RandomItem == 39 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((DVD)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 40 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe Gold)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 41 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shamshir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 42 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Einak)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RnadomItem == 43 then
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Spray)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 44 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Khodkar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 45 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Dampai)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 46 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((ShisheShir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 47 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Pich)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 48 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Achar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			elseif RandomItem == 49 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe)) #FFDD00Ahan Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			
			end
			--outputServerLog("#Fishing - "..getPlayerName(thePlayer).." - "..myFish.."")
		else
			sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Slot Kafi Dar Inventory Nadarid!",thePlayer)
		end
        if pObject42 and isElement(pObject42) then destroyElement(pObject42) ; pObject42 = nil end
        Shift42 = true
    end
    if Shift42 == true then 
        setTimer(function()
            pObject42 = createObject( 1271, 21.1640625 ,-582.3798828125 ,-5.5039267539978 )
            Shift42 = false
        end, 40000, 1)
    end
end
addEvent("Give42", true)
addEventHandler("Give42", root, Give42F)

function Give43F(thePlayer)
    if Shift43 == false then
		local RandomItem = math.random(39,49)
		local FreeSlot = GetPlayerFreeSlot(thePlayer,1)
		local itemslot,meghdar = GetPlayerItemSlot(thePlayer,1)
		if FreeSlot >= 1 then
			GivePlayerItem(thePlayer,RandomItem,1,FreeSlot)
			--sendPlayerMessage("#00FF00[Ghavasi]:#FFFFFF Shoma Ba Movafaghiat Yek #00ff00"..ItemsTable[myFish][1].."#FFFFFF Seyd Kardid!", thePlayer, 255, 255, 255, true)
			
			if RandomItem == 39 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((DVD)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 40 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe Gold)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 41 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shamshir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 42 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Einak)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RnadomItem == 43 then
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Spray)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 44 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Khodkar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 45 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Dampai)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 46 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((ShisheShir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 47 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Pich)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 48 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Achar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			elseif RandomItem == 49 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe)) #FFDD00Ahan Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			
			end
			--outputServerLog("#Fishing - "..getPlayerName(thePlayer).." - "..myFish.."")
		else
			sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Slot Kafi Dar Inventory Nadarid!",thePlayer)
		end
        if pObject43 and isElement(pObject43) then destroyElement(pObject43) ; pObject43 = nil end
        Shift43 = true
    end
    if Shift43 == true then 
        setTimer(function()
            pObject43 = createObject( 1271, 21.0966796875 ,-583.724609375 ,-3.494793176651 )
            Shift43 = false 
        end, 40000, 1)
    end
end
addEvent("Give43", true)
addEventHandler("Give43", root, Give43F)

function Give44F(thePlayer)
    if Shift44 == false then
		local RandomItem = math.random(39,49)
		local FreeSlot = GetPlayerFreeSlot(thePlayer,1)
		local itemslot,meghdar = GetPlayerItemSlot(thePlayer,1)
		if FreeSlot >= 1 then
			GivePlayerItem(thePlayer,RandomItem,1,FreeSlot)
			--sendPlayerMessage("#00FF00[Ghavasi]:#FFFFFF Shoma Ba Movafaghiat Yek #00ff00"..ItemsTable[myFish][1].."#FFFFFF Seyd Kardid!", thePlayer, 255, 255, 255, true)
			
			if RandomItem == 39 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((DVD)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 40 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe Gold)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 41 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shamshir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 42 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Einak)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RnadomItem == 43 then
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Spray)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 44 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Khodkar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 45 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Dampai)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 46 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((ShisheShir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 47 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Pich)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 48 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Achar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			elseif RandomItem == 49 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe)) #FFDD00Ahan Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			
			end
			--outputServerLog("#Fishing - "..getPlayerName(thePlayer).." - "..myFish.."")
		else
			sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Slot Kafi Dar Inventory Nadarid!",thePlayer)
		end
        if pObject44 and isElement(pObject44) then destroyElement(pObject44) ; pObject44 = nil end
        Shift44 = true
    end
    if Shift44 == true then 
        setTimer(function()
            pObject44 = createObject( 1271, 15.3134765625 ,-587.037109375 ,-6.5495223999023 )
            Shift44 = false
        end, 40000, 1)
    end
end
addEvent("Give44", true)
addEventHandler("Give44", root, Give44F)

-----------------------------------------

function Give45F(thePlayer)
    if Shift45 == false then
		local RandomItem = math.random(39,49)
		local FreeSlot = GetPlayerFreeSlot(thePlayer,1)
		local itemslot,meghdar = GetPlayerItemSlot(thePlayer,1)
		if FreeSlot >= 1 then
			GivePlayerItem(thePlayer,RandomItem,1,FreeSlot)
			--sendPlayerMessage("#00FF00[Ghavasi]:#FFFFFF Shoma Ba Movafaghiat Yek #00ff00"..ItemsTable[myFish][1].."#FFFFFF Seyd Kardid!", thePlayer, 255, 255, 255, true)
			
			if RandomItem == 39 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((DVD)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 40 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe Gold)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 41 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shamshir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 42 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Einak)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RnadomItem == 43 then
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Spray)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 44 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Khodkar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 45 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Dampai)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 46 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((ShisheShir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 47 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Pich)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 48 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Achar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			elseif RandomItem == 49 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe)) #FFDD00Ahan Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			
			end
			--outputServerLog("#Fishing - "..getPlayerName(thePlayer).." - "..myFish.."")
		else
			sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Slot Kafi Dar Inventory Nadarid!",thePlayer)
		end
        if pObject45 and isElement(pObject45) then destroyElement(pObject45) ; pObject45 = nil end
        Shift45 = true
    end
    if Shif45t == true then 
        setTimer(function()
            pObject45 = createObject( 1271, 14.791015625 ,-589.537109375 ,-3.5559892654419 )
            Shift45 = false 
        end, 40000, 1)
    end
end
addEvent("Give45", true)
addEventHandler("Give45", root, Give45F)

function Give46F(thePlayer)
    if Shift2 == false then
		local RandomItem = math.random(39,49)
		local FreeSlot = GetPlayerFreeSlot(thePlayer,1)
		local itemslot,meghdar = GetPlayerItemSlot(thePlayer,1)
		if FreeSlot >= 1 then
			GivePlayerItem(thePlayer,RandomItem,1,FreeSlot)
			--sendPlayerMessage("#00FF00[Ghavasi]:#FFFFFF Shoma Ba Movafaghiat Yek #00ff00"..ItemsTable[myFish][1].."#FFFFFF Seyd Kardid!", thePlayer, 255, 255, 255, true)
			
			if RandomItem == 39 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((DVD)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 40 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe Gold)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 41 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shamshir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 42 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Einak)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RnadomItem == 43 then
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Spray)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 44 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Khodkar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 45 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Dampai)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 46 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((ShisheShir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 47 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Pich)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 48 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Achar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			elseif RandomItem == 49 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe)) #FFDD00Ahan Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			
			end
			--outputServerLog("#Fishing - "..getPlayerName(thePlayer).." - "..myFish.."")
		else
			sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Slot Kafi Dar Inventory Nadarid!",thePlayer)
		end
        if pObject46 and isElement(pObject46) then destroyElement(pObject46) ; pObject46 = nil end
        Shift46 = true
    end
    if Shift46 == true then 
        setTimer(function()
            pObject46 = createObject( 1271, 11.6494140625 ,-595.427734375 ,1.3067798614502 )
            Shift46 = false
        end, 40000, 1)
    end
end
addEvent("Give46", true)
addEventHandler("Give46", root, Give46F)

function Give47F(thePlayer)
    if Shift47 == false then
		local RandomItem = math.random(39,49)
		local FreeSlot = GetPlayerFreeSlot(thePlayer,1)
		local itemslot,meghdar = GetPlayerItemSlot(thePlayer,1)
		if FreeSlot >= 1 then
			GivePlayerItem(thePlayer,RandomItem,1,FreeSlot)
			--sendPlayerMessage("#00FF00[Ghavasi]:#FFFFFF Shoma Ba Movafaghiat Yek #00ff00"..ItemsTable[myFish][1].."#FFFFFF Seyd Kardid!", thePlayer, 255, 255, 255, true)
			
			if RandomItem == 39 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((DVD)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 40 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe Gold)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 41 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shamshir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 42 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Einak)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RnadomItem == 43 then
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Spray)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 44 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Khodkar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 45 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Dampai)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 46 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((ShisheShir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 47 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Pich)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 48 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Achar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			elseif RandomItem == 49 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe)) #FFDD00Ahan Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			
			end
			--outputServerLog("#Fishing - "..getPlayerName(thePlayer).." - "..myFish.."")
		else
			sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Slot Kafi Dar Inventory Nadarid!",thePlayer)
		end
        if pObject47 and isElement(pObject47) then destroyElement(pObject47) ; pObject47 = nil end
        Shift47 = true
    end
    if Shift47 == true then 
        setTimer(function()
            pObject47 = createObject( 1271, 4.1962890625 ,-597.751953125 ,-3.9719867706299 )
            Shift47 = false 
        end, 40000, 1)
    end
end
addEvent("Give47", true)
addEventHandler("Give47", root, Give47F)

function Give48F(thePlayer)
    if Shift48 == false then
		local RandomItem = math.random(39,49)
		local FreeSlot = GetPlayerFreeSlot(thePlayer,1)
		local itemslot,meghdar = GetPlayerItemSlot(thePlayer,1)
		if FreeSlot >= 1 then
			GivePlayerItem(thePlayer,RandomItem,1,FreeSlot)
			--sendPlayerMessage("#00FF00[Ghavasi]:#FFFFFF Shoma Ba Movafaghiat Yek #00ff00"..ItemsTable[myFish][1].."#FFFFFF Seyd Kardid!", thePlayer, 255, 255, 255, true)
			
			if RandomItem == 39 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((DVD)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 40 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe Gold)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 41 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shamshir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 42 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Einak)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RnadomItem == 43 then
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Spray)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 44 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Khodkar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 45 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Dampai)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 46 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((ShisheShir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 47 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Pich)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 48 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Achar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			elseif RandomItem == 49 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe)) #FFDD00Ahan Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			
			end
			--outputServerLog("#Fishing - "..getPlayerName(thePlayer).." - "..myFish.."")
		else
			sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Slot Kafi Dar Inventory Nadarid!",thePlayer)
		end
        if pObject48 and isElement(pObject48) then destroyElement(pObject48) ; pObject48 = nil end
        Shift48 = true
    end
    if Shift48 == true then 
        setTimer(function()
            pObject48 = createObject( 1271, 0.1015625 ,-600.19140625 ,-4.6964597702026 )
            Shift48 = false
        end, 40000, 1)
    end
end
addEvent("Give48", true)
addEventHandler("Give48", root, Give48F)

----------------------------------

function Give49F(thePlayer)
    if Shift == false then
		local RandomItem = math.random(39,49)
		local FreeSlot = GetPlayerFreeSlot(thePlayer,1)
		local itemslot,meghdar = GetPlayerItemSlot(thePlayer,1)
		if FreeSlot >= 1 then
			GivePlayerItem(thePlayer,RandomItem,1,FreeSlot)
			--sendPlayerMessage("#00FF00[Ghavasi]:#FFFFFF Shoma Ba Movafaghiat Yek #00ff00"..ItemsTable[myFish][1].."#FFFFFF Seyd Kardid!", thePlayer, 255, 255, 255, true)
			
			if RandomItem == 39 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((DVD)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 40 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe Gold)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 41 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shamshir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 42 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Einak)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RnadomItem == 43 then
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Spray)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 44 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Khodkar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 45 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Dampai)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 46 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((ShisheShir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 47 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Pich)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 48 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Achar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			elseif RandomItem == 49 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe)) #FFDD00Ahan Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			
			end
			--outputServerLog("#Fishing - "..getPlayerName(thePlayer).." - "..myFish.."")
		else
			sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Slot Kafi Dar Inventory Nadarid!",thePlayer)
		end
        if pObject49 and isElement(pObject49) then destroyElement(pObject49) ; pObject49 = nil end
        Shift49 = true
    end
    if Shift49 == true then 
        setTimer(function()
            pObject49 = createObject( 1271, -0.185546875 ,-602.72265625 ,-1.6017684936523 )
            Shift49 = false 
        end, 40000, 1)
    end
end
addEvent("Give49", true)
addEventHandler("Give49", root, Give49F)

function Give50F(thePlayer)
    if Shift50 == false then
		local RandomItem = math.random(39,49)
		local FreeSlot = GetPlayerFreeSlot(thePlayer,1)
		local itemslot,meghdar = GetPlayerItemSlot(thePlayer,1)
		if FreeSlot >= 1 then
			GivePlayerItem(thePlayer,RandomItem,1,FreeSlot)
			--sendPlayerMessage("#00FF00[Ghavasi]:#FFFFFF Shoma Ba Movafaghiat Yek #00ff00"..ItemsTable[myFish][1].."#FFFFFF Seyd Kardid!", thePlayer, 255, 255, 255, true)
			
			if RandomItem == 39 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((DVD)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 40 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe Gold)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 41 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shamshir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 42 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Einak)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RnadomItem == 43 then
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Spray)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 44 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Khodkar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 45 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Dampai)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 46 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((ShisheShir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 47 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Pich)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 48 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Achar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			elseif RandomItem == 49 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe)) #FFDD00Ahan Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			
			end
			--outputServerLog("#Fishing - "..getPlayerName(thePlayer).." - "..myFish.."")
		else
			sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Slot Kafi Dar Inventory Nadarid!",thePlayer)
		end
        if pObject50 and isElement(pObject50) then destroyElement(pObject50) ; pObject50 = nil end
        Shift50 = true
    end
    if Shift50 == true then 
        setTimer(function()
            pObject50 = createObject( 1271, -8.0908203125 ,-609.5224609375 ,-3.8183469772339 )
            Shift50 = false
        end, 40000, 1)
    end
end
addEvent("Give50", true)
addEventHandler("Give50", root, Give50F)

function Give51F(thePlayer)
    if Shift51 == false then
		local RandomItem = math.random(39,49)
		local FreeSlot = GetPlayerFreeSlot(thePlayer,1)
		local itemslot,meghdar = GetPlayerItemSlot(thePlayer,1)
		if FreeSlot >= 1 then
			GivePlayerItem(thePlayer,RandomItem,1,FreeSlot)
			--sendPlayerMessage("#00FF00[Ghavasi]:#FFFFFF Shoma Ba Movafaghiat Yek #00ff00"..ItemsTable[myFish][1].."#FFFFFF Seyd Kardid!", thePlayer, 255, 255, 255, true)
			
			if RandomItem == 39 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((DVD)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 40 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe Gold)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 41 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shamshir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 42 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Einak)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RnadomItem == 43 then
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Spray)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 44 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Khodkar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 45 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Dampai)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 46 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((ShisheShir)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 47 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Pich)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true)
			elseif RandomItem == 48 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Achar)) #FFDD00Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			elseif RandomItem == 49 then 
				outputChatBox("#FFDD00Shoma Yek#2e82b2 ((Shemshe)) #FFDD00Ahan Az Zire Ab Peyda Kardid",thePlayer,255,255,255,true) 
			
			end
			--outputServerLog("#Fishing - "..getPlayerName(thePlayer).." - "..myFish.."")
		else
			sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Slot Kafi Dar Inventory Nadarid!",thePlayer)
		end
        if pObject51 and isElement(pObject51) then destroyElement(pObject51) ; pObject51 = nil end
        Shift51 = true
    end
    if Shift51 == true then 
        setTimer(function()
            pObject51 = createObject( 1271, -8.1689453125 ,-614.6259765625 ,0.090291023254395 )
            Shift51 = false 
        end, 40000, 1)
    end
end
addEvent("Give51", true)
addEventHandler("Give51", root, Give51F)




---More Oxygen
addEvent("setStat", true)
addEventHandler("setStat", root, 
function()
    
    setPedStat(source, 225, 1000)
        
    


end)



function cancelStatF()
     
    setPedStat(source, 225, 1)
        
    

    
end


addEvent("cancelStat", true)
addEventHandler("cancelStat", root, cancelStatF)

----






--[[local MarkerEyd = createMarker(1360.6787109375,-1019.8662109375,25.542244720459, 'cylinder', 1.5, 0, 255, 0, 25, thePlayer)
local PedEyd = createPed(29,1360.6474609375,-1018.8505859375,26.751039505005,180)
setElementFrozen (PedEyd,true)
setElementData(PedEyd,"PedGM",true)
setTimer( function ()
	setPedAnimation(PedEyd, 'DEALER', 'DEALER_IDLE', -1, true, false, false, true)
end, 5000, 1)

addEventHandler("onPlayerJoin",root,function()
	setPedAnimation(PedEyd, 'DEALER', 'DEALER_IDLE', -1, true, false, false, true)
end)


addEventHandler("onMarkerHit",MarkerEyd, function(thePlayer)
	local FreeSlot = GetPlayerFreeSlot(thePlayer,1)
	if FreeSlot >= 1 then
		if accSys:GetPlayerData(thePlayer,"p4Soori") >= 1 then
			sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Box In Saat Ra Daryaft Karde'id!",thePlayer)
		else
			GivePlayerItem(thePlayer,37,1,FreeSlot)
			sendPlayerMessage("#00FF00[Norooz]:#FFFFFF Shoma Ye Box Daryaft Kardid!",thePlayer)
			accSys:SetPlayerData(thePlayer,"p4Soori",1)
		end
	else
		sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Slot Kafi Dar Inventory Nadarid!",thePlayer)
	end
end)]]



----------------------------------------------------- Rob Mini Bank -----------------------------------------------------

--[[function SendDaM(Str)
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
			bindKey(hitElement,"E","down",StartRob)
			exports["[4L]Notification"]:addNotification(hitElement,"Baraye Start Rob Az Dokme [E] Estefade Konid","info")
		end
	end)
	addEventHandler("onMarkerLeave",MarkerRob[1],function(hitElement)
		if hitElement then
			unbindKey(hitElement,"E","down",StartRob)
		end
	end)
end
Robs()

function StartRob(thePlayer)
	if getPlayerWantedLevel(thePlayer) == 0 then
		if accSys:GetPlayerData(thePlayer,"pFaction") >= 1 and accSys:GetPlayerData(thePlayer,"pFaction") <= 3 then
			outputChatBox("#ff0000(Error): Shoma Ozv Department Hastid!",thePlayer,255,255,255,true)
		else
			if isPlayerHaveThisItem(thePlayer,9) then
				unbindKey(thePlayer,"E","down",StartRob)
				TakePlayerItem(thePlayer,9,1)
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
end)]]

----------------------------------------------------- Rob Mini Bank -----------------------------------------------------