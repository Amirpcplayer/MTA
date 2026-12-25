accSys = exports["[4L]Accounts"]
coreSys = exports["[4L]Core"]
miscSys = exports["[4L]Core"]
adminSys = exports["[4L]Staff"]
dbpTime = 500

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

isEvent = false
EventName = false
EventType = false
EventPrize = false
EventDesc = false
EventOrganizer = false
HiGoft = false

EventX = 0
EventY = 0
EventZ = 0
EventRotationX = 0
EventRotationY = 0
EventRotationZ = 0
EventInterior = 0
EventDimension = 0

EventStatus = 0 -- 0(Closed) 1(Open)

EventCanOpen = 0

VehiclesStatus = 0
PlayersStatus = 0

PendingEvents = {}
myEID = {}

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

function RegisterCommand(Command,Function)
	addCommandHandler(Command,Function,false,false)
end

function IsValidVehicle(VehID)
	for i=1,#VehicleIDS do
		if VehicleIDS[i] == VehID then
			return i
		end
	end
	return false
end

function SyncAllPlayersForEvent()
	for i,v in ipairs(getElementsByType("player")) do
		if getElementData(v,"loggedIn") == true then
		setElementData(v,"eventMember",nil)
	end
	end
end

SyncAllPlayersForEvent()

function GetEventMembers()
	EMembers = {}
	for i,v in ipairs(getElementsByType("player")) do
	if getElementData(v,"loggedIn") == true then
		if getElementData(v,"eventMember") and getElementData(v,"eventMember") == true then
			table.insert(EMembers,v)
		end
	end
	return EMembers
end
end

setTimer(SyncAllPlayersForEvent,1000,1)

function CreateEvent(thePlayer,cmd)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 4 then
	if isEvent == false then
		if not myEID[thePlayer] then
			if getPlayerWantedLevel(thePlayer) == 0 then
				triggerClientEvent("ShowCreateEventPage",thePlayer,thePlayer,255,255,255,true)
			else
				outputChatBox("#ff0000[Error]#FFFFFF Shoma Wanted Darid Va Nemitavanid Event Besazid!",thePlayer,255,255,255,true)
			end
		else
			outputChatBox("#ff0000[Error]#FFFFFF Shoma Yek Event Sabt Karde Boodid, Saboor Bashid!",thePlayer,255,255,255,true)
		end
	else
		outputChatBox("#ff0000[Error]#FFFFFF Dar Hale Hazer Yek Event Dar Server Vojood Dare!",thePlayer,255,255,255,true)
	end
	end
end
RegisterCommand("createevent",CreateEvent)

addEvent("createEvent",true)
addEventHandler("createEvent",getRootElement(),function(thePlayer,EName,EPrize,EDesc,Type)
	for i=1,100 do
		if not PendingEvents[i] then
			PendingEvents[i] = { Name = EName , Prize = EPrize , Description = EDesc , Organizer = thePlayer, TypeEvent = Type }
			myEID[thePlayer] = i
			outputChatBox("#00ff00[Event#"..i.."]:#FFFFFF Evente #00ff00#"..i.."#ffffff Dar Server Sabt Shod , Ta Zamane Tayid Saboor Bashid!",thePlayer,255,255,255,true)
			triggerClientEvent("CloseEventPanel",thePlayer,thePlayer,255,255,255,true)
			return
		end
	end
end)


function EventList(thePlayer,cmd)
	if #PendingEvents >= 1 then
		outputChatBox("#00ff00[Event-List]#FFFFFF Liste Event Haye Sabt Shode:",thePlayer,255,255,255,true)
		for i=1,100 do
			if PendingEvents[i] then
				outputChatBox("#00ff00[Event#"..i.."]#FFFFFF Organizer: #00ff00"..getPlayerName(PendingEvents[i].Organizer).."#ffffff Name: #00ff00"..PendingEvents[i].Name.."#ffffff Prize: #00ff00$"..convertNumber(PendingEvents[i].Prize).."#ffffff Description:#00ff00 "..PendingEvents[i].Description.."#ffffff Type:#00ff00 "..PendingEvents[i].TypeEvent.."",thePlayer,255,255,255,true)
			end
		end
	else
		outputChatBox("#FF0000[Error]#FFFFFF Kasi Event Nasakhte!",thePlayer,255,255,255,true)
	end
end
RegisterCommand("events",EventList)

