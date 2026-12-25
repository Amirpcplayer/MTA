local accSys = exports["[4L]Accounts"]
local adminSys = exports["[4L]Staff"]
local notfSys = exports["[4L]Notification"]
local miscSys = exports["[4L]Core"]
local inventory = exports["[4L]Inventory"]
local dbpTime = 500

gate = {}
function sendPlayerMessage(Str,player)
outputChatBox(tostring(Str),player,255,255,255,true)
end
gateData = {}

function createGates()
	local xml = xmlLoadFile("gates.xml")
	local xmlRoot = xmlFindChild (xml,"config",0)
    if (xmlRoot) then
        for i,v in ipairs (xmlNodeGetChildren(xmlRoot)) do
			local gActive = xmlNodeGetAttribute(v, "gActive")
	        if gActive == "yes" then
				local x,y,z = xmlNodeGetAttribute(v, "gX"),xmlNodeGetAttribute(v, "gY"),xmlNodeGetAttribute(v, "gZ")
				local left = xmlNodeGetAttribute(v, "gLeft")
				local owner = xmlNodeGetAttribute(v, "gOwner")
				local ramz = tostring(xmlNodeGetAttribute(v, "gKey"))
				local id = xmlNodeGetAttribute(v, "gID")
				local gatesh = xmlNodeGetAttribute(v, "gModel")
				local rz = xmlNodeGetAttribute(v, "gRotZ")
				
				gate[i] = createObject(tonumber(gatesh),tonumber(x),tonumber(y),tonumber(z))
				setElementRotation(gate[i],0,0,rz,"default",true)
				gateData[gate[i]] = {}
				
				gateData[gate[i]]["Left"] = tonumber(left)
				gateData[gate[i]]["Owner"] = tonumber(owner)
				gateData[gate[i]]["Password"] = ramz
				gateData[gate[i]]["ID"] = tonumber(id)
				gateData[gate[i]]["Model"] = tonumber(gatesh)
				gateData[gate[i]]["Rotation"] = tonumber(rz)
				gateData[gate[i]]["Status"] = 0
				
				gatetimer[gate[i]] = {}
				outputDebugString("Loaded "..i.." Gates")
			end
		end
	end
	xmlSaveFile(xml)
	xmlUnloadFile(xml)
end

gatetimer = {}

addCommandHandler("openg",function(thePlayer,cmd,pw)
	if pw then
		local key = pw
		if key then
			for index,objs in ipairs(getElementsByType("object")) do
				if gateData[objs] then
					local ox,oy,oz = getElementPosition(objs)
					local x,y,z = getElementPosition(thePlayer)
					if getDistanceBetweenPoints3D(ox,oy,oz,x,y,z) < 15 then
						if tostring(key) == tostring(gateData[objs]["Password"]) then
							if tonumber(gateData[objs]["Status"]) == 0 then
								local enqadrMirePayin = tonumber(gateData[objs]["Left"])
								local x,y,z = getElementPosition(objs)
								local finalLeft = z - enqadrMirePayin
								outputChatBox("Gate ID "..gateData[objs]["ID"].." Baz Shod",thePlayer,0,255,0)
								moveObject(objs,2000,ox,oy,finalLeft,0,0,0,"InOutQuad")
								
								gateData[objs]["Status"] = 1
								
								gatetimer[objs][1] = setTimer(function(objs)
									moveObject(objs,2000,ox,oy,oz)
									gatetimer[objs][1] = nil
								end,5000,1,objs)
								
								gatetimer[objs][2] = setTimer(function(objs)
									gateData[objs]["Status"] = 0
									gatetimer[objs][2] = nil
								end,7500,1,objs)
							end
						else
							outputChatBox("#ff0000Ramze Vorood Eshtebah Mibashad!",thePlayer,255,255,255,true)
							return false
						end
					end
				end
			end
		else
			outputChatBox("#CDCDCDSyntax: /openg <Password>",thePlayer,255,255,255,true)
		end
	else
		outputChatBox("#CDCDCDSyntax: /openg <Password>",thePlayer,255,255,255,true)
	end
end)

