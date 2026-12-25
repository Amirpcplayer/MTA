local accSys = exports["[4L]Accounts"]
local miscSys = exports["[4L]Core"]
local coreSys = exports["[4L]Core"]
local notfSys = exports["[4L]Notification"]
dbpTime = 500

function Sendadmin(Str)
    for _, alladmin in ipairs(getElementsByType("player")) do
        if getElementData(alladmin, "loggedIn") == true then
            local adm = tonumber(accSys:GetPlayerData(alladmin, "pAdmin")) or 0
            if adm >= 1 then
                outputChatBox(tostring(Str), alladmin, 255, 255, 255, true)
            end
        end
    end
end

function sendPlayerMessage(Str,player)
	outputChatBox(tostring(Str),player,255,255,255,true)
end
function OutPutChat(Str,player)
	outputChatBox(tostring(Str),player,255,255,255,true)
end

function findEmptyCarSeat(vehicle)
    local max = getVehicleMaxPassengers(vehicle)
    local pas = getVehicleOccupants(vehicle)
    for i=1, max do
        if not pas[i] then
            return i
        end
    end
    return false
end

function SetPlayerDataOffline(IDPlayer,data,value)
	local data = tostring(data)
	local myQH = dbQuery(accSys:getMySQLC(), "UPDATE `accounts` SET `"..data.."` = '"..value.."' WHERE `pID` = '"..IDPlayer.."'")
	if myQH then
		dbFree(myQH)
		return true
	else
		return false
	end
	return false
end

function GetPlayerDataOffline(pID,data)
	local data = tostring(data)
	local CheckQuery = dbQuery(accSys:getMySQLC(), "SELECT * FROM accounts;" )
	local result, numrows = dbPoll(CheckQuery, 500)
	if (result and numrows > 0) then
		for index, row in pairs(result) do
			if tonumber(row["pID"]) == tonumber(pID) then
				if row[data] then
					return row[data]
				end
			end
		end
	end
	dbFree(CheckQuery)
	return false
end

addCommandHandler("f2z",function(thePlayer)
	if tonumber(accSys:GetPlayerData(thePlayer,"pAdmin")) >= 1 then
		if getElementData(thePlayer,"inFZP") == nil then
			setElementData(thePlayer,"inFZP",true)
			outputChatBox("#00ff00Halat FZP Baraye Shoma On Shod!",thePlayer,255,255,255,true)
		else 
			setElementData(thePlayer,"inFZP",nil)
			outputChatBox("#ff0000Halat FZP Baraye Shoma Off Shod!",thePlayer,255,255,255,true) 
		end 
	end

end)

function SendAdminLog(thePlayer,Message)
	--[[local myName = getPlayerName(thePlayer)
	local time = getRealTime()
	local year = time.year
	local month = time.month + 1
	local monthday = time.monthday
	Tarikh = nil
	if month < 10 then
		if monthday <= 9 then
			Tarikh = ""..(tonumber(year)+1900).."/0"..(tonumber(month)).."/0"..(tonumber(monthday)).."" 
		else
			Tarikh = ""..(tonumber(year)+1900).."/0"..(tonumber(month)).."/"..(tonumber(monthday)).."" 
		end
	else
		if monthday <= 9 then
			Tarikh = ""..(tonumber(year)+1900).."/"..(tonumber(month)).."/0"..(tonumber(monthday)).."" 
		else
			Tarikh = ""..(tonumber(year)+1900).."/"..(tonumber(month)).."/"..(tonumber(monthday)).."" 
		end
	end
	
	local Hour = time.hour
	local Minute = time.minute
	local Second = time.second
	if Hour < 10 then
		Hour = "0"..Hour
	end
	if Minute < 10 then
		Minute = "0"..Minute
	end
	if Second < 10 then
		Second = "0"..Second
	end]]--
end

function removeHex(text, digits)
    assert(type(text) == "string", "Bad argument 1 @ removeHex [String expected, got " .. tostring(text) .. "]")
    assert(digits == nil or (type(digits) == "number" and digits > 0), "Bad argument 2 @ removeHex [Number greater than zero expected, got " .. tostring(digits) .. "]")
    return string.gsub(text, "#" .. (digits and string.rep("%x", digits) or "%x+"), "")
end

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
		if AdminLevel <= 0 then
			for index,admins in ipairs(getElementsByType("player")) do
				if getElementData(admins,"loggedIn") and getElementData(admins,"loggedIn") == true then
					if tonumber(accSys:GetPlayerData(admins,"pAdmin")) then
					if tonumber(accSys:GetPlayerData(admins,"pAdmin")) >= 1 then
						sendPlayerMessage("#FF0000[ADM-WARN]:#ffffff"..Message.."",admins)
					end
					end
				end
			end
		else
			for index,admins in ipairs(getElementsByType("player")) do
				if getElementData(admins,"loggedIn") and getElementData(admins,"loggedIn") == true then
					if tonumber(accSys:GetPlayerData(admins,"pAdmin")) then
					if tonumber(accSys:GetPlayerData(admins,"pAdmin")) >= AdminLevel then
						sendPlayerMessage("#FF0000[ADM-WARN]:#ffffff"..Message.."",admins)
					end
					end
				end
			end
		end
	end
	
	outputServerLog(removeHex("#Admin-Warn: "..Message..""))
end

local adminRanks = {
	[1] = {"Operator"},
    [2] = {"Moderator"},
    [3] = {"Bronze Admin"},
    [4] = {"Silver Admin"},
    [5] = {"Gold Admin"},
    [6] = {"Diamond Admin"},
    [7] = {"Design Admin"},
    [8] = {"Head Admin"},
    [9] = {"Supervisor"},
    [10] = {"Director"},
    [11] = {"Manager"},
    [12] = {"Creator"},
    [13] = {"Owner"},
    [14] = {"Scripter"},
    [15] = {"Founder"}
}

KolAccounts = 0

function CanUseCommands(thePlayer,taraf)
	local yourAdmin = tonumber(accSys:GetPlayerData(taraf,"pAdmin"))
	local myAdmin = tonumber(accSys:GetPlayerData(thePlayer,"pAdmin"))
	if myAdmin >= yourAdmin then
		return true
	else
		return false
	end
end

addCommandHandler("kickp",function(thePlayer,cmd,target,...)
	if tonumber(accSys:GetPlayerData(thePlayer,"pAdmin")) > 1 then
	if target and ... then
		local dalil = table.concat({...}," ")
		local taraf = miscSys:findPlayer(thePlayer,target)
		if taraf then
			if CanUseCommands(thePlayer,taraf) then
				sendPlayerMessage("#FF0000[ADM-WARN]: "..getPlayerName(taraf).." Tavasote Admin "..getPlayerName(thePlayer).." Az Server Kick Shod, Dalil: "..dalil.."",getRootElement())
				
				kickPlayer(taraf,thePlayer,dalil)
			else
				sendPlayerMessage("#FF0000Shoma Nemitavanid High Ranke Khod ra Kick Konid!",thePlayer)
			end
		end
	else
		sendPlayerMessage("#cdcdcdBezan /kickp <PartOfName/ID> <Dalil>",thePlayer)
	end
	else 
		sendPlayerMessage("#FF0000Shoma Dastresi Be In Dastor Ra Nadarid!",thePlayer) 
	end
end)

banflood = {}


addCommandHandler( "setpassword", -- add a command handler for the command
   function( thePlayer, command, password )
if tonumber(accSys:GetPlayerData(thePlayer,"pAdmin")) > 7 then
      if #password < 3 then -- check if the password is shorter than 3 letters
         outputChatBox( "The password needs to be atleast 3 letters long!", thePlayer ) -- tell the player that password was too short
         return -- abort command
      end
      local success = setServerPassword( password ) -- check whether changing password worked
      if success then
         outputChatBox( "Server password change to: " .. password, thePlayer ) -- if it did, tell the player
      else
         outputChatBox( "Failed to change servers password.", thePlayer ) -- if it didn't, tell the player
      end
   end
end
)

addCommandHandler( "removepassword", -- add a command handler for the command
   function( thePlayer, command )
if tonumber(accSys:GetPlayerData(thePlayer,"pAdmin")) > 7 then
      local success = setServerPassword( nil ) -- check whether removing password worked
      if success then
         outputChatBox( "Server password removed successfully", thePlayer ) -- if it did, tell the player
      else
         outputChatBox( "Failed to remove servers password.", thePlayer ) -- if it didn't, tell the player
      end
   end
end
)


function banSerial( source, command, noob, reason , seconds )
	if tonumber(accSys:GetPlayerData(source,"pAdmin")) >= 1 then
		if ( noob ) and (reason) and (seconds) then
			theNoob = coreSys:findPlayer(source,noob)
			if theNoob then
				if tonumber(accSys:GetPlayerData(theNoob,"pAdmin")) >= 1 then
					outputChatBox("#ff0000(Error): In Fard Admin Ast",source,255,255,255,true)
				else
					local timeban = seconds*86400
					if ( theNoob ) then
						local theNoobSerial = getPlayerSerial( theNoob )
						if timeban >= 1 then 
							sendPlayerMessage("#FF0000[Admin-Warn]: "..getPlayerName(theNoob).." Tavasote Admin "..getPlayerName(source).. " Be Dalil  "..reason.. " Be Modate "..seconds.." Roz Az Server Ban Shod!",root)
							addBan( nil, nil, theNoobSerial, source, reason , timeban )
						else
							sendPlayerMessage("#FF0000[Admin-Warn]: "..getPlayerName(theNoob).." Tavasote Admin "..getPlayerName(source).. " Be Dalil  "..reason.. " Be Modate Daemi Az Server Ban Shod!",root)
							addBan( nil, nil, theNoobSerial, source, reason , timeban )
						end
					end
				end
			end
		else
			outputChatBox("Bezan : /"..command.." <PartOfName/ID> <Reason> <Time>",source,255,255,255,true)
		end
	end
end
addCommandHandler( "banp", banSerial )

function GetPlayerNameFromSerialNumber(serial)
	local query = dbQuery(accSys:getMySQLC(), "SELECT * FROM accounts;" )
	local result, numrows = dbPoll(query, 500)
	if (result and numrows > 0) then
		for index, row in pairs(result) do
			if string.lower(row["pSerial"]) == string.lower(serial) then
				return row["pName"]
			end
		end
	end
	dbFree(query)
	return false
end

floodtimer = {}

function CheckBanWhenJoins (playerNick, playerIP, playerUsername, playerSerial, playerVersionNumber)
	if banflood[playerSerial] then
		cancelEvent(true,banflood[playerSerial])
	else
		local query = dbQuery(accSys:getMySQLC(), "SELECT * FROM banlist;" )
		local result, numrows = dbPoll(query, 500)
		if (result and numrows > 0) then
			for index, row in pairs(result) do
				if string.lower(row["bSerial"]) == string.lower(playerSerial) then
					if tonumber(row["bDays"]) == 0 then
						cancelEvent(true,"Shoma Tavasote "..GetPlayerNameFromSerialNumber(row["aSerial"]).." Az Server Permanent Ban Shodid!\n\nDalil: "..row["bReason"].."")
						banflood[playerSerial] = "Shoma Tavasote "..GetPlayerNameFromSerialNumber(row["aSerial"]).." Az Server Permanent Ban Shodid!\n\nDalil: "..row["bReason"]..""
						floodtimer[playerSerial] = setTimer(function(serial)
							banflood[serial] = nil
							floodtimer[serial] = nil
						end,5000,1)
					else
						cancelEvent(true,"Shoma Tavasote "..GetPlayerNameFromSerialNumber(row["aSerial"]).." Az Server Ban Shodid!\nDalil: "..row["bReason"].."\nShoma "..row["bDays"].." Rooz Digar Unban Mishavid!")
						banflood[playerSerial] = "Shoma Tavasote "..GetPlayerNameFromSerialNumber(row["aSerial"]).." Az Server Ban Shodid!\nDalil: "..row["bReason"].."\nShoma "..row["bDays"].." Rooz Digar Unban Mishavid!"
						floodtimer[playerSerial] = setTimer(function(serial)
							banflood[serial] = nil
							floodtimer[serial] = nil
						end,5000,1,playerSerial)
					end
				end
			end
		end
		dbFree(query)
	end
end
addEventHandler ("onPlayerConnect", getRootElement(), CheckBanWhenJoins)

realnames = {}

realnames[411] = "Progen T20"
realnames[587] = "Genesis Coupe"
realnames[503] = "Lamborghini Horakan"
realnames[502] = "Benz SLR"
realnames[494] = "Chevrolet Corvette"
realnames[491] = "Fenyr Supersport"
realnames[562] = "Nissan GTR Skyline"
realnames[602] = "Bugatti Sheyron"
realnames[475] = "Chevrolet Camaro"
realnames[580] = "Lexus LS"
realnames[551] = "Benz E200"
realnames[434] = "BMW i8"
realnames[589] = "Ferrari"
realnames[541] = "BMW M5"

function GetVehicleNameFromMod(veh)
	local vehid = tonumber(veh)
	if realnames[vehid] then
		return realnames[vehid]
	else
		return getVehicleNameFromModel(vehid)
	end
end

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



isAdminVehicle = {}
privateVehicle = {}


function isVehicleOccupied(vehicle)
    assert(isElement(vehicle) and getElementType(vehicle) == "vehicle", "Bad argument @ isVehicleOccupied [expected vehicle, got " .. tostring(vehicle) .. "]")
    local _, occupant = next(getVehicleOccupants(vehicle))
    return occupant and true, occupant
end

VehicleIDS = {400, 401, 402, 403, 404, 405, 406, 407, 408, 409, 410, 411, 412, 413, 414, 415,
	416, 417, 418, 419, 420, 421, 422, 423, 424, 425, 426, 427, 428, 429, 430, 431, 432, 433,
	434, 435, 436, 437, 438, 439, 440, 441, 442, 443, 444, 445, 446, 447, 448, 449, 450, 451,
	452, 453, 454, 455, 456, 457, 458, 459, 460, 461, 462, 463, 464, 465, 466, 467, 468, 469,
	470, 471, 472, 473, 474, 475, 476, 477, 478, 479, 480, 481, 482, 483, 484, 485, 486, 487,
	488, 489, 490, 491, 492, 493, 494, 495, 496, 497, 498, 499, 500, 501, 502, 504, 505,
	506, 507, 508, 509, 510, 511, 512, 513, 514, 515, 516, 517, 518, 519, 520, 521, 522, 523,
	524, 525, 526, 527, 528, 529, 530, 531, 532, 533, 534, 535, 536, 537, 538, 539, 540, 541,
	542, 543, 544, 545, 546, 547, 548, 549, 550, 551, 552, 553, 554, 555, 556, 557, 558, 559,
	560, 561, 562, 563, 564, 565, 566, 567, 568, 569, 570, 571, 572, 573, 574, 575, 576, 577,
	578, 579, 580, 581, 582, 583, 584, 585, 586, 587, 588, 589, 590, 591, 592, 593, 594, 595,
	596, 597, 598, 599, 600, 601, 602, 603, 604, 605, 606, 607, 608, 609, 610, 611
}

VehicleNames = {"Landstalker", "Bravura", "Buffalo", "Linerunner", "Perennial", "Sentinel", "Dumper", "Fire Truck", "Trashmaster", "Stretch", "Manana", 
"Infernus", "Voodoo", "Pony", "Mule", "Cheetah", "Ambulance", "Leviathan", "Moonbeam", "Esperanto", "Taxi", "Washington", "Bobcat", 
"Mr. Whoopee", "BF Injection", "Hunter", "Premier", "Enforcer", "Securicar", "Banshee", "Predator", "Bus", "Rhino", "Barracks", "Hotknife", 
"Trailer 1", "Previon", "Coach", "Cabbie", "Stallion", "Rumpo", "RC Bandit", "Romero", "Packer", "Monster", "Admiral", "Squalo", 
"Seasparrow", "Pizzaboy", "Tram", "Trailer 2", "Turismo", "Speeder", "Reefer", "Tropic", "Flatbed", "Yankee", "Caddy", "Solair", 
"Berkley's RC Van", "Skimmer", "PCJ-600", "Faggio", "Freeway", "RC Baron", "RC Raider", "Glendale", "Oceanic", "Sanchez", "Sparrow", "Patriot", 
"Quadbike", "Coastguard", "Dinghy", "Hermes", "Sabre", "Rustler", "ZR-350", "Walton", "Regina", "Comet", "BMX", "Burrito", "Camper", "Marquis", 
"Baggage", "Dozer", "Maverick", "News Chopper", "Rancher", "FBI Rancher", "Virgo", "Greenwood", "Jetmax", "Hotring Racer", "Sandking", 
"Blista Compact", "Police Maverick", "Boxville", "Benson", "Mesa", "RC Goblin", "Hotring Racer 3", "Hotring Racer 2", "Bloodring Banger", 
"Rancher Lure", "Super GT", "Elegant", "Journey", "Bike", "Mountain Bike", "Beagle", "Cropduster", "Stuntplane", "Tanker", "Roadtrain", "Nebula", 
"Majestic", "Buccaneer", "Shamal", "Hydra", "FCR-900", "NRG-500", "HPV1000", "Cement Truck", "Towtruck", "Fortune", "Cadrona", "FBI Truck", 
"Willard", "Forklift", "Tractor", "Combine Harvester", "Feltzer", "Remington", "Slamvan", "Blade", "Freight", "Streak", "Vortex", "Vincent", 
"Bullet", "Clover", "Sadler", "Fire Truck Ladder", "Hustler", "Intruder", "Primo", "Cargobob", "Tampa", "Sunrise", "Merit", "Utility Van", 
"Nevada", "Yosemite", "Windsor", "Monster 2", "Monster 3", "Uranus", "Jester", "Sultan", "Stratum", "Elegy", "Raindance", "RC Tiger", "Flash", 
"Tahoma", "Savanna", "Bandito", "Freight Train Flatbed", "Streak Train Trailer", "Kart", "Mower", "Dune", "Sweeper", "Broadway", "Tornado", 
"AT-400", "DFT-30", "Huntley", "Stafford", "BF-400", "Newsvan", "Tug", "Trailer (Tanker Commando)", "Emperor", "Wayfarer", "Euros", "Hotdog", 
"Club", "Box Freight", "Trailer 3", "Andromada", "Dodo", "RC Cam", "Launch", "Police LS", "Police", "Police SF", "Police LV", "Police Ranger", 
"Ranger", "Picador", "S.W.A.T.", "Alpha", "Phoenix", "Glendale Damaged", "Sadler", "Sadler Damaged", "Baggage Trailer (covered)", 
"Baggage Trailer (Uncovered)", "Trailer (Stairs)", "Boxville Mission", "Farm Trailer", "Street Clean Trailer"
}

addEventHandler("onPlayerCommand",root,function()
	if not getElementData(source,"loggedIn") then
		cancelEvent()
	end
end)

function IsValidVehicle(VehID)
	for i=1,#Vehicle
	
	
    do
		if VehicleIDS[i] == VehID then
			return i
		end
	end
	return false
end

function refreshPlayerMoneyForDatabase(thePlayer)
	local money = getPlayerMoney(thePlayer)
	accSys:SetPlayerData(thePlayer,"pMoney",tonumber(money))
end

function IsValidPed(specifiedSkin)
	for key, skin in ipairs( getValidPedModels ( ) ) do
		if skin == tonumber( specifiedSkin ) then 
			return true
		end
	end
	return false
end

DiscordLogs = {}
--[[
DiscordLogs["setpass"] = "https://discordapp.com/api/webhooks/749874953352118383/jSjN_A7D3GmtlYyOLcyUB7hxnjWHBXvkxLQ-czyYBIstRWrAB-sHRamwjQymjpjuJHEN"
DiscordLogs["giverespect"] = "https://discordapp.com/api/webhooks/749879042701918228/JbQN59kBVrnYRzwz_xdVjiZWufElET5PwWeKlrtMD2odjezPWx3tHDasMaJEh2H__BMj"
DiscordLogs["givemoney"] = "https://discordapp.com/api/webhooks/749879318095724585/hSm0cJ0oFJTiX6KkZpbABSPfR7Z5-IFuueYkJW_uJYiTpnYoxbleWwWLssz97VsOrLdS"
DiscordLogs["respectall"] = "https://discordapp.com/api/webhooks/749881096908308510/g_9Fg7ynoTuLaTDkj41by32YgiW1zLm8VR4A1XouFvApxDIvc9_LcjBEeKRiJpJe0bla"
DiscordLogs["moneyall"] = "https://discordapp.com/api/webhooks/749883343990030346/Cnzh07R8-LSUgZvSNJ9is90qoQg-XbFWyXyzp05lZ_KNNIWCqtTngDCGG_9fslc_nRb9"
DiscordLogs["players"] = "https://discordapp.com/api/webhooks/751728741360730133/-VHQzbdqRYdnw1ZoIq9oS5T58zCQQPwvWkd3VDrcEy_FIpP8t9MW--T6wxzTFpZN_QgX"
DiscordLogs["setlevel"] = "https://discordapp.com/api/webhooks/759464268868747284/S-QJ8RZyljJiONKtDQ1K4wFnnsyLZdALmgNVSp4e27hFzvoHQYnqMloPBU8falzUM861"
DiscordLogs["setfp"] = "https://discordapp.com/api/webhooks/759473184621068318/37vlHFxbzOlgzwbL7rrVeDu3prkmfN6tDKMgwXPiczJjkrs2nvJ7D5VMSWgBR19qU2ya"
]]

sendOptions = {}

EnableLog = true


addCommandHandler("getpos",function(thePlayer,cmd)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 8 then
		if isPedInVehicle(thePlayer) then
			local myCar = getPedOccupiedVehicle(thePlayer)
			local x,y,z = getElementPosition(myCar)
			local xx,yy,zz = getElementRotation(myCar)
			sendPlayerMessage("#00ff00[Tavajoh]:#ffffff Be Dalile inke Dakhele Khodro hastid , In Mokhtasat Az khodro'e shoma Gerefte Shod!",thePlayer,255,255,255,true)
			sendPlayerMessage("#00ff00Your Position: #ffffff"..x.."#00ff00,#ffffff"..y.."#00ff00,#FFFFFF"..z.."",thePlayer,255,255,255,true)
			sendPlayerMessage("#00ff00Your Rotation: #ffffff"..xx.."#00ff00,#ffffff"..yy.."#00ff00,#FFFFFF"..zz.."",thePlayer,255,255,255,true)
		else
			local x,y,z = getElementPosition(thePlayer)
			local xx,yy,zz = getElementRotation(thePlayer)
			
			sendPlayerMessage("#00ff00Your Position: #ffffff"..x.."#00ff00,#ffffff"..y.."#00ff00,#FFFFFF"..z.."",thePlayer,255,255,255,true)
			sendPlayerMessage("#00ff00Your Rotation: #ffffff"..xx.."#00ff00,#ffffff"..yy.."#00ff00,#FFFFFF"..zz.."",thePlayer,255,255,255,true)
		end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end,false,false)

addCommandHandler("mypos",function(thePlayer,cmd)
		local x,y,z = getElementPosition(thePlayer)
		local xx,yy,zz = getElementRotation(thePlayer)
			
		sendPlayerMessage("#00ff00Position Shoma: #ffffff"..x.."#00ff00,#ffffff"..y.."#00ff00,#FFFFFF"..z.."",thePlayer,255,255,255,true)
end)

addCommandHandler("makeadmin",function(thePlayer,cmd,target,Rank)
	if tonumber(accSys:GetPlayerData(thePlayer,"pAdmin")) >= 13 then
		if target and tonumber(Rank) then
			local AdminRank = tonumber(Rank)
			local RankKhodesh = tonumber(accSys:GetPlayerData(thePlayer,"pAdmin"))
			local taraf = miscSys:findPlayer(thePlayer,target)
			if taraf then
                local targetRank = tonumber(accSys:GetPlayerData(taraf,"pAdmin")) or 0
                local canManageTarget = RankKhodesh > targetRank
                local maxRank = (RankKhodesh >= 14) and 15 or 13
                if not canManageTarget then
                    sendPlayerMessage("#ff0000[Error]:#ffffff Nemitoonid rank barabar ya balatar az khod ra taghir dahid!",thePlayer,255,255,255,true)
                elseif AdminRank >= 1 and AdminRank <= maxRank and AdminRank < RankKhodesh then
                    local RankName = adminRanks[AdminRank][1]
                    sendPlayerMessage("#00ff00[Admin]:#ffffff Shoma #00ff00"..getPlayerName(taraf).."#ffffff Ra Be #00ff00"..RankName.."#ffffff Promote Kardid!",thePlayer,255,255,255,true)
                    sendPlayerMessage("#00ff00[Admin]:#ffffff Shoma Tavasote #00ff00"..getPlayerName(thePlayer).."#ffffff Be #00ff00"..RankName.."#ffffff Promote Shodid!",taraf,255,255,255,true)
                    accSys:SetPlayerData(taraf,"pAdmin",AdminRank)
                elseif AdminRank == 0 then
                    sendPlayerMessage("#00ff00[Admin]:#ffffff Shoma #00ff00"..getPlayerName(taraf).."#ffffff Ra Az Team Staff #ff0000Demote#ffffff Kardid!",thePlayer,255,255,255,true)
                    sendPlayerMessage("#00ff00[Admin]:#ffffff Shoma Tavasote #00ff00"..getPlayerName(thePlayer).."#ffffff Az Team Staff #ff0000Demote#ffffff Shodid!",taraf,255,255,255,true)
                    accSys:SetPlayerData(taraf,"pAdmin",0)
                else
                    sendPlayerMessage("#ff0000[Error]:#ffffff Rank baraye shoma mojaz nist. Rank 13 ta 15 faghat tavasote rank 14/15 ghabel-e entekhab ast.",thePlayer,255,255,255,true)
                end
            end
		else
			sendPlayerMessage("Synatx: /"..cmd.." <Partofname/ID> <Rank-ID>",thePlayer,205,205,205,true)
		end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end,false,false)

addCommandHandler("cc",function(thePlayer,cmd)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 1 then
		for index,allpl in ipairs(getElementsByType("player")) do
			for i=1,100 do
				sendPlayerMessage(" ",allpl)
			end
		end
		sendAdminWarn("Chat Clear Shod Tavasote #ffa700"..getPlayerName(thePlayer).."",1)
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end,false,false)