addEventHandler("onPlayerQuit",getRootElement(),function(quitType)
	if myEID[source] then
		if PendingEvents[myEID[source]] then
			PendingEvents[myEID[source]] = nil
			myEID[source] = nil
		end
	end
	
	if isEvent == true then
		if EventOrganizer == source then
			isEvent = false
			EventName = false
			EventPrize = false
			EventDesc = false
			EventOrganizer = false
			HiGoft = false
			EventType = false
			
			outputChatBox("#FF0000[Event]:#00FA9A Organizer Az Server Kharej Shod Va Event Be Payan Resid! ("..quitType..")",thePlayer,255,255,255,true)
			
			-- :)
			triggerClientEvent("events:CloseEventPage",thePlayer,255,255,255,true)
			
			for i,v in ipairs(getElementsByType("vehicle")) do
				if getElementData(v,"eventVehicle") == true then
					destroyElement(v)
				end
			end
		end
	end
end)

addEventHandler("onPlayerWasted",getRootElement(),function()
	if getElementData(source,"eventMember") and getElementData(source,"eventMember") == true and EventOrganizer ~= source then
		setElementData(source,"eventMember",nil)
		
		setElementFrozen(source,false)
	end
end)
function sendPlayerMessage(Str,player)
	outputChatBox(tostring(Str),player,255,255,255,true)
end

function AcceptEvent(thePlayer,cmd,ID)
if accSys:GetPlayerData(thePlayer,"pAdmin") >= 1 then
	if ID then
		local ID = math.floor(tonumber(ID))
		if ID then
			if PendingEvents[ID] then
				if isEvent == false then
					-- Loading
					local EName = PendingEvents[ID].Name
					local EPrize = PendingEvents[ID].Prize
					local EDesc = PendingEvents[ID].Description
					local EOrg = PendingEvents[ID].Organizer
					-- Setting
					isEvent = true
					EventName = EName
					EventPrize = EPrize
					EventDesc = EDesc
					EventOrganizer = EOrg
					HiGoft = false
					setElementData(EventOrganizer,"eventMember",true)
					setElementData(EventOrganizer,"organizer",true)
					
					myEID[EventOrganizer] = nil
					PendingEvents[ID] = nil
					
					
					EventStatus = 0
					triggerClientEvent("showEventAnimation",root)
					
					sendPlayerMessage("#ff0000[Event]:#00FA9A Event Jadid Sakhte Shode, Tozihat Dar #ff0000/event#00FA9A!",getRootElement())
				else
					sendPlayerMessage("#FF0000[Error]#FFFFFF Dar Hale Hazer Yek Evente Fa'al Dar Server Ast!",thePlayer)
				end
			else
				sendPlayerMessage("#FF0000[Error]#FFFFFF Eventi Ba ID "..ID.." Vojood Nadarad!",thePlayer)
			end
		else
			sendPlayerMessage("#cdcdcdSyntax: /"..cmd.." <Event-ID>",thePlayer)
		end
	else
		sendPlayerMessage("#cdcdcdSyntax: /"..cmd.." <Event-ID>",thePlayer)
	end
end
end
RegisterCommand("aevent",AcceptEvent)
RegisterCommand("acceptevent",AcceptEvent)

BadWords = {
	"iranmta",
}

function IsBadWord(Text)
	for _, word in ipairs(BadWords) do
		if string.find(string.lower(Text),string.lower(word)) then
			return true
		end
	end
	return false
end

function EventChat(thePlayer,cmd,...)
	if isEvent then
		if EventOrganizer == thePlayer or accSys:GetPlayerData(thePlayer,"pAdmin") >= 1 then
			if ... then
				local Text = table.concat({...}," ")
				if HiGoft == true then
					if not IsBadWord(Text) then
						outputChatBox("#FF0000[Event] "..getPlayerName(thePlayer)..": #00FA9A"..Text.."",src,255,255,255,true)
					else
						outputChatBox("#FF0000[Error]#FFFFFF Harfe Bad Nazan!",thePlayer,255,255,255,true)
					end
				else
					outputChatBox("#FF0000[Error]#FFFFFF Baraye Salam Kardan Dar Event Az CMD /esalam Estefade Konid!",thePlayer,255,255,255,true)
				end
			else
				outputChatBox("#cdcdcdSyntax: /"..cmd.." <Text>",thePlayer,255,255,255,true)
			end
		else
			outputChatBox("#ff0000[Error]#ffffffShoma Event Organizer Nisti!",thePlayer,255,255,255,true)
		end
	else
		outputChatBox("#ff0000[Error]#ffffffEvente Fa'ali Dar Server Vojud Nadarad!",thePlayer,255,255,255,true)
	end
end
RegisterCommand("e",EventChat)