addCommandHandler("cgp",function(thePlayer,cmd,pw)
	if pw then
		local key = tostring(pw)
		if key then
			for _,objs in ipairs(getElementsByType("object")) do
				if gateData[objs] then	
					local ox,oy,oz = getElementPosition(objs)
					local x,y,z = getElementPosition(thePlayer)
					if getDistanceBetweenPoints3D(ox,oy,oz,x,y,z) < 15 then
						local myXMl = xmlLoadFile("gates.xml")
						local xmlRootss = xmlFindChild (myXMl,"config",0)
						if (xmlRootss) then
							for i,v in ipairs (xmlNodeGetChildren(xmlRootss)) do
								if tonumber(xmlNodeGetAttribute(v,"gID")) == tonumber(gateData[objs]["ID"]) then
									local ownereshe = tonumber(xmlNodeGetAttribute(v,"gOwner"))
									if ownereshe == tonumber(accSys:GetPlayerData(thePlayer,"pID")) then
										xmlNodeSetAttribute(v,"gKey",tostring(key))
										gateData[objs]["Password"] = tostring(key)
										outputChatBox("#00ff00[Done]:#ffffff Passworde Gate be "..key.." Taghir Yaft!",thePlayer,255,255,255,true)
										xmlSaveFile(myXMl)
										xmlUnloadFile(myXMl)
										return
									end
								end
							end
						end
						xmlSaveFile(myXMl)
						xmlUnloadFile(myXMl)
					end
				end
			end
		else
			outputChatBox("#CDCDCDSyntax: /cgp <New-Password>",thePlayer,255,255,255,true)
		end
	else
		outputChatBox("#CDCDCDSyntax: /cgp <New-Password>",thePlayer,255,255,255,true)
	end
end)

createGates()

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


-- Benzin



-- Defines


buttonPressed = {}
buttonTimer = {}

vehBrake = {}

function getElementSpeed(element,unit)
	if (unit == nil) then unit = 0 end
	if (isElement(element)) then
		local x,y,z = getElementVelocity(element)
		if (unit=="mph" or unit==1 or unit =='1') then
			return (x^2 + y^2 + z^2) ^ 0.5 * 100
		else
			return (x^2 + y^2 + z^2) ^ 0.5 * 1.8 * 100
		end
	else
		outputDebugString("Not an element. Can't get speed")
		return false
	end
end

myCol = {}
colSpeed = {}
colMaker = {}

addCommandHandler("speedc",function(thePlayer,cmd,Speed)
	if tonumber(accSys:GetPlayerData(thePlayer,"pFaction")) == 1 then
		if Speed then
			local SpeedNum = tonumber(Speed)
			if SpeedNum then
				if not myCol[thePlayer] then
					if isPedInVehicle(thePlayer) then
						local mycar = getPedOccupiedVehicle(thePlayer)
						if getElementModel(mycar) == 596 then
							if getVehicleEngineState(mycar) == false then
								local X,Y,Z = getElementPosition(thePlayer)
								setElementVelocity(mycar,0,0,0)
								myCol[thePlayer] = createMarker(X,Y,Z,"cylinder",15,0,0,0,0)
								colSpeed[myCol[thePlayer]] = SpeedNum
								colMaker[myCol[thePlayer]] = thePlayer
								sendPlayerMessage("#ff0000[SpeedC]:#FFFFFF SpeedCamera Fa'al Shod, Sorat: "..SpeedNum.."",thePlayer,255,255,255,true)
								addEventHandler("onMarkerHit",myCol[thePlayer],function(hitElement)
									if colSpeed[source] then
										if isElement(hitElement) then
											if getElementType(hitElement) == "player" then
												if isPedInVehicle(hitElement) then
													local HisCar = getPedOccupiedVehicle(hitElement)
													local speedX, speedY, speedZ = getElementVelocity(hitElement)
													local actualSpeed = (speedX^2 + speedY^2 + speedZ^2)^(0.5) 
													local KMH = math.floor(actualSpeed*180)
													if tonumber(KMH) >= tonumber(colSpeed[source]) then
														if colMaker[source] then
															sendPlayerMessage("#ff0000[Speed-Camera]:#FFFFFF Doorbin'e Control Sorat Az Shoma Ba Sorate #ff0000"..tonumber(KMH).."KM/H#ffffff Aks Gereft!",hitElement,255,255,255,true)
															sendPlayerMessage("#ff0000[Speed-Camera]:#FFFFFF Doorbin'e Control Sorat Az #ff0000"..getPlayerName(hitElement).."#ffffff Ba Sorate #ff0000"..tonumber(KMH).."KM/H#ffffff Aks Gereft!",colMaker[source],255,255,255,true)
														end
													end
												end
											end
										end
									end
								end)
							else
								sendPlayerMessage("#ff0000[Error]:#FFFFFF Lotfan Khodro Ra Khamoosh Konid!",thePlayer,255,255,255,true)
							end
						else
							sendPlayerMessage("#ff0000[Error]:#FFFFFF Faghat Bayad Ba Khodro Benz Bashid!",thePlayer,255,255,255,true)
						end
					else
						sendPlayerMessage("#ff0000[Error]:#FFFFFF Ebteda Savare Yek Khodro Shavid!",thePlayer,255,255,255,true)
					end
				else
					sendPlayerMessage("#FF0000[Error]:#FFFFFF Speed Camera Az Ghabl Fa'al Boode Ast!",thePlayer,255,255,255,true)
				end
			else
				sendPlayerMessage("Syntax: /speedc <Speed>",thePlayer,205,205,205,true)
			end
		else
			sendPlayerMessage("Syntax: /speedc <Speed>",thePlayer,205,205,205,true)
		end
	else
		sendPlayerMessage("#ff0000[Error]:#FFFFFF Faghat Police Department Mitoone Az In Cmd Estefade Kone!",thePlayer,255,255,255,true)
	end
end)






