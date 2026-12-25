local accSys = exports["[4L]Accounts"]
local miscSys = exports["[4L]Core"]
adminSys = exports["[4L]Staff"]

local mysqlhost1 = "127.0.0.1"
local mysqluser1 = "root"
local mysqlpassword1 = ""
local mysqldatabase1 = "mysv"
function sendPlayerMessage(Str,player)
	outputChatBox(tostring(Str),player,255,255,255,true)
end
-- SECOND CONNECTION, OPTIONAL IF CONNECTION 1 DON'T WORK

for xxxx,vvvv in ipairs(getElementsByType("player")) do
	setElementData(vvvv, "house:lastvisitINT", false)
	setElementData(vvvv, "house:lastvisit", false)
end

local mysqlhost2 = "127.0.0.1"
local mysqluser2 = "root"
local mysqlpassword2 = ""
local mysqldatabase2 = "mysv"

local dbpTime = -1 -- How many Miliseconds will use the dbPoll function for waiting for a result

local max_player_houses = 1 -- Define the buyable houses per player
local sellhouse_value = 80 -- The ammount in percent that you get back if you sell a house
local open_key = "h" -- Define the key for the infomenue and the housepanel

-- I don't know whats the right time for that --


-----------------------------------------------------------------
-- IF YOU CAN'T WRITE IN LUA, DO NOT EDIT ANYTHING ABOVE HERE! --
-----------------------------------------------------------------

-- EVENTS --

addEvent("onHouseSystemHouseCreate", true)
addEvent("onHouseSystemHouseLock", true)
addEvent("onHouseSystemHouseDeposit", true)
addEvent("onHouseSystemHouseWithdraw", true)
addEvent("onHouseSystemWeaponDeposit", true)
addEvent("onHouseSystemWeaponWithdraw", true)
addEvent("onHouseSystemRentableSwitch", true)
addEvent("onHouseSystemRentalprice", true)
addEvent("onHouseSystemTenandRemove", true)
addEvent("onHouseSystemInfoBuy", true)
addEvent("onHouseSystemInfoRent", true)
addEvent("onHouseSystemInfoEnter", true)

local handler -- local only, we don't need a global handler

local saveableValues = {
	["MONEY"] = "MONEY",
	["WEAP1"] = "WEAP1",
	["WEAP2"] = "WEAP2",
	["WEAP3"] = "WEAP3",
	["LOCKED"] = "LOCKED",
	["OWNER"] = "OWNER",
	["RENTABLE"] = "RENTABLE",
	["RENTALPRICE"] = "RENTALPRICE",
	["RENT1"] = "RENT1",
	["RENT2"] = "RENT2",
	["RENT3"] = "RENT3",
	["RENT4"] = "RENT4",
	["RENT5"] = "RENT5",
	["RENT6"] = "RENT6",
	["RENT7"] = "RENT7",
	["RENT8"] = "RENT8",
	["RENT9"] = "RENT9",
	["RENT10"] = "RENT10",
	["RENT11"] = "RENT11",
	["RENT12"] = "RENT12",
	["RENT13"] = "RENT13",
	["RENT14"] = "RENT14",
	["RENT15"] = "RENT15",
	["RENT16"] = "RENT16",
	["RENT17"] = "RENT17",
	["RENT18"] = "RENT18",
	["RENT19"] = "RENT19",
	["RENT20"] = "RENT20",
}


local created = false -- DONT EDIT
local houseid = 0 -- Define the Houseid, 

local house = {} -- The House array
local houseData = {} -- The House Data arry
local houseInt = {} -- The House Interior array
local houseIntData = {} -- The House Interior Data Array xD

local buildStartTick
local buildEndTick

-- STARTUP EVENT HANDLER --

addEventHandler("onResourceStart", getResourceRootElement(), function()
	handler = dbConnect("mysql", "dbname="..mysqldatabase1..";host="..mysqlhost1, mysqluser1, mysqlpassword1, "autoreconnect=1")

	-- If the Handler 1 dont work
	if not(handler) then	
		outputServerLog("[HOUSESYSTEM]MySQL handler 1 not accepted! Trying secondary handler...")	
		handler = dbConnect("mysql", "dbname="..mysqldatabase2..";host="..mysqlhost2, mysqluser2, mysqlpassword2, "autoreconnect=1")
		if not(handler) then
			outputServerLog("[HOUSESYSTEM]MySQL handler 2 not accepted! Shutting down...")
			cancelEvent()
		else
			outputServerLog("[HOUSESYSTEM]MySQL handler 2 accepted!")
			housesys_startup()
		end
	else
		outputServerLog("[HOUSESYSTEM]MySQL handler 1 accepted!")
		housesys_startup()
	end
end)

-- SHUTDOWN EVENT HANDLER --
addEventHandler("onResourceStop", getResourceRootElement(), function()
	-- Free the arrays --
	for index, houses in pairs(house) do
		houses = nil
	end
	for index, houseDatas in pairs(houseData) do
		houseDatas = nil
	end
	for index, houseInts in pairs(houseInt) do
		houseInts = nil
	end
	for index, houseIntDatas in pairs(houseIntData) do
		houseIntDatas = nil
	end
	
	houseid = 0
	created = false
end)

--------------
-- COMMANDS --
--------------

-- /unrent --

addCommandHandler("unrent", function(thePlayer)
	if(getElementData(thePlayer, "house:lastvisit")) and (getElementData(thePlayer, "house:lastvisit") ~= false)  then
		local id = tonumber(getElementData(thePlayer, "house:lastvisit"))
		if(isPlayerRentedHouse(thePlayer, id) == false) then
			outputChatBox("#ff0000✖️ #ffffffShoma Ozv in Khone Nistid!", thePlayer, 255, 255, 255, true)
			return
		end
		local sucess = removeHouseTenand(id, thePlayer)
		if(sucess == true) then
			outputChatBox("#00ff00☑️ #ffffffShoma Ba Movafaghiat Unrent Kardid.", thePlayer, 255, 255, 255, true)
			accSys:SetPlayerData(thePlayer, "pRented", 0)
			if tonumber(accSys:GetPlayerData(thePlayer, "pSpawn")) == 2 then
			    accSys:SetPlayerData(thePlayer, "pSpawn", 0)
			end
		else
			outputChatBox("An error occurred!", thePlayer, 255, 0, 0)
		end	
	else
		outputChatBox("#ff0000✖️ #ffffffBaraye Unrent Kardan Bayad Dame Dar Khane Khod Bashid!", thePlayer, 255, 0, 0, true)
	end
end)

-- /rent --