function HiToAll(thePlayer,cmd)
	if isEvent then
		if EventOrganizer == thePlayer or accSys:GetPlayerData(thePlayer,"pAdmin") >= 1 then
			if HiGoft == false then
				outputChatBox("#FF0000[Event] "..getPlayerName(thePlayer)..": #00FA9A Salam Khedmat Player Haye Khobe iAmirM , Lotfan Ta Aamade Sazi Event Sabor Bashid . [ /event ] .",src,255,255,255,true)
				HiGoft = true
			else
				outputChatBox("#ff0000[Error]#ffffffYebar Salam Kardi Dige!",thePlayer,255,255,255,true)
			end
		else
			outputChatBox("#ff0000[Error]#ffffffShoma Event Organizer Nisti!",thePlayer,255,255,255,true)
		end
	else
		outputChatBox("#ff0000[Error]#ffffffEvente Fa'ali Dar Server Vojud Nadarad!",thePlayer,255,255,255,true)
	end
end
RegisterCommand("esalam",HiToAll)

function StopEVENT(thePlayer,cmd)
	if isEvent then
		if EventOrganizer == thePlayer or accSys:GetPlayerData(thePlayer,"pAdmin") >= 1 then
			isEvent = false
			EventName = false
			EventPrize = false
			EventDesc = false
			EventOrganizer = false
			HiGoft = false
			EventType = false
			outputChatBox("#FF0000[Event]:#00FA9A Event Be Payan Resid!",src,255,255,255,true)
			triggerClientEvent("events:CloseEventPage",thePlayer,255,255,255,true)
			for index,adama in ipairs(getElementsByType("player")) do
			if getElementData(adama,"loggedIn") == true then
			if getElementData(adama,"eventMember") == true then
			setElementFrozen(adama,false)
			toggleAllControls ( adama, true)
			end
			end
			end
			for i,v in ipairs(getElementsByType("vehicle")) do
				if getElementData(v,"eventVehicle") == true then
					destroyElement(v)
				end
			end
			SyncAllPlayersForEvent()
		else
			outputChatBox("#ff0000[Error]#ffffffShoma Event Organizer Nisti!",thePlayer,255,255,255,true)
		end
	else
		outputChatBox("#ff0000[Error]#ffffffEvente Fa'ali Dar Server Vojud Nadarad!",thePlayer,255,255,255,true)
	end
end
RegisterCommand("stopevent",StopEVENT)


function ShowEVENT(thePlayer,cmd)
	if cmd then
		if isEvent == true then
			-- Loading
			local EName = EventName
			local EPrize = EventPrize
			local EDesc = EventDesc
			local EOrg = EventOrganizer
			local EORGName = getPlayerName(EOrg)
			local OrganizerID = getElementData(EOrg,"ID")
			local PNum = #GetEventMembers()
			local TypeEvent = EventType
			
			-- Sending To Clients ...
			triggerClientEvent("showEventPageForPlayer",thePlayer,thePlayer,EName,EPrize,EDesc,EOrg,EORGName,OrganizerID,PNum,TypeEvent)
			
		else
			outputChatBox("#ff0000[Error]:#FFFFFF Evente Fa'ali Dar Server Vojood Nadarad!",thePlayer,255,255,255,true)
		end
	end
end
RegisterCommand("event",ShowEVENT)
RegisterCommand("showevent",ShowEVENT)

function ToggleEventStatus(thePlayer,cmd)
	if isEvent then
		if EventOrganizer == thePlayer or accSys:GetPlayerData(thePlayer,"pAdmin") >= 1 then
			if EventCanOpen == 1 then
				if EventStatus == 0 then
					EventStatus = 1
					outputChatBox("#ff0000[Event]#ffffff Joine Event #00ff00Baz#FFFFFF Shod!",src,255,255,255,true)
				else
					EventStatus = 0
					outputChatBox("#ff0000[Event]#ffffff Joine Event #ff0000Baste#FFFFFF Shod!",src,255,255,255,true)
				end
			else
				outputChatBox("#ff0000[Error]#ffffffAval Locatione Event Ro Entekhab Konid! [/epos]",thePlayer,255,255,255,true)
			end
		else
			outputChatBox("#ff0000[Error]#ffffffShoma Event Organizer Nisti!",thePlayer,255,255,255,true)
		end
	else
		outputChatBox("#ff0000[Error]#ffffffEvente Fa'ali Dar Server Vojud Nadarad!",thePlayer,255,255,255,true)
	end
end
RegisterCommand("ejoin",ToggleEventStatus)