rentsys = exports["[4L]Rent"]

function fuelHandler(khodro)
	if khodro and isElement(khodro) then
		if not getElementData(khodro,"fuel") then
			setElementData(khodro,"fuel",100)
		end
		if tonumber(getVehSpeed(khodro,1)) >= 0 and tonumber(getVehSpeed(khodro,1)) <= 100 then return end 
		local vehicleFuel = tonumber(getElementData(khodro,"fuel"))
		if vehicleFuel >= 0 then
			local vehicleSpeed = tonumber(getVehSpeed(khodro,1))
			local exchange = tonumber(vehicleSpeed) / 250
			setElementData(khodro,"fuel",tonumber(vehicleFuel) - exchange)
			
			if tonumber(getElementData(khodro,"fuel")) <= 2 then
				setElementData(khodro,"fuel",tonumber(0))
				if getVehicleController(khodro) then
					local thePlayer = getVehicleController(khodro)
					sendPlayerMessage("#FF0000Benzin Tamoom Shod.",thePlayer)
					if fuel_timer[khodro] then
						if isTimer(fuel_timer[khodro]) then
							killTimer(fuel_timer[khodro])
						end
						fuel_timer[khodro] = nil
					end 
					setVehicleEngineState(khodro,false)
				end
			end
		end
	end
end

addEventHandler("onVehicleEnter",getRootElement(),function(thePlayer,seat,jacked)
	local veh = source
	if getElementData(veh,"fuel") and tonumber(getElementData(veh,"fuel")) <= 1 then
		if fuel_timer[veh] then
			if isTimer(fuel_timer[veh]) then
				killTimer(fuel_timer[veh])
			end
			fuel_timer[veh] = nil
		end
		setVehicleEngineState(veh,false)
		return
	end
	if seat == 0 then
		if fuel_timer[veh] then
			if isTimer(fuel_timer[veh]) then
				killTimer(fuel_timer[veh])
			end
			fuel_timer[veh] = nil
		end
		fuel_timer[veh] = setTimer(fuelHandler,10000,0,veh)
	end
end)

addEventHandler("onVehicleExit",getRootElement(),function(thePlayer,seat,jacked)
	if seat == 0 then
		local veh = source
		if fuel_timer[veh] then
			if isTimer(fuel_timer[veh]) then
				killTimer(fuel_timer[veh])
			end
			fuel_timer[veh] = nil
		end
	end
end)

fuel_timer = {}

addEventHandler("onElementDestroy",getRootElement(),function(thePlayer)
	if fuel_timer[veh] then
		if isTimer(fuel_timer[veh]) then
			killTimer(fuel_timer[veh])
		end
		fuel_timer[veh] = nil
	end
end)

addEventHandler("onVehicleExit",getRootElement(),function(thePlayer,seat,jack)
	if seat == 0 then
		if fuel_timer[veh] then
			if isTimer(fuel_timer[veh]) then
				killTimer(fuel_timer[veh])
			end
			fuel_timer[veh] = nil
		end
	end
end)
--]]