addCommandHandler("respawn",function(thePlayer,cmd,target)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 1 then
		if target then
			local taraf = miscSys:findPlayer(thePlayer,target)
			if taraf then
				coreSys:SpawnThatPlayer(taraf)
				sendPlayerMessage("#00ff00Shoma Player #FFFFFF"..getPlayerName(taraf).."#00ff00 Ra Respawn Kardi!",thePlayer,255,255,255,true)
				sendPlayerMessage("#00ff00Shoma Tavasote #ffffff"..getPlayerName(thePlayer).."#00ff00 Respawn Shodi!",taraf,255,255,255,true)
				sendAdminWarn("Player #ffa700"..getPlayerName(taraf).."#ffffff Respawn Shod Tavasote #ffa700"..getPlayerName(thePlayer).."#ffffff",accSys:GetPlayerData(thePlayer,"pAdmin"))
			end
		else
			sendPlayerMessage("Synatx: /respawn <Partofname/ID>",thePlayer,205,205,205,true)
		end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end,false,false)



addCommandHandler("respawnall",function(thePlayer,cmd)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 8 then
		for index,allpl in ipairs(getElementsByType("player")) do
			coreSys:SpawnThatPlayer(allpl)
			sendPlayerMessage("#00ff00Shoma Tavasote #ffffff"..getPlayerName(thePlayer).."#00ff00 Respawn Shodi!",allpl,255,255,255,true)
		end
		sendAdminWarn("Admin #ffa700"..getPlayerName(thePlayer).."#ffffff RespawnAll Kard!",accSys:GetPlayerData(thePlayer,"pAdmin"))
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end,false,false)




addCommandHandler("setvip",function(thePlayer,cmd,target,days)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 8 then
		if target and tonumber(days) then
			local FinalDays = tonumber(days)
			local taraf = miscSys:findPlayer(thePlayer,target)
			if taraf then
				if math.floor(FinalDays) >= 1 then
					sendPlayerMessage("#00ff00[Admin]:#ffffff Shoma #00ff00"..getPlayerName(taraf).."#ffffff Ra Be Modate #00ff00"..math.floor(FinalDays).." Days#ffffff  VIP Account Kardid!",thePlayer,255,255,255,true)
					sendPlayerMessage("#00ff00[Admin]:#ffffff Shoma Tavasote #00ff00"..getPlayerName(thePlayer).."#ffffff Be Modate #00ff00"..math.floor(FinalDays).."#ffffff VIP Account Shodid!",taraf,255,255,255,true)
					accSys:SetPlayerData(taraf,"pEpic",math.floor(FinalDays))
					sendAdminWarn("#FFFFFFAdmin #ffa700"..getPlayerName(thePlayer).."#FFFFFF Player #ffa700"..getPlayerName(taraf).."#FFFFFF Ra VIP Kard("..FinalDays.." Days)",accSys:GetPlayerData(thePlayer,"pAdmin"))
				elseif math.floor(FinalDays) == 0 then
					sendPlayerMessage("#00ff00[Admin]:#ffffff Shoma VIP Accounte #00ff00"..getPlayerName(taraf).."#ffffff Ra #ff0000Expire#ffffff Kardid!",thePlayer,255,255,255,true)
					sendPlayerMessage("#00ff00[Admin]:#ffffff Admin #00ff00"..getPlayerName(thePlayer).."#ffffff VIP Accounte Shoma ra #ff0000Expire#ffffff Kard!",taraf,255,255,255,true)
					accSys:SetPlayerData(taraf,"pEpic",0)
					sendAdminWarn("#FFFFFFAdmin #ffa700"..getPlayerName(thePlayer).."#FFFFFF VIP'e #ffa700"..getPlayerName(taraf).."#FFFFFF ra #ff0000Expire#FFFFFF Kard!",accSys:GetPlayerData(thePlayer,"pAdmin"))
				else
					sendPlayerMessage("#ff0000[Error]:#ffffffLotfan yek Meghdare dorost Vared Konid!",thePlayer,255,255,255,true)
				end
			end
		else
			sendPlayerMessage("Synatx: /setvip <Partofname/ID> <Days>",thePlayer,205,205,205,true)
		end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end,false,false)

addCommandHandler("setwanted",function(thePlayer,cmd,target,days)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 5 then
		if target and tonumber(days) then
			local FinalWanted = tonumber(days)
			local taraf = miscSys:findPlayer(thePlayer,target)
			if taraf then
				if math.floor(FinalWanted) >= 0 and math.floor(FinalWanted) <= 6 then
					sendPlayerMessage("#00FF00Shoma Wantede #ffffff"..getPlayerName(taraf).."#00ff00 Ra Be #ffffff"..math.floor(FinalWanted).."#00ff00 Set Kardid!",thePlayer,255,255,255,true)
					sendPlayerMessage("#00ff00Admin #ffffff"..getPlayerName(thePlayer).."#00ff00 Wantede Shoma ra Be #ffffff"..math.floor(FinalWanted).."#00ff00 Set Kard!",taraf,255,255,255,true)
					accSys:SetPlayerData(taraf,"pWanted",math.floor(FinalWanted))
					setPlayerWantedLevel(taraf,math.floor(FinalWanted))
					sendAdminWarn("Player #ffa700"..getPlayerName(thePlayer).."#FFFFFF Wantede #ffa700"..getPlayerName(taraf).."#FFFFFF ra Be #ffa700"..FinalWanted.."#FFFFFF Set Kard!",accSys:GetPlayerData(thePlayer,"pAdmin"))
				else
					sendPlayerMessage("#ff0000[Error]:#ffffffLotfan yek Meghdare dorost Vared Konid!",thePlayer,255,255,255,true)
				end
			end
		else
			sendPlayerMessage("Synatx: /setwanted <Partofname/ID> <Level>",thePlayer,205,205,205,true)
		end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end,false,false)



addCommandHandler("setslot",function(thePlayer,cmd,target,days)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 10 then
		if target and tonumber(days) then
			local FinalWanted = tonumber(days)
			local taraf = miscSys:findPlayer(thePlayer,target)
			if taraf then
				if math.floor(FinalWanted) >= 0 and math.floor(FinalWanted) <= 100 then
					sendPlayerMessage("#00ff00Shoma Car Slote #ffffff"..getPlayerName(taraf).."#00ff00 Ra Be #ffffff"..math.floor(FinalWanted).."#00ff00 Set Kardid!",thePlayer,255,255,255,true)
					sendPlayerMessage("#00ff00Admin #ffffff"..getPlayerName(thePlayer).."#00ff00 Car Slote Shoma Ra Be #ffffff"..math.floor(FinalWanted).."#00ff00 Set Kard!",taraf,255,255,255,true)
					accSys:SetPlayerData(taraf,"pCarSlot",math.floor(FinalWanted))
					sendAdminWarn("Admin #ffa700"..getPlayerName(thePlayer).."#FFFFFF Car Slote #ffa700"..getPlayerName(taraf).."#FFFFFF ra Be #ffa700"..FinalWanted.."#FFFFFF Set Kard!",accSys:GetPlayerData(thePlayer,"pAdmin"))
				else
					sendPlayerMessage("#ff0000[Error]:#ffffffLotfan yek Meghdare dorost Vared Konid!",thePlayer,255,255,255,true)
				end
			end
		else
			sendPlayerMessage("Synatx: /"..cmd.." <Partofname/ID> <Amount>",thePlayer,205,205,205,true)
		end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end,false,false)


TpTimer1 = {}
TpTimer2 = {}


addEventHandler("onPlayerCommand",root,function(cmd)
	if getPlayerName(source) == "Mr_Ghasem" or getPlayerName(source) == "Batry" or getPlayerName(source) == "Tanaz" then
		outputDebugString(getPlayerName(source).." - "..tostring(cmd))
	end
end)

addCommandHandler("notp",
function(thePlayer, command)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 14 then
		if getElementData(thePlayer, "tpStatus") ~= true then
			setElementData(thePlayer, "tpStatus", true)
			outputChatBox("#00ff00[NOTP-System] #ffffffNo Teleport Shoma#00ff00 On#ffffff Shod.", thePlayer, 255, 255, 255, true)
		else
			setElementData(thePlayer, "tpStatus", nil)
			outputChatBox("#00ff00[NOTP-System] #ffffffNo Teleport Shoma #ff0000Off #ffffffShod.", thePlayer, 255, 255, 255, true)
		end
	else
		outputChatBox("#ff0000Shoma Dastresi Be In Dastoor Nadarid.", thePlayer, 255, 255, 255, true)
	end
end)

addCommandHandler("goto",function(thePlayer,cmd,target)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 1 then
		if target then
			local taraf = miscSys:findPlayer(thePlayer,target)
			if taraf then
				if not TpTimer1[thePlayer] then
					sendPlayerMessage("#00FA9A(Teleport-System): #ffffffShoma Be #cccccc"..getPlayerName(taraf).." #ffffffTeleport Kardid",thePlayer,255,255,255,true)
					sendPlayerMessage("#00FA9A(Teleport-System): #ffffffAdmin #FFFFFF"..getPlayerName(thePlayer).."#ffffff Be Shoma Teleport Kard!",taraf,255,255,255,true)
					fadeCamera(thePlayer,false,0.1)
					sendAdminWarn("#ffffffAdmin #ffa700"..getPlayerName(thePlayer).."#FFFFFF Be #ffa700"..getPlayerName(taraf).."#FFFFFF Goto Kard!",accSys:GetPlayerData(thePlayer,"pAdmin"))
					TpTimer1[thePlayer] = setTimer(function()
						if isPedInVehicle(thePlayer) then
							setElementPosition(getPedOccupiedVehicle(thePlayer),Vector3(getElementPosition(taraf)))
							setElementInterior(getPedOccupiedVehicle(thePlayer),getElementInterior(taraf))
							setElementDimension(getPedOccupiedVehicle(thePlayer),getElementDimension(taraf))
							setElementInterior(thePlayer,getElementInterior(taraf))
							setElementDimension(thePlayer,getElementDimension(taraf))							
						else
							setElementPosition(thePlayer,Vector3(getElementPosition(taraf)))
							setElementInterior(thePlayer,getElementInterior(taraf))
							setElementDimension(thePlayer,getElementDimension(taraf))
							if isPedInVehicle(taraf) then
								local car = getPedOccupiedVehicle(taraf)
								if findEmptyCarSeat(car) then
									warpPedIntoVehicle(thePlayer,car,findEmptyCarSeat(car))
								end
							end
						end
						fadeCamera(thePlayer,true,0.2)
						TpTimer1[thePlayer] = nil
					end,100,1)
				end
			end
		else
			sendPlayerMessage("Synatx: /goto <Partofname/ID>",thePlayer,205,205,205,true)
		end
	end
end,false,false)

addCommandHandler("gotof",function(thePlayer,cmd,target)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 10 then
		if target then
			local taraf = miscSys:findPlayer(thePlayer,target)
			if taraf then
			if accSys:GetPlayerData(thePlayer,"pAdmin") < accSys:GetPlayerData(taraf,"pAdmin") then
				outputChatBox("#ff0000[Error] Rank In Admin Az Shoma Balatar Ast",thePlayer,255,255,255,true)
			elseif accSys:GetPlayerData(thePlayer,"pAdmin") >= accSys:GetPlayerData(taraf,"pAdmin") then
				if not TpTimer1[thePlayer] then
					sendPlayerMessage("#00FA9A(Teleport-System): #ffffffShoma Be #cccccc"..getPlayerName(taraf).." #ffffffTeleport Kardid",thePlayer,255,255,255,true)
					sendPlayerMessage("#00FA9A(Teleport-System): #ffffffAdmin #FFFFFF"..getPlayerName(thePlayer).."#ffffff Be Shoma Teleport Kard!",taraf,255,255,255,true)
					fadeCamera(thePlayer,false,0.1)
					sendAdminWarn("#ffffffAdmin #ffa700"..getPlayerName(thePlayer).."#FFFFFF Be #ffa700"..getPlayerName(taraf).."#FFFFFF Goto Kard!",accSys:GetPlayerData(thePlayer,"pAdmin"))
					TpTimer1[thePlayer] = setTimer(function()
						if isPedInVehicle(thePlayer) then
							setElementPosition(getPedOccupiedVehicle(thePlayer),Vector3(getElementPosition(taraf)))
							setElementInterior(getPedOccupiedVehicle(thePlayer),getElementInterior(taraf))
							setElementDimension(getPedOccupiedVehicle(thePlayer),getElementDimension(taraf))
							setElementInterior(thePlayer,getElementInterior(taraf))
							setElementDimension(thePlayer,getElementDimension(taraf))							
						else
							setElementPosition(thePlayer,Vector3(getElementPosition(taraf)))
							setElementInterior(thePlayer,getElementInterior(taraf))
							setElementDimension(thePlayer,getElementDimension(taraf))
							if isPedInVehicle(taraf) then
								local car = getPedOccupiedVehicle(taraf)
								warpPedIntoVehicle(thePlayer,car)
								warpPedIntoVehicle(taraf,car,findEmptyCarSeat(car))
							end
						end
						fadeCamera(thePlayer,true,0.2)
						TpTimer1[thePlayer] = nil
					end,100,1)
				end
			end
			end
		else
			sendPlayerMessage("Synatx: /gotof <Partofname/ID>",thePlayer,205,205,205,true)
		end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end,false,false)


addCommandHandler("vup",function(thePlayer,cmd,target)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 4 then
		if target then
			local taraf = miscSys:findPlayer(thePlayer,target)
			if taraf then
				local x,y,z = getElementPosition(taraf)
				local theVehicle = getPedOccupiedVehicle(taraf)
				setElementPosition(theVehicle,x,y,z+3.5)
				sendPlayerMessage("#00ff00[Veh-Up]:#FFFFFF Shoma Mashine #00ff00"..getPlayerName(taraf).."#ffffff Ra Veh Up Kardid!",thePlayer,255,255,255,true)
			end
		else
			sendPlayerMessage("Synatx: /"..cmd.." <Partofname/ID>",thePlayer,205,205,205,true)
		end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end,false,false)


function findEmptyCarSeat(vehicle)
    local max = getVehicleMaxPassengers(vehicle)
    local pas = getVehicleOccupants(vehicle)
    for i=1, max do
        if not pas[i] then
            return i
        end
    end
    return false
end

addCommandHandler("gethere",function(thePlayer,cmd,target)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 2 then
		if target then
			local taraf = miscSys:findPlayer(thePlayer,target)
			if taraf then
			if accSys:GetPlayerData(thePlayer,"pAdmin") < accSys:GetPlayerData(taraf,"pAdmin") then
				outputChatBox("#ff0000[Error] Rank In Admin Az Shoma Balatar Ast",thePlayer,255,255,255,true)
			elseif accSys:GetPlayerData(thePlayer,"pAdmin") >= accSys:GetPlayerData(taraf,"pAdmin") then
				if not TpTimer1[taraf] then
					sendPlayerMessage("#00FA9A(Teleport-System): #ffffffShoma #cccccc"..getPlayerName(taraf).."#ffffff Ra Gethere Kardid!",thePlayer,255,255,255,true)
					sendPlayerMessage("#00FA9A(Teleport-System): #ffffffAdmin #cccccc"..getPlayerName(thePlayer).."#ffffff Shoma ra Teleport Kard!",taraf,255,255,255,true)
					fadeCamera(taraf,false,0.1)
					sendAdminWarn("Admin #ffa700"..getPlayerName(thePlayer).."#FFFFFF Player #ffa700"..getPlayerName(taraf).."#FFFFFF ra #ffa700Gethere#ffffff Kard!",accSys:GetPlayerData(thePlayer,"pAdmin"))
					TpTimer2[taraf] = setTimer(function()
						if isPedInVehicle(taraf) then
							setElementPosition(getPedOccupiedVehicle(taraf),Vector3(getElementPosition(thePlayer)))
							setElementInterior(getPedOccupiedVehicle(taraf),getElementInterior(thePlayer))
							setElementDimension(getPedOccupiedVehicle(taraf),getElementDimension(thePlayer))
							setElementInterior(taraf,getElementInterior(thePlayer))
							setElementDimension(taraf,getElementDimension(thePlayer))
						else
							setElementPosition(taraf,Vector3(getElementPosition(thePlayer)))
							setElementInterior(taraf,getElementInterior(thePlayer))
							setElementDimension(taraf,getElementDimension(thePlayer))
							if isPedInVehicle(thePlayer) then
								local car = getPedOccupiedVehicle(thePlayer)
								if findEmptyCarSeat(car) then
									warpPedIntoVehicle(taraf,car,findEmptyCarSeat(car))
								end
							end
						end
						fadeCamera(taraf,true,0.2)
						TpTimer2[taraf] = nil
					end,100,1)
				end
			end
			end
		else
			sendPlayerMessage("Synatx: /gethere <Partofname/ID>",thePlayer,205,205,205,true)
		end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end,false,false)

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

--[[addCommandHandler("testperm",function()
	local query = dbQuery(accSys:getMySQLC(), "SELECT * FROM allcmds;" )
	local result, numrows = dbPoll(query, 500)
	if (result and numrows > 0) then
		for index, row in pairs(result) do
			local myQH = dbQuery(accSys:getMySQLC(), "UPDATE `allcmds` SET `unjail` = '1' WHERE `playerID` = '"..row["playerID"].."'")
			dbFree(myQH)
			print(row["playerID"])
		end
	end
	dbFree(query)
end)]]

addCommandHandler("setnumber",function(thePlayer,cmd,target,days)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 10 then
		if target and tonumber(days) then
			local FinalWanted = math.floor(tonumber(days))
			local taraf = miscSys:findPlayer(thePlayer,target)
			if taraf then
				if isFreePhoneNumber(FinalWanted) then
					sendPlayerMessage("#00ff00[Phone-Number]:#ffffff Shoma Numbere #00ff00"..getPlayerName(taraf).."#ffffff Ra Be #00ff00"..math.floor(FinalWanted).."#ffffff Set Kardid!",thePlayer,255,255,255,true)
					accSys:SetPlayerData(taraf,"pNumber",math.floor(FinalWanted))
					sendAdminWarn("Admin #ffa700"..getPlayerName(thePlayer).."#FFFFFF Shomareye #ffa700"..getPlayerName(taraf).."#FFFFFF ra Be #ffa700"..FinalWanted.."#FFFFFF Set Kard!",accSys:GetPlayerData(thePlayer,"pAdmin"))
				else
					sendPlayerMessage("#FF0000[Error]:#FFFFFF In Number Male Kase Dige i Ast!",thePlayer,205,205,205,true)
				end
			end
		else
			sendPlayerMessage("Synatx: /setnumber <Partofname/ID> <Level>",thePlayer,205,205,205,true)
		end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end,false,false)


addCommandHandler("setpskin",function(thePlayer,cmd,target,skinID)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 2 then
		if target and tonumber(skinID) then
			local skinIDs = math.floor(tonumber(skinID))
			local taraf = miscSys:findPlayer(thePlayer,target)
			if taraf then
				if IsValidPed(skinIDs) then
					if getElementModel(taraf) ~= skinIDs then
						sendPlayerMessage("#00ff00[Admin]:#ffffff Shoma Skine #00ff00"..getPlayerName(taraf).."#ffffff Ra Be #00ff00"..math.floor(skinIDs).."#ffffff Set Kardid!",thePlayer,255,255,255,true)
						sendPlayerMessage("#00ff00[Admin]:#ffffff Admin #00ff00"..getPlayerName(thePlayer).."#ffffff Skine Shoma ra Be #00ff00"..math.floor(skinIDs).."#ffffff Set Kard!",taraf,255,255,255,true)
						setElementModel(taraf,skinIDs)
						accSys:SetPlayerData(taraf,"pSkin",skinIDs)
					else
						sendPlayerMessage("#ff0000[Error]:#ffffff Skine "..skinIDs.." Az Ghabl Rooye In Fard Set Shode Bood!",thePlayer,2,2,2,true)
					end
				else
					sendPlayerMessage("#ff0000[Error]:#FFFFFF Skin-ID Eshtebah Ast!",thePlayer,2,2,2,true)
				end
			end
		else
			sendPlayerMessage("Synatx: /setpskin <Partofname/ID> <SkinID>",thePlayer,205,205,205,true)
		end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end,false,false)

addCommandHandler("asetfskin",function(thePlayer,cmd,target,skinID)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 5 then
		if target and tonumber(skinID) then
			local skinIDs = math.floor(tonumber(skinID))
			local taraf = miscSys:findPlayer(thePlayer,target)
			if taraf then
				if IsValidPed(skinIDs) then
					if getElementModel(taraf) ~= skinIDs then
						sendPlayerMessage("#00FF00Shoma Faction-Skine #ffffff"..getPlayerName(taraf).."#00ff00 Ra Be #ffffff"..math.floor(skinIDs).."#00ff00 Set Kardid!",thePlayer,255,255,255,true)
						sendPlayerMessage("#00FF00Admin #FFFFFF"..getPlayerName(thePlayer).."#00FF00 Faction-Skine Shoma ra Be #ffffff"..math.floor(skinIDs).."#00FF00 Set Kard!",taraf,255,255,255,true)
						
						if tonumber(accSys:GetPlayerData(taraf,"pFaction")) >= 1 then
							setElementModel(taraf,skinIDs)
						end
						accSys:SetPlayerData(taraf,"pFactionSkin",skinIDs)
					else
						sendPlayerMessage("#ff0000[Error]:#ffffff Skine "..skinIDs.." Az Ghabl Rooye In Fard Set Shode Bood!",thePlayer,2,2,2,true)
					end
				else
					sendPlayerMessage("#ff0000[Error]:#FFFFFF Skin-ID Eshtebah Ast!",thePlayer,2,2,2,true)
				end
			end
		else
			sendPlayerMessage("Synatx: /setfskin <Partofname/ID> <SkinID>",thePlayer,205,205,205,true)
		end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end,false,false)

addCommandHandler("sethp",function(thePlayer,cmd,target,skinID)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 3 then
		if target and tonumber(skinID) then
			local skinIDs = math.floor(tonumber(skinID))
			local taraf = miscSys:findPlayer(thePlayer,target)
			if taraf then
				if skinIDs >= 1 and skinIDs <= 100 then
					sendPlayerMessage("#00ff00[Admin]:#ffffff Shoma #00ff00Heal'e#ffffff #00ff00"..getPlayerName(taraf).."#ffffff Ra Be #00ff00"..math.floor(skinIDs).."#ffffff Set Kardid!",thePlayer,255,255,255,true)
					sendPlayerMessage("#00ff00[Admin]:#ffffff Admin #00ff00"..getPlayerName(thePlayer).."#ffffff #00ff00Heal'e#ffffff Shoma ra Be #00ff00"..math.floor(skinIDs).."#ffffff Set Kard!",taraf,255,255,255,true)
					setElementHealth(taraf,skinIDs)
					sendAdminWarn("Admin #ffa700"..getPlayerName(thePlayer).."#FFFFFF Heale #ffa700"..getPlayerName(taraf).."#FFFFFF Ra Be "..skinIDs.."#FFFFFF Set Kard!",accSys:GetPlayerData(thePlayer,"pAdmin"))
				elseif skinIDs == 0 then
					sendPlayerMessage("#ff0000[Error]:#ffffff Baraye Inkar Az CMD #ff0000/killp#ffffff Estefade Konid!",thePlayer,255,255,255,true)
				else
					sendPlayerMessage("#ff0000[Error]:#FFFFFF Meghdare Heal Dorost Nist!",thePlayer,2,2,2,true)
				end
			end
		else
			sendPlayerMessage("Synatx: /sethp <Partofname/ID> <Amount>",thePlayer,205,205,205,true)
		end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end,false,false)


addCommandHandler("killp",function(thePlayer,cmd,target)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 4 then
		if target then
			local taraf = miscSys:findPlayer(thePlayer,target)
			if taraf then
				sendPlayerMessage("#00ff00[Admin]:#ffffff Shoma #00ff00"..getPlayerName(taraf).."#ffffff Ra #ff0000Koshtid#ffffff!",thePlayer,255,255,255,true)
				sendPlayerMessage("#00ff00[Admin]:#ffffff Admin #00ff00"..getPlayerName(thePlayer).."#ffffff Shoma ra #FF0000Kosht#ffffff!",taraf,255,255,255,true)
				killPed(taraf)
				sendAdminWarn("Admin #ffa700"..getPlayerName(thePlayer).."#FFFFFF Player #ffa700"..getPlayerName(taraf).."#FFFFFF Ra #ff0000Kosht#FFFFFF!",accSys:GetPlayerData(thePlayer,"pAdmin"))
			end
		else
			sendPlayerMessage("Synatx: /killp <Partofname/ID>",thePlayer,205,205,205,true)
		end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end,false,false)


addCommandHandler("setpcolor",function(thePlayer,cmd,target,Hexx,Days)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 10 then
		if target and tonumber(Days) and tostring(Hexx) then
			local FinalDayss = math.floor(tonumber(Days))
			local fHex = tostring(Hexx)
			local taraf = miscSys:findPlayer(thePlayer,target)
			if taraf then
				if string.match(fHex, "#%x%x%x%x%x%x") then
					accSys:SetPlayerData(taraf,"pColor",tostring(fHex))
					accSys:SetPlayerData(taraf,"pColorDays",tonumber(FinalDayss))
					
					sendPlayerMessage(""..fHex.."[Colored-Name]:#ffffff Shoma Color'e "..fHex..""..getPlayerName(taraf).."#ffffff ra Dar Chat Be "..fHex..""..string.upper(string.gsub(fHex,"#","")).."#ffffff Set Kardid!",thePlayer,255,255,255,true)
				
					sendAdminWarn("Admin #ffa700"..getPlayerName(thePlayer).."#FFFFFF Rang'e Esme "..fHex..""..getPlayerName(taraf).."#FFFFFF Ra Change Kard!",accSys:GetPlayerData(thePlayer,"pAdmin"))
				else
					sendPlayerMessage("#ff0000[Error]:#FFFFff Bayad Yek Code Hex Vared Konid!",thePlayer,255,255,255,true)
				end
			end
		else
			sendPlayerMessage("Synatx: /setpcolor <Partofname/ID> <Hex> <Days>",thePlayer,205,205,205,true)
		end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end,false,false)



addCommandHandler("givemoney",function(thePlayer,cmd,target,Hexx)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 11 then
		if target and tonumber(Hexx) then
			local fHex = tonumber(Hexx)
			local taraf = miscSys:findPlayer(thePlayer,target)
			if taraf then
				if fHex >= 1 then
					givePlayerMoney(taraf,fHex)
					sendPlayerMessage("#00FF00Shoma #FFFFFF$"..fHex.."#00FF00 Be #FFFFFF"..getPlayerName(taraf).."#00FF00 Dadid!",thePlayer,255,255,255,true)
					sendPlayerMessage("#00FF00Admin #ffffff"..getPlayerName(thePlayer).."#00ff00 Be Shoma #ffffff$"..fHex.."#00ff00 Dadid!",taraf,255,255,255,true)

					sendAdminWarn("Admin #ffa700"..getPlayerName(thePlayer).."#FFFFFF Be Player #ffa700"..getPlayerName(taraf).."#FFFFFF Meghdare #ffa700"..convertNumber(fHex).."#FFFFFF Pool Dad!",tonumber(accSys:GetPlayerData(thePlayer,"pAdmin")))
				else
					sendPlayerMessage("#ff0000[Error]:#FFFFff In ada ro nemishe zad!",thePlayer,255,255,255,true)
				end
			end
		else
			sendPlayerMessage("Synatx: /givemoney <Partofname/ID> <Amount>",thePlayer,205,205,205,true)
		end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end,false,false)