addCommandHandler("rent", function(thePlayer)
	if(getElementData(thePlayer, "house:lastvisit")) and (getElementData(thePlayer, "house:lastvisit") ~= false)  then
		local id = tonumber(getElementData(thePlayer, "house:lastvisit"))
		if(houseData[id]["OWNER"] == getPlayerName(thePlayer)) then
			outputChatBox("#ff0000✖️ #ffffffkhone Khodet Ro Nemitoni Rent Koni!", thePlayer, 255, 255, 255, true)
			return
		end
		if(tonumber(houseData[id]["RENTABLE"]) ~= 1) then
			outputChatBox("#ff0000✖️ #ffffffIn Khone Ghabel Rent Kardan Nist!", thePlayer, 255, 255, 255, true)
			return
		end
		if(getPlayerRentedHouse(thePlayer) ~= false) then
			outputChatBox("#ff0000✖️ #ffffffShoma khodeton Khone Rent Shode Darid, Baray Unrent Kardan: (/unrent)", thePlayer, 255, 255, 255, true)
			return
		end
		if accSys:GetPlayerData(thePlayer, "pPhousekey") ~= 0  then
			outputChatBox("#ff0000✖️ #ffffffShoma Yek Khone Az Qabl Kharidid!", thePlayer, 255, 255, 255, true)
			return
		end
		local rentprice = tonumber(houseData[id]["RENTALPRICE"])
		--[[
		if getPlayerMoney(thePlayer) < rentprice then
			outputChatBox("#ff0000✖️ #ffffffBaray Rent Kardan In Khone Be #ff0000"..rentprice.."$ #ffffffNiaz Darid!", thePlayer, 255, 255, 255, true)
			return
		end
	    --]]
		local owner = houseData[id]["OWNER"]
		
		local sucess = addHouseTenand(thePlayer, id)
		if(sucess == true) then
			--if getPlayerMoney(thePlayer) >= rentprice then
				--takePlayerMoney(thePlayer, rentprice) -- Takes the player money for the rent
				--setHouseData(id, "MONEY", tonumber(houseData[id]["MONEY"])+rentprice)-- Gives the owner the rentalprice
				accSys:SetPlayerData(thePlayer, "pRented", id)
				outputChatBox("#00ff00☑️ #ffffffShoma Ba Movafaghiat In Khane Ra Rent Kardid!", thePlayer, 255, 255, 255, true)
			--else
			--outputChatBox("#ff0000✖️ #ffffffBaray Rent Kardan In Khone Be #ff0000"..rentprice.."$ #ffffffNiaz Darid!", thePlayer, 255, 255, 255, true)
			--end
		else
			outputChatBox("#ff0000✖️ #ffffffShoma Nemitavanid In Khone Ro Rent Konid!", thePlayer, 255, 255, 255, true)
		end
	else
		outputChatBox("#ff0000✖️ #ffffffBaraye Rent Kardan Bayad Dame Dar Khane Morede Nazar Bashid!", thePlayer, 255, 0, 0, true)
	end
end)

-- /createhouse --

addCommandHandler("createhouse", function(thePlayer)
	if tonumber(accSys:GetPlayerData(thePlayer,"pAdmin")) >= 11 then
		if(isPedInVehicle(thePlayer) == true) then
			outputChatBox("#ff0000✖️ #ffffffLotfan Az Mashin Kharej Shavid.", thePlayer, 255, 255, 255, true)
			return
		end
		-- INSERT SECURITY OPTIONS LIKE ADMINLEVEL HERE( if(adminlevel > shit) then ...)
		triggerClientEvent(thePlayer, "onClientHouseSystemGUIStart", thePlayer)
	---else
		---outputChatBox("Shoma Admin Nistid!", thePlayer, 255, 0, 0)
	end
end)

-- /in --

addCommandHandler("in", function(thePlayer)
	local vehicle = getPedOccupiedVehicle(thePlayer)
	if vehicle then
		return false
	end
	
	if(getElementData(thePlayer, "house:lastvisit")) and (getElementData(thePlayer, "house:lastvisit") ~= false)  then
		local house = getElementData(thePlayer, "house:lastvisit")
		if(house) then
			local id = tonumber(house)
			if(tonumber(houseData[id]["LOCKED"]) == 0) or (houseData[id]["OWNER"] == getPlayerName(thePlayer)) or (isPlayerRentedHouse(thePlayer, id) == true) then
				local int, intx, inty, intz, dim = houseIntData[id]["INT"], houseIntData[id]["X"], houseIntData[id]["Y"], houseIntData[id]["Z"], id
				local  posX, posY, posZ = getElementPosition(thePlayer)
				setPedAnimation ( thePlayer )
				setElementData(thePlayer, "house:in", true)
				setInPosition(thePlayer, intx, inty, intz, int, false, dim)
				unbindKey(thePlayer, open_key, "down", togglePlayerInfomenue, id)
				setElementData(thePlayer, "house:lastvisitINT", id)
				if(houseData[id]["OWNER"] == getPlayerName(thePlayer)) or (isPlayerRentedHouse(thePlayer, id) == true) then
					bindKey(thePlayer, open_key, "down", togglePlayerHousemenue, id)
				end
			else
				outputChatBox("#ff0000✖️ #ffffffShoma Kelid Dar In Khane Ra Nadarid!", thePlayer, 255, 255, 255, true)
			end
		end
	end
end)
--[[
-- /ram -- For Police 

addCommandHandler("ram", function(thePlayer)
	if(getElementData(thePlayer, "house:lastvisit")) and (getElementData(thePlayer, "house:lastvisit") ~= false)  then
		local house = getElementData(thePlayer, "house:lastvisit")
		if(house) then
			if not (tonumber(getElementData(accSys:getPlayerAcc(thePlayer), "pMember")) > 0 and tonumber(getElementData(accSys:getPlayerAcc(thePlayer), "pMember")) < 4) then
			outputChatBox("#ff0000✖️ #ffffffBaraye Inkar Bayad Police Bashid!", thePlayer, 255, 255, 255, true)
			return false
			end
			local id = tonumber(house)
			local int, intx, inty, intz, dim = houseIntData[id]["INT"], houseIntData[id]["X"], houseIntData[id]["Y"], houseIntData[id]["Z"], id
			setElementData(thePlayer, "house:in", true)
			setInPosition(thePlayer, intx, inty, intz, int, false, dim)
			unbindKey(thePlayer, open_key, "down", togglePlayerInfomenue, id)
			setElementData(thePlayer, "house:lastvisitINT", id)
			if(houseData[id]["OWNER"] == getPlayerName(thePlayer)) or (isPlayerRentedHouse(thePlayer, id) == true) then
				bindKey(thePlayer, open_key, "down", togglePlayerHousemenue, id)
			end
		end
	end
end)
--]]
-- /out --
addEventHandler( "onPlayerWasted", getRootElement( ),
function()
if getElementData(source,"house:in" ) == true then 
setElementData(source, "house:in", false)
end 
end)

addCommandHandler("out", function(thePlayer)
		if(getElementData(thePlayer, "house:lastvisitINT")) and (getElementData(thePlayer, "house:lastvisitINT") ~= false)  then
			local house = getElementData(thePlayer, "house:lastvisitINT")
			if(house) then
			housein = getElementData(thePlayer,"house:in" )
              if housein == true then
				if getElementData(thePlayer, "inSleep") ~= true then
					local id = tonumber(house)
					local x, y, z = houseData[id]["X"], houseData[id]["Y"], houseData[id]["Z"]
					setElementData(thePlayer, "house:in", false)
					setInPosition(thePlayer, x, y, z, 0, false, 0)
					
					setPedAnimation ( thePlayer )
				else
					outputChatBox("#ff0000✖️ #ffffffHengam Sleep Nemitavanid Az Khane Kharej Shavid!", thePlayer, 255, 255, 255, true)
				end
			end
		end
		end
end)

-- /buyhouse --