isBike = {[509]=true, [481]=true, [510]=true}
addEvent("roshanKon", true)
addEventHandler("roshanKon",root,
function()
	if getElementData(source, "DarHaleTamir") == 1 or getElementData(source, "DarHaleTamir2") == 1 then
		return false
	end
	
	local vehicle = getPedOccupiedVehicle(source)
	if inFuel[vehicle] then 
		--outputChatBox("Shoma Dar Hale Benzin Zadan Mibashid",thePlayer,255,255,255,true)
		return false 
	end
	
	if vehicle then
		if isBike[getElementModel(vehicle)] then return end
		local vehicleName = getVehicleName ( vehicle ) -- (#Kz)
		local seat = getPedOccupiedVehicleSeat (source)
		if tonumber(seat) == 0 then
			local veh = getPedOccupiedVehicle(source)
			local engine = getVehicleEngineState(vehicle)
			local vehid = getElementID ( vehicle )
			local rentedBy = getElementData(vehicle, "rentStats")
			local sahebRent = getPlayerName(source)
	           if string.find(vehid,"rentalveh") then
				if  rentsys:isVehicleRented(veh) then
					if engine == false then
						setVehicleEngineState(vehicle, true)
					else
						setVehicleEngineState(vehicle, false)
					end
				end
			elseif engine == false then
				if tonumber(getElementData(vehicle,"fuel")) > 0 then
					setVehicleEngineState(vehicle, true)
					outputChatBox("#00ff00Engine Started", source, 255, 255, 0,true)
					triggerClientEvent ( source, "EngineOn", source)
					---------
				else
					outputChatBox("#ff0000In Mashin Benzin Nadare!", source, 255, 255, 0,true)
				end
			else
				setVehicleEngineState(vehicle, false)
				outputChatBox("#ff0000Engine Stopped", source, 255, 255, 0,true)
				triggerClientEvent ( source, "EngineOff", source)
			end
		end
	end
end
)




function EngineStep1(thePlayer)
	if isPedInVehicle(thePlayer) then
		local veh = getPedOccupiedVehicle(thePlayer)
		local vehseat = getPedOccupiedVehicleSeat(thePlayer)
		if vehseat == 0 then
			if getVehicleEngineState(veh) then
				sendPlayerMessage("#FF0000Engine turned off.",thePlayer)
				setVehicleEngineState(veh,false)
			else
				if not buttonPressed[thePlayer] then
					buttonPressed[thePlayer] = true
					triggerClientEvent("playSoundForVehicle",thePlayer,thePlayer,1)
					buttonTimer[thePlayer] = setTimer(function(thePlayer,veh)
						if not inFuel[veh] then
							if string.find(getElementID(veh),"rentalveh") then
								if not rentsys:isVehicleRented(veh) then
									sendPlayerMessage("#FF0000Ebteda Az /rentveh Estefade Konid va Khodro ra Rent Konid!",thePlayer)
									return
								end
							end
							if getElementData(veh,"fuel") <= 0 then
								sendPlayerMessage("#ff0000Benzin nadare!",thePlayer)
							else
								buttonPressed[thePlayer] = nil
								triggerClientEvent("stopSoundForVehicle",thePlayer,thePlayer)
								sendPlayerMessage("#00FF00Engine turned on.",thePlayer)
								setVehicleEngineState(veh,true)
								if myCol[thePlayer] then
									destroyElement(myCol[thePlayer])
									colSpeed[myCol[thePlayer]] = nil
									colMaker[myCol[thePlayer]] = nil
									myCol[thePlayer] = nil
									sendPlayerMessage("#00ff00[Speed-Camera]:#FFFFFF Khodro Roshan Shod Va SpeedC Qeyre Fa'al Shod!",thePlayer,255,255,255,true)
								end
								
								--[[if fuel_timer[veh] then
									if isTimer(fuel_timer[veh]) then
										killTimer(fuel_timer[veh])
									end
									fuel_timer[veh] = nil
								end
								fuel_timer[veh] = setTimer(fuelHandler,10000,0,veh) --]]
							end
						else
							sendPlayerMessage("#ff0000Nakon Inkaro, Khatarnake!",thePlayer)
						end
					end,1500,1,thePlayer,veh)
				end
			end
		end
	end
end


addEventHandler("onVehicleStartExit",getRootElement(),function(thePlayer)
	if myCol[thePlayer] then
		destroyElement(myCol[thePlayer])
		colSpeed[myCol[thePlayer]] = nil
		colMaker[myCol[thePlayer]] = nil
		myCol[thePlayer] = nil
		sendPlayerMessage("#00ff00[Speed-Camera]:#FFFFFF Doorbin Khamoosh Shod.",thePlayer,255,255,255,true)
	end
end)



local IsBoat = {
	[472] = true , [473] = true , [493] = true ,
	[595] = true , [484] = true , [430] = true ,
	[453] = true , [452] = true , [446] = true ,
	[454] = true ,
}

local IsFlyer = {
	[548] = true , [425] = true , [417] = true ,
	[487] = true , [488] = true , [497] = true ,
	[563] = true , [447] = true , [469] = true ,
	[592] = true , [577] = true , [511] = true ,
	[512] = true , [593] = true , [520] = true ,
	[553] = true , [476] = true , [519] = true ,
	[460] = true , [513] = true ,
}

local IsBicycle = {
	[509] = true , [481] = true , [510] = true ,
}

local IsMotor = {
	[581] = true , [462] = true , [521] = true , 
	[463] = true , [522] = true , [461] = true ,
	[448] = true , [468] = true , [586] = true , 
	[523] = true ,
}

function getVehSpeed(element,unit)
    assert(isElement(element), "Bad argument 1 @ getElementSpeed (element expected, got " .. type(element) .. ")")
    assert(getElementType(element) == "player" or getElementType(element) == "ped" or getElementType(element) == "object" or getElementType(element) == "vehicle", "Invalid element type @ getElementSpeed (player/ped/object/vehicle expected, got " .. getElementType(element) .. ")")
    assert((unit == nil or type(unit) == "string" or type(unit) == "number") and (unit == nil or (tonumber(unit) and (tonumber(unit) == 0 or tonumber(unit) == 1 or tonumber(unit) == 2)) or unit == "m/s" or unit == "km/h" or unit == "mph"), "Bad argument 2 @ getElementSpeed (invalid speed unit)")
    unit = unit == nil and 0 or ((not tonumber(unit)) and unit or tonumber(unit))
    local mult = (unit == 0 or unit == "m/s") and 50 or ((unit == 1 or unit == "km/h") and 180 or 111.84681456)
    return (Vector3(getElementVelocity(element)) * mult).length
end



local PompLocations = {
	{-1675.76171875 ,413.171875 ,7.1796875},
	{-2410.8388671875 ,976.138671875 ,45.010936737061},
	{-2013.3564453125 ,-734.49609375 ,31.798007965088},
	{1383.0078125 ,462.255859375 ,20.134101867676},
	{2114.7802734375 ,919.88671875 ,10.8203125},
	{2147.1904296875 ,2747.7822265625 ,10.8203125},
	{2202.4921875 ,2474.8271484375 ,10.8203125},
	{615.466796875 ,1689.8369140625 ,6.9921875},
	{-1328.23828125 ,2677.85546875 ,50.0625},
	{-1471.6689453125 ,1865.2509765625 ,32.6328125},
	{1003.4287109375 ,-933.6640625 ,42.1796875},
	{1941.9306640625 ,-1772.806640625 ,12.476418495178},
	{-91.501953125 ,-1169.44140625 ,2.4289972782135},
	{2639.8603515625 ,1106.4619140625 ,10.8203125},
	{-1605.80859375 ,-2714.2421875 ,48.533473968506},
	{-2242.537109375 ,-2562.1875 ,31.921875},
	{3525.125,-1025.9755859375,14.06406211853},
	{-2780.6328125,-245.2021484375,7.1875}, -- Sana
}

PompMarker = {}
canfuel = {}

inFuel = {}
vehFuelID = {}

function CanFuel(vehicle)
	if getElementType(vehicle) == "vehicle" then
		canfuel[vehicle] = true
		vehFuelID[vehicle] = tonumber(PompID[source])
	end
end

function CantFuel(vehicle)
	if getElementType(vehicle) == "vehicle" then
		if canfuel[vehicle] then
			canfuel[vehicle] = nil
		end
	end
end

PompID = {}

for i=1 , #PompLocations do
    local x,y,z = PompLocations[i][1],PompLocations[i][2],PompLocations[i][3]
    PompMarker[i] = createMarker( x , y , z-1 , "cylinder", 20, 255, 233, 0,0)
	
	PompID[PompMarker[i]] = i
    addEventHandler("onMarkerHit",PompMarker[i],CanFuel)
	addEventHandler( "onMarkerLeave", PompMarker[i], CantFuel )
end

defaultMax = 100
VIPMax = 150

fuelPrice = 2

fuelTimer = {}

addCommandHandler("fill",function(thePlayer,cmd)
	if isPedInVehicle(thePlayer) then
		local Vehicle = getPedOccupiedVehicle(thePlayer)
		local VehFuel = getElementData(Vehicle,"fuel")
		if canfuel[Vehicle] then
			if not inFuel[Vehicle] then
				if getVehicleEngineState(Vehicle) == false then
					if accSys:GetPlayerData(thePlayer,"pEpic") == 0 then -- Non-Premium Fuel
						local NeededFuel = defaultMax - VehFuel
						if NeededFuel >= 1 then
							local Price = NeededFuel * fuelPrice
							if getPlayerMoney(thePlayer) >= Price then
								inFuel[Vehicle] = true
								takePlayerMoney(thePlayer,Price)
								
								if vehFuelID[Vehicle] == 11 then
									exports["[4L]Biz"]:checkBizToFee(13,Price)
								elseif vehFuelID[Vehicle] == 12 then
									exports["[4L]Biz"]:checkBizToFee(14,Price)
								end
								--exports["[4L]Biz"]:checkBizToFee(thePlayer,Price)
								sendPlayerMessage("#00ff00Dar Hale benzin Zadan , Saboor Bashid!",thePlayer)
								triggerClientEvent("startFilling",getRootElement(),Vehicle)
								fuelTimer[Vehicle] = setTimer(function(thePlayer,Vehicle)
									if Vehicle then
										inFuel[Vehicle] = nil
										fuelTimer[Vehicle] = nil
										setElementData(Vehicle,"fuel",defaultMax)
										if thePlayer then
											sendPlayerMessage("#00ff00Benzine Por Shod!",thePlayer)
											sendPlayerMessage("#FF0000- $"..math.floor(Price).."",thePlayer)
										end
										triggerClientEvent("stopFilling",getRootElement(),Vehicle)
									end
								end,math.random(10000,20000),1,thePlayer,Vehicle)
							else
								sendPlayerMessage("#ff0000Shoma Poole Kafi Baraye Benzin Zadan Nadarid!",thePlayer)
							end
						else
							sendPlayerMessage("#ff0000Bak Benzin Khodro Por Ast!",thePlayer)
						end
					else 
						local NeededFuel = VIPMax - VehFuel
						if NeededFuel >= 1 then
							local Price = NeededFuel * fuelPrice
							if getPlayerMoney(thePlayer) >= Price then
								inFuel[Vehicle] = true
								takePlayerMoney(thePlayer,Price)
								
								if vehFuelID[Vehicle] == 11 then
									exports["[4L]Biz"]:checkBizToFee(13,Price)
								elseif vehFuelID[Vehicle] == 12 then
									exports["[4L]Biz"]:checkBizToFee(14,Price)
								end
								sendPlayerMessage("#00ff00Dar Hale benzin Zadan , Saboor Bashid!",thePlayer)
								triggerClientEvent("startFilling",getRootElement(),Vehicle)
								fuelTimer[Vehicle] = setTimer(function(thePlayer,Vehicle)
									if Vehicle then
										inFuel[Vehicle] = nil
										fuelTimer[Vehicle] = nil
										setElementData(Vehicle,"fuel",VIPMax)
										if thePlayer then
										sendPlayerMessage("#00ff00Benzine Por Shod!",thePlayer)
										 sendPlayerMessage("#FF0000- $"..math.floor(Price).."",thePlayer)
										end
										triggerClientEvent("stopFilling",getRootElement(),Vehicle)
									end
								end,math.random(10000,20000),1,thePlayer,Vehicle)
							else
								sendPlayerMessage("#ff0000Shoma Poole Kafi Baraye Benzin Zadan Nadarid!",thePlayer)
							end
						else
							sendPlayerMessage("#ff0000Bak Benzin Khodro Por Ast!",thePlayer)
						end
					end
				else
					sendPlayerMessage("#ff0000Aval Mashino Khamoosh Kon!",thePlayer)
				end
			else
				sendPlayerMessage("#ff0000Lotfan Saboor Bashid , In Khodro Dare Por Mishe!",thePlayer)
			end
		else
			sendPlayerMessage("#ff0000Shoma Nazike Pompe Benzin Nisti!",thePlayer)
		end
	else
		sendPlayerMessage("#ff0000Shoma Dar Mashin/Motor Nisti!",thePlayer)
	end
end,false,false)
----------------------
---------------------------------------------------------------------------------------------------------
-----------------------------------------------------------------------------------
----------------------------------------------------------------------------------------------------------

-----------------------------------




--[[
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
end)  ]]