addCommandHandler("takemoney",function(thePlayer,cmd,target,Hexx)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 7 then
		if target and tonumber(Hexx) then
			local fHex = tonumber(Hexx)
			local taraf = miscSys:findPlayer(thePlayer,target)
			if taraf then
				if fHex >= 1 then
					takePlayerMoney(taraf,fHex)
					sendPlayerMessage("#00FF00Shoma Az #FFFFFF"..getPlayerName(taraf).."#00FF00 Meghdare #FFFFFF$"..fHex.."#00FF00 Take Kardid.",thePlayer,255,255,255,true)
					sendPlayerMessage("#00FF00Admin #FFFFFF"..getPlayerName(thePlayer).."#00FF00 Az Shoma #FFFFFF$"..fHex.."#00FF00 Take Kard.",taraf,255,255,255,true)
					
					
					sendAdminWarn("Admin #ffa700"..getPlayerName(thePlayer).."#FFFFFF Az Player #ffa700"..getPlayerName(taraf).."#FFFFFF Meghdare #ffa700"..convertNumber(fHex).."#FFFFFF Pool Take Kard!",tonumber(accSys:GetPlayerData(thePlayer,"pAdmin")))
				else
					sendPlayerMessage("#ff0000[Error]:#FFFFff In ada ro nemishe zad!",thePlayer,255,255,255,true)
				end
			end
		else
			sendPlayerMessage("Synatx: /takemoney <Partofname/ID> <Amount>",thePlayer,205,205,205,true)
		end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end,false,false)

addCommandHandler("setmoney",function(thePlayer,cmd,target,Hexx)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 11 then
		if target and tonumber(Hexx) then
			local fHex = tonumber(Hexx)
			local taraf = miscSys:findPlayer(thePlayer,target)
			if taraf then
				if fHex >= 0 then
					setPlayerMoney(taraf,fHex)
					sendPlayerMessage("#ff0000[ADM]:#ffffff Shoma Poole #ff0000"..getPlayerName(taraf).."#ffffff Ra Be #ff0000"..fHex.."#ffffff Set Kardid!",thePlayer,255,255,255,true)
					sendAdminWarn("Admin #ffa700"..getPlayerName(thePlayer).."#FFFFFF Poole #ffa700"..getPlayerName(taraf).."#FFFFFF Ra Be #ffa700"..convertNumber(fHex).."#FFFFFF Set Kard!",accSys:GetPlayerData(thePlayer,"pAdmin"))
				else
					sendPlayerMessage("#ff0000[Error]:#FFFFff In ada ro nemishe zad!",thePlayer,255,255,255,true)
				end
			end
		else
			sendPlayerMessage("Synatx: /setpmoney <Partofname/ID> <Amount>",thePlayer,205,205,205,true)
		end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end,false,false)

----------------------------------------------
--------    Punishments Timing ------------
----------------------------------------------

tempTableForClient = {}

Genders = {}

Genders[0] = "Unknown"
Genders[1] = "Male"
Genders[2] = "Female"


AdminLevels = {}

AdminLevels[0] = "Not-Admin"
AdminLevels[1] = "Trial Admin"
AdminLevels[2] = "Admin"
AdminLevels[3] = "Hyper Admin"
AdminLevels[4] = "Hoster"
AdminLevels[5] = "Supervisor"
AdminLevels[6] = "Director"
AdminLevels[7] = "Manager"
AdminLevels[8] = "Developer"
AdminLevels[9] = "Owner"
AdminLevels[10] = "Founder"

HelperLevels = {}

HelperLevels[0] = "Not-Helper"
HelperLevels[1] = "Trial Helper"
HelperLevels[2] = "Helper"
HelperLevels[3] = "Head Helper"

Themes = {}

Themes[0] = "Green"
Themes[1] = "Blue"
Themes[2] = "Red"
Themes[3] = "Pink"

addCommandHandler("getinfo",function(thePlayer,cmd)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 10 then
		triggerClientEvent("ShowInformationSelectionForAdmin",thePlayer,thePlayer)
	end
end,false,false)

addCommandHandler("slapp",function(thePlayer,cmd,target)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 2 then
		if target then
			local taraf = miscSys:findPlayer(thePlayer,target)
			if taraf then
				local x,y,z = getElementPosition(taraf)
				if isPedInVehicle(taraf) then
					removePedFromVehicle(taraf)
				end
				setElementPosition(taraf,x,y,z+3.5)
				sendPlayerMessage("#00ff00[Slap]:#FFFFFF Shoma #00ff00"..getPlayerName(taraf).."#ffffff ra Slap Kardid!",thePlayer,255,255,255,true)
			end
		else
			sendPlayerMessage("Synatx: /"..cmd.." <Partofname/ID>",thePlayer,205,205,205,true)
		end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end,false,false)



addCommandHandler("takegun",function(thePlayer,cmd,target)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 2 then
		if target then
			local taraf = miscSys:findPlayer(thePlayer,target)
			if taraf then
				takeAllWeapons(taraf)
				sendPlayerMessage("#FF0000Shoma Aslahe Haye #FFFFFF"..getPlayerName(taraf).."#FF0000 ra Take Kardid!",thePlayer,255,255,255,true)
				sendPlayerMessage("#FF0000Admin #FFFFFF"..getPlayerName(thePlayer).."#FF0000 Aslahe Haye Shoma ra Azatoon Gereft!",taraf,255,255,255,true)
			end
		else
			sendPlayerMessage("Synatx: /"..cmd.." <Partofname/ID>",thePlayer,205,205,205,true)
		end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end,false,false)

addCommandHandler("gg",function(thePlayer,cmd,target,id,ammo)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 2 then
		if target and tonumber(id) and tonumber(ammo) then
			local taraf = miscSys:findPlayer(thePlayer,target)
			local gunID = math.floor(tonumber(id))
			local gunAmmo = math.floor(tonumber(ammo))
			if taraf then
				if getWeaponNameFromID(gunID) then
					giveWeapon(taraf,gunID,gunAmmo,true)
					sendPlayerMessage("#00ff00[Give-Gun]:#FFFFFF Shoma Be #00ff00"..getPlayerName(taraf).."#ffffff Aslahe #00ff00"..getWeaponNameFromID(gunID) .."("..gunAmmo.." Tir)#ffffff Dadid!",thePlayer,255,255,255,true)
					sendPlayerMessage("#00ff00[Give-Gun]:#FFFFFF Admin #00ff00"..getPlayerName(thePlayer).."#ffffff Be Shoma #00ff00"..getWeaponNameFromID(gunID) .."("..gunAmmo.." Tir)#ffffff Dad!",taraf,255,255,255,true)
				else
					sendPlayerMessage("#ff0000[Error]:#FFFFFFGunID Eshtebah Ast!",thePlayer,255,255,255,true)
				end
			end
		else
			sendPlayerMessage("Synatx: /"..cmd.." <Partofname/ID> <GunID> <Ammo>",thePlayer,205,205,205,true)
		end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end,false,false)

--[[addCommandHandler("ggboro",function()
	for index,allplayers in ipairs(getElementsByType("player")) do
		--redirectPlayer(allplayers,"5.57.39.106",22003)
		redirectPlayer(allplayers,"45.81.16.122",22003)
	end
end)]]

--[[addCommandHandler("bbmmd",function()
	for index,allplayers in ipairs(getElementsByType("player")) do
		redirectPlayer(allplayers,"5.57.39.106",22003)
	end
end)]]

addCommandHandler("reccon",function(thePlayer,cmd,target)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 4 then
		if target then
			local taraf = miscSys:findPlayer(thePlayer,target)
			if taraf then
				redirectPlayer(taraf,"",22003)
				sendPlayerMessage("#00ff00[Reconnect]:#FFFFFF Shoma  #00ff00"..getPlayerName(taraf).."#ffffff Ra Reconnect Kardid!",thePlayer,255,255,255,true)
			end
		else
			sendPlayerMessage("Synatx: /"..cmd.." <Partofname/ID>",thePlayer,205,205,205,true)
		end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end,false,false)

--[[addCommandHandler("xyz",function(thePlayer,cmd,X,Y,Z,Int,Dim)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 1 then
		if tonumber(X) and tonumber(Y) and tonumber(Z) and tonumber(Int) and tonumber(Dim) then
			setElementPosition(thePlayer,X,Y,Z)
			setElementInterior(thePlayer,Int)
			setElementDimension(thePlayer,Dim)
			sendPlayerMessage("#00ff00[XyZ]:#FFFFFF Teleport Shodi!",thePlayer,255,255,255,true)
		else
			sendPlayerMessage("Synatx: /"..cmd.." <X> <Y> <Z> <Int> <Dim>",thePlayer,205,205,205,true)
		end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end)]]

addCommandHandler("xyz",function(thePlayer,cmd,...)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 10 then
		if ... then
			local Xyz = table.concat({...}," ")
			local X,Y,Z = tonumber(gettok(Xyz,1,",")),tonumber(gettok(Xyz,2,",")),tonumber(gettok(Xyz,3,","))
			setElementPosition(thePlayer,X,Y,Z)
			sendPlayerMessage("#00FF00You Have Been Teleported To "..X..","..Y..","..Z.."",thePlayer,255,255,255,true)
		else
			sendPlayerMessage("Synatx: /"..cmd.." <XYZ>",thePlayer,205,205,205,true)
		end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end,false,false)

addCommandHandler("o",function(thePlayer,cmd,...)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 10 then
		if ... then
			local FText = table.concat({...}," ")
			sendPlayerMessage("#ff0000**[Staff] " .. getPlayerName(thePlayer) .. ": #ffffff" .. FText .." #ff0000**",getRootElement(),255,255,255,true)
		else
			sendPlayerMessage("Synatx: /"..cmd.." <Text>",thePlayer,205,205,205,true)
		end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end,false,false)

fixtimer = {}

addCommandHandler("fix",function(thePlayer,cmd,target)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 1 then
		if fixtimer[thePlayer] then
			exports["[4L]Notification"]:addNotification(thePlayer,"Lotfan Spam Nakonid!","error")
			return 
		end
		
		fixtimer[thePlayer] = setTimer(function(thePlayer)
			fixtimer[thePlayer] = nil
		end,2000,1,thePlayer)
		if target then
			local taraf = miscSys:findPlayer(thePlayer,target)
			if taraf then
				if isPedInVehicle(taraf) then
					fixVehicle(getPedOccupiedVehicle(taraf))
					sendPlayerMessage("#00FF00Mashin Shoma Fix Shod!",thePlayer,255,255,255,true)
					sendAdminWarn(" #ffa700"..getPlayerName(thePlayer).." #ffffffMashin Ra #ffa700"..getPlayerName(taraf).." #ffffffFix Kard!",1)
					local rx, ry, rz = getVehicleRotation ( getPedOccupiedVehicle(taraf) )
					if ( rx > 110 ) and ( rx < 250 ) then
						local x, y, z = getElementPosition ( getPedOccupiedVehicle(taraf) )
						setVehicleRotation ( getPedOccupiedVehicle(taraf), rx + 180, ry, rz )
						setElementPosition ( getPedOccupiedVehicle(taraf), x, y, z + 2 )
					end
				else
					sendPlayerMessage("#ff0000[Error]:#FFFFFF In Player Dar Khodro Nist!",thePlayer,2,2,2,true)
				end
			end
		else
			if isPedInVehicle(thePlayer) then
				fixVehicle(getPedOccupiedVehicle(thePlayer))
				sendPlayerMessage("#00FF00Mashin Shoma Fix Shod!",thePlayer,255,255,255,true)
				sendAdminWarn(" #ffa700"..getPlayerName(thePlayer).." #ffffffMashin Khod Ra Fix Kard!",1)				
				local x,y,z = getElementRotation(getPedOccupiedVehicle(thePlayer))
				local rx, ry, rz = getVehicleRotation ( getPedOccupiedVehicle(thePlayer) )
				if ( rx > 110 ) and ( rx < 250 ) then
					local x, y, z = getElementPosition ( getPedOccupiedVehicle(thePlayer) )
					setVehicleRotation ( getPedOccupiedVehicle(thePlayer), rx + 180, ry, rz )
					setElementPosition ( getPedOccupiedVehicle(thePlayer), x, y, z + 2 )
				end
			else
				sendPlayerMessage("#ff0000[Error]:#FFFFFF Shoma Dar Khodro Nisti!",thePlayer,2,2,2,true)
			end
		end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end,false,false)


addCommandHandler("vgm",function(thePlayer,cmd,target)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 7 then
		if target then
			local taraf = miscSys:findPlayer(thePlayer,target)
			if taraf then
				if isPedInVehicle(taraf) then
					local vehesh = getPedOccupiedVehicle(taraf)
					if isVehicleDamageProof(vehesh) then
						sendPlayerMessage("#00ff00[VehGM]:#ffffff Halate God Mode Baraye Mashine Shoma #ff0000Off #ffffffShod!", thePlayer, 255, 255, 255, true)
						sendAdminWarn(" #ffa700"..getPlayerName(thePlayer).." #ffffffMashin #ffa700"..getPlayerName(taraf).." #ffffffRa Az GodMode Dar Avard!",1)
						setVehicleDamageProof(vehesh, false)
					else
						sendPlayerMessage("#00ff00[VehGM]:#ffffff Halate God Mode Baraye Mashine Shoma  #00ff00On #ffffffShod!", thePlayer, 255, 255, 255, true)
						sendAdminWarn(" #ffa700"..getPlayerName(thePlayer).." #ffffffMashin #ffa700"..getPlayerName(taraf).." #ffffffRa GodMode Kard!",1)
						setVehicleDamageProof(vehesh, true)
					end
				else
					sendPlayerMessage("#ff0000[Error]:#FFFFFFIn Fard Dar Mashin Nist!",thePlayer,2,2,2,true)
				end
			end
		else
			sendPlayerMessage("Synatx: /"..cmd.." <Partofname/ID>",thePlayer,205,205,205,true)
		end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end,false,false)



addCommandHandler("changepasswordp",function(thePlayer,cmd,target,pass)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 10 then
		if target and tostring(pass) then
			local taraf = miscSys:findPlayer(thePlayer,target)
			local finalPass = tostring(pass)
			if taraf then
				if not string.find(finalPass," ") and #finalPass >= 4 then
					accSys:SetPlayerData(taraf,"pPassword",finalPass)
					sendPlayerMessage("#00ff00[Password]:#FFFFFF Shoma Passworde #00ff00"..getPlayerName(taraf).."#ffffff Ra Be #00ff00"..finalPass.."#ffffff Set Kardid!",thePlayer,2,2,2,true)
					outputServerLog("#Change-Password: Passworde "..getPlayerName(taraf).." Tavasote "..getPlayerName(thePlayer).." Be "..finalPass.." Set Shod!")
					SendDiscordMessage("Passworde ["..getPlayerName(taraf).."] Tavasote ["..getPlayerName(thePlayer).."] Be ["..finalPass.."] Set Shod!",cmd)
				else
					sendPlayerMessage("#ff0000[Error]:#FFFFFF Password bayad 4 Horoofi bashad!",thePlayer,2,2,2,true)
				end
			end
		else
			sendPlayerMessage("Synatx: /"..cmd.." <Partofname/ID>",thePlayer,205,205,205,true)
		end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end,false,false)


addCommandHandler("setpemail",function(thePlayer,cmd,target,pass)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 10 then
		if target and tostring(pass) then
			local taraf = miscSys:findPlayer(thePlayer,target)
			local finalPass = tostring(pass)
			if taraf then
				if not string.find(finalPass," ") and #finalPass >= 4 then
					accSys:SetPlayerData(taraf,"pEmail",finalPass)
					sendPlayerMessage("#00ff00[Password]:#FFFFFF Shoma Emaile #00ff00"..getPlayerName(taraf).."#ffffff Ra Be #00ff00"..finalPass.."#ffffff Set Kardid!",thePlayer,2,2,2,true)
				else
					sendPlayerMessage("#ff0000[Error]:#FFFFFF Emaile bayad 4 Horoofi bashad!",thePlayer,2,2,2,true)
				end
			end
		else
			sendPlayerMessage("Synatx: /"..cmd.." <Partofname/ID>",thePlayer,205,205,205,true)
		end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end,false,false)


addCommandHandler("giverespect",function(thePlayer,cmd,target,pass)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 10 then
		if target and tonumber(pass) then
			local taraf = miscSys:findPlayer(thePlayer,target)
			local finalPass = math.floor(tonumber(pass))
			if taraf then
				if finalPass >= 1 then
					accSys:SetPlayerData(taraf,"pRespect",accSys:GetPlayerData(taraf,"pRespect") + finalPass)
					sendPlayerMessage("#00ff00[Respect]:#FFFFFF Shoma Be #00ff00"..getPlayerName(taraf).."#ffffff Meghdare #00ff00"..finalPass.."#ffffff Respect Dadid!",thePlayer,2,2,2,true)
					sendPlayerMessage("#00ff00[Respect]:#FFFFFF Admin #00ff00"..getPlayerName(thePlayer).."#ffffff Be Shoma Meghdare #00ff00"..finalPass.."#ffffff Respect Dad!",taraf,2,2,2,true)
					SendDiscordMessage("["..getPlayerName(thePlayer).."] Be Player ["..getPlayerName(taraf).."] Meghdare ["..finalPass.."] Respect Dad!",cmd)
				else
					sendPlayerMessage("#ff0000[Error]:#FFFFFF Password bayad 4 Horoofi bashad!",thePlayer,2,2,2,true)
				end
			end
		else
			sendPlayerMessage("Synatx: /"..cmd.." <Partofname/ID> <Respect>",thePlayer,205,205,205,true)
		end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end,false,false)


addCommandHandler("respectall",function(thePlayer,cmd,pass)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 11 then
		if tonumber(pass) then
			local finalPass = math.floor(tonumber(pass))
			if finalPass >= 1 then
				for index,allplayers in ipairs(getElementsByType("player")) do
					if getElementData(allplayers,"loggedIn") and getElementData(allplayers,"loggedIn") == true then
						accSys:SetPlayerData(allplayers,"pRespect",accSys:GetPlayerData(allplayers,"pRespect") + finalPass)
						sendPlayerMessage("#00ffff[Respect]:#FFFFFF Admin #00ffff"..getPlayerName(thePlayer).."#ffffff Be Tamamie Player Haye Online Meghdare #00ffff"..finalPass.."#ffffff Respect Dad!",allplayers,2,2,2,true)
						sendPlayerMessage("** Shoma Alan "..accSys:GetPlayerData(allplayers,"pRespect").." Respect Darid!",allplayers,205,205,205,true)
					end
				end
				SendDiscordMessage("["..getPlayerName(thePlayer).."] Be Kole Player Ha Meghdare ["..finalPass.."] Respect Dad![Players: "..getPlayerCount().."]",cmd)
			else
				sendPlayerMessage("#ff0000[Error]:#FFFFFF In Adad ro Nemishe Zad!",thePlayer,2,2,2,true)
			end
		else
			sendPlayerMessage("Synatx: /"..cmd.." <Amount>",thePlayer,205,205,205,true)
		end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end,false,false)


addCommandHandler("moneyall",function(thePlayer,cmd,pass)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 11 then
		if tonumber(pass) then
			local finalPass = math.floor(tonumber(pass))
			if finalPass >= -99999999 then
				for index,allplayers in ipairs(getElementsByType("player")) do
					--accSys:SetPlayerData(allplayers,"pMoney",accSys:GetPlayerData(allplayers,"pMoney") + finalPass)
					givePlayerMoney(allplayers,finalPass)
					refreshPlayerMoneyForDatabase(allplayers)
					sendPlayerMessage("#00ff00[Money]:#FFFFFF Admin #00ff00"..getPlayerName(thePlayer).."#ffffff Be Tamamie Player Haye Online Meghdare #00ff00$"..convertNumber(finalPass).."#ffffff Pool Dad!",allplayers,2,2,2,true)
				end
				--SendDiscordMessage("["..getPlayerName(thePlayer).."] Be Kole Player Ha Meghdare [$"..convertNumber(finalPass).."] Pool Dad![Players: "..getPlayerCount().."]",cmd)
			else
				sendPlayerMessage("#ff0000[Error]:#FFFFFF In Adad ro Nemishe Zad!",thePlayer,2,2,2,true)
			end
		else
			sendPlayerMessage("Synatx: /"..cmd.." <Amount>",thePlayer,205,205,205,true)
		end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end,false,false)

addCommandHandler("goldall",function(thePlayer,cmd,pass)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 11 then
		if tonumber(pass) then
			local finalPass = math.floor(tonumber(pass))
			if finalPass >= 1 then
				for index,allplayers in ipairs(getElementsByType("player")) do
					if getElementData(allplayers,"loggedIn") and getElementData(allplayers,"loggedIn") == true then
						accSys:SetPlayerData(allplayers,"pGold",accSys:GetPlayerData(allplayers,"pGold") + finalPass)
						sendPlayerMessage("#ffff00[Gold]:#FFFFFF Admin #ffff00"..getPlayerName(thePlayer).."#ffffff Be Tamamie Player Haye Online Meghdare #ffff00"..finalPass.."#ffffff Respect Dad!",allplayers,2,2,2,true)
						sendPlayerMessage("** Shoma Alan "..accSys:GetPlayerData(allplayers,"pGold").." Gold Darid!",allplayers,205,205,205,true)
					end
				end
				SendDiscordMessage("["..getPlayerName(thePlayer).."] Be Kole Player Ha Meghdare ["..finalPass.."] Gold Dad![Players: "..getPlayerCount().."]",cmd)
			else
				sendPlayerMessage("#ff0000[Error]:#FFFFFF In Adad ro Nemishe Zad!",thePlayer,2,2,2,true)
			end
		else
			sendPlayerMessage("Synatx: /"..cmd.." <Amount>",thePlayer,205,205,205,true)
		end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end,false,false)

mySpec = {}
SpecTimer = {}
specPosition = {}

addCommandHandler("specp",function(thePlayer,cmd,target)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 5 then
		if mySpec[thePlayer] then
			if getPlayerName(mySpec[thePlayer]) then
				mySpec[thePlayer] = nil
				fadeCamera(thePlayer,false,0.1)
				SpecTimer[thePlayer] = setTimer(function()
					fadeCamera(thePlayer,true,0.1)
					setCameraTarget(thePlayer,thePlayer)
					setElementFrozen(thePlayer,false)
					setElementAlpha(thePlayer,255)
					SpecTimer[thePlayer] = nil
					setElementPosition(thePlayer,specPosition[thePlayer].xx,specPosition[thePlayer].yy,specPosition[thePlayer].zz)
					setElementInterior(thePlayer,specPosition[thePlayer].intt)
					setElementDimension(thePlayer,specPosition[thePlayer].dimm)
				end,200,1)	
			end
		else
			if target then
				local taraf = miscSys:findPlayer(thePlayer,target)
				if taraf then
					if taraf == thePlayer then
						sendPlayerMessage("#ff0000[Error]:#FFFFFF Shoma Rooye Khodetan Nemitavanid Spec Shavid!",thePlayer,2,2,2,true)
						return
					end
					
					mySpec[thePlayer] = taraf
					setCameraTarget(thePlayer,taraf)
					setElementFrozen(thePlayer,true)
					setElementAlpha(thePlayer,0)
					local x,y,z = getElementPosition(thePlayer)
					local int = getElementInterior(taraf)
					local dim = getElementDimension(taraf)
					specPosition[thePlayer] = { xx = x, yy = y, zz = z, intt = int, dimm = dim}
					setElementPosition(thePlayer,0,0,10)
					setElementInterior(thePlayer,int)
					setElementDimension(thePlayer,dim)
					sendPlayerMessage("#00ff00[Spectate]:#FFFFFF Shoma Rooye #00ff00"..getPlayerName(taraf).."#ffffff Spec Shodid!",thePlayer,2,2,2,true)
				end
			else
				sendPlayerMessage("Synatx: /"..cmd.." <Partofname/ID>",thePlayer,205,205,205,true)
			end
		end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end,false,false)

addEventHandler("onPlayerQuit",getRootElement(),function()
	for index,allpl in ipairs(getElementsByType("player")) do
		if mySpec[allpl] then
			mySpec[allpl] = nil
			fadeCamera(allpl,false,0.1)
			SpecTimer[allpl] = setTimer(function()
				fadeCamera(allpl,true,0.1)
				setCameraTarget(allpl,allpl)
				setElementFrozen(allpl,false)
				setElementAlpha(allpl,255)
				SpecTimer[allpl] = nil
			end,200,1)	
		end
	end
end)


function toggleGodMode ( thePlayer )
    if accSys:GetPlayerData(thePlayer,"pAdmin") >= 9 then
        local state = ( not getElementData ( thePlayer, "invincible" ) )
        setElementData ( thePlayer, "invincible", state )
        sendPlayerMessage ( "#00ff00[GodMode-System] #ffffffShoma God Mode ".. ( state and "#00ff00Faal Shod" or "#ff0000Gheyr Faal Shod" ) ..".", thePlayer, 0, 255, 0 )
		sendAdminWarn(" #ffa700"..getPlayerName(thePlayer).." #ffffffGodMode Ra".. ( state and " #00ff00Faal #ffffffKard" or " #ff0000Gheyr Faal #ffffffKard" ) ..".")
    end
end
addCommandHandler ( "gm", toggleGodMode )


function GetAllAdmins()
	admTable = {}
	for i,v in ipairs(getElementsByType("player")) do
		if getElementData(v,"loggedIn") == true then
			if tonumber(accSys:GetPlayerData(v,"pAdmin")) >= 1 and tonumber(accSys:GetPlayerData(v,"pAdmin")) <= 15 then
				table.insert(admTable,{player = accSys:GetPlayerData(v,"pName"), adminlevel = tonumber(accSys:GetPlayerData(v,"pAdmin"))})
			end
		end
	end
	table.sort(admTable, function (a, b) return a.adminlevel > b.adminlevel end);
	return admTable
end