addCommandHandler("buyhouse", function(thePlayer)
	if(getElementData(thePlayer, "house:lastvisit")) and (getElementData(thePlayer, "house:lastvisit") ~= false)  then
		local house = getElementData(thePlayer, "house:lastvisit")
		if(house) then
			local id = house
			local owner = houseData[id]["OWNER"]
			if accSys:GetPlayerData(thePlayer,"pRented") == 0 then
			if(owner ~= "no-one") then
				outputChatBox("#ff0000✖️ #ffffffShoma In Khane Ra Nemitavanid Bekharid!", thePlayer, 255, 255, 255, true)
			else
				local houses = 0
				for index, col in pairs(getElementsByType("colshape")) do
					if(getElementData(col, "house") == true) and (houseData[getElementData(col, "ID")]["OWNER"] == getPlayerName(thePlayer)) then
						houses = houses+1
						if(houses == max_player_houses) then
							outputChatBox("#ff0000✖️ #ffffffShoma Khodeton Khone Darid!", thePlayer, 255, 255, 255, true)
							return
						end
					end
				end
				--setElementData(accSys:getPlayerAcc(thePlayer), "pHouse", id)
				local money = getPlayerMoney(thePlayer)
				local price = houseData[id]["PRICE"]
				if(money < price) then outputChatBox("#ff0000✖️ #ffffffPol Shoma Kafi Nemibashad!", thePlayer, 255, 255, 255, true) return end
				setHouseData(id, "OWNER", getPlayerName(thePlayer))
				givePlayerMoney(thePlayer, -price)
				--exports.Logs:newLog("BuyHouse","Player "..getPlayerName(thePlayer).." House ID "..id.." Ra $"..price.." Kharid")
				outputChatBox("#00ff00[Tabrik]: #ffffffShoma Ba Movafaghiat In Khone Ro Kharidari Kardid.", thePlayer, 255, 255, 255, true)
				accSys:SetPlayerData(thePlayer, "pHouse", id)
				accSys:SetPlayerData(thePlayer, "pPhousekey", 1)
				local x , y , z = getElementPosition(houseData[id]["PICKUP"])
				destroyElement(houseData[id]["PICKUP"])
				houseData[id]["PICKUP"] = createPickup ( x, y, z, 3, 1272, 0 )
				end
			
			else
				outputChatBox("#ff0000✖️ #ffffffShoma Dar Hale Hazer Mostajer Yek Khane Hastid!", thePlayer, 255, 0, 0,true)
			end
		end
	end
end)


-- /sellhouse --

addCommandHandler("sellhouse", function(thePlayer)

	if(getElementData(thePlayer, "house:lastvisit")) and (getElementData(thePlayer, "house:lastvisit") ~= false)  then
		local house = getElementData(thePlayer, "house:lastvisit")
		if(house) then
			local id = house
			local owner = houseData[id]["OWNER"]
			if(owner ~= getPlayerName(thePlayer)) then
				outputChatBox("#ff0000✖️ #ffffffShoma Saheb in Khane Nistid!", thePlayer, 255, 0, 0,true)
			else
				local price = houseData[id]["PRICE"]
				setHouseData(id, "OWNER", "no-one")
				setHouseData(id, "RENTABLE", 0)
				setHouseData(id, "RENTALPRICE", 0)
				setHouseData(id, "MONEY", 0)
				setHouseData(id, "WEAP1", 0)
				setHouseData(id, "WEAP2", 0)
				setHouseData(id, "WEAP3", 0)
				setHouseData(id, "LOCKED", 0)
				accSys:SetPlayerData(thePlayer, "pHouse", 0)
				--exports.Logs:newLog("SellHouse","Player "..getPlayerName(thePlayer).." House ID "..id.." Ra $"..math.floor(price/100*sellhouse_value).." Sell Dad")
				outputChatBox("Shoma Khane Khod Ra Be Server Frookhtid Va $"..math.floor(price/100*sellhouse_value).." Daryaft Kardid!", thePlayer, 0, 255, 0,true)
				givePlayerMoney(thePlayer, math.floor(price/100*sellhouse_value))
				accSys:SetPlayerData(thePlayer, "pPhousekey", 0)
				accSys:SetPlayerData(thePlayer, "pSpawn", 0)
				local x , y , z = getElementPosition(houseData[id]["PICKUP"])
				destroyElement(houseData[id]["PICKUP"])
				houseData[id]["PICKUP"] = createPickup ( x, y, z, 3, 1273, 0 )
				end
		end
	end
end)


-- /asellhouse --

addCommandHandler("asellhouse", function(thePlayer)
	if tonumber(accSys:GetPlayerData(thePlayer,"pAdmin")) < 10  then
		return false
	end
	if(getElementData(thePlayer, "house:lastvisit")) and (getElementData(thePlayer, "house:lastvisit") ~= false)  then
		local house = getElementData(thePlayer, "house:lastvisit")
		if(house) then
			local id = house
			local owner = houseData[id]["OWNER"]
			local price = houseData[id]["PRICE"]
			setHouseData(id, "OWNER", "no-one")
			setHouseData(id, "RENTABLE", 0)
			setHouseData(id, "RENTALPRICE", 0)
			setHouseData(id, "MONEY", 0)
			setHouseData(id, "WEAP1", 0)
			setHouseData(id, "WEAP2", 0)
			setHouseData(id, "WEAP3", 0)
			setHouseData(id, "LOCKED", 0)
			--exports.Logs:newLog("SellHouse","Admin "..getPlayerName(thePlayer).." House ID "..id.." Ra Ba Server Sell Dad!")
			outputChatBox("Shoma In Khane Ra Be Server Sell Dadid!", thePlayer, 0, 255, 0,true)

			setElementModel(houseData[id]["PICKUP"], 1273)
			
			
			local query = dbQuery(accSys:getMySQLC(), "SELECT * FROM accounts;" )
			local result, numrows = dbPoll(query, dbpTime)
			if (result and numrows > 0) then
				for index, row in pairs(result) do
					local pNamesh = row['pName']
					local pRented = row['pRented']
					local sefr = 0
					-- dBase haye owner 0 She (offline) 
					if pNamesh == owner then
						local pID = row['pID']
						local query = dbQuery(accSys:getMySQLC(), "UPDATE `accounts` SET `pPhousekey` = '"..tonumber(sefr).."' WHERE `pID` = '"..tonumber(pID).."'")
						dbFree(query)
						local query = dbQuery(accSys:getMySQLC(), "UPDATE `accounts` SET `pSpawn` = '"..tonumber(sefr).."' WHERE `pID` = '"..tonumber(pID).."'")
						dbFree(query)
						local query = dbQuery(accSys:getMySQLC(), "UPDATE `accounts` SET `pHouse` = '"..tonumber(sefr).."' WHERE `pID` = '"..tonumber(pID).."'")
						dbFree(query)
					end
				end
			end
		end
	end
end)