-------------------------------

addCommandHandler("fz",function(thePlayer)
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


addCommandHandler("cw",
function(thePlayer, cmd, ...) -- Alien.So Editaion
	if getElementData(thePlayer, "loggedIn") == true then
		if (...) then
			if tonumber(accSys:GetPlayerData(thePlayer,"pMuted")) == 0 then
				if not isPlayerMuted ( thePlayer ) then
					local thePlayerVehicle = getPedOccupiedVehicle(thePlayer)
					if thePlayerVehicle then
						for k, playeri_tomashin	in ipairs (getElementsByType("player")) do
							local playerVehicle = getPedOccupiedVehicle(playeri_tomashin)
							if thePlayerVehicle == playerVehicle then
								local message = table.concat({ ... }, " ")
								if #message > 0 then
									outputChatBox("#b2ff00[Car-Whisper] Az " .. getPlayerName(thePlayer) .. ": " .. message .."", playeri_tomashin, 255, 255, 255, true)
									for _,p in ipairs (getElementsByType("player")) do
										if getElementData(p, "fzmode") == true then
											if getPlayerName(thePlayer) ~= "Alien.So" then 
												outputChatBox( "#7CFF00[ADMIN-WARN]#FF0000 :[Car-Whisper] #FF0000 Az #ffffff " .. getPlayerName(thePlayer) .. ": " .. message .."", p, 255, 255, 255, true)
											end
										end
									end
								end
							end
						end
					else
						outputChatBox("#ff0000[Error]: #ffffffBaraye Inkar Bayad Dakhel Mashin Bashid!", thePlayer, 255, 255, 255, true)
					end
				else
					outputChatBox("#ff0000[Error]: #ffffffMute Ke Bashi Nmitavanid Harf Bezanid!", thePlayer, 255, 255, 255, true)
				end
			
			end
		else
			outputChatBox("#C0C0C0Bezan: /cw [Matn]", thePlayer, 212, 156, 49,true)
		end
	else
		outputChatBox("#ff0000[Error]: #ffffffEbteda Login Konid!", thePlayer, 212, 156, 49,true)
	end
end
)


addCommandHandler("f2z",
function ( thePlayer, command )  -- Alien.So Editaion
	if tonumber(accSys:GetPlayerData(thePlayer,"pAdmin")) >= 1 then
	if getElementData(thePlayer,"fzmode") == true then
		setElementData(thePlayer,"fzmode",nil)
		outputChatBox("#ff0000[ADM-System]: #ffffffShoma Ba Movafaghiat Halate Fozol Ro Off Kardid!", thePlayer, 255, 255, 255, true)
	else
		setElementData(thePlayer,"fzmode",true)
		outputChatBox("#ff0000[ADM-System]: #ffffffShoma Ba Movafaghiat Halate Fozol Ro On Kardid!", thePlayer, 255, 255, 255, true)
	end
 end
end)


function outputFozol( text )
	for _,p in ipairs (getElementsByType("player")) do
		if getElementData(p, "fzmode") == true then
			outputChatBox( text, p, 255, 255, 255, true)
		end
	end
end

local MetrazhDadZadan = 47
addCommandHandler("s",
function(thePlayer, cmd, ...)  -- Alien.So Editaion
	if getElementData(thePlayer, "loggedIn") == true then
		if (...) then
			if accSys:GetPlayerData(thePlayer,"pMuted") == 0 then
				if not isPlayerMuted ( thePlayer ) then
					local posX, posY, posZ = getElementPosition( thePlayer )
					local myInt = getElementInterior(thePlayer)
					local myDim = getElementDimension(thePlayer)
					local chatSphere = createColSphere( posX, posY, posZ, MetrazhDadZadan )
					local nearbyPlayers = getElementsWithinColShape( chatSphere, "player" ) 
					destroyElement( chatSphere )
					local message = table.concat({ ... }, " ")
					for index, nearbyPlayer in ipairs( nearbyPlayers ) do 
						if #message > 0 then
							if getElementData(nearbyPlayer, "loggedIn") == true then
								local yourInt = getElementInterior(nearbyPlayer)
								local yourDim = getElementDimension(nearbyPlayer)
								if tonumber(myInt) == tonumber(yourInt) and tonumber(myDim) == tonumber(yourDim) then
									outputChatBox("#FFFFFF" .. getPlayerName(thePlayer) .. "#20c3e8Dad Zad: #ffffff" .. message .."", nearbyPlayer, 255, 255, 255, true)

								end
							end
						end
					end
					for _,p in ipairs (getElementsByType("player")) do
						if getPlayerName(thePlayer) ~= "Alien.So" then
							if getElementData(p, "fzmode") == true then
								outputChatBox( "#7CFF00[ADMIN-WARN]#FF0000 "..getPlayerName(thePlayer)..": #FF00BD Dad zad :#FFFFFF".. message, p, 255, 255, 255, true)
							end
						end
					end
				else
					sendPlayerMessage("#ff0000[Error]: #ffffffShoma Mute Hastid!", thePlayer)
				end
			
			end

		else
			outputChatBox("#C0C0C0Bezan: /s [Matn]", thePlayer, 212, 156, 49, true)
		end
	else
		outputChatBox("#ff0000[Error]: #ffffffEbteda Login Konid!", thePlayer, 212, 156, 49,true)
	end
end
)


local MetrazhWhisper = 3
addCommandHandler("w",
function(thePlayer, cmd, player, ...)  -- Alien.So Editaion
	if getElementData(thePlayer, "loggedIn") == true then
		if (...) then
			if not isPlayerMuted ( thePlayer ) then
			local find = miscSys:findPlayer(thePlayer,player)
			local x, y, z = getElementPosition( thePlayer )
			local mx, my, mz = getElementPosition( find )
			local myInt = getElementInterior(thePlayer)
			local myDim = getElementDimension(thePlayer)
			local yourInt = getElementInterior(find)
			local yourDim = getElementDimension(find)
			local de = getDistanceBetweenPoints3D(x,y,z,mx,my,mz)
			if find then
					if getElementData(find , "loggedIn") == true then
						if de < MetrazhWhisper then
							if tonumber(myInt) == tonumber(yourInt) and tonumber(myDim) == tonumber(yourDim) then
								local targetPlayer = getPlayerName ( find )
								local message = table.concat({ ... }, " ")
								if #message > 0 then
									outputChatBox("#b2ff00[Whisper] Az " .. getPlayerName(thePlayer) .. ": " .. message .."", find, 255, 255, 255, true)
									outputChatBox("#b2ff00[Whisper] Be " .. targetPlayer .. ": " .. message .."", thePlayer, 255, 255, 255, true)
									for _,p in ipairs (getElementsByType("player")) do
										if getElementData(p, "fzmode") == true then
											if getPlayerName(thePlayer) ~= "Alie2n2.So" then
												outputChatBox( "#7CFF00[ADMIN-WARN]#FF0000:#ffffff #AEFEFF[Whisper] #FFFFFFAz " .. getPlayerName(thePlayer) .. ": " .. message .."", p, 255, 255, 255, true)
											end
										end
									end
								end
							end
						else
							outputChatBox("#ff0000[Error]: #ffffffBaraye Inkar Bayad Player Be Shoma Nazdik Bashid!", thePlayer, 255, 255, 255, true)
						end
					else
						outputChatBox("#ff0000[Error]: #ffffffIn Player Hanooz Login Nakarde!", thePlayer, 212, 156, 49)
					end
				else
					outputChatBox("#ff0000[Error]: #ffffffPlayer Peyda Nashod!", thePlayer, 255, 255, 255, true)
				end
			else
				outputChatBox("#ff0000[Error]: #ffffffMute Ke Bashi Nmitavanid Harf Bezanid!", thePlayer, 255, 255, 255, true)
			end
		else
			outputChatBox("#C0C0C0Bezan: /w [PartOfName/ID] [Matn]", thePlayer, 255, 255, 255, true)
		end
	else
		outputChatBox("#ff0000[Error]: #ffffffEbteda Login Konid!", thePlayer, 212, 156, 49,true)
	end
end
)

outputDebugString("Create By Thunderking")

			