function SetEventPosition(thePlayer,cmd)
	if isEvent then
		if EventOrganizer == thePlayer or accSys:GetPlayerData(thePlayer,"pAdmin") >= 1 then
			--if isPedOnGround(thePlayer) then
				if not isElementInWater(thePlayer) then
					local X,Y,Z = getElementPosition(thePlayer)
					local RotX,RotY,RotZ = getElementRotation(thePlayer)
					local Interior = getElementInterior(thePlayer)
					local Dimension = getElementDimension(thePlayer)
					
					EventX = X
					EventY = Y
					EventZ = Z
					EventRotX = RotX
					EventRotY = RotY
					EventRotZ = RotZ
					EventInterior = Interior
					EventDimension = Dimension
					
					EventCanOpen = 1
					
					outputChatBox("#ff0000[Event]#ffffffInja Baraye Locatione Event Set Shod!",thePlayer,255,255,255,true)
				else
					outputChatBox("#ff0000[Error]#ffffffTooye Ab Nemishe Set Position Kard!",thePlayer,255,255,255,true)
				end
		--	else
			--	outputChatBox("#ff0000[Error]#ffffffBayad Rooye Zamin Bashid!",thePlayer,255,255,255,true)
			--end
		else
			outputChatBox("#ff0000[Error]#ffffffShoma Event Organizer Nisti!",thePlayer,255,255,255,true)
		end
	else
		outputChatBox("#ff0000[Error]#ffffffEvente Fa'ali Dar Server Vojud Nadarad!",thePlayer,255,255,255,true)
	end
end
RegisterCommand("epos",SetEventPosition)

addEvent("onPlayerJoinEvent",true)
addEventHandler("onPlayerJoinEvent",getRootElement(),function(thePlayer)
	if isEvent == true then
		if EventStatus == 1 then
			TeleportPlayerToEvent(thePlayer)
		else
			triggerClientEvent("events:JoinBastas",thePlayer,255,255,255,true)
		end
	else
		outputChatBox("#ff0000[Error]#ffffffEvente Fa'ali Dar Server Vojud Nadarad!",thePlayer,255,255,255,true)
		triggerClientEvent("events:CloseEventPage",thePlayer,255,255,255,true)
	end
end)

function JoinEVENT(thePlayer)
	if isEvent == true then
		if EventStatus == 1 then
			TeleportPlayerToEvent(thePlayer)
		else
			outputChatBox("#ff0000[Error]#ffffff Joine Event Bastas!",thePlayer,255,255,255,true)
			triggerClientEvent("events:JoinBastas",thePlayer,255,255,255,true)
		end
	else
		outputChatBox("#ff0000[Error]#ffffffEvente Fa'ali Dar Server Vojud Nadarad!",thePlayer,255,255,255,true)
		triggerClientEvent("events:CloseEventPage",thePlayer,255,255,255,true)
	end
end
RegisterCommand("gotoevent",JoinEVENT)
RegisterCommand("joinevent",JoinEVENT)

JoinTimer = {}