addCommandHandler("admins", function(thePlayer, cmd)

    local admins = GetAllAdmins()

    local onlineCount = #admins
    local dutyCount = 0
    local offDutyCount = 0

    -- Sort admins: On-Duty first, then higher rank
    table.sort(admins, function(a, b)

        local playerA = getPlayerFromName(a.player)
        local playerB = getPlayerFromName(b.player)

        local dutyA = playerA and getElementData(playerA, "AdminDuty") or false
        local dutyB = playerB and getElementData(playerB, "AdminDuty") or false

        if dutyA ~= dutyB then
            return dutyA
        end

        return a.adminlevel > b.adminlevel
    end)

    -- Count duty status
    for _, v in ipairs(admins) do

        local player = getPlayerFromName(v.player)

        if player and getElementData(player, "AdminDuty") then
            dutyCount = dutyCount + 1
        else
            offDutyCount = offDutyCount + 1
        end

    end

    -- Header
    sendPlayerMessage(
        "#D4AF37==============================",
        thePlayer, 255, 255, 255, true
    )

    sendPlayerMessage(
        "#FFFFFF       ADMINISTRATION TEAM",
        thePlayer, 255, 255, 255, true
    )

    sendPlayerMessage(
        "#AAAAAA Online: #FFFFFF" .. onlineCount ..
        "  #00FF00On-Duty: " .. dutyCount ..
        "  #FF4444Off-Duty: " .. offDutyCount,
        thePlayer, 255, 255, 255, true
    )

    sendPlayerMessage(
        "#D4AF37==============================",
        thePlayer, 255, 255, 255, true
    )

    -- Admin list
    for i, v in ipairs(admins) do

        local player = getPlayerFromName(v.player)
        local isDuty = player and getElementData(player, "AdminDuty")

        local rankName = adminRanks[v.adminlevel] and
                         adminRanks[v.adminlevel][1] or "Unknown"

        local nameColor = v.adminlevel >= 11 and
                          "#FFD700" or "#FFFFFF"

        local status = ""

        if v.adminlevel >= 11 then
            status = "#FFD700[HIGH ADMIN]"
        elseif isDuty then
            status = "#00FF00[ON-DUTY]"
        else
            status = "#FF4444[OFF-DUTY]"
        end

        sendPlayerMessage(
            "#AAAAAA[" .. i .. "] " ..
            nameColor .. v.player ..
            " #AAAAAA| #D4AF37" .. rankName ..
            " #AAAAAA| " .. status,
            thePlayer, 255, 255, 255, true
        )

    end

    -- Footer
    sendPlayerMessage(
        "#D4AF37==============================",
        thePlayer, 255, 255, 255, true
    )

end, false, false)



addCommandHandler("aduty",function(thePlayer,cmd)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 1 then
		local rank = tonumber(accSys:GetPlayerData(thePlayer,"pAdmin"))
		if getElementData(thePlayer,"AdminDuty") then
			setElementData(thePlayer,"AdminDuty",nil)
			setElementData(thePlayer,"invincible",nil)
			sendPlayerMessage("#ffffff** Admin Duty #ff0000Qeyre Fa'al#ffffff Shod!",thePlayer,255,255,255,true)
			sendAdminWarn(""..adminRanks[rank][1].." #ffa700"..getPlayerName(thePlayer).."#FFFFFF Halate #ffa700Admin Duty#ffffff ra #FF0000Qeyre Fa'al#FFFFFF Kard!",1)
			
			if tonumber(accSys:GetPlayerData(thePlayer,"pFaction")) >= 1 then
				setElementModel(thePlayer,tonumber(accSys:GetPlayerData(thePlayer,"pFactionSkin")))
			else
				setElementModel(thePlayer,tonumber(accSys:GetPlayerData(thePlayer,"pSkin")))
			end
		else
			setElementData(thePlayer,"AdminDuty",true)
			setElementData(thePlayer,"invincible",true)
			sendPlayerMessage("#ffffff** Admin Duty #00ff00Fa'al#ffffff Shod!",thePlayer,255,255,255,true)
			sendAdminWarn(""..adminRanks[rank][1].." #ffa700"..getPlayerName(thePlayer).."#FFFFFF Halate #ffa700Admin Duty#ffffff ra #00FF00Fa'al#FFFFFF Kard!",1)
			setElementModel(thePlayer,217)
		end
	end
end,false,false)

adminCmds = {
["aevent"] = true,["acceptevent"] = true,["createhouse"] = true,["deletehouse"] = true,["gotohouse"] = true,["gotoprent"] = true,["gotophouse"] = true,["ahlock"] = true,
["giveitem"] = true,["tpjob"] = true,["setbank"] = true,["createbiz"] = true,["editbiz"] = true,["setclan"] = true,["tpmark"] = true,["showvehid"] = true,["alock"] = true,
["apark"] = true,["setowner"] = true,["addcar"] = true,["savetune"] = true,["setperm"] = true,["setallperm"] = true,["takeallperm"] = true,["gp"] = true,["gp2"] = true,
["setadmin"] = true,["cc"] = true,["respawn"] = true,["respawnall"] = true,["dv"] = true,["setvip"] = true,["setwanted"] = true,["setslot"] = true,["goto"] = true,["gethere"] = true,
["setnumber"] = true,["setpskin"] = true,["setfskin"] = true,["sethp"] = true,["user"] = true,["setarmor"] = true,["killp"] = true,["setpcolor"] = true,["givemoney"] = true,["setpmoney"] = true,["getinfo"] = true,
["slapp"] = true,["takegun"] = true,["gg"] = true,["recp"] = true,["xyz"] = true,["o"] = true,["fix"] = true,["vehgm"] = true,["setpass"] = true,["setemail"] = true,["giverespect"] = true,
["respectall"] = true,["moneyall"] = true,["spec"] = true,["godmode"] = true,["aduty"] = true,["spy"] = true,["admincam"] = true,["showmeid"] = true,["aglall"] = true,["atlall"] = true,
["setfuel"] = true,["setlevel"] = true,["fuelall"] = true,["updatesv"] = true,["a"] = true,["vu"] = true,["setskill"] = true,["setmat"] = true,["givemat"] = true,["setfp"] = true,
["getfp"] = true,["jolo"] = true,["freezep"] = true,["gunrv"] = true,["getmeter"] = true,["resetkm"] = true,["sethelper"] = true,["makemember"] = true,["makeleader"] = true,["ml"] = true,
["jail"] = true,["unjail"] = true,["resetall"] = true,["payday"] = true,["veh"] = true,["aveh"] = true,["rav"] = true,["dav"] = true,["kickp"] = true,["setrp"] = true,["banp"] = true,["mutep"] = true,["unmutep"] = true,
["bans"] = true,["ahelp"] = true,["setpractice"] = true,["getpskill"] = true,["setpskill"] = true,["reports"] = true,["gold"] = true,
}

ownerCmds = {
	["createhouse"] = true,["deletehouse"] = true,["editbiz"] = true,["createbiz"] = true,["setbank"] = true,["giveitem"] = true,["setslot"] = true,["setvip"] = true,
	["setpcolor"] = true,["givemoney"] = true,["setpmoney"] = true,["giverespect"] = true,["setpass"] = true,["setemail"] = true,["respectall"] = true,["moneyall"] = true,
	["godmode"] = true,["setlevel"] = true,["payday"] = true,["gold"] = true,["unban"] = true,["takerespect"] = true,["takemoney"] = true,["setname"] = true,["gencode"] = true,
	["addcar"] = true,["delcar"] = true,
}


addEvent("sendPlayerMessageC",true)
addEventHandler("sendPlayerMessageC",getRootElement(),function(thePlayer,message)
	sendPlayerMessage(message,thePlayer)
end)

haveSpy = {}
inSpy = {}

addCommandHandler("fzplayer",function(thePlayer,cmd,target)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 10 then
		if inSpy[thePlayer] then
			if haveSpy[inSpy[thePlayer]] then
				haveSpy[inSpy[thePlayer]] = nil
			end
			inSpy[thePlayer] = nil
			sendPlayerMessage("#ff0000[fzplayer]:#FFFFFF Shoma Az halate Jasoosi Biroon Amadid!",thePlayer,255,255,255,true)
		else
			if target then
				local taraf = miscSys:findPlayer(thePlayer,target)
				if taraf then
					if not haveSpy[taraf] then
						haveSpy[taraf] = thePlayer
						inSpy[thePlayer] = taraf
						sendPlayerMessage("#ff0000[fzplayer]:#FFFFFF Shoma Ham Aknoone Jasoose "..getPlayerName(taraf).." Hastid!",thePlayer,255,255,255,true)
					else
						sendPlayerMessage("#ff0000[Error]:#FFFFFFYek Admine Dige Darhale Jasoosie In Player Ast!",thePlayer,255,255,255,true)
					end
				end
			else
				sendPlayerMessage("Syntax: /fzplayer <Partofname/ID>",thePlayer,255,255,255,true)
			end
		end
	end
end,false,false)


function AdminJetpack(thePlayer)
	if getElementData(thePlayer,"loggedIn") == true then
		if accSys:GetPlayerData(thePlayer,"pAdmin") >= 1 then
			if doesPedHaveJetPack(thePlayer) then
				removePedJetPack(thePlayer)
			else
				givePedJetPack(thePlayer)
			end
		end
	end
end

setTimer(function()
	for index,allpl in ipairs(getElementsByType("player")) do
		bindKey(allpl,"J","down",AdminJetpack)
	end
end,2000,1)

addEventHandler("onPlayerJoin",getRootElement(),function()
	bindKey(source,"J","down",AdminJetpack)

end)


local p = { }

function setPlayerFreecamEnabled(player, x, y, z, dontChangeFixedMode)
	if not isPlayerFreecamEnabled( player ) then
		p[ player ] = true
		setElementData(player, "collisionless", true)
		return triggerClientEvent(player,"doSetFreecamEnabled", getRootElement(), x, y, z, dontChangeFixedMode)
	end
	return false
end


function setPlayerFreecamDisabled(player, dontChangeFixedMode)
	if isPlayerFreecamEnabled( player ) then
		p[ player ] = nil
		removeElementData(player, "collisionless")
		return triggerClientEvent(player,"doSetFreecamDisabled", getRootElement(), dontChangeFixedMode)
	end
	return false
end


function setPlayerFreecamOption(player, xx, value)
	return triggerClientEvent(player,"doSetFreecamOption", getRootElement(), xx, value)
end


function isPlayerFreecamEnabled(player)
	return p[ player ]
end

addEventHandler( "onPlayerQuit", root,
	function( )
		p[ source ] = nil
	end
)

addEventHandler( "onResourceStop", resourceRoot,
	function( )
		for player in pairs( p ) do
			removeElementData(player, "collisionless")
		end
	end
)


function toggleAdminCam ( player, commandName )
	if accSys:GetPlayerData(player,"pAdmin") >= 5 then
		if isPlayerFreecamEnabled( player ) then
			setPlayerFreecamDisabled( player )
			outputChatBox( "#00ff00[Admin-Camera] #ffffffShoma Admin Camera Shoma #ff0000Gheir Faal #ffffffShod.", player, 255, 255, 255, true)
			setElementAlpha(player,255)
		else
			setPlayerFreecamEnabled( player )
			outputChatBox( "#00ff00[Admin-Camera] #ffffffShoma Admin Camera Shoma #00ff00Faal #ffffffShod.", player, 255, 255, 255, true)
			setElementAlpha(player,0)
		end
	else
		sendPlayerMessage("#ff0000[Error]:#FFFFFF Dastresie Shoma Be In CMD Mojaz Nemibashad!",player)
	end
end
addCommandHandler( "admincam",toggleAdminCam)


function stopAdminCam ( )
	for index,allpl in ipairs(getElementsByType("player")) do
		if isPlayerFreecamEnabled( allpl ) then
			setPlayerFreecamDisabled(allpl)
			setElementAlpha(allpl,255)
		end
	end
end
addEventHandler( "onResourceStop", resourceRoot, stopAdminCam)

SMI = {}

addCommandHandler("showmeid",function(thePlayer,cmd)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 10 then
		if not SMI[thePlayer] then
			SMI[thePlayer] = true
			sendPlayerMessage("#00ff00ShowMeId Faal Shod!",thePlayer)
		else
			SMI[thePlayer] = nil
			sendPlayerMessage("#ff0000ShowMeId Gheyre Faal Shod!",thePlayer)
		end
	end
end,false,false)

addEvent("showmeid:shottriggered",true)
addEventHandler("showmeid:shottriggered",getRootElement(),function(thePlayer,Taraf)
	if SMI[thePlayer] then
		if isElement(Taraf) then
			sendPlayerMessage("#00ff00Model: "..getElementModel(Taraf).." (ID: "..getElementID(Taraf)..")",thePlayer)
		end
	end
end)




addCommandHandler("aglall",
function ( thePlayer, command, player)
	if tonumber(accSys:GetPlayerData(thePlayer,"pAdmin")) >= 3 then
		if player then
			local find = miscSys:findPlayer(thePlayer,player)
			if find then
				accSys:SetPlayerData(find, "pCarLic", 300)
				accSys:SetPlayerData(find, "pBikeLic", 300)
				accSys:SetPlayerData(find, "pFlightLic", 300)
				accSys:SetPlayerData(find, "pSailLic", 300)
				accSys:SetPlayerData(find, "pGunLic", 300)
				accSys:SetPlayerData(find, "pMatLic", 300)
		
				sendPlayerMessage("#00ff00[Done]: #ffffffShoma Tamamie Mojavez Haro Be #00ff00"..getPlayerName(find).." #ffffffDadid!", thePlayer)
				sendPlayerMessage("#00ff00Admin #FFFFFF"..getPlayerName(thePlayer).." #00FF00Tamamie Mojavez Ha ra Be Shoma Dad!", find)
				
			end
		else
			sendPlayerMessage("#C0C0C0Syntax: /aglall <PartOfName/ID>", thePlayer)
		end
	end
end,false,false)

addCommandHandler("rglall",
function ( thePlayer, command, player)
	if tonumber(accSys:GetPlayerData(thePlayer,"pAdmin")) >= 9 then
		if player then
			local find = miscSys:findPlayer(thePlayer,player)
			if find then
				accSys:SetPlayerData(find, "pCarLic", 0)
				accSys:SetPlayerData(find, "pBikeLic", 0)
				accSys:SetPlayerData(find, "pFlightLic", 0)
				accSys:SetPlayerData(find, "pSailLic", 0)
				accSys:SetPlayerData(find, "pGunLic", 0)
				accSys:SetPlayerData(find, "pMatLic", 0)
		
				sendPlayerMessage("#00ff00[Done]: #ffffffShoma Tamamie Mojavez Haye #00ff00"..getPlayerName(find).." #ffffffGereftid!", thePlayer)
			end
		else
			sendPlayerMessage("#C0C0C0Syntax: /atlall <PartOfName/ID>", thePlayer)
		end
	end
end,false,false)

addCommandHandler("setfill",function(thePlayer,cmd,amount)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 1 then 
	if amount then
		local FinalNumber = tonumber(amount)
		if isPedInVehicle(thePlayer) then
			setElementData(getPedOccupiedVehicle(thePlayer),"fuel",FinalNumber)
		end
	else
		sendPlayerMessage("#cdcdcdSyntax: /setfill <meghdar>",thePlayer)
	end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end,false,false)

function IsConsole ( thePlayer )
    local account = getPlayerAccount ( thePlayer )
    local inGroup = false
    for _, group in ipairs ( { "Console" } ) do  
        if isObjectInACLGroup ( "user.".. getAccountName ( account ), aclGetGroup ( group ) )   then
            inGroup = true
            break
        end
    end
 
    return inGroup
end

addCommandHandler("setlevel",function(thePlayer,cmd,target,days)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 7 then
		if target and tonumber(days) then
			local FinalWanted = math.floor(tonumber(days))
			local taraf = miscSys:findPlayer(thePlayer,target)
			if taraf then
				if tonumber(accSys:GetPlayerData(taraf,"pLevel")) ~= FinalWanted then
					sendPlayerMessage("#00ff00Shoma Levele #FFFFFF"..getPlayerName(taraf).."#00FF00 Ra Be #ffffff"..math.floor(FinalWanted).."#00ff00 Set Kardid!",thePlayer,255,255,255,true)
					sendPlayerMessage("#00ff00Admin #FFFFFF"..getPlayerName(thePlayer).."#00ff00 Levele Shoma ra Be #ffffff"..math.floor(FinalWanted).."#00ff00 Set Kard!",taraf,255,255,255,true)
					accSys:SetPlayerData(taraf,"pLevel",math.floor(FinalWanted))
					setElementData(taraf,"levelPlayer",math.floor(FinalWanted))
					SendDiscordMessage("Admin "..getPlayerName(thePlayer).." Levele "..getPlayerName(taraf).." Ra Be "..FinalWanted.." Set Kard!",cmd)
				else
					sendPlayerMessage("#ff0000[Error] Levele In Player Alan "..FinalWanted.." Hast!",thePlayer,255,255,255,true)
				end
			end
		else
			sendPlayerMessage("Synatx: /"..cmd.." <Partofname/ID> <Level>",thePlayer,205,205,205,true)
		end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end,false,false)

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


addCommandHandler("fillall",function(thePlayer,cmd)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 9 then
		for index,allcars in ipairs(getElementsByType("vehicle")) do
			--if not isVehicleOccupied(allcars) then
				setElementData(allcars,"fuel",100)
			--end
		end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end,false,false)

spamTimer = {}

addEvent("searchPlayerFromName",true)
addEventHandler("searchPlayerFromName",getRootElement(),function(thePlayer,Name)
	if not spamTimer[thePlayer] then
		spamTimer[thePlayer] = setTimer(function(thePlayer)
			spamTimer[thePlayer] = nil
		end,2000,1,thePlayer)
		
		local infoQuery = dbQuery(accSys:getMySQLC(), "SELECT * FROM accounts;" )
		local result, numrows = dbPoll(infoQuery, 500)
		if (result and numrows > 0) then
			for index, row in pairs(result) do
				if string.lower(row["pName"]) == string.lower(Name) then
					triggerClientEvent("ShowInformationPageOfPlayer",thePlayer,thePlayer)
					dbQuery(LoadAccountOfPlayer,{thePlayer},accSys:getMySQLC(), "SELECT * FROM accounts WHERE `pName` = ?",Name)
					return
				end
			end
		end
		dbFree(infoQuery)
		exports["[4L]Notification"]:addNotification(thePlayer,"In Name Dar Server Register Nashode!","error")
	end
end)

tablesToClient = {}


function IsAccountAvailable(ReferralID)
	if tonumber(ReferralID) then
		local query = dbQuery(accSys:getMySQLC(), "SELECT * FROM account;" )
		local result, numrows = dbPoll(query, dbpTime)
		if (result and numrows > 0) then
			for index, row in pairs(result) do
				if tonumber(row["bOwner"]) == tonumber(ReferralID) then
					local meghdar = row["pBank"]
					dbFree(query)
					return meghdar
				end
			end
		end
		dbFree(query)
	end
	return false
end

function getPlayerReferralsFromID(ReferralID)
	TedadJavab = 0
	if tonumber(ReferralID) then
		local query = dbQuery(accSys:getMySQLC(), "SELECT * FROM accounts;" )
		local result, numrows = dbPoll(query, dbpTime)
		if (result and numrows > 0) then
			for index, row in pairs(result) do
				if tonumber(row["pReferral"]) == tonumber(ReferralID) then
					TedadJavab = TedadJavab + 1
				end
			end
		end
		dbFree(query)
	end
	return TedadJavab
end

function getPlayerTotalRespectsReceivedFromReferrals(ReferralID)
	TedadResp = 0
	if tonumber(ReferralID) then
		local query = dbQuery(accSys:getMySQLC(), "SELECT * FROM accounts;" )
		local result, numrows = dbPoll(query, dbpTime)
		if (result and numrows > 0) then
			for index, row in pairs(result) do
				if tonumber(row["pReferral"]) == tonumber(ReferralID) then
					TedadResp = TedadResp + tonumber(row["pRefRespect"])
				end
			end
		end
		dbFree(query)
	end
	return TedadResp
end

function getPlayerNameFromReferralIDNow(ReferralID)
	if tonumber(ReferralID) then
		local query = dbQuery(accSys:getMySQLC(), "SELECT * FROM accounts;" )
		local result, numrows = dbPoll(query, dbpTime)
		if (result and numrows > 0) then
			for index, row in pairs(result) do
				if tonumber(row["pID"]) == tonumber(ReferralID) then
					return row["pName"]
				end
			end
		end
		dbFree(query)
	end
	return false
end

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
{"Silver Gang","#9400FF",255, 255, 255, 223},-- 14
{"Grove Street","#008000",255, 255, 255, 270},-- 15

{"Hackers","#686e9b",104,110,155, 210},-- 16
}

rankNames = {}

rankNames[1] = "Rank 1"
rankNames[2] = "Rank 2"
rankNames[3] = "Rank 3"
rankNames[4] = "Rank 4"
rankNames[5] = "Rank 5"
rankNames[6] = "Sub Leader"
rankNames[7] = "Leader"

-------------------------------------------------------------

addCommandHandler("givewarn",function(thePlayer,cmd,target)
    if accSys:GetPlayerData(thePlayer,"pAdmin") >= 5 then
		if target then
			local taraf = miscSys:findPlayer(thePlayer,target)
			if taraf then
				accSys:SetPlayerData(taraf,"pWarn",tonumber(accSys:GetPlayerData(taraf,"pWarn")) +1)
				sendPlayerMessage("#ff0000[ADM-Warn]: Admin "..getPlayerName(thePlayer).." Be Player"..getPlayerName(taraf).." Warn Dad!",root,255,255,255,true)
			end
		else
			sendPlayerMessage("#ffffffBezan : /givewarn <ID/Name>",thePlayer,255,255,255,true)
		end
    else
        sendPlayerMessage("#ff0000Shoma Dastresi Be In CMD Nadarid!",thePlayer,255,255,255,true)
    end
end,false,false)

addCommandHandler("banwarns", function()
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 5 then
		for index,allplayers in ipairs(getElementsByType("player")) do
			if accSys:GetPlayerData(allplayers,"pWarn") >= 3 then
				local SerialTaraf = getPlayerSerial (allplayers)
				local reason = "Dashtan 3 Warn"
				local timeban = 15*86400
				addBan(nil,nil,SerialTaraf,allplayers,reason,timeban)
				sendPlayerMessage("#FF0000[Admin-Warn]: "..getPlayerName(allplayers).." Tavasote Server Be Dalil "..reason.." Be Modate "..timeban.." Az Server Ban Shod!",root)
				accSys:SetPlayerData(allplayers,"pWarn", tonumber(accSys:GetPlayerData(allplayers,"pWarn")) -3)
			end
		end
    end
end)
--------------------------------------------------------------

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

Genders = {}

Genders[0] = "Unknown"
Genders[1] = "Male"
Genders[2] = "Female"

function LoadAccountOfPlayer(qh,thePlayer)
	local res = dbPoll(qh, 0)
	tablesToClient[thePlayer] = {}
	tablesToClient[thePlayer][1] = "Name: "..res[1]["pName"]..""
	tablesToClient[thePlayer][2] = "Serial: "..res[1]["pSerial"]..""
	if tonumber(accSys:GetPlayerData(thePlayer,"pAdmin")) >= 13 then
		tablesToClient[thePlayer][3] = "Password: "..res[1]["pPassword"]..""
	else
		tablesToClient[thePlayer][3] = "Password: *CENSORED*"
	end
	tablesToClient[thePlayer][4] = "Last IP: "..res[1]["pIp"]..""
	tablesToClient[thePlayer][5] = "Money: $"..convertNumber(res[1]["pMoney"])..""
	tablesToClient[thePlayer][6] = "Bank Amount: $"..res[1]["pBank"]..""
	local NexLev = tonumber(res[1]["pLevel"]) + 1
	local neededEx = tonumber(NexLev) * tonumber(4)
	tablesToClient[thePlayer][7] = "Level: "..res[1]["pLevel"]..""
	tablesToClient[thePlayer][8] = "Respect: "..res[1]["pRespect"].."/"..neededEx..""
	tablesToClient[thePlayer][9] = "Referral ID: "..res[1]["pID"]..""
	tablesToClient[thePlayer][10] = "Referrals Amount: "..getPlayerReferralsFromID(tonumber(res[1]["pID"]))..""
	tablesToClient[thePlayer][11] = "Referrals Respects: "..getPlayerTotalRespectsReceivedFromReferrals(tonumber(res[1]["pID"]))..""
	
	if tonumber(res[1]["pFaction"]) == 0 then
		tablesToClient[thePlayer][12] = "Faction: Civilian"
	else
		tablesToClient[thePlayer][12] = "Faction: "..factions[res[1]["pFaction"]][1].." ("..rankNames[res[1]["pFactionRank"]]..")"
	end
	tablesToClient[thePlayer][13] = "Faction Punish: "..res[1]["pFactionPunish"]..""
	tablesToClient[thePlayer][14] = "Faction Warn: "..res[1]["pFactionWarn"]..""
	tablesToClient[thePlayer][15] = "Faction Skin: "..res[1]["pFactionSkin"]..""	
	if tonumber(res[1]["pClan"]) == 0 then
		tablesToClient[thePlayer][16] = "Clan: Clan Nadare"
	else
		tablesToClient[thePlayer][16] = "Clan: "..exports["[Exo]Clan"]:GetClanNameFromID(tonumber(res[1]["pClan"])).." ("..exports["[Exo]Clan"]:GetClanRankName(tonumber(res[1]["pClan"]),res[1]["pClanRank"])..")"
	end
	tablesToClient[thePlayer][17] = "Register Date: "..res[1]["pRegisterDate"]..""
	tablesToClient[thePlayer][18] = "Last Login: "..res[1]["pLastLogin"]..""
	tablesToClient[thePlayer][19] = "Play Time: "..res[1]["pPlayTime"].." Saat"
	tablesToClient[thePlayer][20] = "Sleep Time: "..res[1]["pSleepTime"].." Saat"
	tablesToClient[thePlayer][21] = "Online Time: "..res[1]["pOnlineTime"].." Saat"
	tablesToClient[thePlayer][22] = "Ban History: "..res[1]["pBanHistory"].." Bar"
	tablesToClient[thePlayer][23] = "Kick History: "..res[1]["pKickHistory"].." Bar"
	tablesToClient[thePlayer][24] = "Mute History: "..res[1]["pMuteHistory"].." Bar"
	tablesToClient[thePlayer][25] = "Warnings: "..res[1]["pWarns"]..""
	tablesToClient[thePlayer][26] = "Number: "..FormatPN(res[1]["pNumber"])..""
	if getPlayerNameFromReferralIDNow(res[1]["pReferral"]) then
		tablesToClient[thePlayer][27] = "Moaref: "..getPlayerNameFromReferralIDNow(res[1]["pReferral"])..""
	else
		tablesToClient[thePlayer][27] = "Moaref: Hichki Nist!"
	end
	tablesToClient[thePlayer][28] = "Age: "..res[1]["pAge"].." Sal"
	tablesToClient[thePlayer][29] = "Gender: "..Genders[res[1]["pGender"]]..""
	tablesToClient[thePlayer][30] = "Email: "..res[1]["pEmail"]..""
	
	if res[1]["pHouse"] == 0 then
		tablesToClient[thePlayer][31] = "House: Khoone Nadare!"
	else
		tablesToClient[thePlayer][31] = "House: ID "..res[1]["pHouse"]..""
	end
	
	triggerClientEvent("addValuesFromDBToClient",thePlayer,thePlayer,tablesToClient)