-- /deletehouse -- 
addCommandHandler("deletehouse", function(thePlayer, cmd, id)
	if(hasObjectPermissionTo ( thePlayer, "function.kickPlayer", false ) ) then
		id = tonumber(id)
		if not(id) then return end
		if not(house[id]) then
			sendPlayerMessage("Khane'i Ba ID "..id.." Peyda Nashod!", thePlayer, 255, 0, 0)
			return
		end
		local query = dbQuery(handler, "DELETE FROM houses WHERE ID = '"..id.."';")
		local result = dbPoll(query, dbpTime)
		if(result) then
			local query = dbQuery(accSys:getMySQLC(), "SELECT * FROM accounts;" )
			local result, numrows = dbPoll(query, dbpTime)
			if (result and numrows > 0) then
				for index, row in pairs(result) do
					local pRented = row['pRented']
					local pPhousekey = row["pPhousekey"]
					if pRented == tonumber(id) then
						local pID = row["pID"]
						local myQH = dbQuery(accSys:getMySQLC(), "UPDATE `accounts` SET `pRented` = '0' WHERE `pID` = '"..pID.."'")
						dbFree(myQH)
					end
					
					if pPhousekey == tonumber(id) then
						local pID = row["pID"]
						local myQH = dbQuery(accSys:getMySQLC(), "UPDATE `accounts` SET `pPhousekey` = '0' WHERE `pID` = '"..pID.."'")
						dbFree(myQH)
					end
				end
			end
			dbFree(query)
			
			destroyElement(houseData[id]["PICKUP"])
			--destroyElement(houseIntData[id]["PICKUP"])
			houseData[id] = nil
			houseIntData[id] = nil
			destroyElement(house[id])
			destroyElement(houseInt[id])
			sendPlayerMessage("Khane Shomare "..id.." Ba Movafaghiyat Pak Shod!", thePlayer, 0, 255, 0)
			house[id] = false
		else
			error("Khane Shomare "..id.." Sakhte Shod, Vali Dar Database Sabt Nashod!")
		end
	else
		sendPlayerMessage("Shoma Admin Nistid!", thePlayer, 255, 0, 0)
	end
end)
-- /househelp --

addCommandHandler("househelp", function(thePlayer)
outputChatBox ( "#d5e3e3▬▬▬▬(#2BEC2B Dastorat House #d5e3e3)▬▬▬▬", thePlayer, 230,0,0 ,true)
	outputChatBox("#00ffff/buyhouse: #ffffffKharidan Khane, #00ffff/sellhouse: #ffffffForokhtan Khane be Server.", thePlayer, 0, 255, 255,true)
	outputChatBox("#00ffff/rent: #ffffffEjare Kardan khane, #00ffff/unrent: #ffffffLaghv Ejare kardan Khane.", thePlayer, 0, 255, 255,true)
	outputChatBox("#00ffff/in: #ffffffVared Shodan Be Khane, #00ffff/out: #ffffffKharej Shodan Be Khane.", thePlayer, 0, 255, 255,true)
    outputChatBox ( "#d5e3e3▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬", thePlayer, 230,0,0 ,true)
end)

-- INSERT INTO dbs_housesystem.houses (X, Y, Z, INTERIOR, INTX, INTY, INTZ, MONEY, WEAP1, WEAP2, WEAP3) values("0.1", "0.1", "0.1", "5", "0.2", "0.2", "0.2", "2000", "46,1", "22,200", "25, 200")

--------------------
-- BIND FUNCTIONS --
--------------------

function togglePlayerInfomenue(thePlayer, key, state, id)
	if(id) then
		local locked = houseData[id]["LOCKED"]
		local rentable = houseData[id]["RENTABLE"]
		local rentalprice = houseData[id]["RENTALPRICE"]
		local owner = houseData[id]["OWNER"]
		local price = houseData[id]["PRICE"]
		local x, y, z = getElementPosition(house[id])
		local house = getPlayerRentedHouse(thePlayer)
		if(house ~= false) then house = true end
		local isrentedin = isPlayerRentedHouse(thePlayer, id)
		triggerClientEvent(thePlayer, "onClientHouseSystemInfoMenueOpen", thePlayer, owner, x, y, z, price, locked, rentable, rentalprice, id, house, isrentedin)
	end
end

function togglePlayerHousemenue(thePlayer, key, state, id)
	if(id) then
		if(getElementInterior(thePlayer) ~= 0) then
			local locked = houseData[id]["LOCKED"]
			local money = houseData[id]["MONEY"]
			local weap1 = houseData[id]["WEAPONS"][1]
			local weap2 = houseData[id]["WEAPONS"][2]
			local weap3 = houseData[id]["WEAPONS"][3]
			local rentable = houseData[id]["RENTABLE"]
			local rent = houseData[id]["RENTALPRICE"]
			local tenands = getHouseTenands(id)
			local owner = false
			local owner = false
			if(getPlayerName(thePlayer) == houseData[id]["OWNER"]) then
				owner = true
			end
			local canadd = canAddHouseTenand(id)
			triggerClientEvent(thePlayer, "onClientHouseSystemMenueOpen", thePlayer, owner, locked, money, weap1, weap2, weap3, id, rentable, rent, tenands, canadd)
		end
	else
		triggerClientEvent(thePlayer, "onClientHouseSystemMenueOpen", thePlayer )
	end
end

-------------------------------
-- HOUSE CREATION ON STARTUP --
-------------------------------

-- BUILDHOUSE FUNCTION --