function TeleportPlayerToEvent(thePlayer)
	if not JoinTimer[thePlayer] then
		--if not getElementData(thePlayer,"eventMember") then
			if not isPedInVehicle(thePlayer) then
				if getPlayerWantedLevel(thePlayer) == 0 then
					if accSys:GetPlayerData(thePlayer,"pJail") == 0 then
						if not getElementData(thePlayer,"Sleep") then
							fadeCamera(thePlayer,false,0.1)
							setElementData(thePlayer,"eventMember",true)
							JoinTimer[thePlayer] = setTimer(function(thePlayer)
								setElementPosition(thePlayer,EventX,EventY,EventZ)
								setElementRotation(thePlayer,EventRotX,EventRotY,EventRotZ)
								setElementInterior(thePlayer,EventInterior)
								setElementDimension(thePlayer,EventDimension)
								takeAllWeapons(thePlayer)
							    setPedOnFire(thePlayer, false)
								outputChatBox("#ff0000[Event]:#FFFFFF Shoma Be Event Vared Shodi!",thePlayer,255,255,255,true)
								fadeCamera(thePlayer,true,0.1)
								
								triggerClientEvent("events:CloseEventPage",thePlayer,255,255,255,true)
								
								triggerClientEvent("events:RefreshPlayersForEveryone",thePlayer,thePlayer,#GetEventMembers())
								JoinTimer[thePlayer] = nil
							end,500,1,thePlayer,255,255,255,true)
						else
							outputChatBox("#ff0000[Error]#FFFFFF Shoma Vaghti Khabidi Nemitooni Beri Event!",thePlayer,255,255,255,true)
						end
					else
						outputChatBox("#ff0000[Error]#FFFFFF Shoma Dar Zendan Hasti!",thePlayer,255,255,255,true)
					end
				else
					outputChatBox("#ff0000[Error]#FFFFFF Ba Wanted Nemitavanid Dar Event Sherkat Konid!",thePlayer,255,255,255,true)
				end
			else
				outputChatBox("#ff0000[Error]#FFFFFF Az Khodro'e Khod Piyade Shavid!",thePlayer,255,255,255,true)
			end
		--else
		--	--outputChatBox("#ff0000[Error]#FFFFFF Shoma Dar Event Hasti!",thePlayer,255,255,255,true)
		--end
	end
end

function EHealCommand(thePlayer,cmd,whatAmount)
	if isEvent then
		if EventOrganizer == thePlayer or accSys:GetPlayerData(thePlayer,"pAdmin") >= 1 then
			if whatAmount then
				local whatAmount = math.floor(tonumber(whatAmount))
				if whatAmount >= 1 and whatAmount <= 100 then
					for index,EPlayers in ipairs(getElementsByType("player")) do
						if getElementData(EPlayers,"loggedIn") == true then

						if getElementData(EPlayers,"eventMember") == true then
							setElementHealth(EPlayers,whatAmount)
						end
					end
					end
					
					outputChatBox("#ff0000[Event]#FFFFFF Heale Tamamie Player Haye Event Be #00ff00"..whatAmount.."#FFFFFF Set Shod!",thePlayer,255,255,255,true)
				else
					outputChatBox("#FF0000[Error]:#FFFFFF Heale Afrad Ro Nemishe Be 0 Set Kard, Baraye Inkar: /ekill <All or PartofName/ID>",thePlayer,255,255,255,true)
				end
			else
				outputChatBox("#cdcdcdSyntax: /eheal <Amount>",thePlayer,255,255,255,true)
			end
		else
			outputChatBox("#ff0000[Error]#ffffffShoma Event Organizer Nisti!",thePlayer,255,255,255,true)
		end
	else
		outputChatBox("#ff0000[Error]#ffffffEvente Fa'ali Dar Server Vojud Nadarad!",thePlayer,255,255,255,true)
	end
end
RegisterCommand("eheal",EHealCommand)

function EggCommand(thePlayer,cmd,target,gunid,ammo)
	if isEvent then
		if EventOrganizer == thePlayer or accSys:GetPlayerData(thePlayer,"pAdmin") >= 1 then
			if target and gunid and ammo then
				local finalTarget = tostring(target)
				local gunid = tonumber(gunid)
				local ammo = tonumber(ammo)
				if ammo >= 1 and ammo <= 1000 then
					if getWeaponNameFromID(gunid) then
						if string.lower(finalTarget) == "all" then
							for index,EPlayers in ipairs(getElementsByType("player")) do
								if getElementData(EPlayers,"eventMember") == true then
									giveWeapon(EPlayers,gunid,ammo,true)
								end
							end
							outputChatBox("#FF0000[Event]#FFFFFF Be Tamamie Player Haye Event #00ff00"..getWeaponNameFromID(gunid).."#FFFFFF Ba #00ff00"..ammo.."#FFFFFF Tir Dade Shod!",src,255,255,255,true)
						else
							local taraf = coreSys:findPlayer(thePlayer,target)
							if taraf then
								giveWeapon(taraf,gunid,ammo,true)
								
								outputChatBox("#00ff00[Event-Organizer]:#FFFFFF Shoma Be #00ff00"..getPlayerName(taraf).."("..getElementData(taraf,"ID")..")#FFFFFF Gune #00ff00"..getWeaponNameFromID(gunid).."#ffffff Ba #00ff00"..ammo.."#FFFFFF Tir Dadi!",thePlayer,255,255,255,true)
								outputChatBox("#00ff00[Event-Organizer]:#FFFFFF Organizer #00ff00"..getPlayerName(thePlayer).."("..getElementData(thePlayer,"ID")..")#FFFFFF Gune #00ff00"..getWeaponNameFromID(gunid).."#ffffff Ba #00ff00"..ammo.."#FFFFFF Tir Be Shoma Dad!",taraf)
							end
						end
					else
						outputChatBox("#FF0000[Error]#FFFFFF In ID'e Gun Sahih Nemibashad!",thePlayer,255,255,255,true)
					end
				else
					outputChatBox("#FF0000[Error]#FFFFFFIn Meghdare Tir Mojaz Nemibashad!",thePlayer,255,255,255,true)
				end
			else
				outputChatBox("#cdcdcdSyntax: /egg <All (or) PartofName/ID> <GunID> <Ammo>",thePlayer,255,255,255,true)
			end
		else
			outputChatBox("#ff0000[Error]#ffffffShoma Event Organizer Nisti!",thePlayer,255,255,255,true)
		end
	else
		outputChatBox("#ff0000[Error]#ffffffEvente Fa'ali Dar Server Vojud Nadarad!",thePlayer,255,255,255,true)
	end
end
RegisterCommand("egg",EggCommand)

function EVehCommand(thePlayer,cmd,vehID)
	if isEvent == true then
		if EventOrganizer == thePlayer or accSys:GetPlayerData(thePlayer,"pAdmin") >= 1 then
			if vehID then
				if IsValidVehicle(tonumber(vehID)) then
					local x , y , z = getElementPosition(thePlayer)
					local r = getPedRotation ( thePlayer )
					local x = x - math.sin ( math.rad ( r ) ) * 3.5
					local y = y + math.cos ( math.rad ( r ) ) * 3.5
					local NowCar = createVehicle(tonumber(vehID),x,y,z)
					setElementRotation(NowCar,0,0,r)
					setElementData(NowCar,"eventVehicle",true)
					if VehiclesStatus == 1 then
						setElementFrozen(NowCar,true)
					end
				else
					outputChatBox("#cdcdcdSyntax: /eveh <Veh-ID>",thePlayer,255,255,255,true)
				end
			else
				outputChatBox("#cdcdcdSyntax: /eveh <Veh-ID>",thePlayer,255,255,255,true)
			end
		else
			outputChatBox("#ff0000[Error]#ffffffShoma Event Organizer Nisti!",thePlayer,255,255,255,true)
		end
	else
		outputChatBox("#ff0000[Error]#ffffffEvente Fa'ali Dar Server Vojud Nadarad!",thePlayer,255,255,255,true)
	end
end
RegisterCommand("eveh",EVehCommand)


function EDvCommand(thePlayer,cmd)
	if isEvent == true then
		if EventOrganizer == thePlayer or accSys:GetPlayerData(thePlayer,"pAdmin") >= 1 then
			if isPedInVehicle(thePlayer) then
				local car = getPedOccupiedVehicle(thePlayer)
				if getElementData(car,"eventVehicle") == true then
					destroyElement(car)
					outputChatBox("#ff0000[Event]:#FFFFFFIn Khodro Delete Shod!",thePlayer,255,255,255,true)
				else
					outputChatBox("#ff0000[Error]#ffffff In Khodro Male Event Nist!",thePlayer,255,255,255,true)
				end
			else
				outputChatBox("#ff0000[Error]#ffffff Ebteda Savare yek Khodro Shavid!",thePlayer,255,255,255,true)
			end
		else
			outputChatBox("#ff0000[Error]#ffffffShoma Event Organizer Nisti!",thePlayer,255,255,255,true)
		end
	else
		outputChatBox("#ff0000[Error]#ffffffEvente Fa'ali Dar Server Vojud Nadarad!",thePlayer,255,255,255,true)
	end
end
RegisterCommand("edv",EDvCommand)


function EVehCommand(thePlayer,cmd,whatFreeze)
	if isEvent == true then
		if EventOrganizer == thePlayer or accSys:GetPlayerData(thePlayer,"pAdmin") >= 1 then
			if whatFreeze then
				local finalWhat = tostring(whatFreeze)
				if string.lower(finalWhat) == "veh" then
					if VehiclesStatus == 1 then
						for index,vehs in ipairs(getElementsByType("vehicle")) do
							if getElementData(vehs,"eventVehicle") == true then
								setElementFrozen(vehs,false)
							end
						end
						VehiclesStatus = 0
						outputChatBox("#FF0000[Event]:#FFFFFF Tamamie Khodro Haye Event#00ff00 Unfreeze#FFFFFF Shodand!",src,255,255,255,true)
					else
						for index,vehs in ipairs(getElementsByType("vehicle")) do
							if getElementData(vehs,"eventVehicle") == true then
								setElementFrozen(vehs,true)
							end
						end
						VehiclesStatus = 1
						outputChatBox("#FF0000[Event]:#FFFFFF Tamamie Khodro Haye Event#ff0000 Freeze#FFFFFF Shodand!",src,255,255,255,true)
					end
				elseif string.lower(finalWhat) == "player" then
					if PlayersStatus == 1 then
						for index,adama in ipairs(getElementsByType("player")) do
							if getElementData(adama,"eventMember") == true then
								setElementFrozen(adama,false)
								toggleAllControls ( adama, true)
							end
						end
						PlayersStatus = 0
						outputChatBox("#FF0000[Event]:#FFFFFF Tamamie Player Haye Event#00ff00 Unfreeze#FFFFFF Shodand!",src,255,255,255,true)
					else
						for index,adama in ipairs(getElementsByType("player")) do
							if getElementData(adama,"eventMember") == true then
								setElementFrozen(adama,true)
								toggleAllControls ( adama, false, true, false)
							end
						end
						PlayersStatus = 1
						outputChatBox("#FF0000[Event]:#FFFFFF Tamamie Player Haye Event#ff0000 Freeze#FFFFFF Shodand!",src,255,255,255,true)
					end
				else
					outputChatBox("#cdcdcdSyntax: /efreeze <Veh-Player>",thePlayer,255,255,255,true)
				end
			else
				outputChatBox("#cdcdcdSyntax: /efreeze <Veh-Player>",thePlayer,255,255,255,true)
			end
		else
			outputChatBox("#ff0000[Error]#ffffffShoma Event Organizer Nisti!",thePlayer,255,255,255,true)
		end
	else
		outputChatBox("#ff0000[Error]#ffffffEvente Fa'ali Dar Server Vojud Nadarad!",thePlayer,255,255,255,true)
	end
end
RegisterCommand("efreeze",EVehCommand)


function EventJetpack(thePlayer,cmd)
	if EventOrganizer == thePlayer or accSys:GetPlayerData(thePlayer,"pAdmin") >= 1 then
		if doesPedHaveJetPack(thePlayer) then
			removePedJetPack(thePlayer)
		else
			givePedJetPack(thePlayer)
		end
	else
		outputChatBox("#ff0000[Error]#ffffffShoma Event Organizer Nisti!",thePlayer,255,255,255,true)
	end
end
RegisterCommand("ejp",EventJetpack)


addCommandHandler("efreezep",
function ( thePlayer, command, yaru )
if EventOrganizer == thePlayer or accSys:GetPlayerData(thePlayer,"pAdmin") >= 1 then
if yaru then
	local taraf = miscSys:findPlayer ( thePlayer,yaru )
    if getElementData(taraf,"eventMember") == true then
	setElementFrozen(taraf, true)
	toggleAllControls ( taraf, false, true, false)
	outputChatBox("#ff0000[Event Organizer]: #00f566Shoma Player "..getPlayerName(taraf).." Ra Freeze Kardid.", thePlayer, 255, 255, 255, true)
	outputChatBox("#00ff00[Tavajoh]: #ffffffOrganizer #00ff00" .. getPlayerName(thePlayer) .. " #ffffffShoma Ra Freeze Kard!", taraf, 255, 255, 255, true)
	end
	else
		outputChatBox("#C0C0C0Bezan: /efreezep <PartOfName/ID>", thePlayer, 255, 255, 255, true)
	end
	else
	outputChatBox("#ff0000✖️ #ffffffShoma Event Organizer Nistid!", thePlayer, 255, 255, 255, true)
	end
end
)


addCommandHandler("eunfreeze",
function ( thePlayer, command,yaru )
	if EventOrganizer == thePlayer or accSys:GetPlayerData(thePlayer,"pAdmin") >= 1 then
	if yaru then
		local taraf = miscSys:findPlayer( thePlayer,yaru )
		if getElementData(taraf,"eventMember") == true then
			setElementFrozen(taraf, false)
			toggleAllControls ( taraf,  true)
			outputChatBox("#ff0000[Event Organizer]: #00f566Shoma Player "..getPlayerName(taraf).." Ra UnFreeze Kardid.", thePlayer, 255, 255, 255, true)
			outputChatBox("#00ff00[Tavajoh]: #ffffffOrganizer #00ff00" .. getPlayerName(thePlayer) .. " #ffffffShoma Ra UnFreeze Kard!", taraf, 255, 255, 255, true)
		end
	else
		outputChatBox("#C0C0C0Bezan: /eunfreezep <PartOfName/ID>", thePlayer, 255, 255, 255, true)
	end
	else
		outputChatBox("#ff0000✖️ #ffffffShoma Event Organizer Nistid!", thePlayer, 255, 255, 255, true)
	end
end
)

addCommandHandler("esethpall",
function ( thePlayer, command, hp)
local hpnumber = hp
if EventOrganizer == thePlayer or accSys:GetPlayerData(thePlayer,"pAdmin") >= 1 then
if hpnumber then
		for _, p in pairs( getElementsByType 'player' ) do
			if p then
					if getElementData(p,"eventMember") == true then
					setElementHealth ( p, hpnumber )
					end
				end
			end
	outputChatBox("#ff0000[Event Organizer]: #00f566Healthe Tamami Player Haye Dakhel Event Be "..hpnumber.." Set Shod.", src, 255, 255, 255, true)
	else
		outputChatBox("#C0C0C0Bezan: /esethpall <Value>", thePlayer, 255, 255, 255, true)
	end
else
	outputChatBox("#ff0000✖️ #ffffffShoma Event Organizer Nistid!", thePlayer, 255, 255, 255, true)
end
end)



function ETakeCommand(thePlayer,cmd,target)
	if isEvent then
		if EventOrganizer == thePlayer or accSys:GetPlayerData(thePlayer,"pAdmin") >= 1 then
			if target then
				local finalTarget = tostring(target)
				if string.lower(finalTarget) == "all" then
					for index,EPlayers in ipairs(getElementsByType("player")) do
						if getElementData(EPlayers,"eventMember") == true then
							takeAllWeapons(EPlayers)
							sendPlayerMessage("#FF0000Aslahe Haye Shoma Tavasote "..getPlayerName(thePlayer).." Take Shodand.",EPlayers)
						end
					end
					sendPlayerMessage("#FF0000Take Shod.",thePlayer)
				else
					local taraf = coreSys:findPlayer(thePlayer,target)
					if taraf then
						takeAllWeapons(taraf)
						sendPlayerMessage("#FF0000Take Shod.",thePlayer)						
						sendPlayerMessage("#FF0000Aslahe Haye Shoma Tavasote "..getPlayerName(thePlayer).." Take Shodand.",taraf)
					end
				end
			else
				sendPlayerMessage("#cdcdcdSyntax: /etake <All (or) PartofName/ID>",thePlayer)
			end
		else
			sendPlayerMessage("#ff0000[Error]#ffffffShoma Event Organizer Nisti!",thePlayer)
		end
	else
		sendPlayerMessage("#ff0000[Error]#ffffffEvente Fa'ali Dar Server Vojud Nadarad!",thePlayer)
	end
end
RegisterCommand("etake",ETakeCommand)


function Test(thePlayer,cmd)
if accSys:GetPlayerData(thePlayer,"pAdmin") >= 1 then
for index,adama in ipairs(getElementsByType("player")) do
if getElementData(adama,"loggedIn") == true then
setPlayerNametagText(adama,""..getPlayerName(adama).. "("..getElementData(adama,"ID")..")")
end
end
end
end
RegisterCommand("testaha",Test)

-----------------------
addCommandHandler("eventhelp",function(thePlayer,cmd,...)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 0 then
			sendPlayerMessage("#ff0000**[By Thunderking] **",thePlayer,255,255,255,true)
			sendPlayerMessage("#ff0000** #00FA9A/createevent #ffff00-- #ff0000Sakht Event **",thePlayer,255,255,255,true)
			sendPlayerMessage("#ff0000** #00FA9A/stopevent #ffff00-- #ff0000Bastan Event **",thePlayer,255,255,255,true)
			sendPlayerMessage("#ff0000** #00FA9A/etake <All (or) PartofName/ID> #ffff00-- #ff0000Take Kardan Gun Ha **",thePlayer,255,255,255,true)
			sendPlayerMessage("#ff0000** #00FA9A/esethpall #ffff00-- #ff0000Set Kardan HP Hame Player Haye Event **",thePlayer,255,255,255,true)
			sendPlayerMessage("#ff0000** #00FA9A/unfreeze <PartofName/ID> #ffff00-- #ff0000Unfreeze Kardan Player **",thePlayer,255,255,255,true)
			sendPlayerMessage("#ff0000** #00FA9A/efreeze <Veh-Player> #ffff00-- #ff0000Unfreeze Kardan Player Ya Mashin Ha **",thePlayer,255,255,255,true)
			sendPlayerMessage("#ff0000** #00FA9A/ejp #ffff00-- #ff0000Faal Kardan Jet Pack **",thePlayer,255,255,255,true)
			sendPlayerMessage("#ff0000** #00FA9A/eveh #ffff00-- #ff0000Spawn Kardan Mashin **",thePlayer,255,255,255,true)
			sendPlayerMessage("#ff0000** #00FA9A/edv #ffff00-- #ff0000Pak Kardan Mashin **",thePlayer,255,255,255,true)
			sendPlayerMessage("#ff0000** #00FA9A/egg <All (or) PartofName/ID> <GunID> <Ammo> #ffff00-- #ff0000Dadan Gun Be Player **",thePlayer,255,255,255,true)
			sendPlayerMessage("#ff0000** #00FA9A/eheal <Amount> #ffff00-- #ff0000Dadan Heal Be Player **",thePlayer,255,255,255,true)
			sendPlayerMessage("#ff0000** #00FA9A/epos #ffff00-- #ff0000Set Kardan Pos Be Player **",thePlayer,255,255,255,true)
			sendPlayerMessage("#ff0000** #00FA9A/ejoin #ffff00-- #ff0000Baz Kardan Va Bastan Join Event **",thePlayer,255,255,255,true)
			sendPlayerMessage("#ff0000** #00FA9A/esalam #ffff00-- #ff0000Salam Kardan Be Player Haye Online **",thePlayer,255,255,255,true)
			sendPlayerMessage("#ff0000** #00FA9A/e <Text> #ffff00-- #ff0000Chat Kardan Dar Event **",thePlayer,255,255,255,true)
			sendPlayerMessage("#ff0000** #00FA9A/aevent <Id Event> <Text> #ffff00-- #ff0000Ghablob Kardan Event **",thePlayer,255,255,255,true)

		end
end)
-----------------------