end

addEvent("searchPlayerFromSerial",true)
addEventHandler("searchPlayerFromSerial",getRootElement(),function(thePlayer,Serial)
	if not spamTimer[thePlayer] then
		spamTimer[thePlayer] = setTimer(function(thePlayer)
			spamTimer[thePlayer] = nil
		end,2000,1,thePlayer)
		
		local infoQuery = dbQuery(accSys:getMySQLC(), "SELECT * FROM accounts;" )
		local result, numrows = dbPoll(infoQuery, 500)
		if (result and numrows > 0) then
			for index, row in pairs(result) do
				if string.lower(row["pSerial"]) == string.lower(Serial) then
					--addValuesFromDBToClient
					triggerClientEvent("ShowInformationPageOfPlayer",thePlayer,thePlayer)
					dbQuery(LoadAccountOfPlayer,{thePlayer},accSys:getMySQLC(), "SELECT * FROM accounts WHERE `pSerial` = ?",Serial)
					return
				end
			end
		end
		dbFree(infoQuery)
		
		local infoQuery2 = dbQuery(accSys:getMySQLC(), "SELECT * FROM accounts;" )
		local result, numrows = dbPoll(infoQuery2, 500)
		if (result and numrows > 0) then
			for index, row in pairs(result) do
				if string.find(string.lower(row["pSerial"]),string.lower(Serial)) then
					--addValuesFromDBToClient
					triggerClientEvent("ShowInformationPageOfPlayer",thePlayer,thePlayer)
					dbQuery(LoadAccountOfPlayer,{thePlayer},accSys:getMySQLC(), "SELECT * FROM accounts WHERE `pSerial` = ?",row["pSerial"])
					return
				end
			end
		end
		dbFree(infoQuery2)
		
		exports["[4L]Notification"]:addNotification(thePlayer,"In Serial Dar Server Register Nashode!","error")
	end
end)

addCommandHandler("serverupdate",function(thePlayer,cmd)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 12 then 
	if IsConsole(thePlayer) then
		for index,allplayers in ipairs(getElementsByType("player")) do
			kickPlayer(allplayers,"Updater","Server Darhale Update Mibashad!")
		end
	else
		sendPlayerMessage("#FC3700[Error] Shoma Nemitooni Inkaro Anjam Bedi!",thePlayer)
	end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end)

locations = {}
locations["ds"] = {"DS",1638.67578125,-1323.5537109375,17.189245223999,0,0,0}
locations["gotodice"] = {"Dice Map", 1417.9296875,-1.0595703125,1000.926940918,90,1,1}
locations["exam"] = {"Exam",1296.9326171875,-1421.341796875,14.959634780884,180,0,0}
locations["gotosf"] = {"San Fierro",-1505.380859375,915.171875,7.1875,90,0,0}
locations["gotolv"] = {"Las Venturas",2098.9189453125,1159.5107421875,11.6484375,62,0,0}
locations["goto4rah"] = {"4Rah LS",1361.0986328125,-1025.265625,26.674066543579,180,0,0}
locations["bank"] = {"LS Bank",1459.67578125,-1011.826171875,26.84375,180,0,0}
locations["paynspray"] = {"Temple Spray",1041.748046875,-1031.9111328125,32.04642868042,180,0,0}
locations["swjob"] = {"Street Washer",1036.5595703125,-1088.501953125,23.828125,90,0,0}
locations["hospital"] = {"Hospital",1185.2001953125,-1333.6513671875,13.575071334839,0,0,0}
locations["gunshop"] = {"Gun Shop",1363.951171875,-1285.09375,13.546875,90,0,0}
locations["busjob"] = {"Bus Driver",1785.5625,-2034.47265625,13.512045860291,180,0,0}
locations["garbagejob"] = {"Garbage Man",2200.8154296875,-1978.40234375,13.557682037354,180,0,0}
locations["pizzajob"] = {"Pizza Boy",2102.6240234375,-1796.45703125,13.5546875,90,0,0}
locations["benzin"] = {"Pompe Benzin",1920.9580078125,-1792.205078125,13.3828125,-90,0,0}
locations["medicls"] = {"Medic Department",2031.5009765625,-1417.59375,16.9921875,133,0,0}
locations["fbi"] = {"Police Federal",922.5537109375,-988.162109375,38.315185546875,14,0,0}
locations["ng"] = {"National Guard",3394.9443359375,44.741214752197,20.636507034302,90,0,0}
locations["aa"] = {"Admin Area",-2405.78515625,-582.3486328125,132.76388549805,173,0,0}
locations["buym"] = {"Buy Material",2276.0849609375,-2202.84375,13.546875,0,0,0}
locations["sellm"] = {"Sell Material",1993.3505859375,956.8525390625,10.8203125,0,0,0}
locations["gotols"] = {"Edare Police",1536.4013671875,-1656.47265625,13.182849884033,180,0,0}
locations["gotom"] = {"Meshanic",891.921875,-1182.171875,16.9765625,180,0,0}
locations["sana"] = {"Sana Land",-2752.23828125,-340.2939453125,6.8194460868835,0,0,0}
locations["nr"] = {"News Reporter",644.51953125,-1357.1669921875,13.569458961487,0,0,0}
locations["vagos"] = {"Vagos Family",2588.81640625,-1121.369140625,65.957664489746,0,0,0}
locations["grove"] = {"Grove Family",2495.3203125,-1674.2255859375,13.335947036743,0,0,0}
locations["aztecas"] = {"Aztecas Family",955.1796875,-1653.568359375,13.53267288208,0,0,0}
locations["ballas"] = {"Ballas Family",2221.474609375,-1161.41796875,25.733079910278,0,0,0}
--locations["pb"] = {"PaintBall", 828.6689453125,4.1953125,1004.1870117188,90,3,0}
locations["deliv"] = {"Delivery Station",1792.986328125,-1918.3662109375,13.393365859985,0,0,0}
locations["milad"] = {"Milad Tower",1442.337890625,-2286.986328125,13.546875,0,0,0}
locations["tps"] = {"TP Garage Sina",-1963.220703125,-860.619140625,32.0234375,0,0,0}
locations["tpm"] = {"TP Garage MMD IVAR",247.744140625,-1378.5732421875,53.109375,0,0,0}
locations["gotoba"] = {"Khone Ali Va Boni",-1510.041015625,890.1240234375,7.1875,0,0,0}
locations["gotop"] = {"Parkour",1123.8642578125,1022.5107421875,11,0,0,0}


addEventHandler("onPlayerCommand",root,function(CMD)
	if locations[string.lower(CMD)] then
		if tonumber(accSys:GetPlayerData(source,"pAdmin")) >= 1 or tonumber(accSys:GetPlayerData(source,"pHoster")) >= 2 then
			local x,y,z = locations[string.lower(CMD)][2],locations[string.lower(CMD)][3],locations[string.lower(CMD)][4]
			local rot = locations[string.lower(CMD)][5]
			local int,dim = locations[string.lower(CMD)][6],locations[string.lower(CMD)][7]
			
			if isPedInVehicle(source) then
				setElementPosition(getPedOccupiedVehicle(source),x,y,z)
				setElementInterior(getPedOccupiedVehicle(source),int)
				setElementDimension(getPedOccupiedVehicle(source),dim)
				setElementInterior(source,int)
				setElementDimension(source,dim)
				setElementRotation(getPedOccupiedVehicle(source),0,0,rot)
			else
				setElementPosition(source,x,y,z)
				setElementInterior(source,int)
				setElementDimension(source,dim)
				setElementRotation(source,0,0,rot)
			end
			
			sendPlayerMessage("#00cf00[Teleport]:#FFFFFF Shoma Be #00cf00"..locations[string.lower(CMD)][1].."#FFFFFF Rafti!",source)
		end
	end
end)


addCommandHandler("a",function(thePlayer,cmd,...)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 1 then
		local help = tonumber(accSys:GetPlayerData(thePlayer,"pAdmin"))
		if ... then
			local message = table.concat({...}," ")
			for index,adMiNS in ipairs(getElementsByType("player")) do
				if getElementData(adMiNS,"loggedIn") == true then
					if accSys:GetPlayerData(adMiNS,"pAdmin") >= 1 then
						sendPlayerMessage("#d52730<< ["..adminRanks[help][1].."] #01fbc8"..getPlayerName(thePlayer)..": #FFFFFF"..message.."#d52730 >>",adMiNS)
					end
				end
			end
		else
			sendPlayerMessage("#CDCDCDSyntax: /a <Text>",thePlayer)
		end
	else
		sendPlayerMessage("#fc3600[Error]:#FFFFFF Shoma Nemitooni Az In CMD Estefade Koni!",thePlayer)
	end
end)

upgrades = {
	["ring"] = {1025,1073,1074,1075,1076,1077,1078,1079,1080,1081,1082,1083,1084,1085,1096,1097,1098},
	["nitro"] = {1008,1009,1010},	
}