local function buildHouse(id, x, y, z, interior, intx, inty, intz, money, weapons, locked, price, owner, rentable, rentalprice, rent1, rent2, rent3, rent4, rent5, rent6, rent7, rent8, rent9, rent10, rent11, rent12, rent13, rent14, rent15, rent16, rent17, rent18, rent19, rent20)
	if(id) and (x) and(y) and (z) and (interior) and (intx) and (inty) and (intz) and (money) and (weapons) then
		houseid = id
		house[id] = createColSphere(x, y, z, 1.5) -- This is the house, hell yeah
		houseData[id] = {} 
		local house = house[id] -- I'm too lazy...
		setElementData(house, "house", true) -- Just for client code only 
		--[[		
			local houseIntPickup = createPickup(intx, inty, intz, 3, 1318, 0)
			setElementInterior(houseIntPickup, interior)
			setElementDimension(houseIntPickup, id)
		]]--
		houseInt[id] = createColSphere(intx, inty, intz, 1.5) -- And this is the Exit
		setElementInterior(houseInt[id], interior)
		setElementDimension(houseInt[id], id) -- The House Dimension is the house ID
		setElementData(houseInt[id], "house", false)
		--------------------
		-- EVENT HANDLERS --
		--------------------
	
		-- IN --
		addEventHandler("onColShapeHit", house, function(hitElement)
			if(getElementType(hitElement) == "player") then
				setElementData(hitElement, "house:lastvisit", id)
				bindKey(hitElement, open_key, "down", togglePlayerInfomenue, id)
				exports["[4L]Notification"]:addNotification(hitElement, "Baraye Baz Kardan Menu House Dokme H Ro Bezan!" , 'info')
			end
		end)
		
		addEventHandler("onColShapeLeave", house, function(hitElement)
			if(getElementType(hitElement) == "player") then
				setElementData(hitElement, "house:lastvisit", false)
				unbindKey(hitElement, open_key, "down", togglePlayerInfomenue, id)
				--outputChatBox(id)
			end
		end)
		
		-- OUT --
		
		addEventHandler("onColShapeHit", houseInt[id], function(hitElement, dim)
			if(dim == true) then
				if(getElementType(hitElement) == "player") then
					unbindKey(hitElement, open_key, "down", togglePlayerInfomenue, id)
					setElementData(hitElement, "house:lastvisitINT", id)
					if(houseData[id]["OWNER"] == getPlayerName(hitElement)) or (isPlayerRentedHouse(hitElement, id) == true) then
						bindKey(hitElement, open_key, "down", togglePlayerHousemenue, id)
					end
					--outputChatBox(id)
				end
			end
		end)
		
		addEventHandler("onColShapeLeave", houseInt[id], function(hitElement, dim)
			if(dim == true) then
				if(getElementType(hitElement) == "player") then
					setElementData(hitElement, "house:lastvisitINT", false)
					if(houseData[id]["OWNER"] == getPlayerName(hitElement)) or (isPlayerRentedHouse(hitElement, id) == true) then
						unbindKey(hitElement, open_key, "down", togglePlayerHousemenue, id)
					end
					--outputChatBox(id)
				end
			end
		end)
		
		-- Set data for HOUSE --
		houseData[id]["HOUSE"] = house
		houseData[id]["DIM"] = id
		houseData[id]["MONEY"] = money
		houseData[id]["WEAPONS"] = weapons
		houseData[id]["INTHOUSE"] = houseInt[id]
		houseData[id]["LOCKED"] = locked
		houseData[id]["PRICE"] = price
		houseData[id]["OWNER"] = owner
		houseData[id]["X"] = x
		houseData[id]["Y"] = y
		houseData[id]["Z"] = z
		houseData[id]["RENTABLE"] = rentable
		houseData[id]["RENTALPRICE"] = rentalprice
		houseData[id]["RENT1"] = rent1
		houseData[id]["RENT2"] = rent2
		houseData[id]["RENT3"] = rent3
		houseData[id]["RENT4"] = rent4
		houseData[id]["RENT5"] = rent5
		houseData[id]["RENT6"] = rent6
		houseData[id]["RENT7"] = rent7
		houseData[id]["RENT8"] = rent8
		houseData[id]["RENT9"] = rent9
		houseData[id]["RENT10"] = rent10
		houseData[id]["RENT11"] = rent11
		houseData[id]["RENT12"] = rent12
		houseData[id]["RENT13"] = rent13
		houseData[id]["RENT14"] = rent14
		houseData[id]["RENT15"] = rent15
		houseData[id]["RENT16"] = rent16
		houseData[id]["RENT17"] = rent17
		houseData[id]["RENT18"] = rent18
		houseData[id]["RENT19"] = rent19
		houseData[id]["RENT20"] = rent20
		-- HOUSE PICKUP --
		local housePickup
		if(owner ~= "no-one") then
			housePickup = createPickup(x, y, z-0.5, 3, 1272, 100)
		else
			housePickup = createPickup(x, y, z-0.5, 3, 1273, 100)
		end
		-- SET THE DATA --
		houseData[id]["PICKUP"] = housePickup
		
		setElementData(house, "PRICE", price)
		setElementData(house, "OWNER", owner)
		setElementData(house, "LOCKED", locked)
		setElementData(house, "ID", id)
		setElementData(house, "RENTABLE", rentable)
		setElementData(house, "RENTALPRICE", rentalprice)
		
		-- SET DATA FOR HOUSEINTERIOR --
		houseIntData[id] = {}
		houseIntData[id]["OUTHOUSE"] = houseData[id]["HOUSE"]
		houseIntData[id]["INT"] = interior
		houseIntData[id]["X"] = intx
		houseIntData[id]["Y"] = inty
		houseIntData[id]["Z"] = intz
		houseIntData[id]["PICKUP"] = houseIntPickup
		-- outputServerLog("House with ID "..id.." created sucessfully!")
		buildEndTick = getTickCount()
		-- TRIGGER TO ALL CLIENTS THAT THE HOUSE HAS BEEN CREATEEEEEEEEEEEEEEEEEEEEEEED --
		setTimer(triggerClientEvent, 1000, 1, "onClientHouseSystemColshapeAdd", getRootElement(), house)
	else
		if not(id) then
			error("Arguments @buildHouse not valid! There is no Houseid!")
		else
			error("Arguments @buildHouse not valid! Houseid = "..id)
		end
	end	
end



-- HOUSE DATABASE EXECUTION --

function housesys_startup()
	if(created == true) then
		error("Houses Allready created!")
		return
	end
	buildStartTick = getTickCount()
	local query = dbQuery(handler, "SELECT * FROM houses;" )
	local result, numrows = dbPoll(query, dbpTime)
	if (result and numrows > 0) then
		for index, row in pairs(result) do
			local id = row['ID']
			local x, y, z = row['X'], row['Y'], row['Z']
			local int, intx, inty, intz = row['INTERIOR'], row['INTX'], row['INTY'], row['INTZ']
			local money, weap1, weap2, weap3 = row['MONEY'], row['WEAP1'], row['WEAP2'], row['WEAP3']
			local locked = row['LOCKED']
			local price = row['PRICE']
			local owner = row['OWNER']
			local rentable = row['RENTABLE']
			local rentalprice = row['RENTALPRICE']
			local rent1, rent2, rent3, rent4, rent5, rent6,rent7,rent8,rent9,rent10,rent11,rent12,rent13,rent14,rent15,rent16,rent17,rent18,rent19,rent20 = row['RENT1'],row['RENT2'], row['RENT3'], row['RENT4'], row['RENT5'], row['RENT6'], row['RENT7'], row['RENT8'], row['RENT9'], row['RENT10'], row['RENT11'], row['RENT12'], row['RENT13'], row['RENT14'], row['RENT15'], row['RENT16'], row['RENT17'], row['RENT18'], row['RENT19'], row['RENT20']
			local weapontable = {}
			weapontable[1] = weap1
			weapontable[2] = weap2
			weapontable[3] = weap3
			buildHouse(id, x, y, z, int, intx, inty, intz, money, weapontable, locked, price, owner, rentable, rentalprice, rent1, rent2, rent3, rent4, rent5, rent6,rent7,rent8,rent9,rent10,rent11,rent12,rent13,rent14,rent15,rent16,rent17,rent18,rent19,rent20)
		end
		dbFree(query)
	else
		error("Houses Table not Found/empty!")
	end
	created = true
	setTimer(function()
		local elapsed = (buildEndTick-buildStartTick)
		outputServerLog("It took "..(elapsed/1000).." seconds to build all houses.")
	end, 1000, 1)
end

-- House Data array set --

function setHouseData(ID, typ, value)
	-- Security array -- 
	houseData[ID][typ] = value
	setElementData(house[ID], typ, value)
	if(saveableValues[typ]) then
		local query = dbQuery(handler, "UPDATE houses SET "..saveableValues[typ].." = '"..value.."' WHERE ID = '"..ID.."';" )
		local result = dbPoll(query, dbpTime)
		if(result) then
			dbFree(query)
		else
			error("Can't save Data: "..typ.." with the value: "..value.." for house ID "..ID.."!")
		end
	end
end


--------------------
-- EVENT HANDLERS --
--------------------

-- INFO RENT -

addEventHandler("onHouseSystemInfoRent", getRootElement(), function(id, value)
	if(houseData[id]) then
		if(value == true) then
			executeCommandHandler("rent", source)
		else
			executeCommandHandler("unrent", source)
		end
	end
end)


-- INFO ENTER --

addEventHandler("onHouseSystemInfoEnter", getRootElement(), function(id)
	if(houseData[id]) then
		executeCommandHandler("in", source)
	end
end)

-- INFO BUY --
addEventHandler("onHouseSystemInfoBuy", getRootElement(), function(id, value)
	if(houseData[id]) then
		if(value == true) then
			executeCommandHandler("buyhouse", source)
		else
			executeCommandHandler("sellhouse", source)
		end
	end
end)



-- TENAND REMOVE --

addEventHandler("onHouseSystemTenandRemove", getRootElement(), function(id, value)
	if(houseData[id]) then
		local sucess = removeHouseTenand(id, value)
		if(sucess == true) then
			outputChatBox("#00ff00☑️ #ffffffShoma "..value.." Ra Laghv Ejare Kardid!", source, 0, 255, 0,true)
			triggerClientEvent(source, "onClientHouseSystemMenueUpdate", source, "TENANDS", getHouseTenands(id))
			-- dBase rent hash 0 She (offline) 
			local query = dbQuery(accSys:getMySQLC(), "SELECT * FROM accounts;" )
			local result, numrows = dbPoll(query, dbpTime)
			if (result and numrows > 0) then
				for index, row in pairs(result) do
					local pName = row['pName']
					if pName == value then
						local sefr = 0
						local pID2 = row['pID']
						local query = dbQuery(accSys:getMySQLC(), "UPDATE `accounts` SET `pSpawn` = '"..tonumber(sefr).."' WHERE `pID` = '"..tonumber(pID2).."'")
						dbFree(query)
						local query = dbQuery(accSys:getMySQLC(), "UPDATE `accounts` SET `pRented` = '"..tonumber(sefr).."' WHERE `pID` = '"..tonumber(pID2).."'")
						dbFree(query)
					end
				end
			end	
			-- dBase rent hash 0 She 	
			for k, hame_Playera	in ipairs (getElementsByType("player")) do	
				if getPlayerName(hame_Playera) == value then
					accSys:SetPlayerData(hame_Playera, "pRented", 0)
					accSys:SetPlayerData(hame_Playera, "pSpawn", 0)
				end
			end
		end
	end
end)



-- SET RENTALPRICE --

addEventHandler("onHouseSystemRentalprice", getRootElement(), function(id, value)
	if(houseData[id]) then
		local oldvalue = tonumber(houseData[id]["RENTALPRICE"])
		if(oldvalue < value) then
			local tenands = getHouseTenands(id)
			local users = {}
			for i = 1, 20, 1 do
				if(tenands[i] ~= "no-one") then
					users[i] = tenands[i]
				end
			end
			
		end
		setHouseData(id, "RENTALPRICE", value)
		outputChatBox("#00ff00☑️ #ffffffMablagh Ejare Khane Shoma Be #00ff00"..value.."$ #ffffffTaghir Yaft!", source, 0, 255, 0,true)
		triggerClientEvent(source, "onClientHouseSystemMenueUpdate", source, "RENTALPRICE", value)
	end
end)

-- RENTABLE SWITCH --
addEventHandler("onHouseSystemRentableSwitch", getRootElement(), function(id)
	if(houseData[id]) then
		local state = tonumber(houseData[id]["RENTABLE"])
		if(state == 0) then
			setHouseData(id, "RENTABLE", 1)
			triggerClientEvent(source, "onClientHouseSystemMenueUpdate", source, "RENTABLE", true)
			outputChatBox("#00ff00☑️ #ffffffKhane Shoma Ham Aknoon Ghader Be Mostajer Dashtan Ast!", source, 0, 255, 0,true)
		else
			setHouseData(id, "RENTABLE", 0)
			triggerClientEvent(source, "onClientHouseSystemMenueUpdate", source, "RENTABLE", false)
			outputChatBox("#00ff00☑️ #ffffffKhane Shoma Ham Aknoon Ghader Be Mostajer Dashtan Nist!", source, 0, 255, 0,true)
		end
	end
end)


-- CREATE HOUSE --

addEventHandler("onHouseSystemHouseCreate", getRootElement(), function(x, y, z, int, intx, inty, intz, price)
	local query = dbQuery(handler, "INSERT INTO houses (X, Y, Z, INTERIOR, INTX, INTY, INTZ, PRICE) values ('"..x.."', '"..y.."', '"..z.."', '"..int.."', '"..intx.."', '"..inty.."', '"..intz.."', '"..price.."');")
	local result, numrows = dbPoll(query, dbpTime)
	if(result) then
		local newid = houseid+1
		outputChatBox("Khane Shomare "..newid.." Ba Movafaghiyat Sakhte Shod!", source, 0, 255, 0)
		local weapontable = {}
		weapontable[1] = 0
		weapontable[2] = 0
		weapontable[3] = 0
		buildHouse(newid, x, y, z, int, intx, inty, intz, 0, weapontable, 0, price, "no-one", 0, 0, "no-one", "no-one", "no-one", "no-one", "no-one", "no-one", "no-one", "no-one", "no-one", "no-one", "no-one", "no-one", "no-one", "no-one", "no-one", "no-one", "no-one", "no-one", "no-one", "no-one")
	else
		outputChatBox("Khata Dar Sakht Khane!", source, 255, 0, 0)
		error("House "..(houseid+1).." could not create!")
	end
end)

-- WITHDRAW WEAPON --

addEventHandler("onHouseSystemWeaponWithdraw", getRootElement(), function(id, value)
	local weapons = houseData[id]["WEAPONS"]
	if(gettok(weapons[value], 1, ",")) then
		local weapon, ammo = gettok(weapons[value], 1, ","), gettok(weapons[value], 2, ",")
		giveWeapon(source, weapon, ammo, true)
		outputChatBox("#00ff00☑️ #ffffffShoma Aslahe Slot #00ff00"..value.."#ffffff Ra Bardashtid!", source, 0, 255, 0,true)
		weapons[value] = 0
		setHouseData(id, "WEAPONS", weapons)
		setHouseData(id, "WEAP1", weapons[1])
		setHouseData(id, "WEAP2", weapons[2])
		setHouseData(id, "WEAP3", weapons[3])
		triggerClientEvent(source, "onClientHouseSystemMenueUpdate", source, "WEAPON", value, 0)
	end
end)

-- DEPOSIT WEAPON --


addEventHandler("onHouseSystemWeaponDeposit", getRootElement(), function(id, value)
	local weapons = houseData[id]["WEAPONS"]
	if(tonumber(weapons[value]) == 0) then
		local weapon = getPedWeapon(source)
		local ammo = getPedTotalAmmo(source)
		if(weapon) and (ammo) and(weapon ~= 0) and (ammo ~= 0) then 
			weapons[value] = weapon..", "..ammo
			takeWeapon(source, weapon)
			outputChatBox("#00ff00☑️ #ffffffShoma Aslahe #00ff00"..getWeaponNameFromID(weapon).."#ffffff Ra Dar Weapon Box Gozashtid!", source, 0, 255, 0,true)
			setHouseData(id, "WEAPONS", weapons)
			setHouseData(id, "WEAP1", weapons[1])
			setHouseData(id, "WEAP2", weapons[2])
			setHouseData(id, "WEAP3", weapons[3])
			triggerClientEvent(source, "onClientHouseSystemMenueUpdate", source, "WEAPON", value, weapons[value])
		else
			outputChatBox("#ff0000✖️ #ffffffShoma Aslahe Nadarid!", source, 255, 0, 0,true)
		end
	else
		outputChatBox("Dar Hal Hazer Yek Aslahe Dar In Slot Voojod Darad!", source, 255, 0, 0)
	end
end)

-- LOCK HOUSE --