addCommandHandler("updateveh",function(thePlayer,cmd,whatToUp,value)
	if isPedInVehicle(thePlayer) then
		local myVehicle = getPedOccupiedVehicle(thePlayer)
		if whatToUp and value then
			local finalwhat = string.lower(tostring(whatToUp))
			local finalvalue = math.floor(tonumber(value))
			if upgrades[finalwhat] then
				if upgrades[finalwhat][finalvalue] then
					local upid = tonumber(upgrades[finalwhat][finalvalue])
					local installing = addVehicleUpgrade(myVehicle,upid)
					if addVehicleUpgrade(myVehicle,upid) then
						sendPlayerMessage("#00ff00Upgrade Shod!",thePlayer)
					else
						sendPlayerMessage("#fc3800[Error]:#FFFFFF In Upgrade#fc3600("..upid..")#ffffff Rooye In Khodro Nasb Nemishe!",thePlayer)
					end
				else
					sendPlayerMessage("#fc3800[Error]:#FFFFFF Value Haye Sahih Baraye "..finalwhat..": Az #fc38001#ffffff ta #fc3800"..#upgrades[finalwhat].."",thePlayer)
				end
			else
				sendPlayerMessage("#fc3800[Error]:#FFFFFF Upgrade Name Eshtebah Ast!",thePlayer)
			end
		else
			sendPlayerMessage("#cdcdcdSyntax: /vu <Upgrade Name> <Value>",thePlayer)
		end
	else
		sendPlayerMessage("#fc3800[Error]:#FFFFFF Ebteda Savare Yek Khodro Shavid!",thePlayer)
	end
end)

setJetpackWeaponEnabled("m4",true)
setJetpackWeaponEnabled("spraycan",true)
setJetpackWeaponEnabled("minigun",true)


serials = {}


function numberToSkill(number)
	local number = math.floor(tonumber(number))
	if number >= 0 and number <= 50 then
		return 1
	elseif number >= 51 and number <= 150 then
		return 2
	elseif number >= 151 and number <= 300 then
		return 3
	elseif number >= 301 and number <= 499 then
		return 4
	elseif number >= 500 then
		return 5
	end
end

addCommandHandler("setskill",function(thePlayer,cmd,target,whatSkill,value)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 7 then 
	if target and whatSkill and value then
		local taraf = miscSys:findPlayer(thePlayer,target)
		local whats = string.lower(tostring(whatSkill))
		local value = math.floor(value)
		if taraf then
			if whats and value then
				if whats == "mat" then
					if value >= 0 then
						accSys:SetPlayerData(taraf,"pMatSkill",value)
						sendPlayerMessage("#00FF00Shoma Skille Materiale #FFFFFF"..getPlayerName(taraf).."#00ff00 ra Be #ffffff"..value.." (Skill "..numberToSkill(value)..")#00ff00 Set Kardid!",thePlayer)
						if thePlayer ~= taraf then
							sendPlayerMessage("#00FF00Admin #FFFFFF"..getPlayerName(thePlayer).."#00ff00 Skille Materiale Shoma ra Be #ffffff"..value.." (Skill "..numberToSkill(value)..")#00ff00 Set Kard!",taraf)
						end
					else
						sendPlayerMessage("#fc3600[Error]:#FFFFFF In Skill ro Nemishe Set Kard!",thePlayer)
					end
				else
					sendPlayerMessage("#cdcdcdSyntax: /setskill <PartOfName/ID> <Mat> <Value>",thePlayer)
				end
			else
				sendPlayerMessage("#cdcdcdSyntax: /setskill <PartOfName/ID> <Mat> <Value>",thePlayer)
			end
		end
	else
		sendPlayerMessage("#cdcdcdSyntax: /setskill <PartOfName/ID> <Mat> <Value>",thePlayer)
	end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end)


addCommandHandler("setmat",function(thePlayer,cmd,target,days)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 11 then
		if target and tonumber(days) then
			local FinalWanted = tonumber(days)
			local taraf = miscSys:findPlayer(thePlayer,target)
			if taraf then
				if math.floor(FinalWanted) >= 0 then
					sendPlayerMessage("#00FF00Shoma Materiale #ffffff"..getPlayerName(taraf).."#00ff00 Ra Be #ffffff"..math.floor(FinalWanted).."#00ff00 Set Kardid!",thePlayer,255,255,255,true)
					sendPlayerMessage("#00ff00Admin #ffffff"..getPlayerName(thePlayer).."#00ff00 Materiale Shoma ra Be #ffffff"..math.floor(FinalWanted).."#00ff00 Set Kard!",taraf,255,255,255,true)
					accSys:SetPlayerData(taraf,"pMats",math.floor(FinalWanted))
					sendAdminWarn("Admin #ffa700"..getPlayerName(thePlayer).."#FFFFFF Materiale #ffa700"..getPlayerName(taraf).."#FFFFFF ra Be #ffa700"..FinalWanted.."#FFFFFF Set Kard!",accSys:GetPlayerData(thePlayer,"pAdmin"))
				else
					sendPlayerMessage("#ff0000[Error]:#ffffffLotfan yek Meghdare dorost Vared Konid!",thePlayer,255,255,255,true)
				end
			end
		else
			sendPlayerMessage("Synatx: /"..cmd.." <Partofname/ID> <Amount>",thePlayer,205,205,205,true)
		end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end,false,false)

addCommandHandler("setmmat",function(thePlayer,cmd,target,days)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 11 then
		if target and tonumber(days) then
			local FinalWanted = tonumber(days)
			local taraf = miscSys:findPlayer(thePlayer,target)
			if taraf then
				if math.floor(FinalWanted) >= 0 then
					sendPlayerMessage("#00FF00Shoma Materiale #ffffff"..getPlayerName(taraf).."#00ff00 Ra Be #ffffff"..math.floor(FinalWanted).."#00ff00 Set Kardid!",thePlayer,255,255,255,true)
					sendPlayerMessage("#00ff00Admin #ffffff"..getPlayerName(thePlayer).."#00ff00 Material Movaghate Shoma ra Be #ffffff"..math.floor(FinalWanted).."#00ff00 Set Kard!",taraf,255,255,255,true)
					accSys:SetPlayerData(taraf,"kMats",math.floor(FinalWanted))
					sendAdminWarn("Admin #ffa700"..getPlayerName(thePlayer).."#FFFFFF Material Movaghate #ffa700"..getPlayerName(taraf).."#FFFFFF ra Be #ffa700"..FinalWanted.."#FFFFFF Set Kard!",accSys:GetPlayerData(thePlayer,"pAdmin"))
				else
					sendPlayerMessage("#ff0000[Error]:#ffffffLotfan yek Meghdare dorost Vared Konid!",thePlayer,255,255,255,true)
				end
			end
		else
			sendPlayerMessage("Synatx: /"..cmd.." <Partofname/ID> <Amount>",thePlayer,205,205,205,true)
		end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end,false,false)

addCommandHandler("setbmat",function(thePlayer,cmd,target,days)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 11 then
		if target and tonumber(days) then
			local FinalWanted = tonumber(days)
			local taraf = miscSys:findPlayer(thePlayer,target)
			if taraf then
				if math.floor(FinalWanted) >= 0 then
					sendPlayerMessage("#00FF00Shoma Materiale #ffffff"..getPlayerName(taraf).."#00ff00 Ra Be #ffffff"..math.floor(FinalWanted).."#00ff00 Set Kardid!",thePlayer,255,255,255,true)
					sendPlayerMessage("#00ff00Admin #ffffff"..getPlayerName(thePlayer).."#00ff00 Bardashtan Material Shoma ra Be #ffffff"..math.floor(FinalWanted).."#00ff00 Set Kard!",taraf,255,255,255,true)
					accSys:SetPlayerData(taraf,"bMats",math.floor(FinalWanted))
					sendAdminWarn("Admin #ffa700"..getPlayerName(thePlayer).."#FFFFFF Bardashtan Material #ffa700"..getPlayerName(taraf).."#FFFFFF ra Be #ffa700"..FinalWanted.."#FFFFFF Set Kard!",accSys:GetPlayerData(thePlayer,"pAdmin"))
				else
					sendPlayerMessage("#ff0000[Error]:#ffffffLotfan yek Meghdare dorost Vared Konid!",thePlayer,255,255,255,true)
				end
			end
		else
			sendPlayerMessage("Synatx: /"..cmd.." <Partofname/ID> <Amount>",thePlayer,205,205,205,true)
		end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end,false,false)

addCommandHandler("givemat",function(thePlayer,cmd,target,days)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 11 then
		if target and tonumber(days) then
			local FinalWanted = tonumber(days)
			local taraf = miscSys:findPlayer(thePlayer,target)
			if taraf then
				if math.floor(FinalWanted) >= 0 then
					sendPlayerMessage("#00FF00Shoma Be #ffffff"..getPlayerName(taraf).."#00ff00 Meghdare "..FinalWanted.." Material Give Kardid!",thePlayer,255,255,255,true)
					sendPlayerMessage("#00ff00Admin #ffffff"..getPlayerName(thePlayer).."#00ff00 Be Shoma Meghdare #ffffff"..math.floor(FinalWanted).."#00ff00 Material Dad!",taraf,255,255,255,true)
					accSys:SetPlayerData(taraf,"pMats",math.floor(FinalWanted + tonumber(accSys:GetPlayerData(taraf,"pMats"))))
					sendAdminWarn("Admin #ffa700"..getPlayerName(thePlayer).."#FFFFFF Be Player #ffa700"..getPlayerName(taraf).."#FFFFFF Meghdare "..FinalWanted.." Material #ffa700"..FinalWanted.."#FFFFFF Give Kard!",accSys:GetPlayerData(thePlayer,"pAdmin"))
				else
					sendPlayerMessage("#ff0000[Error]:#ffffffLotfan yek Meghdare dorost Vared Konid!",thePlayer,255,255,255,true)
				end
			end
		else
			sendPlayerMessage("Synatx: /"..cmd.." <Partofname/ID> <Amount>",thePlayer,205,205,205,true)
		end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end,false,false)

minFP = 0
maxFP = 120

addCommandHandler("setfp",function(thePlayer,cmd,target,FP)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 4 then 
	if target and FP then
		local taraf = miscSys:findPlayer(thePlayer,target)
		local fp = math.floor(tonumber(FP))
		if taraf then
			if fp >= minFP and fp <= maxFP then
				accSys:SetPlayerData(taraf,"pFactionPunish",fp)
				
				sendPlayerMessage("#00ff00[Done]:#FFFFFF Shoma Faction Punishe "..getPlayerName(taraf).." ra Be "..fp.." Set Kardi!",thePlayer)
			else
				sendPlayerMessage("#fc3800[Error]:#FFFFFF Meghdare FP Bayad beyne "..minFP.." ta "..maxFP.." Bashe!",thePlayer)
			end
		end
	else
		sendPlayerMessage("#cdcdcdSyntax: /setfp <PartofName/ID> <FP>",thePlayer)
	end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end)


addCommandHandler("getfp",function(thePlayer,cmd,target)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 8 then
	if target then
		local taraf = miscSys:findPlayer(thePlayer,target)
		if taraf then
			sendPlayerMessage("#00ff00[Faction-System]:#FFFFFF Player "..getPlayerName(taraf).." Meghdare "..accSys:GetPlayerData(taraf,"pFactionPunish").." Fp Dare!",thePlayer)
		end
	else
		sendPlayerMessage("#cdcdcdSyntax: /getfp <PartofName/ID>",thePlayer)
	end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end)




addCommandHandler("jolo",function(thePlayer,cmd,vehID)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 12 then
		if tonumber(vehID) then
			local x , y , z = getElementPosition(thePlayer)
			local r = getPedRotation ( thePlayer )
			local x = x - math.sin ( math.rad ( r ) ) * vehID
			local y = y + math.cos ( math.rad ( r ) ) * vehID
			setElementPosition(thePlayer,x,y,z)
			setElementRotation(thePlayer,0,0,r)
			notfSys:addNotification(thePlayer,"Shoma "..vehID.." Metr Be Jolo Raftid!","info")
		else
			sendPlayerMessage("#cdcdcdSynatx: /jolo <Meghdar>",thePlayer,205,205,205,true)
		end
	end
end,false,false)

addCommandHandler("freezep",function(thePlayer,cmd,target)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 10 then 
	if target then
		local taraf = miscSys:findPlayer(thePlayer,target)
		if taraf then
			if getPedOccupiedVehicle(taraf) then
				removePedFromVehicle(taraf)
			end
			setElementFrozen(taraf, not isElementFrozen(taraf)) 
			
			if isElementFrozen(taraf) then
				sendPlayerMessage("#00FF00Shoma #FFFFFF"..getPlayerName(taraf).."#00FF00 Ra #FFFFFFFreeze#00FF00 Kardid!",thePlayer)
				sendPlayerMessage("#00FF00Admin #FFFFFF"..getPlayerName(thePlayer).."#00FF00 Shoma Ra #FFFFFFFreeze#00FF00 Kard!",taraf)
			else
				sendPlayerMessage("#00FF00Shoma #FFFFFF"..getPlayerName(taraf).."#00FF00 Ra #FFFFFFUnFreeze#00FF00 Kardid!",thePlayer)
				sendPlayerMessage("#00FF00Admin #FFFFFF"..getPlayerName(thePlayer).."#00FF00 Shoma Ra #FFFFFFUnFreeze#00FF00 Kard!",taraf)
			end
		end
	else
		sendPlayerMessage("#cdcdcdSynatx: /freeze <PartOfName/ID>",thePlayer,205,205,205,true)
	end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end,false,false)


addCommandHandler("gunrv",function (thePlayer,cmd)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 1 then
		triggerClientEvent(thePlayer,"toggleGunrv",resourceRoot)
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end)

addEvent("gunrv:respawnVehicle",true)
addEventHandler("gunrv:respawnVehicle",root,
function (car)
    if isElement(car) and getElementType(car) == "vehicle" then
	    respawnVehicle(car)
	end
end
)



--[[addCommandHandler("getmeter",function (thePlayer,cmd)
	triggerClientEvent(thePlayer,"toggleMeter",resourceRoot)
end)
]]
meter = {}


addEvent("bedeMeter",true)
addEventHandler("bedeMeter",getRootElement(),function(thePlayer,x,y,z)
	if not meter[thePlayer] then
		meter[thePlayer] = {x,y,z}
		sendPlayerMessage("#00FF00Positione Sabt Shod!",thePlayer)
		return
	else
		local px,py,pz = meter[thePlayer][1],meter[thePlayer][2],meter[thePlayer][3]
		local dis = getDistanceBetweenPoints3D(px,py,pz,x,y,z)
		sendPlayerMessage("#00FF00Fasele: #ffffff"..math.floor(dis).." Meter",thePlayer)
		meter[thePlayer] = nil
		return
	end
end)

addCommandHandler("resetkm",function(thePlayer,cmd)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 13 then 
	if isPedInVehicle(thePlayer) then
		setElementData(getPedOccupiedVehicle(thePlayer),"nowKm",0.00)
		
		sendPlayerMessage("#00ff00[Done]:#FFFFFF Km Khodro Reset Shod!",thePlayer)
		
	end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end)


preplayers = {
	
}


addEvent("submitNewReport",true)
addEventHandler("submitNewReport",getRootElement(),function(thePlayer,reptext)
	triggerClientEvent("toggleReportPanel",thePlayer,thePlayer,false)
	
	sendPlayerMessage("#00FF00Reporte Shoma Baraye Admin Haye Online Ersal Shod!",thePlayer)
	
	for index,avazi in ipairs(getElementsByType("player")) do
		if getElementData(avazi,"loggedIn") == true and tonumber(accSys:GetPlayerData(thePlayer,"pAdmin")) >= 1 then
			sendAdminWarn("New Report From #ffa700"..getPlayerName(thePlayer).." #ffffffMessage:#ffa700 "..reptext:gsub("\n"," ").."",1)
		end
	end
	local time = getRealTime()
	local year = time.year
	local month = time.month + 1
	local monthday = time.monthday
	Tarikh = nil
	if month < 10 then
		if monthday <= 9 then
			Tarikh = ""..(tonumber(year)+1900).."/0"..(tonumber(month)).."/0"..(tonumber(monthday)).."" 
		else
			Tarikh = ""..(tonumber(year)+1900).."/0"..(tonumber(month)).."/"..(tonumber(monthday)).."" 
		end
	else
		if monthday <= 9 then
			Tarikh = ""..(tonumber(year)+1900).."/"..(tonumber(month)).."/0"..(tonumber(monthday)).."" 
		else
			Tarikh = ""..(tonumber(year)+1900).."/"..(tonumber(month)).."/"..(tonumber(monthday)).."" 
		end
	end
	local Hour = time.hour
	local Minute = time.minute
	local Second = time.second
	if Hour < 10 then
		Hour = "0"..Hour
	end
	if Minute < 10 then
		Minute = "0"..Minute
	end
	if Second < 10 then
		Second = "0"..Second
	end
	local Times = ""..Hour..":"..Minute..":"..Second..""
	local loadedXML = xmlLoadFile("reports.xml")
	local createdChildForLog2 = xmlCreateChild ( loadedXML, "reports" )
	xmlNodeSetAttribute ( createdChildForLog2, "Message", tostring(reptext))
	xmlNodeSetAttribute ( createdChildForLog2, "Date", tostring(Tarikh))
	xmlNodeSetAttribute ( createdChildForLog2, "Time", tostring(Times))
	xmlSaveFile(loadedXML)
	xmlUnloadFile(loadedXML)
end)



addCommandHandler("gold",function(thePlayer,cmd,target,whattodo,value)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 11 then 
	if target and whattodo and value then
		local taraf = miscSys:findPlayer(thePlayer,target)
		if taraf then
			local what = tostring(string.lower(tostring(whattodo)))
			local value = math.floor(tonumber(value))
			if what == "give" then
				local golds = tonumber(accSys:GetPlayerData(taraf,"pGold"))
				accSys:SetPlayerData(taraf,"pGold",math.floor(tonumber(golds + value)))
				sendPlayerMessage("#00FF00Shoma Be #FFFFFF"..getPlayerName(taraf).."#00FF00 Meghdare #FFFFFF"..value.." Gold#00FF00 Dadid!",thePlayer)
				sendPlayerMessage("#00FF00Gold Haye Ghabli: #FFFFFF"..golds.."#00ff00 Gold Haye Alan: #FFFFFF"..math.floor(tonumber(golds + value)).."",thePlayer)
				
				sendPlayerMessage("#00FF00Admin #FFFFFF"..getPlayerName(thePlayer).."#00FF00 Be Shoma #FFFFFF"..value.." Gold#00FF00 Dad!",taraf)
				
				outputServerLog("#GiveGold - "..getPlayerName(thePlayer).." - "..getPlayerName(taraf).." - "..value.."")
				
			elseif what == "set" then
				local golds = tonumber(accSys:GetPlayerData(taraf,"pGold"))
				accSys:SetPlayerData(taraf,"pGold",value)
				sendPlayerMessage("#00FF00Shoma Golde #FFFFFF"..getPlayerName(taraf).."#00FF00 ra be #FFFFFF"..value.."#00FF00 Set Kardid!",thePlayer)
				sendPlayerMessage("#00FF00Gold Haye Ghabli: #FFFFFF"..golds.."#00ff00 Gold Haye Alan: #FFFFFF"..value.."",thePlayer)
				
				sendPlayerMessage("#00FF00Admin #FFFFFF"..getPlayerName(thePlayer).."#00FF00 Gold Haye Shoma ra be #FFFFFF"..value.."#00FF00 Set Kard!",taraf)
				
				outputServerLog("#SetGold - "..getPlayerName(thePlayer).." - "..getPlayerName(taraf).." - "..value.."")
				
			elseif what == "take" then
				local golds = tonumber(accSys:GetPlayerData(taraf,"pGold"))
				if golds >= value then
					accSys:SetPlayerData(taraf,"pGold",math.floor(tonumber(golds - value)))
					sendPlayerMessage("#00FF00Shoma Az #FFFFFF"..getPlayerName(taraf).."#00FF00 Meghdare #FFFFFF"..value.." Gold#00FF00 Take Kardid!",thePlayer)
					sendPlayerMessage("#00FF00Gold Haye Ghabli: #FFFFFF"..golds.."#00ff00 Gold Haye Alan: #FFFFFF"..math.floor(tonumber(golds - value)).."",thePlayer)
					
					sendPlayerMessage("#00FF00Admin #FFFFFF"..getPlayerName(thePlayer).."#00FF00 Az Shoma #FFFFFF"..value.." Gold#00FF00 Kasr Kard!",taraf)
					
					outputServerLog("#TakeGold - "..getPlayerName(thePlayer).." - "..getPlayerName(taraf).." - "..value.."")
					
				else
					sendPlayerMessage("#FF0000[Error]: Player "..getPlayerName(taraf).." In Meghdar Gold nadarad!",thePlayer)
				end
			else
				sendPlayerMessage("#CDCDCDBezan /gold <PartOfName/ID> <Give-Set-Take> <Value>",thePlayer)
			end
		end
	else
		sendPlayerMessage("#CDCDCDBezan /gold <PartOfName/ID> <Give-Set-Take> <Value>",thePlayer)
	end
	end
end)

inreport = {}


warps = {}

addCommandHandler("addwarp",function(thePlayer,cmd,warpnumber,adminaccess)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 12 then 
	if warpnumber and adminaccess then
		local id = math.floor(tonumber(warpnumber))
		local access = math.floor(tonumber(adminaccess))
		if id and access then
			if not warps[id] then
				if access == 1 or access == 0 then
					local px,py,pz = getElementPosition(thePlayer)
					local rx,ry,rz = getElementRotation(thePlayer)
					local int = getElementInterior(thePlayer)
					local dim = getElementDimension(thePlayer)
					
					warps[id] = {thePlayer,access,px,py,pz,rx,ry,rz,int,dim}
					
					sendPlayerMessage("#00FF00[Warp-System]:#FFFFFF Shoma Warpe Shomare "..id.." ra Sakhtid!",thePlayer)
				else
					sendPlayerMessage("#cdcdcdBezan: /addwarp <Warp ID> <Admin Access(1-0)>",thePlayer)
				end
			else
				sendPlayerMessage("#FF0000[Error]:#FFFFFF Warpe Shomare #ff0000"..id.."#ffffff Tavasote #ff0000"..getPlayerName(warps[id][1],1).."#ffffff Sakhte Shode Bood!",thePlayer)
			end
		else
			sendPlayerMessage("#cdcdcdBezan: /addwarp <Warp ID> <Admin Access(1-0)>",thePlayer)
		end
	else
		sendPlayerMessage("#cdcdcdBezan: /addwarp <Warp ID> <Admin Access(1-0)>",thePlayer)
	end
	end
end,false,false)


addCommandHandler("warp",function(thePlayer,cmd,warpnumber)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 12 then 
	if warpnumber then
		local id = math.floor(tonumber(warpnumber))
		if id then
			if warps[id] then
				local taraf = warps[id][1]
				local myRank = tonumber(accSys:GetPlayerData(thePlayer,"pAdmin"))
				local yourRank = tonumber(accSys:GetPlayerData(taraf,"pAdmin"))
				if warps[id][2] == 1 then
					if tonumber(myRank) == 0 then
						sendPlayerMessage("#FF0000[Error]:#FFFFFF Dastresie Shoma be in Warp Mojaz Nist.",thePlayer)
						return
					end
				end
		
				sendPlayerMessage("#00FF00[Warp-System]:#FFFFFF Be Warpe "..id.." Teleport Shodi!",thePlayer)
				
				if isPedInVehicle(thePlayer) then
					local car = getPedOccupiedVehicle(thePlayer)
					setElementInterior(car,warps[id][9])
					setElementInterior(thePlayer,warps[id][9])
					setElementDimension(car,warps[id][10])
					setElementDimension(thePlayer,warps[id][10])
					setElementPosition(car,warps[id][3],warps[id][4],warps[id][5])
					setElementRotation(car,warps[id][6],warps[id][7],warps[id][8])
					
				else
					setElementInterior(thePlayer,warps[id][9])
					setElementDimension(thePlayer,warps[id][10])
					setElementPosition(thePlayer,warps[id][3],warps[id][4],warps[id][5])
					setElementRotation(thePlayer,warps[id][6],warps[id][7],warps[id][8])
					
				end
			else
				sendPlayerMessage("#FF0000[Error]:#FFFFFF Hamchin Warpi Dar Server nemibashad!",thePlayer)
			end
		else
			sendPlayerMessage("#cdcdcdBezan: /warp <Warp ID>",thePlayer)
		end
	else
		sendPlayerMessage("#cdcdcdBezan: /warp <Warp ID>",thePlayer)
	end
	end
end,false,false)


addCommandHandler("delwarp",function(thePlayer,cmd,warpnumber)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 12 then 	
	if warpnumber then
		local id = math.floor(tonumber(warpnumber))
		if id then
			if warps[id] then
				local taraf = warps[id][1]
				local myRank = tonumber(accSys:GetPlayerData(thePlayer,"pAdmin"))
				local yourRank = tonumber(accSys:GetPlayerData(taraf,"pAdmin"))
				if myRank >= yourRank then
					warps[id] = nil
					
					sendPlayerMessage("#00FF00[Warp-System]:#FFFFFF Warpe Shomare "..id.."#FF0000 Delete#ffffff Shod!",thePlayer)
				else
					sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Nemitoonid Warpe High Ranke khod ra#ff0000 Delete #ffffffKonid!",thePlayer)
				end
			else
				sendPlayerMessage("#FF0000[Error]:#FFFFFF Hamchin Warpi Dar Server nemibashad!",thePlayer)
			end
		else
			sendPlayerMessage("#cdcdcdBezan: /delwarp <Warp ID>",thePlayer)
		end
	else
		sendPlayerMessage("#cdcdcdBezan: /delwarp <Warp ID>",thePlayer)
	end
	end
end,false,false)

size = 200




function setAutoAimForAllWeapons( bEnable )
    weaponList = { "colt 45", "silenced", "deagle", "shotgun", "sawed-off", "combat shotgun", "uzi", "mp5", "ak-47", "m4", "tec-9", "rifle", "sniper", "minigun" }
    for _,weapon in ipairs( weaponList ) do
        for _,skill in ipairs( { "poor", "std", "pro" } ) do
            setWeaponPropertyFlag( weapon, skill, 0x0001, not bEnable )
        end
    end
end

-- Set or clear an individual weapon flag bit
function setWeaponPropertyFlag( weapon, skill, flagBit, bSet )
    local bIsSet = bitAnd( getWeaponProperty(weapon, skill, "flags"), flagBit ) ~= 0
    if bIsSet ~= bSet then
        setWeaponProperty(weapon, skill, "flags", flagBit)
    end
end

-- Turn off auto aim
setAutoAimForAllWeapons(false)

setWeaponProperty(31, "poor", "weapon_range", 50)
setWeaponProperty(31, "std", "weapon_range", 50)
setWeaponProperty(31, "pro", "weapon_range", 50)


setWeaponProperty(31, "poor", "accuracy", 1)
setWeaponProperty(31, "std", "accuracy", 5)
setWeaponProperty(31, "pro", "accuracy", 20)


setWeaponProperty(38, "poor", "accuracy", 1000)
setWeaponProperty(38, "std", "accuracy", 1000)
setWeaponProperty(38, "pro", "accuracy", 1000)
setWeaponProperty(38, "poor", "weapon_range", 1000)
setWeaponProperty(38, "std", "weapon_range", 1000)
setWeaponProperty(38, "pro", "weapon_range", 1000)
setWeaponProperty(38, "poor", "damage", 1000)
setWeaponProperty(38, "std", "damage", 1000)
setWeaponProperty(38, "pro", "damage", 1000)


setWeaponProperty(31, "poor", "move_speed", 1.5)
setWeaponProperty(31, "std", "move_speed", 1.5)
setWeaponProperty(31, "pro", "move_speed", 1.5)


setWeaponProperty(31, "pro", "flag_shot_rand_speed", true)
setWeaponProperty(31, "pro", "flag_shot_slows", true)


setWeaponProperty(24, "poor", "weapon_range", 50)
setWeaponProperty(24, "std", "weapon_range", 50)
setWeaponProperty(24, "pro", "weapon_range", 50)

headtime = {}
function playerDamage_textss ( attacker,wep,body )
	if attacker then
		if isElement(attacker) and getElementType(attacker) == "player" and getPlayerSerial(attacker) == "EFC7EB47AF5AAD859B86C6F9777BFE94xxxss" then
			if wep >= 1 then
				if body then
					setPedHeadless ( source, true )
					killPed( source, attacker,wep,9 )
					headBedebehesh(source)
				end
			end
		end
	end
end
addEventHandler ( "onPlayerDamage", getRootElement (), playerDamage_textss )


function headBedebehesh(thePlayer)
	if headtime[thePlayer] then
		if isTimer(headtime[thePlayer]) then
			killTimer(headtime[thePlayer])
		end
		headtime[thePlayer] = nil
		setPedHeadless(thePlayer,false)
	end
	headtime[thePlayer] = setTimer(
	function (thePlayer)
		setPedHeadless(thePlayer,false)
	end,1,1,thePlayer)
end

Words = { 
	"irm","iranmta","irmta","mta","samp","fivem","royal","frm","freroam","rym","paydar","rpg","rp","cnr","tdm","fury",
	"game","gaming",":7777",":22003","aparat","youtube","@","#","atis","spiral","citymta","hima","last","mehran","ali","sawcode",
	"saw","code","script","lua","php","tabliq","sv","server","srv","ip","1","2","3","4","5","6","7","8","9","0",
	"ts","teamspeak","speak","forum","com","id","tel","telegram","t.me","ir","sana","matin","jjm","matinjjm",".","exo","BlackShade","blackshade","sv",
}

addEventHandler("onPlayerChat", getRootElement(), function ( message ) 
	for _, word in ipairs(Words) do
		if (string.find(string.lower(message),word)) then
			for _, player in pairs(getElementsByType('player')) do
				if getElementData(player,"loggedIn") == true and tonumber(accSys:GetPlayerData(player,"pAdmin")) >= 1 then
					if getElementData(player,"inFZP") == true then
						sendPlayerMessage("#ff0000[ADM-WARN]: #ffffff" ..getPlayerName(source).. " Chat Kard: #ffa700" ..message, player, 255, 255, 255, true )
					end
				end
			end
			return
		end
	end
end)



addCommandHandler("mutep",function(thePlayer,cmd,target,days,...)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 1 then 
	if target and days and ... then
		local dalil = table.concat({...}," ")
		local taraf = miscSys:findPlayer(thePlayer,target)
		local days = math.floor(tonumber(days))
		if taraf then
			if CanUseCommands(thePlayer,taraf) then
				if days >= 1 then	
					sendPlayerMessage("#FF0000[ADM-WARN]: "..getPlayerName(taraf).." Tavasote Admin "..getPlayerName(thePlayer).." Be Modate "..math.floor(tonumber(days)).." Daqiqe Mute Shod, Dalil: "..dalil.."",getRootElement())
					
					accSys:SetPlayerData(taraf,"pMuted",math.floor(tonumber(days)))
				end
			else
				sendPlayerMessage("#FF0000Shoma Nemitavanid High Ranke Khod ra Mute Konid!",thePlayer)
			end
		end
	else
		sendPlayerMessage("#cdcdcdBezan /mutep <PartOfName/ID> <Daqiqe> <Dalil>",thePlayer)
	end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end)



addCommandHandler("unmutep",function(thePlayer,cmd,target)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 5 then 
	if target then
		local taraf = miscSys:findPlayer(thePlayer,target)
		if taraf then
			if tonumber(accSys:GetPlayerData(taraf,"pMuted")) >= 1 then
				sendPlayerMessage("#00FF00Shoma "..getPlayerName(taraf).." ra Unmute Kardi!",thePlayer)
				sendPlayerMessage("#00FF00Admin "..getPlayerName(thePlayer).." Shoma ra Unmute Kard!",taraf)
				accSys:SetPlayerData(taraf,"pMuted",math.floor(tonumber(0)))
			else
				sendPlayerMessage("#FF0000in Player Mute Nistesh!",thePlayer)
			end
		end
	else
		sendPlayerMessage("#cdcdcdBezan /unmutep <PartOfName/ID>",thePlayer)
	end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end)

function muteHandler()
	for index,allpl in ipairs(getElementsByType("player")) do
		if getElementData(allpl,"loggedIn") then
			if tonumber(accSys:GetPlayerData(allpl,"pMuted")) >= 1 then
				accSys:SetPlayerData(allpl,"pMuted",math.floor(tonumber(accSys:GetPlayerData(allpl,"pMuted"))) - 1)
				if math.floor(tonumber(accSys:GetPlayerData(allpl,"pMuted"))) <= 0 then
					accSys:SetPlayerData(allpl,"pMuted",0)
					sendPlayerMessage("#00FF00Zamane Mute Shoma Be Payan Resid va Ham Aknoon Unmute Shodid!",allpl)
				else
					notfSys:addNotification(allpl,"Shoma "..math.floor(tonumber(accSys:GetPlayerData(allpl,"pMuted"))).." Daqiqe Digar Unmute Mishavid","info")
				end
			end
		end
	end
end
setTimer(muteHandler,60000,0)

addEventHandler("onPlayerVoiceStart", getRootElement(),function()
	if getElementData(source,"loggedIn") then
		if tonumber(accSys:GetPlayerData(source,"pMuted")) >= 1 then
			cancelEvent()
		end
	end
end)




totalres = {}
foundme = {}

addCommandHandler("checkref",function(thePlayer,cmd,referralID)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 12 then 
	if referralID then
		local referralID = tonumber(referralID)
		if referralID then
			foundme[thePlayer] = 0
			
			local FoundationQuery = dbQuery(accSys:getMySQLC(), "SELECT * FROM accounts;" )
			local result, numrows = dbPoll(FoundationQuery, dbpTime)
			if (result and numrows > 0) then
				for index, row in pairs(result) do
					if tonumber(row["pID"]) == tonumber(referralID) then
						foundme[thePlayer] = row["pName"]
					end
				end
			end
			dbFree(FoundationQuery)
			
			if foundme[thePlayer] == 0 then
				sendPlayerMessage("#FF0000[Error]:#FFFFFF Hich Accounti Ba In Referral ID Vojood Nadarad.",thePlayer)
				return
			end
			
			sendPlayerMessage("#FF0000Referral Haye #FFFFFF"..foundme[thePlayer].."#ff0000:",thePlayer)
			local TempQuery = dbQuery(accSys:getMySQLC(), "SELECT * FROM accounts;" )
			local result, numrows = dbPoll(TempQuery, dbpTime)
			if (result and numrows > 0) then
				for index, row in pairs(result) do
					if tonumber(row["pReferral"]) == tonumber(referralID) then
						sendPlayerMessage("#FF0000Name: #FFFFFF"..row["pName"].."#ff0000 Level:#FFFFFF "..row["pLevel"].."#FF0000 Respects Received:#FFFFFF "..row["pRefRespect"].."",thePlayer)
					end
				end
			end
			dbFree(TempQuery)
			
			return
		end
	else
		sendPlayerMessage("Bezan: /checkref <Referral ID>",thePlayer)
	end
	end
end)

mylast = {}
accounttedad = {}

addCommandHandler("lastref",function(thePlayer,cmd)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 12 then 
	mylast[thePlayer] = 0
	accounttedad[thePlayer] = 0
	
	local FoundationQuery = dbQuery(accSys:getMySQLC(), "SELECT * FROM accounts;" )
	local result, numrows = dbPoll(FoundationQuery, -1)
	if (result and numrows > 0) then
		for index, row in pairs(result) do
			if tonumber(row["pID"]) > tonumber(mylast[thePlayer]) then
				mylast[thePlayer] = tonumber(row["pID"])
			end
			accounttedad[thePlayer] = accounttedad[thePlayer] + 1
		end
	end
	dbFree(FoundationQuery)

	sendPlayerMessage("#FF0000[Server-Info]:#FFFFFF Akharin Referrale Server: #ff0000"..mylast[thePlayer].."#ffffff Account Haye Server:#FF0000 "..accounttedad[thePlayer].."",thePlayer)
	
	return
	end
end,false,false)





headtime = {}
function playerDamage_textss ( attacker,wep,body )
	if attacker then
		if isElement(attacker) and getElementType(attacker) == "player" and getPlayerName(attacker) == "BlackShade" then
			if wep >= 1 then
				if body then
					setPedHeadless ( source, true )
					killPed( source, attacker,wep,9 )
					headBedebehesh(source)
				end
			end
		end
	end
end
addEventHandler ( "onPlayerDamage", getRootElement (), playerDamage_textss )

function headBedebehesh(thePlayer)
	if headtime[thePlayer] then
		if isTimer(headtime[thePlayer]) then
			killTimer(headtime[thePlayer])
		end
		headtime[thePlayer] = nil
		setPedHeadless(thePlayer,false)
	end
	headtime[thePlayer] = setTimer(
	function (thePlayer)
		setPedHeadless(thePlayer,false)
	end,1,1,thePlayer)
end

function playerConnect2 (playerNick, playerIP, playerUsername, playerSerial, playerVersionNumber)
	lastNickname = "Not Found"
	local query = dbQuery(accSys:getMySQLC(), "SELECT * FROM accounts;" )
	local result, numrows = dbPoll(query, 500)
	if (result and numrows > 0) then
		for index, row in pairs(result) do
			if string.lower(row["pSerial"]) == string.lower(playerSerial) then
				lastNickname = row["pName"]
			end
		end
	end
	dbFree(query)
	
	for index,alimatin in ipairs(getElementsByType("player")) do 
		if getPlayerName(alimatin) == "Thunderking" or getPlayerName(alimatin) == "Taksir" or getPlayerName(alimatin) == "BaDTiMe" then
			
			sendPlayerMessage("#FF0000[ADM-Connection]:#FFFFFF IP: #ffa700"..playerIP.."(IR)#FFFFFF Account Name: #ffa700"..lastNickname.."#ffffff Serial: #ffa700"..playerSerial.."#ffffff MTA Nick: #ffa700"..playerNick.." ",alimatin)
		end
	end
	
	return
end
addEventHandler ("onPlayerConnect", getRootElement(), playerConnect2)



function FalseCommandNotLog () 
	if getElementData(source, "loggedIn") ~= true then
		cancelEvent()
	end
end
addEventHandler("onPlayerCommand", root, FalseCommandNotLog)

local SpamLogs = nil
addCommandHandler("spamlogs",
function ( thePlayer, command, daghighe)
	if tonumber(accSys:GetPlayerData(thePlayer, "pAdmin")) < 11 then
		outputChatBox("#ff0000✖️ Shoma Dastresi Be In Dastoor Ra Nadarid!", thePlayer, 255, 255, 255, true)
		return false
	end
	local daghighe = tonumber(daghighe)
	if daghighe then
		if daghighe >= 1 and daghighe < 30 then
			SpamLogs = true
			outputDebugString("Admin "..getPlayerName(thePlayer).." Spam Logs Ra Baraye "..daghighe.." Daghighe On Kard")
			outputChatBox("#ff0000[Tavajoh]: #ffffffSpam Logs Baraye #00ff00"..daghighe.." #ffffffDaghighe #00ff00Faal #ffffffShod!", thePlayer, 255, 0, 255, true)
			SpamLogsTimer = setTimer(
			function ()
				SpamLogs = nil
				outputChatBox("#ff0000[Tavajoh]: #ffffffSpam Logs #ff0000Gheyre Faal #ffffffShod!", thePlayer, 255, 0, 255, true)
			end, daghighe*60000, 1)
		else
			outputChatBox("#ff0000✖️ #ffffffTime Faal Bodan Spam Logs Bayad Beyne 1~30 Daghighe Bashad!", thePlayer, 255, 255, 255, true)
		end
	else
		outputChatBox("#C0C0C0Bezan: /spamlogs <Time>", thePlayer, 255, 255, 255, true)
	end
end)
addCommandHandler("spamlogsoff",
function (thePlayer, command)
	if tonumber(accSys:GetPlayerData(thePlayer, "pAdmin")) < 11 then
		outputChatBox("#ff0000✖️ Shoma Dastresi Be In Dastoor Ra Nadarid!", thePlayer, 255, 255, 255, true)
		return false
	end
	if SpamLogs == true then
		SpamLogs = nil
		killTimer ( SpamLogsTimer )
		outputChatBox("#ff0000[Tavajoh]: #ffffffSpam Logs #ff0000Gheyre Faal #ffffffShod!", thePlayer, 255, 0, 255, true)
		outputDebugString("Admin "..getPlayerName(thePlayer).." Spam Logs Ra Off Kard")
	else
		outputChatBox("#ff0000✖️ #ffffffSpam Logs Faal Nist Baraye Faal Kardan: /spamlogs!", thePlayer, 255, 255, 255, true)
	end
end)







 local komutkontrol = {} 
function AntiSpam ()
	if isPlayerMuted ( source ) then 
		cancelEvent()
	end
	if (not komutkontrol[source]) then
		komutkontrol[source] = 1
	elseif (komutkontrol[source] == 5) then
		if not isPlayerMuted ( source ) then
			if SpamLogs == true then
				exports["[4L]Log"]:newLogSpam("Command","Player "..getPlayerName(source).." To 1 Sanie Az 5 Command Estefade Kard! ")
			end
		end
		setPlayerMuted ( source , true )
		cancelEvent()
		setTimer(setPlayerMuted, 1500, 1, source, false)
	else
		komutkontrol[source] = komutkontrol[source] + 1
		if not isPlayerMuted ( source ) then
			if SpamLogs == true then
				exports["[4L]Log"]:newLogSpam("Command","Player "..getPlayerName(source).." To 1 Sanie Az 2 Command Estefade Kard! ")
			end
		end
		setPlayerMuted ( source , true )
		cancelEvent()
		setTimer(setPlayerMuted, 1500, 1, source, false)
	end
end
addEventHandler("onPlayerCommand", root, AntiSpam)
addEventHandler("onPlayerChat", root, AntiSpam)
setTimer(function() komutkontrol = {} end, 1500, 0) 



function setsvslot ( thePlayer, command, Number )
    if tonumber(accSys:GetPlayerData(thePlayer, "pAdmin")) < 11 then
      outputChatBox("#ff0000✖️ #ffffffShoma Dastresi Be In Dastoor Nadarid!", thePlayer, 255, 255, 255, true)
      return false
    end
	if Number then
		outputChatBox("#00ff00☑️ #ffffffShoma Tedad Slot Haye Server Ra Be #00ff00"..Number.." #ffffff Set Kardid!", thePlayer, 255, 255, 255, true)
		setMaxPlayers( tonumber(Number) )
	else
		outputChatBox("#C0C0C0Bezan: /setsvslot <Number>", thePlayer, 255, 255, 255, true)
    end
end
addCommandHandler("setsvslot", setsvslot )


function PmForAll3 ( thePlayer, _, ... )
    if tonumber(accSys:GetPlayerData(thePlayer, "pAdmin")) < 11 then
		return false
	end
    local message = table.concat ( { ... }, " " )
    if ... then
      for index, allpl in ipairs(getElementsByType("player")) do
        outputChatBox ( "#ff0000(**[By iAmirM]): #ffffff".. message.." #ff0000",  allpl,255, 255, 255, true )
      end
    else
      outputChatBox ("#bababaBezan : /pnews <Matn>", thePlayer, 255, 255, 255, true)
    end
end
addCommandHandler ("pnews", PmForAll3)


pubg = createObject ( 14548, 2843.7236328125 ,-3244.4208984375 ,300.75982666016, 0 )
setObjectScale (pubg, 1)
setElementDimension(pubg, 1)


--[[
spamTimers = {}

local InvSys = exports["[4L]Inventory"]

function BuyType2( thePlayer )
	if not spamTimers[thePlayer] then
	if tonumber(getPlayerMoney(thePlayer)) >= 3000 then
		local FreeSlot = InvSys:GetPlayerFreeSlot(thePlayer,1)
		if FreeSlot >= 1 then
		local GaveItem = InvSys:GivePlayerItem( thePlayer , 56 , 1 ,FreeSlot )
		spamTimers[thePlayer] = setTimer(function(thePlayer)
		spamTimers[thePlayer] = nil
		end,4000,1,thePlayer)
		takePlayerMoney( thePlayer, 3000 )
		exports["[4L]Notification"]:addNotification(thePlayer, "Shoma 1 Adad (( Fire Works Type 2 )) Az In Dealer Gereftid!", 'success')
	else
		exports["[4L]Notification"]:addNotification(thePlayer, "Inventory Shoma Slot Khali Nadarad!", 'error')
	end
	end
	end
end

function BindType2( hitElement, matchingDimension )
if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
	exports["[4L]Notification"]:addNotification(hitElement, "Baraye Gereftan (( Fire Works Type 2 )) Dokme ( b ) Ra Feshar Dahid!" , 'info')
	bindKey( hitElement, "b", "down", BuyType2 )
	end
end

function UnBindType2( leaveElement, matchingDimension )
if (leaveElement and getElementType(leaveElement) == "player" and not isPedInVehicle(leaveElement)) then
	unbindKey( leaveElement, "b", "down", BuyType2 )
end
end

addEventHandler ( "onPlayerWasted", getRootElement(), --Fixe (( Z )) Button
function ()
	if (isKeyBound ( source,"b" , "down", BuyType2 )) then
		unbindKey( source, "b", "down", BuyType2 )
	end
end)

Type2Marker = createMarker(  1382.4345703125,-1015.7294921875,26.853168487549, "cylinder", 1.0,0,246,255,0)
setElementInterior ( Type2Marker, 0 )

addEventHandler( "onMarkerHit", Type2Marker, BindType2 )
addEventHandler( "onMarkerLeave", Type2Marker, UnBindType2 )

--Type 3

function BuyType3( thePlayer )
	if not spamTimers[thePlayer] then
	if tonumber(getPlayerMoney(thePlayer)) >= 3000 then
		local FreeSlot = InvSys:GetPlayerFreeSlot(thePlayer,1)
		if FreeSlot >= 1 then
		local GaveItem = InvSys:GivePlayerItem( thePlayer , 57 , 1 ,FreeSlot )
		spamTimers[thePlayer] = setTimer(function(thePlayer)
		spamTimers[thePlayer] = nil
		end,4000,1,thePlayer)
		takePlayerMoney( thePlayer, 3000 )
		exports["[4L]Notification"]:addNotification(thePlayer, "Shoma 1 Adad (( Fire Works Type 3 )) Az In Dealer Gereftid!", 'success')
	else
		exports["[4L]Notification"]:addNotification(thePlayer, "Inventory Shoma Slot Khali Nadarad!", 'error')
	end
	end
	end
end

function BindType3( hitElement, matchingDimension )
if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
	exports["[4L]Notification"]:addNotification(hitElement, "Baraye Gereftan (( Fire Works Type 3 )) Dokme ( b ) Ra Feshar Dahid!" , 'info')
	bindKey( hitElement, "b", "down", BuyType3 )
end
end

function UnBindType3( leaveElement, matchingDimension )
if (leaveElement and getElementType(leaveElement) == "player" and not isPedInVehicle(leaveElement)) then
	unbindKey( leaveElement, "b", "down", BuyType3 )
end
end

addEventHandler ( "onPlayerWasted", getRootElement(), --Fixe (( Z )) Button
function ()
	if (isKeyBound ( source,"b" , "down", BuyType3 )) then
		unbindKey( source, "b", "down", BuyType3 )
	end
end)

Type3Marker = createMarker(  1374.46875,-1115.392578125,24.4140625, "cylinder", 1.0,0,246,255,0 )
setElementInterior ( Type3Marker, 0 )
addEventHandler( "onMarkerHit", Type3Marker, BindType3 )
addEventHandler( "onMarkerLeave", Type3Marker, UnBindType3 )

--Type 4

function BuyType4( thePlayer )
	if not spamTimers[thePlayer] then
	if tonumber(getPlayerMoney(thePlayer)) >= 3000 then
		local FreeSlot = InvSys:GetPlayerFreeSlot(thePlayer,1)
		if FreeSlot >= 1 then
		local GaveItem = InvSys:GivePlayerItem( thePlayer , 59 , 1 ,FreeSlot )
		spamTimers[thePlayer] = setTimer(function(thePlayer)
		spamTimers[thePlayer] = nil
		end,4000,1,thePlayer)
		takePlayerMoney( thePlayer, 3000 )
		exports["[4L]Notification"]:addNotification(thePlayer, "Shoma 1 Adad (( Fire Works Type 4 )) Az In Dealer Gereftid!", 'success')
	else
		exports["[4L]Notification"]:addNotification(thePlayer, "Inventory Shoma Slot Khali Nadarad!", 'error')
	end
	end
	end
end

function BindType4( hitElement, matchingDimension )
if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
	exports["[4L]Notification"]:addNotification(hitElement, "Baraye Gereftan (( Fire Works Type 4 )) Dokme ( b ) Ra Feshar Dahid!" , 'info')
	bindKey( hitElement, "b", "down", BuyType4 )
	end
end

function UnBindType4( leaveElement, matchingDimension )
if (leaveElement and getElementType(leaveElement) == "player" and not isPedInVehicle(leaveElement)) then
	unbindKey( leaveElement, "b", "down", BuyType4 )
end
end

addEventHandler ( "onPlayerWasted", getRootElement(), --Fixe (( Z )) Button
function ()
	if (isKeyBound ( source,"b" , "down", BuyType4 )) then
		unbindKey( source, "b", "down", BuyType4 )
	end
end)

Type4Marker = createMarker( 1318.4013671875,-1120.1044921875,23.842052459717, "cylinder", 1.0,0,246,255,0 )
setElementInterior ( Type4Marker, 0 )
addEventHandler( "onMarkerHit", Type4Marker, BindType4 )
addEventHandler( "onMarkerLeave", Type4Marker, UnBindType4 )



local PickupLebas = createPickup ( 1382.4345703125,-1015.7294921875,26.853168487549 , 3, 1239, 0)
local PickupLebas2 = createPickup ( 1374.46875,-1115.392578125,24.4140625 , 3, 1239, 0)
local PickupLebas3 = createPickup ( 1318.4013671875,-1120.1044921875,23.842052459717 , 3, 1239, 0) -- ]]

addCommandHandler("update",function(thePlayer,cmd,...)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 11 then
		if ... then
			local FText = table.concat({...}," ")
			sendPlayerMessage("#ff0000**[Update-News] : #ffffff" .. FText .." #ff0000**",getRootElement(),255,255,255,true)
			for index,allplayers in ipairs(getElementsByType("player")) do
				triggerClientEvent('Alarm', root,allplayers)
			end
		else
			sendPlayerMessage("Benevis: /"..cmd.." <Text>",thePlayer,205,205,205,true)
		end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end,false,false)

addCommandHandler("ann",function(thePlayer,cmd,...)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 11 then
		if ... then
			local FText = table.concat({...}," ")
			sendPlayerMessage("#00ffff**[Announcement] : #ffffff" .. FText .." #00ffff**",getRootElement(),255,255,255,true)
			exports["[4L]Notification"]:addNotification(thePlayer, "**[Announcement] : " .. FText .." **" , 'info')
			for index,allplayers in ipairs(getElementsByType("player")) do
				triggerClientEvent('soundee', root,allplayers)
			end
		else
			sendPlayerMessage("Benevis: /"..cmd.." <Text>",thePlayer,205,205,205,true)
		end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end,false,false)

-----------------------------------------------------------














local dbpTime = 500
function CreateFactionCars()
local query = dbQuery(accSys:getMySQLC(), "SELECT * FROM factionvehicles;" )
local result, numrows = dbPoll(query, dbpTime)
	if (result and numrows > 0) then
		for index, row in pairs(result) do
			local ID = row['ID']
			local faction = row['factionID']
			local Model = row['Model']
			local FactionName = row['FactionName']
			local x = row['parkX']
			local y = row['parkY']
			local z = row['parkZ']
			local rX = row['parkRotX']
			local rY = row['parkRotY']
			local rZ = row['parkRotZ']
			local plate = row['plate']
			local r = row['r']
			local g = row['g']
			local b = row['b']
			local factionVehicle = createVehicle ( tonumber(Model), tonumber(x), tonumber(y), tonumber(z), tonumber(rX), tonumber(rY), tonumber(rZ))
			setElementData( factionVehicle, "factionVeh", true)
			setElementData( factionVehicle, "FactionID", tonumber(faction))
			setElementData( factionVehicle, "FactionName", FactionName)
			setElementData( factionVehicle, "plate", plate)
			setVehicleColor( factionVehicle, r, g, b)
		end
	end
dbFree(query)
end
CreateFactionCars()


addEventHandler ( "onVehicleStartEnter", getRootElement(),
function ( player, seat, jacked ) 
	if seat == 0 then
		if not getElementData(source, "factionVeh") == true then return false end
		local vehid = getElementID ( source )
		if tonumber(accSys:GetPlayerData(player, "pFaction")) ~= tonumber(getElementData(source, "FactionID")) then
			cancelEvent()
			outputChatBox ( "#ff0000Error: #ffffffBaraye Inkar Bayad Ozve "..getElementData(source, "FactionName").." #ffffffBashid! [ "..getElementData(source, "FactionID").." ]", player, 230,0,0 ,true) 
			exports["[4L]Notification"]:addNotification(player, "In Mashin Faction Shoma Nist" , 'error')
		end		
	end
end)


addCommandHandler("makeveh",
function (thePlayer, cmd, factionID, Model, ...)
	if tonumber(accSys:GetPlayerData(thePlayer, "pAdmin")) < 11 then
	--if accSys:getPlayerData(thePlayer, "pAdmin") < 5 then
		outputChatBox("#ff0000Shoma Dastresi Be In Dastoor Nadarid!", thePlayer, 255, 255, 255, true)
		return false
	end
if factionID == nil then exports["[4L]Notification"]:addNotification(thePlayer, "/makeveh [FactionID] [Model] [FactionName]" , 'error') return false end
if Model < "400" or Model == nil  then exports["[4L]Notification"]:addNotification(thePlayer, "Model Mashin Bayad Bishtar Az 400 Bashad!" , 'error') return false end
local FactionName = table.concat ( { ... }, " " )
if FactionName == nil then exports["[4L]Notification"]:addNotification(thePlayer, "/makeveh [FactionID] [Model] [FactionName]" , 'error') return false end
local x,y,z = getElementPosition(thePlayer)
local plate = math.random(1,9999999)
local createSQL = dbQuery(accSys:getMySQLC(), "INSERT INTO `factionvehicles` SET `factionID` = ?, `Model` = ?, `FactionName` = ?, `parkX` = ?, `parkY` = ?, `parkZ` = ?,`parkRotX` = ?, `parkRotY` = ?, `parkRotZ` = ?, `plate` = ? ",factionID, Model, FactionName, x, y, z,0,0,0, plate )			
local factionVehicle = createVehicle ( tonumber(Model), tonumber(x+1), tonumber(y+1), tonumber(z))
setElementData( factionVehicle, "factionVeh", true)
setElementData( factionVehicle, "FactionID", tonumber(factionID))
setElementData( factionVehicle, "FactionName", FactionName)
setElementData( factionVehicle, "plate", plate)
exports["[4L]Notification"]:addNotification(thePlayer, "(Faction-System) Shoma Yek Mashin Baraye Faction ["..factionID.."] Create Kardid." , 'success')
dbFree(createSQL)
end)

addCommandHandler("delveh",
function (thePlayer)
if tonumber(accSys:GetPlayerData(thePlayer, "pAdmin")) < 11 then
		outputChatBox("#ff0000Shoma Dastresi Be In Dastoor Nadarid!", thePlayer, 255, 255, 255, true)
		return false
	end
local inCar = getPedOccupiedVehicle(thePlayer)
	if inCar then
	if not getElementData(inCar, "factionVeh") == true then exports["[4L]Notification"]:addNotification(thePlayer, "(Faction-System) In Vehicle Motalegh Be Faction Nist!" , 'error') return false end
		local plate = getElementData(inCar, "plate")
		local Query = dbQuery(accSys:getMySQLC(), "DELETE FROM factionvehicles WHERE plate = '"..plate.."';")
		dbFree(Query)
		destroyElement(inCar)
	else
		exports["[4L]Notification"]:addNotification(thePlayer, "(Faction-System) Baraye Inkar Bayad Dakhel Mashin Bashid!" , 'error')
	end
end)

addCommandHandler("parkveh",
function (thePlayer)
if tonumber(accSys:GetPlayerData(thePlayer, "pAdmin")) < 11 then
		outputChatBox("#ff0000Shoma Dastresi Be In Dastoor Nadarid!", thePlayer, 255, 255, 255, true)
		return false
	end
local inCar = getPedOccupiedVehicle(thePlayer)
	if inCar then
	if not getElementData(inCar, "factionVeh") == true then exports["[4L]Notification"]:addNotification(thePlayer, "(Faction-System) In Vehicle Motalegh Be Faction Nist!" , 'error') return false end
		local plate = getElementData(inCar, "plate")
		local x,y,z = getElementPosition(thePlayer)
		local rotX,rotY,rotZ = getElementRotation(thePlayer)
		local Query = dbQuery(accSys:getMySQLC(), "UPDATE `factionvehicles` SET `parkX` = '"..x.."', `parkY` = '"..y.."', `parkZ` = '"..z.."', `parkRotX` = '"..rotX.."', `parkRotY` = '"..rotY.."', `parkRotZ` = '"..rotZ.."' WHERE `plate` = '"..plate.."'")
		dbFree(Query)
		exports["[4L]Notification"]:addNotification(thePlayer, "(Faction-System) Location Park Change Shod!" , 'success')
	else
		exports["[4L]Notification"]:addNotification(thePlayer, "(Faction-System) Baraye Inkar Bayad Dakhel Mashin Bashid!" , 'error')
	end
end)

addCommandHandler("colorveh",
function (thePlayer, cmd, r, g, b)
if tonumber(accSys:GetPlayerData(thePlayer, "pAdmin")) < 11 then
		outputChatBox("#ff0000Shoma Dastresi Be In Dastoor Nadarid!", thePlayer, 255, 255, 255, true)
		return false
	end
local inCar = getPedOccupiedVehicle(thePlayer)
	if inCar then
	if not getElementData(inCar, "factionVeh") == true then exports["[4L]Notification"]:addNotification(thePlayer, "(Faction-System) In Vehicle Motalegh Be Faction Nist!" , 'error') return false end
		if r == nil then exports["[4L]Notification"]:addNotification(thePlayer, "/colorveh [R (0-255)] [G (0-255)] [B (0-255)]!" , 'error') return false end
		if r > "255" then exports["[4L]Notification"]:addNotification(thePlayer, "(Faction-System) Color [ R ] Bayad Beyn [0-255] Bashad!" , 'error') return false end
		if g == nil or g > "255" then exports["[4L]Notification"]:addNotification(thePlayer, "(Faction-System) Color [ G ] Bayad Beyn [0-255] Bashad!" , 'error') return false end
		if b == nil or b > "255" then exports["[4L]Notification"]:addNotification(thePlayer, "(Faction-System) Color [ R ] Bayad Beyn [0-255] Bashad!" , 'error') return false end
		local plate = getElementData(inCar, "plate")
		local Query = dbQuery(accSys:getMySQLC(), "UPDATE `factionvehicles` SET `r` = '"..tonumber(r).."', `g` = '"..tonumber(g).."', `b` = '"..tonumber(b).."' WHERE `plate` = '"..plate.."'")
		dbFree(Query)
		setVehicleColor( inCar, r, g, b)
		exports["[4L]Notification"]:addNotification(thePlayer, "(Faction-System) Color Vehicle Change Shod!" , 'success')
	else
		exports["[4L]Notification"]:addNotification(thePlayer, "(Faction-System) Baraye Inkar Bayad Dakhel Mashin Bashid!" , 'error')
	end
end)



addCommandHandler("rv",
function(thePlayer, cmd)
	if accSys:GetPlayerData(thePlayer,"pFaction") > 0 and accSys:GetPlayerData(thePlayer,"pFactionRank") > 5 then 
		MyFactionID = tonumber(accSys:GetPlayerData(thePlayer, "pFaction"))
		for index, FactionMembers in ipairs(getElementsByType("player")) do 
			if getElementData(FactionMembers, "loggedIn") == true then
				if tonumber(accSys:GetPlayerData(FactionMembers, "pFaction")) == MyFactionID then
					outputChatBox("#ff0000[Faction-Warn]: #FFFFFFTamami Mashin Haye Faction Tavasot #ff0000"..getPlayerName(thePlayer).." #ffffffRespawn Shodand!", FactionMembers, 255, 255, 255, true)
				end
			end
		end
		for index, AllCars in ipairs(getElementsByType("vehicle")) do 
				if tonumber(getElementData(AllCars, "FactionID")) == MyFactionID then
						if not isVehicleOccupied(AllCars) then
							respawnVehicle(AllCars)
						end
				end
		end
	else
		outputChatBox ( "#ff0000Error: Shoma Co-Leader/Leader Factioni Nistid!", thePlayer, 230,0,0 ,true) 
	end
end
)




addCommandHandler("setrp",function(thePlayer,cmd,target,days)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 11 then
		if target and tonumber(days) then
			local FinalWanted = tonumber(days)
			local taraf = miscSys:findPlayer(thePlayer,target)
			if taraf then
				if math.floor(FinalWanted) >= 0 and math.floor(FinalWanted) <= 10000 then
					sendPlayerMessage("#00ff00Shoma Rob Pointe #ffffff"..getPlayerName(taraf).."#00ff00 Ra Be #ffffff"..math.floor(FinalWanted).."#00ff00 Set Kardid!",thePlayer,255,255,255,true)
					sendPlayerMessage("#00ff00Admin #ffffff"..getPlayerName(thePlayer).."#00ff00 Rob Pointe Shoma Ra Be #ffffff"..math.floor(FinalWanted).."#00ff00 Set Kard!",taraf,255,255,255,true)
					accSys:SetPlayerData(taraf,"pRp",math.floor(FinalWanted))
					sendAdminWarn("Admin #ffa700"..getPlayerName(thePlayer).."#FFFFFF Rob Pointe #ffa700"..getPlayerName(taraf).."#FFFFFF ra Be #ffa700"..FinalWanted.."#FFFFFF Set Kard!",accSys:GetPlayerData(thePlayer,"pAdmin"))
				else
					sendPlayerMessage("#ff0000[Error]:#ffffffLotfan yek Meghdare dorost Vared Konid!",thePlayer,255,255,255,true)
				end
			end
		else
			sendPlayerMessage("Synatx: /"..cmd.." <Partofname/ID> <Amount>",thePlayer,205,205,205,true)
		end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end,false,false)


addCommandHandler("setarmor",function(thePlayer,cmd,target,skinID)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 3 then
		if target and tonumber(skinID) then
			local skinIDs = math.floor(tonumber(skinID))
			local taraf = miscSys:findPlayer(thePlayer,target)
			if taraf then
				if skinIDs >= 1 and skinIDs <= 100 then
					sendPlayerMessage("#00ff00[Admin]:#ffffff Shoma #00ff00Armor'e#ffffff #00ff00"..getPlayerName(taraf).."#ffffff Ra Be #00ff00"..math.floor(skinIDs).."#ffffff Set Kardid!",thePlayer,255,255,255,true)
					sendPlayerMessage("#00ff00[Admin]:#ffffff Admin #00ff00"..getPlayerName(thePlayer).."#ffffff #00ff00Armor'e#ffffff Shoma ra Be #00ff00"..math.floor(skinIDs).."#ffffff Set Kard!",taraf,255,255,255,true)
					setPedArmor(taraf,skinIDs)
					sendAdminWarn("Admin #ffa700"..getPlayerName(thePlayer).."#FFFFFF Armor,e #ffa700"..getPlayerName(taraf).."#FFFFFF Ra Be "..skinIDs.."#FFFFFF Set Kard!",accSys:GetPlayerData(thePlayer,"pAdmin"))
				elseif skinIDs == 0 then
					sendPlayerMessage("#ff0000[Error]:#FFFFFF Meghdare Armor Dorost Nist!",thePlayer,2,2,2,true)
				end
			end
		else
			sendPlayerMessage("Synatx: /setarmor <Partofname/ID> <Amount>",thePlayer,205,205,205,true)
		end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end,false,false)


-- Additional admin commands restored from the existing /ahelp entries.
-- Rank checks intentionally use minimum levels, so ranks 14 and 15 inherit access.

addCommandHandler("cskin", function(thePlayer, cmd, target, skinID)
    if (tonumber(accSys:GetPlayerData(thePlayer, "pAdmin")) or 0) < 3 then
        return sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!", thePlayer, 255, 255, 255, true)
    end
    local skin = tonumber(skinID)
    if not target or not skin then
        return sendPlayerMessage("Syntax: /cskin <PartOfName/ID> <SkinID>", thePlayer, 255, 255, 255, true)
    end
    skin = math.floor(skin)
    local targetPlayer = miscSys:findPlayer(thePlayer, target)
    if not targetPlayer then return end
    if not IsValidPed(skin) then
        return sendPlayerMessage("#ff0000[Error]:#FFFFFF Skin-ID Eshtebah Ast!", thePlayer, 255, 255, 255, true)
    end
    setElementModel(targetPlayer, skin)
    accSys:SetPlayerData(targetPlayer, "pSkin", skin)
    sendPlayerMessage("#00ff00[Admin]:#ffffff Skin #00ff00" .. getPlayerName(targetPlayer) .. "#ffffff Be #00ff00" .. skin .. "#ffffff Taghir Kard.", thePlayer, 255, 255, 255, true)
    sendPlayerMessage("#00ff00[Admin]:#ffffff Skin Shoma Tavasote Admin Taghir Kard.", targetPlayer, 255, 255, 255, true)
    sendAdminWarn("Admin #ffa700" .. getPlayerName(thePlayer) .. "#FFFFFF skin player #ffa700" .. getPlayerName(targetPlayer) .. "#FFFFFF ra taghir dad.", tonumber(accSys:GetPlayerData(thePlayer, "pAdmin")) or 0)
end, false, false)

-- /asw supports both actions described in /ahelp: set a player's wanted level,
-- or list currently wanted players when no arguments are supplied.
addCommandHandler("asw", function(thePlayer, cmd, target, wantedValue)
    local rank = tonumber(accSys:GetPlayerData(thePlayer, "pAdmin")) or 0
    if not target then
        if rank < 1 then return end
        local found = false
        outputChatBox("#D6B56D----- Wanted Players -----", thePlayer, 255, 255, 255, true)
        for _, player in ipairs(getElementsByType("player")) do
            local wanted = tonumber(accSys:GetPlayerData(player, "pWanted")) or getPlayerWantedLevel(player) or 0
            if wanted > 0 then
                found = true
                outputChatBox("#ffffff" .. getPlayerName(player) .. " #ff5555| Wanted: " .. wanted, thePlayer, 255, 255, 255, true)
            end
        end
        if not found then outputChatBox("#aaaaaaNo wanted players online.", thePlayer, 255, 255, 255, true) end
        return
    end
    if rank < 3 then
        return sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!", thePlayer, 255, 255, 255, true)
    end
    local wanted = tonumber(wantedValue)
    if not wanted or wanted < 0 or wanted > 6 then
        return sendPlayerMessage("Syntax: /asw <PartOfName/ID> <Wanted 0-6>", thePlayer, 255, 255, 255, true)
    end
    wanted = math.floor(wanted)
    local targetPlayer = miscSys:findPlayer(thePlayer, target)
    if not targetPlayer then return end
    accSys:SetPlayerData(targetPlayer, "pWanted", wanted)
    setPlayerWantedLevel(targetPlayer, wanted)
    sendPlayerMessage("Wanted level of " .. getPlayerName(targetPlayer) .. " set to " .. wanted .. ".", thePlayer, 255, 255, 255, true)
    sendPlayerMessage("Your wanted level was set to " .. wanted .. " by an admin.", targetPlayer, 255, 255, 255, true)
    sendAdminWarn("Admin #ffa700" .. getPlayerName(thePlayer) .. "#FFFFFF wanted level of #ffa700" .. getPlayerName(targetPlayer) .. "#FFFFFF set to " .. wanted .. ".", rank)
end, false, false)

addCommandHandler("adv", function(thePlayer, cmd, ...)
    if (tonumber(accSys:GetPlayerData(thePlayer, "pAdmin")) or 0) < 2 then
        return sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!", thePlayer, 255, 255, 255, true)
    end
    local message = table.concat({...}, " ")
    if message == "" then return sendPlayerMessage("Syntax: /adv <Message>", thePlayer, 255, 255, 255, true) end
    for _, player in ipairs(getElementsByType("player")) do
        if getElementData(player, "loggedIn") == true and (tonumber(accSys:GetPlayerData(player, "pAdmin")) or 0) >= 1 then
            outputChatBox("#D6B56D[Staff] #FFFFFF" .. message, player, 255, 255, 255, true)
        end
    end
end, false, false)

addCommandHandler("notf", function(thePlayer, cmd, ...)
    if (tonumber(accSys:GetPlayerData(thePlayer, "pAdmin")) or 0) < 2 then
        return sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!", thePlayer, 255, 255, 255, true)
    end
    local message = table.concat({...}, " ")
    if message == "" then return sendPlayerMessage("Syntax: /notf <Message>", thePlayer, 255, 255, 255, true) end
    for _, player in ipairs(getElementsByType("player")) do
        if getElementData(player, "loggedIn") == true then
            notfSys:addNotification(player, message, "info")
        end
    end
end, false, false)

-- Read-only account information commands from /ahelp.
local function addPlayerInfoCommand(commandName, dataKey, displayName)
    addCommandHandler(commandName, function(thePlayer, cmd, target)
        if (tonumber(accSys:GetPlayerData(thePlayer, "pAdmin")) or 0) < 1 then
            return sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!", thePlayer, 255, 255, 255, true)
        end
        if not target then
            return sendPlayerMessage("Syntax: /" .. commandName .. " <PartOfName/ID>", thePlayer, 255, 255, 255, true)
        end
        local targetPlayer = miscSys:findPlayer(thePlayer, target)
        if not targetPlayer then return end
        local value = accSys:GetPlayerData(targetPlayer, dataKey)
        sendPlayerMessage("#00ff00[Admin]:#ffffff " .. displayName .. " of #00ff00" .. getPlayerName(targetPlayer) .. "#ffffff: #00ff00" .. tostring(value or 0), thePlayer, 255, 255, 255, true)
    end, false, false)
end
addPlayerInfoCommand("showvip", "pEpic", "VIP days")
addPlayerInfoCommand("showfp", "pFactionPunish", "Faction punish")
addPlayerInfoCommand("showslot", "pCarSlot", "Vehicle slots")

addCommandHandler("respect", function(thePlayer, cmd, target, amount)
    if (tonumber(accSys:GetPlayerData(thePlayer, "pAdmin")) or 0) < 9 then
        return sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!", thePlayer, 255, 255, 255, true)
    end
    local value = tonumber(amount)
    if not target or not value or value < 1 then
        return sendPlayerMessage("Syntax: /respect <PartOfName/ID> <Value>", thePlayer, 255, 255, 255, true)
    end
    value = math.floor(value)
    local targetPlayer = miscSys:findPlayer(thePlayer, target)
    if not targetPlayer then return end
    accSys:SetPlayerData(targetPlayer, "pRespect", (tonumber(accSys:GetPlayerData(targetPlayer, "pRespect")) or 0) + value)
    sendPlayerMessage("You gave " .. value .. " respect to " .. getPlayerName(targetPlayer) .. ".", thePlayer, 255, 255, 255, true)
    sendPlayerMessage("An admin gave you " .. value .. " respect.", targetPlayer, 255, 255, 255, true)
    sendAdminWarn("Admin #ffa700" .. getPlayerName(thePlayer) .. "#FFFFFF gave #ffa700" .. value .. "#FFFFFF respect to #ffa700" .. getPlayerName(targetPlayer) .. ".", tonumber(accSys:GetPlayerData(thePlayer, "pAdmin")) or 0)
end, false, false)

-- Compatibility names used by the help list.
addCommandHandler("rec", function(thePlayer, cmd, target)
    executeCommandHandler("reccon", thePlayer, target or "")
end, false, false)
addCommandHandler("shonod", function(thePlayer)
    executeCommandHandler("shonood", thePlayer, "")
end, false, false)

local ahelpdata = {
	{ "#00ff00/goto <PartOfName/Id> #ffff00-- #ff0000Teleport Be Player" , 1 },
	{ "#00ff00/gethere <PartOfName/Id> #ffff00-- #ff0000Teleporte Player Be Shoma" , 2 },
	{ "#00ff00/respawn <PartOfName/Id> #ffff00-- #ff0000Spawne Dobare Player" , 1 },
	{ "#00ff00/respawnall #ffff00-- #ff0000Respawne Tamami Player Ha" , 10 },
	{ "#00ff00/takegun <PartOfName/Id> #ffff00-- #ff0000Gereftane Aslahe Haye Player" , 1 },
	{ "#00ff00/setfp <PartOfName/Id> <FP> #ffff00-- #ff0000Set Kardane Faction Punishe Player" , 4 },
	{ "#00ff00/setvip <PartOfName/Id> <Days> #ffff00-- #ff0000Set Kardane Roz Haye Vip Player" , 9 },
	{ "#00ff00/cskin <PartOfName/Id> <SkinID> #ffff00-- #ff0000Set Kardane Skine Player" , 3 },
	{ "#00ff00/sethp <PartOfName/Id> <Value> #ffff00-- #ff0000Set Kardan Healthe Taraf" , 1 },
	{ "#00ff00/asw <PartOfName/Id> <Value> #ffff00-- Set Wanted / List Wanted Players" , 3 },
	{ "#00ff00/givemoney <PartOfName/Id> <Value> #ffff00-- #ff0000Dadane Pool Be Player" , 8 },
	{ "#00ff00/getpos #ffff00-- #ff0000Gereftane Mokhtasate Khod" , 11 },
	{ "#00ff00/o <Message>#ffff00-- #ff0000Chate Hameganie Staff" , 6 },
	{ "#00ff00/adv <Message>#ffff00-- #ff0000Chate Hameganie Staff ((Anonymous))" , 2 },
	{ "#00ff00/notf <Message>#ffff00-- #ff0000Not Baraye Hame ((Anonymous))" , 2 },
	{ "#00ff00/cc #ffff00-- #ff0000Pak Kardane Chate Server" , 1 },
	{ "#00ff00/gg <PartOfName/Id> <GunID> <Bullet> #ffff00-- #ff0000Dadane Aslahe Be Player" , 1 },
	{ "#00ff00/rec <PartOfName/Id> #ffff00-- #ff0000Reconnect Dadane Player" , 4 },
	{ "#00ff00/fix <PartOfName/Id> #ffff00-- #ff0000Fix Kardane Mashine Player" , 1 },
	{ "#00ff00/vgm #ffff00-- #ff0000GodMode Kardane Mashini Ke Savareshid" , 4 },
	{ "#00ff00/changepass <PartOfName/Id> #ffff00-- #ff0000Taghiire Passworde Accounte Player" , 8 },
	{ "#00ff00/respectall <Value> #ffff00-- #ff0000Respect Dadan Be Tamami Playera" , 8 },
	{ "#00ff00/respect <PartOfName/Id> <Value>#ffff00-- #ff0000Respect Dadan Be Player" , 9 },
	{ "#00ff00/moneyall <Value> #ffff00-- #ff0000Dadane Pool Be Kole Server" , 9 },
	{ "#00ff00/shonod #ffff00-- #ff0000Shenidane Kole Voice Chat Haye Server" , 1 },
	{ "#00ff00/gm #ffff00-- #ff0000Faal Kardane Godmode Baraye Khod" , 2 },
	{ "#00ff00/showmeid #ffff00-- #ff0000Faal Kardane Show Me Id Mode" , 9 },
	{ "#00ff00/showvip <PartOfName/Id>#ffff00-- #ff0000Didane Roz Haye Vip Player" , 1 },
	{ "#00ff00/showfp <PartOfName/Id>#ffff00-- #ff0000Didane Saat Haye Fp Player" , 1 },
	{ "#00ff00/showslot <PartOfName/Id>#ffff00-- #ff0000Didane Slote Mashine Player" , 1 },
	{ "#00ff00/ghorekeshi #ffff00-- #ff0000Bargozari GhoreKeshi Dar Server" , 6 },
	{ "#00ff00 Dokme J #ffff00-- #ff0000Faal Kardane jetpack" , 1 },
	{ "#00ff00/setfill <Value> #ffff00-- #ff0000Set Kardane Benzine Mashini Ke Savareshid" , 9 },
	{ "#00ff00/setfill #ffff00-- #ff0000Por Kardane Benzine Mashini Ke Savareshid" , 1 },
	{ "#00ff00/ggun #ffff00-- #ff0000Faal Kardane Gravity Gun" , 7 },
}


----------------------------------------



-- =========================================
--          PROFESSIONAL ADMIN HELP
-- =========================================


local function formatAHelpCommand(commandText)

    -- Remove old color codes
    commandText = string.gsub(commandText, "#%x%x%x%x%x%x", "")

    -- New color theme
    commandText = string.gsub(commandText, "%-%-", "#65758A--")

    -- Command and description separator
    local parts = split(commandText, "--")

    if #parts >= 2 then
        return "#55C7B5" .. parts[1] ..
               "#65758A-- " ..
               "#D5DCE5" .. parts[2]
    end

    return "#55C7B5" .. commandText
end


addCommandHandler("ahelp", function(thePlayer, cmd)

    local playerAdmin = tonumber(accSys:GetPlayerData(thePlayer, "pAdmin")) or 0

    if playerAdmin < 0 then
        return
    end

    local availableCommands = {}

    for _, v in ipairs(ahelpdata) do

        local requiredRank = tonumber(v[2]) or 0

        if playerAdmin >= requiredRank then
            table.insert(availableCommands, v[1])
        end

    end

    -- Header
    sendPlayerMessage(
        "#D6B56D========================================",
        thePlayer, 255, 255, 255, true
    )

    sendPlayerMessage(
        "#D6B56D          ADMIN COMMANDS",
        thePlayer, 255, 255, 255, true
    )

    sendPlayerMessage(
        "#8C99AA       YOUR AVAILABLE COMMANDS",
        thePlayer, 255, 255, 255, true
    )

    sendPlayerMessage(
        "#8C99AA Admin Rank: #D6B56D" .. playerAdmin ..
        " #65758A| #8C99AACommands: #55C7B5" ..
        #availableCommands,
        thePlayer, 255, 255, 255, true
    )

    sendPlayerMessage(
        "#D6B56D========================================",
        thePlayer, 255, 255, 255, true
    )

    -- Commands
    if #availableCommands == 0 then

        sendPlayerMessage(
            "#D5DCE5 No commands available.",
            thePlayer, 255, 255, 255, true
        )

    else

        for i, commandText in ipairs(availableCommands) do

            local formatted = formatAHelpCommand(commandText)

            sendPlayerMessage(
                "#8C99AA[" .. i .. "] " .. formatted,
                thePlayer, 255, 255, 255, true
            )

        end

    end

    -- Footer
    sendPlayerMessage(
        "#D6B56D========================================",
        thePlayer, 255, 255, 255, true
    )

    sendPlayerMessage(
        "#8C99AA Total Commands: #55C7B5" ..
        #availableCommands,
        thePlayer, 255, 255, 255, true
    )

    sendPlayerMessage(
        "#D6B56D========================================",
        thePlayer, 255, 255, 255, true
    )

end, false, false)






----------------------------------------

function Killme (thePlayer)
	outputChatBox("#FF0000Shoma 15 Saniye Digar Koshte Mishid!",thePlayer,255,255,255,true)
	setElementFrozen (thePlayer,true)
	setTimer( function ()
	setElementHealth(thePlayer,0)
	setElementFrozen (thePlayer,false)
	end, 18000, 1)
end
addCommandHandler("killme", Killme)
----------------------------------------

function yekonii (thePlayer,cmd,target)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 1 then
		if target then
			local taraf = miscSys:findPlayer(thePlayer,target)
			if taraf then
				local email = accSys:GetPlayerData(taraf, "pEmail")
				local slot = accSys:GetPlayerData(taraf, "pCarSlot")
				local gold = accSys:GetPlayerData(taraf, "pGold")
				local rpbank = accSys:GetPlayerData(taraf, "pRp")
				local goldpermium = accSys:GetPlayerData(taraf, "pEpic")
				local timeplay = accSys:GetPlayerData(taraf, "pPlayTime")
				local bankp = accSys:GetPlayerData(taraf, "pBank")
				local realname = accSys:GetPlayerData(taraf, "pRealName")
				local age = accSys:GetPlayerData(taraf, "pAge")
				local money = getPlayerMoney(taraf)
			
				outputChatBox("#0000ff ____________________________________", thePlayer, 255, 255, 255, true)
				outputChatBox("#0000ff-- Account Search --", thePlayer, 255, 255, 255, true)
				outputChatBox("#00ffffName = #ffffff"..getPlayerName(taraf).."", thePlayer, 255, 255, 255, true)
				outputChatBox("#00ffffReal Name = #ffffff"..realname.."", thePlayer, 255, 255, 255, true)
				outputChatBox("#00ffffSerial Account = #ffffff"..getPlayerSerial(taraf).."", thePlayer, 255, 255, 255, true)
				outputChatBox("#00ffffEmail = #ffffff"..email.."", thePlayer, 255, 255, 255, true)
				outputChatBox("#00ffffSen = #ffffff"..age.."", thePlayer, 255, 255, 255, true)
				outputChatBox("#0000ff -- Player Stats --", thePlayer, 255, 255, 255, true)
				outputChatBox("#00ffffSlot Car = #ffffff"..slot.."", thePlayer, 255, 255, 255, true)
				outputChatBox("#00ffffGold = #ffffff"..gold.."", thePlayer, 255, 255, 255, true)
				outputChatBox("#00ffffMoney = #ffffff"..money.."", thePlayer, 255, 255, 255, true)
				outputChatBox("#00ffffMoney Bank = #ffffff"..bankp.."", thePlayer, 255, 255, 255, true)
				outputChatBox("#00ffffGold Permium = #ffffff"..goldpermium.."", thePlayer, 255, 255, 255, true)
				outputChatBox("#00ffffTime Play = #ffffff"..timeplay.."", thePlayer, 255, 255, 255, true)
				outputChatBox("#0000ff -- Player Points --", thePlayer, 255, 255, 255, true)				
				outputChatBox("#00ffffBank Rob Point = #ffffff"..rpbank.."", thePlayer, 255, 255, 255, true)
				outputChatBox("#0000ff ____________________________________", thePlayer, 255, 255, 255, true)
				sendAdminWarn("Admin #ffa700"..getPlayerName(thePlayer).."#FFFFFF Player #ffa700"..getPlayerName(taraf).."#FFFFFF Ra Scan Kard!",accSys:GetPlayerData(thePlayer,"pAdmin"))
			end
		else
			sendPlayerMessage("Synatx: /scan <Partofname/ID>",thePlayer,205,205,205,true)
		end
	else
	outputChatBox("#ff0000Shoma Dastresi Be In Dastoor Nadarid!", thePlayer, 255, 255, 255, true)
	end
end	
addCommandHandler("scan",yekonii)
----------------------------------------

-----------------------------------------------------------------------------------------
--[[function SetPlayerDataOffline(IDPlayer,data,value)
	local data = tostring(data)
	local myQH = dbQuery(accSys:getMySQLC(), "UPDATE `accounts` SET `"..data.."` = '"..value.."' WHERE `pID` = '"..IDPlayer.."'")
	if myQH then
		dbFree(myQH)
		return true
	else
		return false
	end
	return false
end

function GetPlayerDataOffline(pID,data)
	local data = tostring(data)
	local CheckQuery = dbQuery(accSys:getMySQLC(), "SELECT * FROM accounts;" )
	local result, numrows = dbPoll(CheckQuery, 500)
	if (result and numrows > 0) then
		for index, row in pairs(result) do
			if tonumber(row["pID"]) == tonumber(pID) then
				if row[data] then
					return row[data]
				end
			end
		end
	end
	dbFree(CheckQuery)
	return false
end

addCommandHandler("aoffjail",function(thePlayer,cmd,pID,minute,...)
	if	tonumber(accSys:GetPlayerData(thePlayer,"pAdmin")) >= 2 then
		local pIDp = tonumber(pID)
		if pIDp then
			local minute = math.floor(tonumber(minute))
			local dalil = table.concat({...}," ")
			if minute and dalil then
				if tonumber(GetPlayerDataOffline(pIDp,"pJail")) == 0 then
					SetPlayerDataOffline(pIDp,"pJail",minute*60)
					SetPlayerDataOffline(pIDp,"pJailTime",minute*60)
					local pName = GetPlayerDataOffline(pIDp,"pName")	
					sendPlayerMessage("#ff0000[Tavajoh]: Player "..pName.." Tavasote Admin "..getPlayerName(thePlayer).." Be Modate "..minute.." Daghighe Offline Admin Jail Shod, Dalil: "..dalil.."",getRootElement())
				else
					sendPlayerMessage("#ff0000[Error]:#FFFFFF In Player Time Jail Darad!",thePlayer)
				end	
			else
				sendPlayerMessage("#CDCDCDSyntax: /aoffjail <Ref> <Minute> <Reason>",thePlayer)
			end
		else
			sendPlayerMessage("#CDCDCDSyntax: /aoffjail <Ref> <Minute> <Reason>",thePlayer)
		end
	end
end)]]
-----------------------------------------------------------------------------------------
--[[addCommandHandler("ss",function(thePlayer)
	outputChatBox("#25ff25Khodro Shomare: #ff20201",thePlayer,255,255,255,true)
	outputChatBox("#ffffffModel: #25ff25BMW I8 #ffffff| Pelak: #25ff25IR544689 #ffffff| Benzin: #25ff2569% #ffffff| km: #25ff2511586.28",thePlayer,255,255,255,true)
	outputChatBox("#ffffffGheymat: #25ff25$39,600,000 #ffffff| Tarikhe Tolid: #25ff255 / 2022 #ffffff| Bime: #25ff255",thePlayer,255,255,255,true)
	outputChatBox("#ffffff--------------------------------------------",thePlayer,255,255,255,true)
	
	outputChatBox("#25ff25Khodro Shomare: #ff20202",thePlayer,255,255,255,true)
	outputChatBox("#ffffffModel: #25ff25Toyota Land Cruiser #ffffff| Pelak: #25ff25IR593671 #ffffff| Benzin: #25ff25148% #ffffff| km: #25ff255528.57",thePlayer,255,255,255,true)
	outputChatBox("#ffffffGheymat: #25ff25$71,000,000 #ffffff| Tarikhe Tolid: #25ff259 / 2022 #ffffff| Bime: #25ff253",thePlayer,255,255,255,true)
	outputChatBox("#ffffff--------------------------------------------",thePlayer,255,255,255,true)
	
	outputChatBox("#25ff25Khodro Shomare: #ff20203",thePlayer,255,255,255,true)
	outputChatBox("#ffffffModel: #25ff25BMW I8 #ffffff| Pelak: #25ff25IR334679 #ffffff| Benzin: #25ff25129% #ffffff| km: #25ff252267.32",thePlayer,255,255,255,true)
	outputChatBox("#ffffffGheymat: #25ff25$39,600,000 #ffffff| Tarikhe Tolid: #25ff252 / 2023 #ffffff| Bime: #25ff2512",thePlayer,255,255,255,true)
	outputChatBox("#ffffff--------------------------------------------",thePlayer,255,255,255,true)
end)]]

addCommandHandler("resetnt",function(thePlayer)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 10 then
		for i,allpl in pairs(getElementsByType("player")) do
			setPlayerNametagShowing(allpl,false)
			setTimer(function()
				setPlayerNametagShowing(allpl,true)
			end,500,1)
		end
		outputChatBox("#00ff00(Name-Tag): #ffffffName Tag Ha Reset Shod.",thePlayer,255,255,255,true)
	else
		outputChatBox("#ff0000(Error): Shoma Dastresi Be In Dastoor Nadarid!",thePlayer,255,255,255,true)
	end
end)

addCommandHandler("changepass",function(thePlayer,cmd,password)
	--local password = tostring(pass)
	if password then
		local pPassword = accSys:GetPlayerData(thePlayer,"pPassword")
		accSys:SetPlayerData(thePlayer,"pPassword",password)
		outputChatBox("#00ff00(Change-Password): #ffffffPassword Shoma Az #00ff00"..pPassword.." #ffffffBe #00ff00"..password.." #ffffffTaghir Kard.",thePlayer,255,255,255,true)
	else
		outputChatBox("#ffffffBezan: /changepass <New Password>",thePlayer,255,255,255,true)
	end
end)

addCommandHandler("shonood",function(thePlayer)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 1 then
		if getElementData(thePlayer,"InShonod") == true then
			setElementData(thePlayer,"InShonod",false)
			outputChatBox("#00ff00(Shonood-Sys): #ffffffShonood Shoma #ff0000Gheyre Faal #ffffffShod",thePlayer,255,255,255,true)
		else
			setElementData(thePlayer,"InShonod",true)
			outputChatBox("#00ff00(Shonood-Sys): #ffffffShonood Shoma #00ff00Faal #ffffffShod",thePlayer,255,255,255,true)
		end
	end
end)

addEventHandler("onPlayerQuit",root,function()
	local Money = getPlayerMoney(source)
	accSys:SetPlayerData(source,"pMoney",Money)
	print("Player "..getPlayerName(source).." DC Dad Va "..Money.."$ Saved")
end)
addCommandHandler("sex",function(thePlayer,cmd,target)
    if accSys:GetPlayerData(thePlayer,"pAdmin") >= 12 then
	if target then
		local taraf = miscSys:findPlayer(thePlayer,target)
		if taraf then
			x,y,z = getElementPosition(thePlayer)
			local myint = getElementInterior( thePlayer )
			local mydim = getElementDimension( thePlayer )
			setElementPosition(thePlayer,x,y,z)
			x = x - math.sin ( math.rad ( 0 ) ) * -1
			y = y + math.cos ( math.rad ( 0 ) ) * -1
			setElementPosition(taraf,x,y,z)
			setElementInterior( taraf, myint )
			setElementDimension( taraf, mydim )
			setElementRotation( thePlayer, 0, 0, 180, "default", true)
			setElementRotation( taraf, 0, 0, 0, "default", true)
			setPedAnimation ( thePlayer, "sex", "sex_1_cum_p", -1, true, false, false )
			setPedAnimation ( taraf, "sex", "sex_1_cum_w", -1, true, false, false )
			toggleAllControls ( taraf, false, true, false)
			toggleAllControls ( thePlayer, false, true, false)
			setTimer( function()
				setPedAnimation ( thePlayer )
				setPedAnimation ( taraf )
				toggleAllControls ( thePlayer, true )
				toggleAllControls ( taraf, true )
			end, 30000, 1)
		end
	else
		outputChatBox("Bezan: /"..cmd.." <ID>",thePlayer,255,255,255,true)
	end
	end
end)

addCommandHandler("ghorekeshi",function(thePlayer,cmd,Jayeze)
	if Jayeze then
		if accSys:GetPlayerData(thePlayer,"pAdmin") >= 10 then
			local Index = math.random(#getElementsByType("player"))
			local Tbl = getElementsByType("player")
			if Tbl[Index] then
				if getElementData(Tbl[Index],"loggedIn") == true then
					if accSys:GetPlayerData(Tbl[Index],"pAdmin") == 0 then
						outputChatBox("#00ff00(Ghore-Keshi): #ffffffBarande Ghore Keshi #999999"..Jayeze.." #ffffffTa #ff00001 Daghighe #ffffffDigar Moshakhas Mishavad.",root,255,255,255,true)
						setTimer(function()
							outputChatBox("#00ff00(Ghore-Keshi): #ffffffPlayer #cccccc"..getPlayerName(Tbl[Index]).." #ffffffBarande #999999"..Jayeze.." #ffffffShod.",root,255,255,255,true)
						end,60000,1)
					end
				end
			end
		end
	else
		outputChatBox("#ccccccBezan : #ffffff/"..cmd.." <Jayeze Ghore Keshi>",thePlayer,255,255,255,true)
	end
end)

--[[addCommandHandler("ghorekeshi",function(thePlayer,cmd,Name,Jayeze)
	if Jayeze then
		if accSys:GetPlayerData(thePlayer,"pAdmin") >= 10 then
			if Name then
				if getElementData(getPlayerFromName(Name),"loggedIn") == true then
					outputChatBox("#00ff00(Ghore-Keshi): #ffffffBarande Ghore Keshi #999999"..Jayeze.." #ffffffTa #ff00001 Daghighe #ffffffDigar Moshakhas Mishavad.",root,255,255,255,true)
					setTimer(function()
						outputChatBox("#00ff00(Ghore-Keshi): #ffffffPlayer #cccccc"..Name.." #ffffffBarande #999999"..Jayeze.." #ffffffShod.",root,255,255,255,true)
					end,60000,1)
				end
			end
		end
	else
		outputChatBox("#ccccccBezan : #ffffff/"..cmd.." <Name> <Jayeze Ghore Keshi>",thePlayer,255,255,255,true)
	end
end)]]

addCommandHandler("gunf",function (thePlayer,cmd)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 5 then
		triggerClientEvent(thePlayer,"toggleGunF",resourceRoot)
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end)

addEvent("gunf:FinVeh",true)
addEventHandler("gunf:FinVeh",root,
function (car,player)
    if isElement(car) and getElementType(car) == "vehicle" then
	    warpPedIntoVehicle(player,car)
	end
end
)

addCommandHandler("giveamval",function(thePlayer,cmd,pID,Meghdar)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 10 then
		local pRef = tonumber(pID)
		if pRef then
			local Pool = tonumber(Meghdar)
			if Pool then
				local Name = GetPlayerDataOffline(pRef,"pName")
				outputChatBox("#00ffff(Amval-System): #ffffffShoma Be #00ffff"..Name.." #ffffffMeghdar #00ffff"..Pool.." #ffffffDadid.",thePlayer,255,255,255,true)
				SetPlayerDataOffline(pRef,"pBank",tonumber(GetPlayerDataOffline(pRef,"pBank"))+Pool)
			else
				outputChatBox("Bezan: /"..cmd.." <Ref> <Meghdar>",thePlayer,255,255,255,true)
			end
		else
			outputChatBox("Bezan: /"..cmd.." <Ref> <Meghdar>",thePlayer,255,255,255,true)
		end
	else
		outputChatBox("#ff0000(Error): Shoma Dastresi Be In Dastoor Nadarid!",thePlayer,255,255,255,true)
	end
end)

--[[addCommandHandler("lock",function(thePlayer)
	if isPedInVehicle(thePlayer) then
		theVehicle = getPedOccupiedVehicle(thePlayer)
		if getElementModel(theVehicle) == 602 then
			if getElementData(theVehicle,"VehicleLock") == true then
				setVehicleLocked(theVehicle,false)
				setElementData(theVehicle,"VehicleLock",false)
				outputChatBox("#00ff00Mashin Shoma Baz Shod!",thePlayer,255,255,255,true)
			else
				setVehicleLocked(theVehicle,true)
				setElementData(theVehicle,"VehicleLock",true)
				outputChatBox("#ff0000Mashin Shoma Ghofl Shod!",thePlayer,255,255,255,true)
			end
		end
	else
		for index,theVehicle in ipairs(getElementsByType("vehicle")) do 
			if getElementModel(theVehicle) == 602 then
				x,y,z = getElementPosition(thePlayer)
				vx,vy,vz = getElementPosition(theVehicle)
				dis = getDistanceBetweenPoints3D(vx,vy,vz,x,y,z)
				if dis <= 10 then
					if getElementData(theVehicle,"VehicleLock") == true then
						setVehicleLocked(theVehicle,false)
						setElementData(theVehicle,"VehicleLock",false)
						outputChatBox("#00ff00Mashin Shoma Baz Shod!",thePlayer,255,255,255,true)
					else
						setVehicleLocked(theVehicle,true)
						setElementData(theVehicle,"VehicleLock",true)
						outputChatBox("#ff0000Mashin Shoma Ghofl Shod!",thePlayer,255,255,255,true)
					end
				end
			end
		end
	end
end)]]