addEventHandler("onHouseSystemHouseLock", getRootElement(), function(id)
	local state = tonumber(houseData[id]["LOCKED"])
	if(state == 1) then
		setHouseData(id, "LOCKED", 0)
		outputChatBox("#00ff00☑️ #ffffffDar Khane Shoma #00ff00Baz #ffffffShod!", source, 0, 255, 0,true)
		--triggerClientEvent(source, "onClientHouseSystemMenueUpdate", source, "LOCKED", 0)
	else
		setHouseData(id, "LOCKED", 1)
		outputChatBox("#00ff00☑️ #ffffffDar Khane Shoma #ff0000Ghofl #ffffffShod!", source, 0, 255, 255,true)
		--triggerClientEvent(source, "onClientHouseSystemMenueUpdate", source, "LOCKED", 1)
	end
end)

-- DEPOSIT MONEY --

addEventHandler("onHouseSystemHouseDeposit", getRootElement(), function(id, value)
	if(value > getPlayerMoney(source)-1) then return end
	setHouseData(id, "MONEY", tonumber(houseData[id]["MONEY"])+value)
	outputChatBox("#00ff00☑️ #ffffffShoma Mablagh #00ff00$"..value.." #ffffffDar Cash Box Gozashtid!", source, 0, 255, 0,true)
	triggerClientEvent(source, "onClientHouseSystemMenueUpdate", source, "MONEY", tonumber(houseData[id]["MONEY"]))
	givePlayerMoney(source, -value)
end)


-- WITHDRAW MONEY --

addEventHandler("onHouseSystemHouseWithdraw", getRootElement(), function(id, value)
	local money = tonumber(houseData[id]["MONEY"])
	if(money < value) then
		outputChatBox("#ff0000✖️ #ffffffShoma In Meghdar Pool Dar Cash Box Nadarid!", source, 255, 0, 0,true)
		return
	end
	setHouseData(id, "MONEY", tonumber(houseData[id]["MONEY"])-value)
	outputChatBox("#00ff00☑️ #ffffffShoma Mablagh #00ff00$"..value.."#ffffff Az Cash Box Bardashtid!", source, 0, 255, 0,true)
	triggerClientEvent(source, "onClientHouseSystemMenueUpdate", source, "MONEY", money-value)
	givePlayerMoney(source, value)
end)


----------------------------
-- SETTINGS AND FUNCTIONS --
----------------------------


-- FADE PLAYERS POSITION --
local fadeP = {}
function setInPosition(thePlayer, x, y, z, interior, typ, dim)
	if not(thePlayer) then return end
	if (getElementType(thePlayer) == "vehicle") then return end
	if(isPedInVehicle(thePlayer)) then return end
	if not(x) or not(y) or not(z) then return end
	if not(interior) then interior = 0 end
	if(fadeP[thePlayer] == 1) then return end
	fadeP[thePlayer] = 1
	fadeCamera(thePlayer, false)
	setElementFrozen(thePlayer, true)
	setTimer(
		function()
		fadeP[thePlayer] = 0
		setElementPosition(thePlayer, x, y, z)
		setElementInterior(thePlayer, interior)
		if(dim) then setElementDimension(thePlayer, dim) end
		fadeCamera(thePlayer, true)
		if not(typ) then
			setElementFrozen(thePlayer, false)
		else
			if(typ == true)  then
				setTimer(setElementFrozen, 1000, 1, thePlayer, false)
			end
		end
	end, 1000, 1)
end


-- canAddHouseTenand
-- Checks if there is a free slot in the house

function canAddHouseTenand(id)
	if not(houseData[id]) then return false end
	for i = 1, 20, 1 do
		local name = houseData[id]["RENT"..i]
		if(name == "no-one") then
			return true, i
		end
	end
	return false;
end

-- addHouseTenand
-- Adds a player to a house as tenand

function addHouseTenand(player, id)
	if not(houseData[id]) then return false end
	for i = 1, 20, 1 do
		local name = houseData[id]["RENT"..i]
		if(name == "no-one") then
			setHouseData(id,"RENT"..i, getPlayerName(player))
			return true, i
		end
	end
	return false;
end

-- removeHouseTenand
-- Removes a player from a house

function removeHouseTenand(id, player)
	if not(houseData[id]) then return false end
	if(type(player) == "string") then
		for i = 1, 20, 1 do
			local name = houseData[id]["RENT"..i]
			if(name == player) then
				setHouseData(id,"RENT"..i,"no-one")
				return true
			end
		end
	else
		for i = 1, 20, 1 do
			local name = houseData[id]["RENT"..i]
			if(name == getPlayerName(player)) then
				setHouseData(id,"RENT"..i,"no-one")
				return true
			end
		end
	end
	return false;
end

-- getHouseTenands(houseid)
-- Returns a table within all tenands in this house 

function getHouseTenands(id)
	if not(houseData[id]) then return false end
	local rent = {}
	for i = 1, 20, 1 do
		rent[i] = houseData[id]["RENT"..i]
	end
	return rent;
end

-- getPlayerRentedHouse
-- Gets the House where a player is rented in --

function getPlayerRentedHouse(thePlayer)
	for index, house in pairs(getElementsByType("colshape")) do
		if(getElementData(house, "house") == true) and (getElementData(house, "ID")) then
			local id = tonumber(getElementData(house, "ID"))
			if not(id) then return false end
			local rent = {}
			for i = 1, 20, 1 do
				rent[i] = houseData[id]["RENT"..i]
			end
			for index, player in pairs(rent) do
				if(player == getPlayerName(thePlayer)) then
					return id;
				end
			end
		end
	end
	return false;
end


		

-- isPlayerRentedHouse
-- Checks if a player is rented in a specific house

function isPlayerRentedHouse(thePlayer, id)
	if not(houseData[id]) then return false end
	local rent = {}
	for i = 1, 20, 1 do
		rent[i] = houseData[id]["RENT"..i]
	end
	for index, player in pairs(rent) do
		if(player == getPlayerName(thePlayer)) then
			return true;
		end
	end
	return false;
end

-- Teleport Kardan Be House ID
function borobeHouse (thePlayer, command, id1)
	if accSys:GetPlayerData(thePlayer,"pAdmin") < 2 then
		sendPlayerMessage("#ff0000Shoma Dastresi Be In Dastoor Nadarid!", thePlayer, 255, 255, 255, true)
		return false
	end
find = "nashod"
  local query = dbQuery(handler, "SELECT * FROM houses;" )
  local result, numrows = dbPoll(query, dbpTime)
  if id1 then
    for index, row in pairs(result) do
      id2 = row['ID']  
        if  tonumber(id1)==tonumber(id2) then  
		 local x,y,z = tonumber(row['X']), tonumber(row['Y']), tonumber(row['Z'])
			setElementPosition(thePlayer, x,y,z)
			sendPlayerMessage("#00ff00Shoma Be House ID "..id1.." Teleport Shodid!", thePlayer, 255, 255, 255, true)
			find = "shod"
		end
	end
if find~= "shod" then
  sendPlayerMessage("ID House Peyda Nashod!",thePlayer,255,0,0)
end
else
	sendPlayerMessage("#C0C0C0Syntax: /gotohouse <House-ID>", thePlayer, 255, 255, 255, true)
end
end
addCommandHandler("gotohouse", borobeHouse)

function findkonhouse (thePlayer, command, id1)
	--if accSys:GetPlayerData(thePlayer,"pAdmin") < 2 then
		--sendPlayerMessage("#ff0000Shoma Dastresi Be In Dastoor Nadarid!", thePlayer, 255, 255, 255, true)
		--return false
	--end
find = "nashod"
  local query = dbQuery(handler, "SELECT * FROM houses;" )
  local result, numrows = dbPoll(query, dbpTime)
  if id1 then
    for index, row in pairs(result) do
      id2 = row['ID']  
        if  tonumber(id1)==tonumber(id2) then  
		 local x,y,z = tonumber(row['X']), tonumber(row['Y']), tonumber(row['Z'])
			--setElementPosition(thePlayer, x,y,z)
			local fblip = createBlip (x,y,z,0)
			local fmarker = createMarker(x,y,z,"checkpoint",1.50,0,255,0,255,thePlayer)
			sendPlayerMessage("#00ff00[Find-House]: #ffffffShoma House ID #00ff00"..id1.."#ffffff Ra Find Kardid!#00ff00 ([/cfindhouse] Baraye Pak Kardan FindHouse)", thePlayer, 255, 255, 255, true)
			addEventHandler("onMarkerHit",fmarker,
			function( thePlayer )
				destroyElement(fblip)
				destroyElement(fmarker)
			end)
			addCommandHandler("cfindhouse",
			function( thePlayer )
				destroyElement(fblip)
				destroyElement(fmarker)
				outputChatBox("#00ff00[Find-House]: #ffffffFindHouse Pak Shod!",thePlayer,255,255,255,true)
			end)
			find = "shod"
		end
	end
if find~= "shod" then
  sendPlayerMessage("#00ff00[Find-House]: #ffffffID House Peyda Nashod!",thePlayer,255,0,0)
end
else
	sendPlayerMessage("#C0C0C0Syntax: /findhouse <House-ID>", thePlayer, 255, 255, 255, true)
end
end
addCommandHandler("findhouse", findkonhouse)


addCommandHandler("gotoprent",
function ( thePlayer, command, player )
	if accSys:GetPlayerData(thePlayer, "pAdmin") >= 10 then
		if player then
		local find = miscSys:findPlayer ( thePlayer,player )
			if find then
				if accSys:GetPlayerData(find, "pRented") >= 10 then
					if houseData[tonumber(accSys:GetPlayerData(find, "pRented"))] then
						local targetPlayer = getPlayerName ( find )
						setElementPosition(thePlayer,houseData[tonumber(accSys:GetPlayerData(find, "pRented"))]["X"],houseData[tonumber(accSys:GetPlayerData(find, "pRented"))]["Y"],houseData[tonumber(accSys:GetPlayerData(find, "pRented"))]["Z"])
						sendPlayerMessage("#00ff00[Done]: #ffffff Shoma Be House Player #00ff00"..targetPlayer.." #ffffffGoto Kardid!", thePlayer, 255, 255, 255, true)
					else
						sendPlayerMessage("#ff0000[Error]: #ffffffKhane i Ke In Player Rent Karde , Peyda Nashod!", thePlayer, 255, 255, 255, true)
					end
				else
					sendPlayerMessage("#ff0000[Error]: #ffffffIn Player Jayi Ro Rent Nakarde!", thePlayer, 255, 255, 255, true)
				end
			end
		else
			sendPlayerMessage("#C0C0C0Syntax: /gotoprent <PartOfName/ID>", thePlayer, 0, 255, 0,true)
		end
	end
end)

addCommandHandler("gotophouse",
function ( thePlayer, command, player )
	if accSys:GetPlayerData(thePlayer, "pAdmin") >= 10 then
		if player then
		local find,yaru = miscSys:findOfflinePlayer ( player,"pPhousekey" )
			if find then
				if tonumber(find) > 10 then
					if houseData[tonumber(find)] then
						setElementPosition(thePlayer,houseData[tonumber(find)]["X"],houseData[tonumber(find)]["Y"],houseData[tonumber(find)]["Z"])
						sendPlayerMessage("#00ff00[Done]: #ffffff Shoma Be House Player #00ff00"..yaru.." #ffffffGoto Kardid!", thePlayer, 255, 255, 255, true)
					else
						sendPlayerMessage("#ff0000[Error]: #ffffffKhane i Ke In Player Kharidari Karde , Peyda Nashod!", thePlayer, 255, 255, 255, true)
					end
				else
					sendPlayerMessage("#ff0000[Error]: #ffffffIn Player Jayi Ro Nakharide!", thePlayer, 255, 255, 255, true)
				end
			else
				sendPlayerMessage("#C0C0C0Yaft Nashod!", thePlayer, 0, 255, 0,true)
			end
		else
			sendPlayerMessage("#C0C0C0Syntax: /gotophouse <PartOfName/ID>", thePlayer, 0, 255, 0,true)
		end
	end
end)

addCommandHandler("ram", function(thePlayer)
	if(getElementData(thePlayer, "house:lastvisit")) and (getElementData(thePlayer, "house:lastvisit") ~= false)  then
		local house = getElementData(thePlayer, "house:lastvisit")
		if(house) then
			if not (tonumber(accSys:GetPlayerData(thePlayer, "pFaction")) > 0 and tonumber(accSys:GetPlayerData(thePlayer, "pFaction")) < 4) then
			outputChatBox("#ff0000✖️ #ffffffBaraye Inkar Bayad Police Bashid!", thePlayer, 255, 255, 255, true)
			return false
			end
			local id = tonumber(house)
			local int, intx, inty, intz, dim = houseIntData[id]["INT"], houseIntData[id]["X"], houseIntData[id]["Y"], houseIntData[id]["Z"], id
			setElementData(thePlayer, "house:in", true)
			setInPosition(thePlayer, intx, inty, intz, int, false, dim)
			unbindKey(thePlayer, open_key, "down", togglePlayerInfomenue, id)
			setElementData(thePlayer, "house:lastvisitINT", id)
			if(houseData[id]["OWNER"] == getPlayerName(thePlayer)) or (isPlayerRentedHouse(thePlayer, id) == true) then
				bindKey(thePlayer, open_key, "down", togglePlayerHousemenue, id)
			end
		end
	end
end)




addCommandHandler("ahlock",function(thePlayer,cmd,houseID)
	if tonumber(accSys:GetPlayerData(thePlayer,"pAdmin")) >= 6 then
		if houseID then
			local id = tonumber(houseID)
			if houseData[id] then
				local state = tonumber(houseData[id]["LOCKED"])
				if(state == 1) then
					setHouseData(id, "LOCKED", 0)
					sendPlayerMessage("Dar Khane Baz Shod!", thePlayer, 0, 255, 0)
					triggerClientEvent(thePlayer, "onClientHouseSystemMenueUpdate", thePlayer, "LOCKED", 0)
				else
					setHouseData(id, "LOCKED", 1)
					sendPlayerMessage("Dar Khane Ghofl Shod!", thePlayer, 0, 255, 255)
					triggerClientEvent(thePlayer, "onClientHouseSystemMenueUpdate", thePlayer, "LOCKED", 1)
				end
			else
				sendPlayerMessage("#fc3600[Error]:#FFFFFF ID'e khane Eshtebah Ast!",thePlayer)
			end
		else
			sendPlayerMessage("#cdcdcdSyntax: /ahlock <House-ID>",thePlayer)
		end
	end
end)


function CheckForGarag(thePlayer, id)
if not houseData[id] then
return false 
end
local PlayerName = getPlayerName(thePlayer)
local House = houseData[id]
if House["OWNER"] == PlayerName then 
return true;
else
for i = 1, 20, 1 do
if House["RENT"..i] == PlayerName then
return true;
end
end
end
return false;
end

