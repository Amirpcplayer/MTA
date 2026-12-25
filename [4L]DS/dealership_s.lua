accSys = exports["[4L]Accounts"]
miscSys = exports["[4L]Core"]
adminSys = exports["[4L]Staff"]
mysql = exports["[4L]Accounts"]
notfSys = exports["[4L]Notification"]
rentsys = exports["[4L]Rent"]
logSys = exports["[4L]Log"]

function RegisterCommand(Command,Function)
	addCommandHandler(Command,Function,false,false)
end
function sendPlayerMessage(Str,player)
	outputChatBox(tostring(Str),player,255,255,255,true)
end

-- Defines & Tables

dbpTime = 500
counter = {}
tempdata = {}
testing = {}
testveh = {}
lastLocation = {}
deliveryCar = {}
vehicleTable = {}
vehicleData = {}
spamtimer = {}
infoData = {}
towcarCash = 1000

DifferentialTypes = {["awd"] = "All Wheels",["fwd"] = "Front Wheels",["rwd"] = "Rear Wheels"}

realnames = {
	[402] = "Nissan Silvia" ,[411] = "Maclaren",[587] = "Genesis Coupe",[503] = "Ford",[502] = "Benz SLR",[494] = "Chevrolet Corvette",[491] = "Fenyr",[562] = "Nissan GTR",[602] = "Bugatti Veyron"
	,[475] = "Chevrolet Camaro",[580] = "Lexus LX570",[579] = "Volvo New",[559] = "Toyota Supra",[589] = "Ferrari",[541] = "BMW M4",[529] = "Dena Plus",[490] = "Chevrolet FBI"
	,[576] = "Maserati",[496] = "Toyota GT86",[479] = "Volvo",[522] = "Kawasaki",[516] = "Bugatti Veyron",[546] = "Benz E200",[421] = "BMW 750LI",[466] = "Cadilac"
	,[500] = "Jeep",[561] = "Peykan",[575] = "Cadilac Eldorado 2Door",[527] = "Zentorno",[405] = "Peugeot 405",[554] = "Ford F150",[459] = "Mini Van"
	,[482] = "Van",[468] = "Sanchez",[436] = "Audi",[585] = "Samand LX",[547] = "Peugeot 405",[506] = "Mustang GT",[419] = "Peugeot 206",[445] = "Pride 131" ,[555] = "Merceden Benz"
	,[412] = "Voodoo" , [517] = "Audi Sport" ,[526] = "Porsche 911" ,[439] = "Dodge 1969", [429] = "Dodge SRT 2021", [581] = "BF-400" , [451] = "Toyota Gt86" , [426] = "Shadow ST",
	[434] = "BMW i8", [558] = "Astonmartin", [540] = "Peykan", [543] = "Peykan Vanet", [467] = "Pars" ,[462] = "Motor I", [510] = "Bike III",[495] = "TOYOTA FJ",
	[481] = "Bike II", [509] = "Bike I" ,[603] = "Ford Mustang",[404] = "Benz Classic",[545] = "BMW M4",[477] = "Zr-350" , [480] = "Maclaren" , [400] = "G-Class" , [461] = "Honda CG-125" , [565] = "Peugeot 206"
}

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

prices = {}

randomParking = {
{1783.9970703125,-1025.4140625,23.799612045288},{1779.267578125,-1024.5048828125,23.796821594238},{1775.6201171875,-1022.40625,23.797927856445},
{1771.3623046875,-1020.2978515625,23.798189163208},{1767.4169921875,-1018.322265625,23.797998428345},{1761.5595703125,-1016.21875,23.798425674438},
{1757.025390625,-1015.7705078125,23.798473358154},{1757.025390625,-1015.7705078125,23.798473358154},{1748.529296875,-1013.56640625,23.79808807373},
{1744.1396484375,-1012.80859375,23.799291610718},{1739.5380859375,-1011.453125,23.797588348389},{1734.9580078125,-1010.81640625,23.790798187256},
{1730.8056640625,-1009.9609375,23.77681350708},{1726.46484375,-1008.572265625,23.763677597046},{1721.4501953125,-1007.6181640625,23.750001907349},
}

randomtest = {
{-1200.8232421875,3.4814453125,13.822463989258},{-1234.6533203125,-129.6220703125,13.783794403076},{-1182.5830078125,-221.447265625,13.784623146057},
{-1193.712890625,-369.3134765625,13.784646034241},{-1234.86328125,-484.0986328125,13.78221321106},{-1318.3310546875,-587.240234375,13.784592628479},
{-1398.8291015625,-608.3291015625,13.784675598145},{-1496.033203125,-580.5234375,13.784530639648},{-1690.21484375,-322.4501953125,13.783320426941},
{-1648.5205078125,-250.8779296875,13.784521102905},{-1617.1513671875,-131.6513671875,13.779832839966},{-1539.798828125,-61.5380859375,13.784523010254},
{-1464.52734375,15.0732421875,13.784530639648},{-1344.2578125,33.228515625,13.784646034241},{-1315.4267578125,93.07421875,13.784524917603},
}

-- Functions




function removeHex(text, digits)
    assert(type(text) == "string", "Bad argument 1 @ removeHex [String expected, got " .. tostring(text) .. "]")
    assert(digits == nil or (type(digits) == "number" and digits > 0), "Bad argument 2 @ removeHex [Number greater than zero expected, got " .. tostring(digits) .. "]")
    return string.gsub(text, "#" .. (digits and string.rep("%x", digits) or "%x+"), "")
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

function IsValidVehicle(VehID)
	for i=1,#VehicleIDS do
		if VehicleIDS[i] == VehID then
			return i
		end
	end
	return false
end

function getTarikh()
	local TarikhTime = getRealTime()
	local year = TarikhTime.year
	local month = TarikhTime.month
	local monthday = TarikhTime.monthday + 1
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
	
	return Tarikh
end

function getVehiclePrice(vehicle)
	if vehicle then
		if isElement(vehicle) then
			if getElementType(vehicle) == "vehicle" then
				local modelID = tonumber(getElementModel(vehicle))
				if prices[modelID] then
					return tonumber(prices[modelID])
				end
			end
		end
	end
	return false
end

function getVehicleRealName(vehicle)
	if vehicle then
		if isElement(vehicle) then
			if getElementType(vehicle) == "vehicle" then
				local modelID = tonumber(getElementModel(vehicle))
				if realnames[modelID] then
					return tostring(realnames[modelID])
				end
			end
		end
	end
	return getVehicleNameFromModel(tonumber(getElementModel(vehicle)))
end

function getModelRealName(vehicle)
	if vehicle then
		local modelID = tonumber(vehicle)
		if realnames[modelID] then
			return tostring(realnames[modelID])
		end
	end
	return getVehicleNameFromModel(tonumber(vehicle))
end

function setVehicleData(vehicle, data, value)
	if vehicle and data and value then
		if isElement(vehicle) and getElementType(vehicle) == "vehicle" then
			if vehicleData[vehicle] then
				local data,value = tostring(data),tostring(value)
				local myQH = dbQuery(accSys:getMySQLC(), "UPDATE `vehicles` SET `"..data.."` = '"..value.."' WHERE `vID` = '"..tonumber(vehicleData[vehicle]["vID"]).."'")
				dbFree(myQH)
				vehicleData[vehicle][tostring(data)] = value
				return true
			end
		end
	end
	return false
end

function getVehicleData(vehicle, data)
	if vehicle and data then
		if isElement(vehicle) and getElementType(vehicle) == "vehicle" then
			if vehicleData[vehicle] and vehicleData[vehicle][tostring(data)] then
				return vehicleData[vehicle][tostring(data)]
			end
		end
	end
	return false
end

function sortVehicles( thePlayer )
	if isElement( thePlayer ) or getElementType( thePlayer ) == "player" then
		local IDTaraf = tostring(accSys:GetPlayerData(thePlayer,"pName"))
		counter[thePlayer] = 0
		for index,allcars in ipairs (getElementsByType("vehicle")) do
			if allcars then
				if vehicleData[allcars] and tostring(vehicleData[allcars]["vOwner"]) == IDTaraf then
					counter[thePlayer] = counter[thePlayer] + 1
					setVehicleData(allcars, "vSlot", tonumber(counter[thePlayer]))
				end
			end
		end
		accSys:SetPlayerData(thePlayer,"pCars",tonumber(counter[thePlayer]))
	end
end

function generateVehicle(thePlayer,slot)
	local myID = tostring(accSys:GetPlayerData(thePlayer,"pName"))
	local CheckQuery = dbQuery(accSys:getMySQLC(), "SELECT * FROM vehicles;" )
	local result, numrows = dbPoll(CheckQuery, 500)
	if (result and numrows > 0) then
		for index, row in pairs(result) do
			if tostring(row["vOwner"]) == tostring(myID) then
				if tonumber(row["vSlot"]) == tonumber(slot) then
					dbQuery(loadVehicle,{thePlayer},accSys:getMySQLC(), "SELECT * FROM vehicles WHERE `vID` = ?" ,tonumber(row["vID"]))
				end
			end
		end
	end
	dbFree(CheckQuery)
end

addEventHandler("onPlayerQuit",getRootElement(),function(quitType)
	local vehSlot = tonumber(accSys:GetPlayerData(source,"pCars"))
	local myID = tostring(accSys:GetPlayerData(source,"pName"))
	if getElementData(source,"loggedIn") then
	if vehSlot >= 1 then
		for i,v in ipairs(getElementsByType("vehicle")) do
			if vehicleData[v] then
				if tostring(vehicleData[v]["vOwner"]) == myID then
					local vehicleID = tonumber(vehicleData[v]["vID"])
					local Fill = tonumber(getElementData(v,"fuel"))
					setVehicleData(v, "vFuel", Fill)
					vehicleTable[vehicleID] = nil
					destroyElement(v)
				end
			end
			end
		end
	end
end)


tunings = {
	[1] = {"Steering Lock","steeringLock",25,65,25000},
	[2] = {"Mass","mass",1000,5000,100000},
	[3] = {"Turn Mass","turnMass",1000,4500,100000},
	[4] = {"Drag Multiplier","dragCoeff",0,5,150000},
	[5] = {"Suspension Force Level","suspensionForceLevel",0.5,2.00,80000},
	[6] = {"Suspension Damping","suspensionDamping",0.05,0.4,100000},
	[7] = {"Suspension Lower Limit","suspensionLowerLimit",-0.6,0.25,100000},
	[8] = {"Suspension Anti Dive Multiplier","suspensionAntiDiveMultiplier",0.0,2.00,100000},
	[9] = {"Suspension Bias","suspensionFrontRearBias",0.1,0.9,45000},
	[10] = {"Traction Multiplier","tractionMultiplier",0.5,2.50,700000},
	[11] = {"Traction Loss","tractionLoss",0.5,2.50,600000},
	[12] = {"Brake Deceleration","brakeDeceleration",10,500,20000},
	--{"Drive Type","driveType",1,3,80000},
}

CarEngine = {
	-- [Motor ID] = {"Name","Engine Style",Mass,Speed,Accelerate}
	[0] = {"Default","Petrol",0,0,0,0},
	[1] = {"2-JZ 5.5L High Performance","Diesel",150,95,15,900000},
	[2] = {"TU-5 2.0L","Petrol",145,50,3,350000},
	[3] = {"Ford 1.8L DOHC","Petrol",80,40,8,400000},
	[4] = {"TU-5 3.2L Turbocharged","Petrol",92,65,5,550000},
	[5] = {"Huracan 6.5L Very High Performance","Diesel",100,105,10,1050000},
	[6] = {"Xantia 3.0L Normal Performance","Petrol",65,50,0,300000},
	[7] = {"Xantia 3.5L High Performance","Petrol",55,50,15,450000},
	[8] = {"TU-3 1.5L Normal","Petrol",95,40,5,380000},
	[9] = {"W-16 7.5L A-Normal High Performance","Diesel",140,150,25,1600000},
	[10] = {"Wolf-RG 7.0L Turbocharged","Diesel",135,120,15,1400000},
	--[11] = {"TESLA 6.7L Electrical","electric",135,120,15,900000},
}

function getVehicleHandlingProperty ( element, property )
    if isElement ( element ) and getElementType ( element ) == "vehicle" and type ( property ) == "string" then
        local handlingTable = getVehicleHandling ( element )
        local value = handlingTable[property]
        if value then
            return value 
        end
    end
    return false
end


function loadVehicle(qh,thePlayer)
	local res = dbPoll(qh, 0)
	local vOwner = tostring(res[1]["vOwner"])
	local pName = getPlayerName(thePlayer)
	if res[1] then
	if pName == vOwner then
	local id = tonumber(res[1]["vID"])
		if not vehicleTable[id] then
			vehicleTable[id] = createVehicle(tonumber(res[1]["vModel"]),tonumber(res[1]["vLocationX"]),tonumber(res[1]["vLocationY"]),tonumber(res[1]["vLocationZ"]))
			setElementDimension(vehicleTable[id],tonumber(res[1]["vDime"]))
			-- Importing Data
			setElementData(vehicleTable[id],"VehID",id)
			setElementData(vehicleTable[id],"owner",getPlayerName(thePlayer))
			vehicleData[vehicleTable[id]] = {}
			for column, value in pairs(res[1]) do
				vehicleData[vehicleTable[id]][tostring(column)] = value
			end
			Pelak = getVehicleData(vehicleTable[id],'vPlate')
			if tostring(Pelak) == "not-set" then
				PlakNew = createPlateStage1()
 				setVehicleData(vehicleTable[id],'vPlate',PlakNew)
			end			
			setElementRotation(vehicleTable[id],tonumber(res[1]["vRotationX"]),tonumber(res[1]["vRotationY"]),tonumber(res[1]["vRotationZ"]) )
			setVehicleRespawnRotation(vehicleTable[id],tonumber(res[1]["vRotationX"]),tonumber(res[1]["vRotationY"]),tonumber(res[1]["vRotationZ"]))
			setVehicleRespawnPosition(vehicleTable[id],tonumber(res[1]["vLocationX"]),tonumber(res[1]["vLocationY"]),tonumber(res[1]["vLocationZ"]))
			setVehicleColor(vehicleTable[id],tonumber(res[1]["vColor1R"]),tonumber(res[1]["vColor1G"]),tonumber(res[1]["vColor1B"]),tonumber(res[1]["vColor2R"]), tonumber(res[1]["vColor2G"]), tonumber(res[1]["vColor2B"]) )
			setVehicleHeadLightColor(vehicleTable[id],tonumber(res[1]["vLightsR"]),tonumber(res[1]["vLightsG"]),tonumber(res[1]["vLightsB"]) )
			setVehiclePlateText(vehicleTable[id],tostring(res[1]["vPlate"]))
			setElementHealth(vehicleTable[id],tonumber(res[1]["vHealth"]))
			
			local temp = vehicleData[vehicleTable[id]]
			
			if tonumber(temp["vLock"]) == 0 then
				setElementData(vehicleTable[id],"locked",true)
				setVehicleLocked ( vehicleTable[id], true )
			else
				setElementData(vehicleTable[id],"locked",true)
				setVehicleLocked ( vehicleTable[id], true )
			end
			
			setElementHealth(vehicleTable[id],tonumber(temp["vHealth"]))
			--setElementData(vehicleTable[id],"vehHorn",tonumber(temp["vHorn"]))
			setElementData(vehicleTable[id],"VehicleBime",tonumber(temp["vBime"]))
			setElementData(vehicleTable[id],"fuel",tonumber(temp["vFuel"]))			
			
			for i=1,12 do
				if tunings[i] then
					if tonumber(temp["vTune"..tostring(i)..""]) ~= 50000 then
						setVehicleHandling(vehicleTable[id],tunings[i][2],tonumber(temp["vTune"..tostring(i)..""]))
					end
				end
			end
			
			
			local vehicleEngine = tonumber(temp["vEngine"])
			setVehicleHandling(vehicleTable[id],"mass",getVehicleHandlingProperty(vehicleTable[id],"mass") + CarEngine[vehicleEngine][3])
			setVehicleHandling(vehicleTable[id],"engineAcceleration",getVehicleHandlingProperty(vehicleTable[id],"engineAcceleration") + CarEngine[vehicleEngine][5])
			setVehicleHandling(vehicleTable[id],"maxVelocity",getVehicleHandlingProperty(vehicleTable[id],"maxVelocity") + CarEngine[vehicleEngine][4])
			
			--print("[4L]DS: Loaded Car Slot ("..res[1]["vSlot"]..") Of "..getPlayerName(thePlayer).."")
			dbExec(accSys:getMySQLC(),"insert into tunes (vehID) Select '"..exports["[4L]Tune"]:getVehicleDataID(vehicleTable[id]).."' Where not exists(select * from tunes where vehID='"..exports["[4L]Tune"]:getVehicleDataID(vehicleTable[id]).."')")
			sortVehicles(thePlayer)
			exports["[4L]Tune"]:refreshVehicleUpGrade(vehicleTable[id])
			return true
		end
	end
	return false
end
end

-- Preparing DS

addEventHandler("onPlayerLoggedIn",getRootElement(),function(p)
	if tonumber(accSys:GetPlayerData(p,"pCars")) >= 1 then
		for i=1,tonumber(accSys:GetPlayerData(p,"pCars")) do
			generateVehicle(p,i)
		end
	end
end)

function createOnResourceStart()
	for k, hame_Playera	in ipairs (getElementsByType("player")) do	
		if getElementData(hame_Playera, "loggedIn") == true then
			if tonumber(accSys:GetPlayerData(hame_Playera,"pCars")) >= 1 then
				for i=1,tonumber(accSys:GetPlayerData(hame_Playera,"pCars")) do
					generateVehicle(hame_Playera,i)
				end
			end
		end
	end
	
	local xml = xmlLoadFile("price.xml")
	local xmlRoot = xmlFindChild (xml,"price",0)
	if (xmlRoot) then
		for i,v in ipairs (xmlNodeGetChildren(xmlRoot)) do
			prices[tonumber(xmlNodeGetAttribute(v, "ID"))] = tonumber(xmlNodeGetAttribute(v, "Price"))
		end
	end
	
	xmlSaveFile(xml)
	xmlUnloadFile(xml)
	
	print("[4L]DS: Gheymat Ha Load Shodand!")
end
createOnResourceStart()

function syncOutVehicles()
	for index,allcars in ipairs(getElementsByType("vehicle")) do
		if string.find(getElementID(allcars),"MyDsCar") then
			setElementData(allcars,"locked",true)
			setElementFrozen(allcars,true)
			--setVehicleHeadLightColor(allcars,math.random(1,255),math.random(1,255),math.random(1,255))
			setVehicleHeadLightColor(allcars,255,255,255)
			setVehicleColor(allcars,100,100,100,100,100,100)
			setVehicleEngineState(allcars,false)
			setVehicleLightState(allcars,1,0)
			setVehicleLightState(allcars,0,0)
			setVehicleLightState(allcars,2,0)
			setVehicleLightState(allcars,3,0)
			setVehicleOverrideLights(allcars, 2)
			setVehicleDamageProof(allcars,true)
		end
	end
end

addEventHandler("onResourceStart",resourceRoot,function(res)
	if res == getThisResource() then
		setTimer(syncOutVehicles,5000,1)
	end
end)

-- START

addEventHandler("onElementClicked",getRootElement(),function(button,state,thePlayer)
	if getElementType(source) == "vehicle" then
		local x,y,z = getElementPosition(thePlayer)
		local xx,yy,zz = getElementPosition(source)
		if not isPedInVehicle(thePlayer) then
			if getDistanceBetweenPoints3D(x,y,z,xx,yy,zz) <= 5 then
				if getVehiclePrice(source) then
					if string.find(getElementID(source),"MyDsCar") then
						tempdata[thePlayer] = {}
						tempdata[thePlayer][1] = getVehicleRealName(source)
						tempdata[thePlayer][2] = getModelHandling(getElementModel(source)).maxVelocity .." KM/H"
						tempdata[thePlayer][3] = getModelHandling(getElementModel(source)).engineAcceleration
						tempdata[thePlayer][4] = getModelHandling(getElementModel(source)).mass .." KG"
						tempdata[thePlayer][5] = DifferentialTypes[tostring(getModelHandling(getElementModel(source)).driveType)]
						
						
						local goldprice = getVehiclePrice(source) / 1000
						local finalgold = math.floor(tonumber(goldprice))
						triggerClientEvent("toggleDS",thePlayer,thePlayer,true)
						triggerClientEvent("setupDS",thePlayer,thePlayer,tempdata[thePlayer],getElementModel(source),getVehiclePrice(source),finalgold)
					end
				end
			end
		end
	end
end)



function createPlateStage1()
	randNum = math.random(10000,99999)
	irPlate = "4L-"..randNum
	EroredOrSavedAnswer = false
    query = dbQuery(accSys:getMySQLC(), "SELECT * FROM vehicles;" )
    result, numrows = dbPoll(query, dbpTime)
    if (result and numrows > 0) then
        for index, row in pairs(result) do
			vehiclesPlate = row['vPlate']
            if vehiclesPlate == irPlate then
				EroredOrSavedAnswer = true 
			end
		end
		dbFree(query)
	end
	if EroredOrSavedAnswer == true then
		EroredOrSavedAnswer = false 
		createPlateStage1()
		--outputChatBox("Plack Tekrari Retrry")
	else 
		return irPlate
	end
end
--Plate


addEvent("purchaseCar",true)
addEventHandler("purchaseCar",getRootElement(),function(thePlayer,style,money,gold,carx)
	if not deliveryCar[thePlayer] then
		if style == "cash" then
			local finalMoney = tonumber(money)
			if getPlayerMoney(thePlayer) >= finalMoney then
				if tonumber(accSys:GetPlayerData(thePlayer,"pCarSlot")) > tonumber(accSys:GetPlayerData(thePlayer,"pCars")) then
					outputChatBox("#00ff00Khodro Shoma Dar Parking Omomi Spawn Shod! [/locatecar]",thePlayer,255,255,255,true)
					triggerClientEvent("toggleDS",thePlayer,thePlayer,false,"all")
					takePlayerMoney ( thePlayer, tonumber(finalMoney))
					local carID = tonumber(carx)
					accSys:SetPlayerData(thePlayer,"pCars",accSys:GetPlayerData(thePlayer,"pCars") + 1)

					local luck = math.random(1,#randomParking)
					local x,y,z = randomParking[luck][1],randomParking[luck][2],randomParking[luck][3]
					
					local nowtarikh = getTarikh()
					
					local c1,c2,c3,c4,c5,c6 = math.random(1,255),math.random(1,255),math.random(1,255),math.random(1,255),math.random(1,255),math.random(1,255)
					local l1,l2,l3 = math.random(1,255),math.random(1,255),math.random(1,255)
					--setVehicleData(carID, "vPlate", text)
					local vehicleGenerator = dbQuery(accSys:getMySQLC(), "INSERT INTO `vehicles` SET `vOwner` = ?, `vModel`= ?, `vLocationX` = ?, `vLocationY` = ?, `vLocationZ` = ?, `vRotationX` = ?, `vRotationY` = ?, `vRotationZ` = ?, `vPrice` = ?, `vLock` = ?,`vFuel` = ?, `vSlot` = ?, `vDate` = ?, `vMod` = ?, `vColor1R` = ?, `vColor1G` = ?, `vColor1B` = ?, `vColor2R` = ?, `vColor2G` = ?, `vColor2B` = ?, `vLightsR` = ?, `vLightsG` = ?, `vLightsB` = ?", tostring(accSys:GetPlayerData(thePlayer,"pName")),carID,x,y,z,0,0,0,finalMoney, 1, 100,tonumber(accSys:GetPlayerData(thePlayer,"pCars")),nowtarikh,1,c1,c2,c3,c4,c5,c6,l1,l2,l3,PLatare)
					dbFree(vehicleGenerator)
					deliveryCar[thePlayer] = setTimer(function(thePlayer)
						generateVehicle(thePlayer,tonumber(accSys:GetPlayerData(thePlayer,"pCars")))
						deliveryCar[thePlayer] = nil
					end,1000,1,thePlayer)
				else
					triggerClientEvent("displayAlert",thePlayer,"Shoma "..accSys:GetPlayerData(thePlayer,"pCars").."/"..accSys:GetPlayerData(thePlayer,"pCarSlot").." Khodro Darid!","error")
				end
			else
				outputChatBox("#00ff00Shoma Pool Kafi Baraye Kharid Mashin Nadarid!",thePlayer,255,255,255,true)
			end
		elseif style == "gold" then
			local finalGold = tonumber(gold)
			if tonumber(accSys:GetPlayerData(thePlayer,"pGold")) >= finalGold then
				if tonumber(accSys:GetPlayerData(thePlayer,"pCarSlot")) > tonumber(accSys:GetPlayerData(thePlayer,"pCars")) then
					outputChatBox("#00ff00Khodro Shoma Dar Parking Omomi Spawn Shod! [/locatecar]!",thePlayer,255,255,255,true)
					triggerClientEvent("toggleDS",thePlayer,thePlayer,false,"all")
					accSys:SetPlayerData(thePlayer,"pGold",tonumber(accSys:GetPlayerData(thePlayer,"pGold")) - finalGold)
					local carID = tonumber(carx)
					accSys:SetPlayerData(thePlayer,"pCars",accSys:GetPlayerData(thePlayer,"pCars") + 1)

					local luck = math.random(1,#randomParking)
					local x,y,z = randomParking[luck][1],randomParking[luck][2],randomParking[luck][3]
					
					local nowtarikh = getTarikh()
					
					local c1,c2,c3,c4,c5,c6 = math.random(1,255),math.random(1,255),math.random(1,255),math.random(1,255),math.random(1,255),math.random(1,255)
					local l1,l2,l3 = math.random(1,255),math.random(1,255),math.random(1,255)
					
					
					local vehicleGenerator = dbQuery(accSys:getMySQLC(), "INSERT INTO `vehicles` SET `vOwner` = ?, `vModel`= ?, `vLocationX` = ?, `vLocationY` = ?, `vLocationZ` = ?, `vRotationX` = ?, `vRotationY` = ?, `vRotationZ` = ?, `vPrice` = ?, `vLock` = ?,`vFuel` = ?, `vSlot` = ?, `vDate` = ?, `vMod` = ?, `vColor1R` = ?, `vColor1G` = ?, `vColor1B` = ?, `vColor2R` = ?, `vColor2G` = ?, `vColor2B` = ?, `vLightsR` = ?, `vLightsG` = ?, `vLightsB` = ?", tostring(accSys:GetPlayerData(thePlayer,"pName")),carID,x,y,z,0,0,0,prices[carID], 1, 100,tonumber(accSys:GetPlayerData(thePlayer,"pCars")),nowtarikh,2,c1,c2,c3,c4,c5,c6,l1,l2,l3)
					dbFree(vehicleGenerator)
					
					deliveryCar[thePlayer] = setTimer(function(thePlayer)
						generateVehicle(thePlayer,tonumber(accSys:GetPlayerData(thePlayer,"pCars")))
						deliveryCar[thePlayer] = nil
					end,1000,1,thePlayer)
				else
					triggerClientEvent("displayAlert",thePlayer,"Shoma "..accSys:GetPlayerData(thePlayer,"pCars").."/"..accSys:GetPlayerData(thePlayer,"pCarSlot").." Khodro Darid!","error")
				end
			else
				outputChatBox("#00ff00Shoma Gold Kafi Baraye Kharid Mashin Nadarid!",thePlayer,255,255,255,true)
			end
		end
	else
		triggerClientEvent("displayAlert",thePlayer,"Shoma Nemitoonid Khodro Sefaresh Bedid!","error")
		outputChatBox("#FF0000[Dealership]:#FFFFFF Shoma Az Ghabl yek adad Khodro Sefaresh Dade Boodid, Lotfan Ta Zamane Tahvil Saboor Bashid!",thePlayer,255,255,255,true)
	end
end)


addEvent("requestTestCar",true)
addEventHandler("requestTestCar",getRootElement(),function(thePlayer,model)
	if getPlayerMoney(thePlayer) >= 10000 then
		if not testing[thePlayer] then
			local px,py,pz = getElementPosition(thePlayer)
			local pint = getElementInterior(thePlayer)
			local pdim = getElementDimension(thePlayer)
			lastLocation[thePlayer] = {px,py,pz,pint,pdim}
			testing[thePlayer] = setTimer(function(thePlayer)
				if testveh[thePlayer] then
					removePedFromVehicle(thePlayer)
					destroyElement(testveh[thePlayer])
					testveh[thePlayer] = nil
				end
				testing[thePlayer] = nil
				setElementPosition(thePlayer,lastLocation[thePlayer][1],lastLocation[thePlayer][2],lastLocation[thePlayer][3])
				setElementInterior(thePlayer,lastLocation[thePlayer][4])
				setElementDimension(thePlayer,lastLocation[thePlayer][5])
				
				outputChatBox("#00FF00[TEST]:#ffffff Mohlate Teste Shoma Be Payan Resid!",thePlayer,255,255,255,true)
			end,300000,1,thePlayer) -- Real : 300000
			local randomLocation = math.random(1,#randomtest)
			local lx,ly,lz = randomtest[randomLocation][1],randomtest[randomLocation][2],randomtest[randomLocation][3]
			testveh[thePlayer] = createVehicle(tonumber(model),lx,ly,lz)
			takePlayerMoney(thePlayer,10000)
			
			setElementInterior(thePlayer,0)
			setElementDimension(thePlayer,0)
			
			warpPedIntoVehicle(thePlayer,testveh[thePlayer])
			
			outputChatBox("#00FF00[TEST]:#ffffff Shoma 5Min Vaght Darid Ke In Khodro ra Test Konid!",thePlayer,255,255,255,true)
			outputChatBox("#FF0000- $10,000",thePlayer,255,255,255,true)
		end
	else
		triggerClientEvent("displayAlert",thePlayer,"Shoma Poole Kafi Baraye Test Nadarid!","error")
	end
end)

addEventHandler("onVehicleExit",getRootElement(),function(thePlayer,seat,jack,forced)
	if testveh[thePlayer] and testveh[thePlayer] == source then
		if not forced then
			removePedFromVehicle(thePlayer)
			destroyElement(testveh[thePlayer])
			testveh[thePlayer] = nil
			if testing[thePlayer] then
				if isTimer(testing[thePlayer]) then
					killTimer(testing[thePlayer])
				end
				testing[thePlayer] = nil
			end
			setElementPosition(thePlayer,lastLocation[thePlayer][1],lastLocation[thePlayer][2],lastLocation[thePlayer][3])
			setElementInterior(thePlayer,lastLocation[thePlayer][4])
			setElementDimension(thePlayer,lastLocation[thePlayer][5])
			outputChatBox("#FF0000[TEST]:#ffffff Shoma az Khodro Piyade Shodid va Test Laghv Shod!",thePlayer,255,255,255,true)
		end
	end
end)

local noparking = createRadarArea(1192.56640625,-1325.560546875,13.3984375,95,0,0,0,0)
local noparking2 = createRadarArea(1198.2724609375,-1369.5732421875,13.307018280029,50,0,0,0,0)

RegisterCommand("park",function ( thePlayer, cmd)
	if isPedInVehicle(thePlayer) then
		local khodro = getPedOccupiedVehicle(thePlayer)
		if vehicleData[khodro] and tostring(vehicleData[khodro]["vOwner"]) == tostring(accSys:GetPlayerData(thePlayer,"pName")) then
			local x,y,z = getElementPosition(khodro)
			if not isInsideRadarArea(noparking,x,y) and not isInsideRadarArea(noparking2,x,y) then
				local CheckQueryG = dbQuery(accSys:getMySQLC(), "SELECT * FROM houses;" )
				local result, numrows = dbPoll(CheckQueryG, 500)
				local id1 = accSys:GetPlayerData(thePlayer,"pHouse")
				if id1 then
					for index, row in pairs(result) do
					id2 = row['ID']  
						if  tonumber(id1)==tonumber(id2) then  
							local xf,yf,zf = tonumber(row['X']), tonumber(row['Y']), tonumber(row['Z'])
							local x,y,zr = getElementPosition(thePlayer)
							local dis = getDistanceBetweenPoints3D(xf,yf,zf,x,y,zr)
							if dis < 50 then
								local posX, posY, posZ = getElementPosition( khodro )
								local rotx,roty,rotz = getElementRotation ( khodro )
								local dim = getElementDimension ( khodro )
								setVehicleData(khodro, "vLocationX", posX)
								setVehicleData(khodro, "vLocationY", posY)
								setVehicleData(khodro, "vLocationZ", posZ)
								setVehicleData(khodro, "vRotationZ", rotz)
								setVehicleData(khodro, "vRotationX", rotx)
								setVehicleData(khodro, "vRotationY", roty)
								setVehicleData(khodro, "vDime", dim)
								setVehicleRespawnPosition ( khodro, posX, posY, posZ, rotx, roty, rotz )
								outputChatBox("#00ff00[Done]: #ffffffShoma Mashine Khod ra Dar in Makan Park Kardid!", thePlayer, 255, 255, 255, true)
							else
								outputChatBox("#ff0000(Park-System): #ffffffFasele Shoma Az Khane Khod Bishtar Az #ff000050 #ffffffMetr Ast.",thePlayer,255,255,255,true)
							end
						end
					end
				end
				dbFree(CheckQueryG)
			else
				outputChatBox("#ff0000[Error]: #ffffffPark Dar In Makan Mamnoo'e Mibashad!", thePlayer, 255, 255, 255, true)
			end
		else
			outputChatBox("#ff0000[Error]: #ffffffShoma Sahebe in Khodro Nistid!", thePlayer, 255, 255, 255, true)
		end
	else
		outputChatBox("#ff0000[Error]: #ffffffLotfan Ebteda Savare Khodro Shavid!", thePlayer, 255, 255, 255, true)
	end
end)


RegisterCommand("apark",function ( thePlayer, cmd)
	if isPedInVehicle(thePlayer) then
		local khodro = getPedOccupiedVehicle(thePlayer)
		if accSys:GetPlayerData(thePlayer,"pAdmin") >= 11 then
			local x,y,z = getElementPosition(khodro)
			if not isInsideRadarArea(noparking,x,y) and not isInsideRadarArea(noparking2,x,y) then
				local posX, posY, posZ = getElementPosition( khodro )
				local rotx,roty,rotz = getElementRotation ( khodro )
				local dim = getElementDimension ( khodro )
				setVehicleData(khodro, "vLocationX", posX)
				setVehicleData(khodro, "vLocationY", posY)
				setVehicleData(khodro, "vLocationZ", posZ)
				setVehicleData(khodro, "vRotationZ", rotz)
				setVehicleData(khodro, "vRotationX", rotx)
				setVehicleData(khodro, "vRotationY", roty)
				setVehicleData(khodro, "vDime", dim)
				setVehicleRespawnPosition ( khodro, posX, posY, posZ, rotx, roty, rotz )
				outputChatBox("#00ff00[Done]: #ffffffShoma In Mashin Ra Dar In Makan Park Kardid!", thePlayer, 255, 255, 255, true)
			else
				outputChatBox("#ff0000[Error]: #ffffffPark Dar In Makan Mamnoo'e Mibashad!", thePlayer, 255, 255, 255, true)
			end
		else
			outputChatBox("#ff0000[Error]: #ffffffShoma Dastresi Be In CMD Nadarid!", thePlayer, 255, 255, 255, true)
		end
	else
		outputChatBox("#ff0000[Error]: #ffffffLotfan Ebteda Savare Khodro Shavid!", thePlayer, 255, 255, 255, true)
	end
end)


RegisterCommand("carinfo",
function(thePlayer, cmd)
	if not spamtimer[thePlayer] then
		if accSys:GetPlayerData(thePlayer,"pCars") >= 1 then
			local pID = tostring(accSys:GetPlayerData(thePlayer,"pName"))
			spamtimer[thePlayer] = setTimer(function(thePlayer)
				spamtimer[thePlayer] = nil
			end,2000,1,thePlayer)
			infoData[thePlayer] = {}
			triggerClientEvent("toggleCarinfo",thePlayer,thePlayer,true)
			sendPlayerMessage("#00FF00Khodro Haye Shoma: #FFFFFF"..accSys:GetPlayerData(thePlayer,"pCars").."#00FF00 Car Slote Shoma: #ffffff"..accSys:GetPlayerData(thePlayer,"pCarSlot").."",thePlayer)
			for i,v in ipairs(getElementsByType("vehicle")) do
				if vehicleData[v] then
					if tostring(vehicleData[v]["vOwner"]) == pID then
						infoData[thePlayer][tonumber(vehicleData[v]["vSlot"])] = {}
						if tonumber(vehicleData[v]["vPrice"]) == 0 then
							infoData[thePlayer][tonumber(vehicleData[v]["vSlot"])][1] = "Price Nadarad"
						else
							infoData[thePlayer][tonumber(vehicleData[v]["vSlot"])][1] = "Price: $"..tonumber(vehicleData[v]["vPrice"])..""
						end
						infoData[thePlayer][tonumber(vehicleData[v]["vSlot"])][2] = "Fuel: %"..tonumber(getElementData(v,"fuel"))..""
						infoData[thePlayer][tonumber(vehicleData[v]["vSlot"])][3] = "Bime: "..tonumber(vehicleData[v]["vBime"])..""
						infoData[thePlayer][tonumber(vehicleData[v]["vSlot"])][4] = "Plate: "..tostring(vehicleData[v]["vPlate"])..""
						infoData[thePlayer][tonumber(vehicleData[v]["vSlot"])][5] = "Tolid: "..tostring(vehicleData[v]["vDate"])..""
						infoData[thePlayer][tonumber(vehicleData[v]["vSlot"])][6] = "ID : "..tonumber(vehicleData[v]["vSlot"])..""
						infoData[thePlayer][tonumber(vehicleData[v]["vSlot"])][7] = ""..getVehicleRealName(v)..""
						triggerClientEvent("displayVehicleInformation",thePlayer,thePlayer,tonumber(vehicleData[v]["vSlot"]),infoData[thePlayer][tonumber(vehicleData[v]["vSlot"])])
					end
				end
			end
		else
			sendPlayerMessage("#fc3600[Error] Shoma Khodroei Nadarid!",thePlayer)
		end
	else
		sendPlayerMessage("#fc3600[Error] Lotfan Spam Nakonid!",thePlayer)
	end
end)


RegisterCommand("towcar",function ( thePlayer, command, car)
	if not spamtimer[thePlayer] then 
		if car then
			spamtimer[thePlayer] = setTimer(function(thePlayer)
				spamtimer[thePlayer] = nil
			end,3000,1,thePlayer)
			for index, khodro in ipairs( getElementsByType("vehicle") ) do
				if vehicleData[khodro] and tostring(vehicleData[khodro]["vOwner"]) == tostring(accSys:GetPlayerData(thePlayer,"pName")) then
					if tonumber(vehicleData[khodro]["vSlot"]) == tonumber(car) then
						if isVehicleEmpty(khodro) then
							if getPlayerMoney(thePlayer) < towcarCash then
								outputChatBox ( "#fc3600[Error]:#FFFFFF Shoma Poole Kafi Dar Jib nadarid.", thePlayer, 230,0,0 ,true)
								return false
							else
								setElementPosition(khodro,tonumber(vehicleData[khodro]["vLocationX"]),tonumber(vehicleData[khodro]["vLocationY"]),tonumber(vehicleData[khodro]["vLocationZ"]))
								setElementRotation(khodro,tonumber(vehicleData[khodro]["vRotationX"]),tonumber(vehicleData[khodro]["vRotationY"]),tonumber(vehicleData[khodro]["vRotationZ"]))
								setElementDimension(khodro,tonumber(vehicleData[khodro]["vDime"]))
								
								outputChatBox ( "#00FF00[Done]#FFFFFF Mashine ID "..car.." Shoma Tow Shod!", thePlayer, 230,0,0 ,true)
								takePlayerMoney(thePlayer,towcarCash)
								return true
							end
						else
							outputChatBox ( "#fc3600[Error]:#FFFFFF Mashine #fc3600"..car.."#FFFFFF Shoma Dar Hale Estefade Ast!", thePlayer, 230,0,0 ,true)
							return false
						end
					end
				end
			end
			outputChatBox ( "#fc3600[Error]:#FFFFFF Shoma Mashini Ba ID #fc3600"..car.."#FFFFFF Nadarid!", thePlayer, 230,0,0 ,true)
			return false
		else
			outputChatBox("#cdcdcdSyntax: /towcar <Car-ID> " , thePlayer,255,255,255,true)
		end
	else
		outputChatBox("#fc3600[Error] Lotfan Spam Nakonid!",thePlayer,255,255,255,true)
	end
end)



function getNearestVehicle(player,distance)
	local tempTable = {}
	local lastMinDis = distance-0.0001
	local nearestVeh = false
	local px,py,pz = getElementPosition(player)
	local pint = getElementInterior(player)
	local pdim = getElementDimension(player)
	for _,v in pairs(getElementsByType("vehicle")) do
		local vint,vdim = getElementInterior(v),getElementDimension(v)
		if vint == pint and vdim == pdim then
			local vx,vy,vz = getElementPosition(v)
			local dis = getDistanceBetweenPoints3D(px,py,pz,vx,vy,vz)
			if dis < distance then
				if dis < lastMinDis then 
					lastMinDis = dis
					nearestVeh = v
				end
			end
		end
	end
	return nearestVeh
end


locktime = {}

function bazkardaneghofl(root)
	local nearveh = getNearestVehicle(root,15)
	if nearveh then
		if string.find(getElementID(nearveh),"rentalveh") then
			if rentsys:isVehicleRented(nearveh) then
				if rentsys:getVehicleRentedBy(nearveh) == root then
					if getElementData(nearveh,"locked") == true then  
						setElementData(nearveh,"locked",false)
						setVehicleLocked ( nearveh, false )
						outputChatBox("#00ff00[Rental]:#00FF00 Ghofl Baz Shod", root, 255, 255, 255, true)
						setVehicleOverrideLights(nearveh, 2)
						locktime[root] = setTimer(function(thePlayer)
							setVehicleOverrideLights(nearveh, 1)
							locktime[thePlayer] = nil
						end, 100, 1,root)
					else
						setElementData(nearveh,"locked",true)
						outputChatBox("#ff0000[Rental]:#FF0000 Ghofl Baste Shod", root, 255, 255, 255, true)
						setVehicleLocked ( nearveh, true )
						for _, cardoors in ipairs({ 0, 1, 2, 3, 4, 5 }) do
							setVehicleDoorOpenRatio ( nearveh, cardoors, 0, 1000 )
							setVehicleOverrideLights(nearveh, 2)
							locktime[root] = setTimer(function(thePlayer)
								setVehicleOverrideLights(nearveh, 1)
								locktime[thePlayer] = nil
							end, 100, 1,root)
						end
					end
				end
			end
		else
			if not locktime[root] then
				if getVehicleData(nearveh,"vOwner") and tostring(accSys:GetPlayerData(root,"pName")) == tostring(getVehicleData(nearveh,"vOwner")) or tonumber(accSys:GetPlayerData(root,"pID")) == tonumber(getVehicleData(nearveh,"vSecondOwner")) then
					if getElementData(nearveh,"locked") == true then  
						setElementData(nearveh,"locked",false)
						outputChatBox("#00ff00Ghofl Baz Shod", root, 255, 255, 255, true)
						setVehicleData(nearveh,"vLock",0)
						setVehicleLocked ( nearveh, false )
						triggerClientEvent("lockSoundEveryone", resourceRoot, nearveh)
						setVehicleOverrideLights(nearveh, 2)
						locktime[root] = setTimer(function(thePlayer)
							setVehicleOverrideLights(nearveh, 1)
							locktime[thePlayer] = nil
						end, 100, 1,root)
					else
						setElementData(nearveh,"locked",true)
						outputChatBox("#ff0000Ghofl Baste Shod", root, 255, 255, 255, true)
						setVehicleData(nearveh,"vLock",0)
						setVehicleLocked ( nearveh, true )
						triggerClientEvent("lockSoundEveryone", resourceRoot, nearveh)
						for _, cardoors in ipairs({ 0, 1, 2, 3, 4, 5 }) do
							setVehicleDoorOpenRatio ( nearveh, cardoors, 0, 1000 )
							setVehicleOverrideLights(nearveh, 2)
							locktime[root] = setTimer(function(thePlayer)
								setVehicleOverrideLights(nearveh, 1)
								locktime[thePlayer] = nil
							end, 100, 1,root)
						end
					end
				end
			end
		end
	end
 end
addEvent("everyoneLock",true)
addEventHandler("everyoneLock", getRootElement(), bazkardaneghofl)


function SitOnCar ( thePlayer, seat, jacked ) 
	--if getElementData(source,"VehicleBime") >= 1 then
		if getElementData(source,"locked") == true and seat == 0 then
		
			cancelEvent()
			outputChatBox ( "#ff0f0fGhofle!", thePlayer, 255,45,45 ,true)

		end
	--[[else 
		outputChatBox ( "#ff0f0fKhodro Kharab Shode Ast! Baraye Tamr Az #00ff00[/tamirekhodro]#ff00f0 Estefade Konid!", thePlayer, 255,45,45 ,true)
	end]]
end
addEventHandler ( "onVehicleStartEnter", getRootElement(), SitOnCar )


function bazkardaneghoflin(root)
	local theVehicle = getPedOccupiedVehicle ( root )
	local playername = getPlayerName(root)
	if string.find(getElementID(theVehicle),"rentalveh") then
		if rentsys:isVehicleRented(theVehicle) then
			if rentsys:getVehicleRentedBy(theVehicle) == root then
				local posX, posY, posZ = getElementPosition( theVehicle )
				for index, toMashine in ipairs( getElementsByType("player") ) do
					if isPedInVehicle (toMashine) then
						local yourVehicle = getPedOccupiedVehicle(toMashine)
						if yourVehicle == theVehicle then
						end
					end
				end
				if getElementData(theVehicle,"locked") == true then
					setElementData(theVehicle,"locked",false)
					outputChatBox("#00ff00Ghofl Baz Shod", root,255,255,255, true)
					setVehicleLocked ( theVehicle, false )
				else
					setElementData(theVehicle,"locked",true)
					outputChatBox("#ff0000Ghofl Baste Shod", root,255,255,255, true)
					setVehicleLocked ( theVehicle, true )
				end
			end
		end
	else
		if getVehicleData(theVehicle,"vOwner") and tostring(accSys:GetPlayerData(root,"pName")) == tostring(getVehicleData(theVehicle,"vOwner")) or tonumber(accSys:GetPlayerData(root,"pID")) == tonumber(getVehicleData(theVehicle,"vSecondOwner")) then
			local posX, posY, posZ = getElementPosition( theVehicle )
			for index, toMashine in ipairs( getElementsByType("player") ) do
				if isPedInVehicle (toMashine) then
					local yourVehicle = getPedOccupiedVehicle(toMashine)
					if yourVehicle == theVehicle then
						triggerClientEvent("lockSoundInside", toMashine, toMashine)
					end
				end
			end
			if getElementData(theVehicle,"locked") == true then
				setElementData(theVehicle,"locked",false)
				outputChatBox("#00ff00Ghofl Baz Shod", root,255,255,255, true)
				setVehicleData(theVehicle,"vLock",0)
				setVehicleLocked ( theVehicle, false )
			else
				setElementData(theVehicle,"locked",true)
				outputChatBox("#ff0000Ghofl Baste Shod", root,255,255,255, true)
				setVehicleData(theVehicle,"vLock",1)
				setVehicleLocked ( theVehicle, true )
			end
		end
	end
end
addEvent("insideLock",true)
addEventHandler("insideLock", root, bazkardaneghoflin)



myMarker = {}
myBlip = {}

locatecarspam = {}
RegisterCommand("locatecar",
function ( thePlayer, command, car)
	if not myMarker[thePlayer] then
		if car then
			for index, Mashin in ipairs( getElementsByType("vehicle") ) do
				if getVehicleData(Mashin,"vOwner") and tostring(getVehicleData(Mashin,"vOwner")) == tostring(accSys:GetPlayerData(thePlayer,"pName")) then
					if tonumber(getVehicleData(Mashin,"vSlot")) == tonumber(car) then
						local x,y,z = getElementPosition(Mashin)
							
						myMarker[thePlayer] = createMarker(x,y,z,"checkpoint",1.00,50,150,85,120,thePlayer)
						myBlip[thePlayer] = createBlipAttachedTo(myMarker[thePlayer],0,2,255,0,0,255,0,99999.0,thePlayer)
						attachElements(myMarker[thePlayer],Mashin)
						outputChatBox("#00FF00Mogheyiat Makanie #FFFFFF"..getVehicleRealName(Mashin).." #00FF00Dar GPSe Shoma Moshakhas Shod! " , thePlayer,255,255,255,true)
						return true
					end
				end
			end
			outputChatBox ( "#fc3600[Error] Shoma Mashini Ba ID'e #ffffff"..car.."#fc3600 Nadarid!", thePlayer, 230,0,0 ,true)
			return false
		else
			outputChatBox("#cdcdcdSyntax: /"..command.." <Car-ID> " , thePlayer,255,255,255,true)
		end
	else
		outputChatBox("#ff0000[Error]#FFFFFF Shoma Yek Mashin ra Locate Karde Boodid, Az [/cancel locate] Estefade konid! " , thePlayer,255,255,255,true)
	end
end)

RegisterCommand("cancel",
function ( thePlayer, command, whatToCancel)
	if whatToCancel then
		local whatToCancel = tostring(whatToCancel)
		if string.lower(whatToCancel) == "locate" then
			if myMarker[thePlayer] then
				destroyElement(myMarker[thePlayer])
				destroyElement(myBlip[thePlayer])
				
				myMarker[thePlayer] = nil
				myBlip[thePlayer] = nil
				outputChatBox("#cdcdcdShoma Locate Ra Cancel Kardid! " , thePlayer,255,255,255,true)
				return true
			else
				outputChatBox ( "#fc3600[Error] Shoma Khodro'i Locate Nakardid!", thePlayer, 230,0,0 ,true)
			end
		else
			outputChatBox("#cdcdcdSyntax: /"..command.." <locate/find> " , thePlayer,255,255,255,true)
		end
	else
		outputChatBox("#cdcdcdSyntax: /"..command.." <locate/find> " , thePlayer,255,255,255,true)
	end
end)

inSellCar = {}

addCommandHandler("sellcar",function(thePlayer,cmd)
if not sellcarto[thePlayer] then
	if isPedInVehicle(thePlayer) then
		local car = getPedOccupiedVehicle(thePlayer)
		if getVehicleData(car,"vOwner") and tostring(getVehicleData(car,"vOwner")) == tostring(accSys:GetPlayerData(thePlayer,"pName")) then
			if not inSellCar[thePlayer] then	
				--if tonumber(getVehicleData(car,"vMod")) == 1 then
					local vehiclePrice = tonumber(getVehiclePrice(car))
					inSellCar[thePlayer] = {thePlayer,car,vehiclePrice,tonumber(getVehicleData(car,"vID"))}
					sellcarto[thePlayer] = nil
					triggerClientEvent("ask_Sure",thePlayer,thePlayer,"Aya Mikhahid in Khodro ra Be Qeymate $"..math.floor(tonumber(vehiclePrice)/100*50).." Befrooshid ?","sellcar_server")
				--else
				--	outputChatBox("#FF0000[Error]:#FFFFFF in Khodro Qabele Foroosh Nemibashad.",thePlayer,255,255,255,true)
			--	end
			end
		else
			outputChatBox("#FF0000[Error]:#FFFFFF Shoma Maleke in Khodro nistid.",thePlayer,255,255,255,true)
		end
	else
		outputChatBox("#FF0000[Error]:#FFFFFF Baraye Sellcar Bayad Dar yek Khodro Bashid.",thePlayer,255,255,255,true)
	end
	end
end,false,false)

addEvent("syncSellCarCancellation",true)
addEventHandler("syncSellCarCancellation",getRootElement(),function(thePlayer)
	if inSellCar[thePlayer] then
		inSellCar[thePlayer] = nil
	end
end)

addEvent("requestSellVehicle",true)
addEventHandler("requestSellVehicle",getRootElement(),function(thePlayer)
	if inSellCar[thePlayer] then
		local car = inSellCar[thePlayer][2]
		if car then
			if isElement(car) then
				local price = math.floor(tonumber(inSellCar[thePlayer][3])/100*50)
				givePlayerMoney(thePlayer,math.floor(tonumber(price)))
				
				local deleteQuery = dbQuery(accSys:getMySQLC(), "DELETE FROM `vehicles` WHERE `vID` = '"..tonumber(inSellCar[thePlayer][4]).."' ")
				dbFree(deleteQuery)
				
				destroyElement(car)
				
				if vehicleTable[tonumber(inSellCar[thePlayer][4])] then
					if vehicleData[vehicleTable[tonumber(inSellCar[thePlayer][4])]] then
						vehicleData[vehicleTable[tonumber(inSellCar[thePlayer][4])]] = nil
					end
					vehicleTable[tonumber(inSellCar[thePlayer][4])] = nil
				end
				
				sortVehicles(thePlayer)
				inSellCar[thePlayer] = nil
				outputChatBox("#00FF00[Done]:#FFFFFF Shoma in Khodro ra Be Qeymate #00ff00$"..price.." #ffffffBe Server Forookhtid!",thePlayer,255,255,255,true)
				return
			end
		end
		inSellCar[thePlayer] = nil
	end
end)


addCommandHandler("givekey",function(thePlayer,cmd,target)
	if isPedInVehicle(thePlayer) then
		local car = getPedOccupiedVehicle(thePlayer)
		if getVehicleData(car,"vOwner") and tostring(getVehicleData(car,"vOwner")) == tostring(accSys:GetPlayerData(thePlayer,"pName")) then
			if target then
				local taraf = miscSys:findPlayer(thePlayer,target)
				if taraf then
					if thePlayer ~= taraf then
						if isPedInVehicle(taraf) and getPedOccupiedVehicle(taraf) == car then
							local tarafID = tonumber(accSys:GetPlayerData(taraf,"pID"))
							
							setVehicleData(car,"vSecondOwner",tarafID)
							
							outputChatBox("#00FF00Shoma Kelide Dovome Khodro ra Be "..getPlayerName(taraf).." Dadid.",thePlayer,255,255,255,true)
							outputChatBox("#00FF00Player "..getPlayerName(thePlayer).." Kelide Dovome Khodro ra Be Shoma Dad.",taraf,255,255,255,true)
						else
							outputChatBox("#FF0000[Error]:#FFFFFF in Player Dar Mashine Shoma Nist!",thePlayer,255,255,255,true)
						end
					else
						outputChatBox("#FF0000[Error]:#FFFFFF Be Khodet Nemitooni Kelid Bedi!",thePlayer,255,255,255,true)
					end
				end
			else
				outputChatBox("#00FF00Bezan /givekey <Partofname/ID>",thePlayer,255,255,255,true)
			end
		else
			outputChatBox("#FF0000[Error]:#FFFFFF Shoma Maleke in Khodro nistid.",thePlayer,255,255,255,true)
		end
	else
		outputChatBox("#FF0000[Error]:#FFFFFF Baraye GiveKey Bayad Dar yek Khodro Bashid.",thePlayer,255,255,255,true)
	end
end,false,false)

addCommandHandler("takekey",function(thePlayer,cmd)
	if isPedInVehicle(thePlayer) then
		local car = getPedOccupiedVehicle(thePlayer)
		if getVehicleData(car,"vOwner") and tostring(getVehicleData(car,"vOwner")) == tostring(accSys:GetPlayerData(thePlayer,"pName")) then
			local taraf = miscSys:findPlayer(thePlayer,target)
			if tonumber(getVehicleData(car,"vSecondOwner")) >= 1 then
				setVehicleData(car,"vSecondOwner",0)
				
				outputChatBox("#00FF00Shoma Kelide Dovome Khodro ra Batel Kardid.",thePlayer,255,255,255,true)
			else
				outputChatBox("#FF0000[Error]:#FFFFFF Kelide Dovome Khodro Daste Kasi Nist.",thePlayer,255,255,255,true)
			end
		else
			outputChatBox("#FF0000[Error]:#FFFFFF Shoma Maleke in Khodro nistid.",thePlayer,255,255,255,true)
		end
	else
		outputChatBox("#FF0000[Error]:#FFFFFF Baraye Takekey Bayad Dar yek Khodro Bashid.",thePlayer,255,255,255,true)
	end
end,false,false)

addEventHandler("onVehicleExplode",getRootElement(),function()
	if getElementData(source,"VehicleBime") and getElementData(source,"VehicleBime") >= 1 then
		setElementData(source,"VehicleBime",tonumber(getElementData(source,"VehicleBime")) - 1)
		setVehicleData(source,"vBime",tonumber(getElementData(source,"VehicleBime")))
	if isElement(car) and getElementType(car) == "vehicle" then
	    respawnVehicle(car)
	end
	end
end)

BimeDarsad = 0.12
TamirDarsad = 0.27



addCommandHandler("kharidebime",function(thePlayer,cmd,meghdar)
	if isPedInVehicle(thePlayer) then
		local car = getPedOccupiedVehicle(thePlayer)
		local vehid = getElementModel(car)
		if getVehicleData(car,"vOwner") and tostring(getVehicleData(car,"vOwner")) == tostring(accSys:GetPlayerData(thePlayer,"pName")) then
			if meghdar then
				local meghdar = math.floor(tonumber(meghdar))
				if meghdar then
					if meghdar >= 1 then
					if getVehiclePrice(car) then
						if getElementData(car,"VehicleBime") >= 1 then
							local GheymateHarBime = math.floor(tonumber(getVehiclePrice(car))/100*BimeDarsad)
							local totalPrice = GheymateHarBime * meghdar
							if getPlayerMoney(thePlayer) >= totalPrice then
								setElementData(car,"VehicleBime",tonumber(getElementData(car,"VehicleBime")) + meghdar)
								setVehicleData(car,"vBime",tonumber(getElementData(car,"VehicleBime")))
								outputChatBox("#00ff00Shoma Meghdare "..meghdar.." Adad Bime Baraye In Khodro Kharidari Kardid!",thePlayer,255,255,255,true)
								takePlayerMoney(thePlayer,totalPrice)
							else
								outputChatBox("#fc3600[Error]:#FFFFFF Poole Shoma Kafi Nemibashad!",thePlayer,255,255,255,true)
							end
						else
							outputChatBox("#fc3600[Error]:#FFFFFF In Khodro Kharabe , Az #fc3600/tamirekhodro#FFFFFF Estefade Konid!",thePlayer,255,255,255,true)
						end
					else
						outputChatBox("#fc3600[Error]:#FFFFFF Baraye In Khodro Gheymate Bime Taein Nashode!",thePlayer,255,255,255,true)
					end
					else
						outputChatBox("#fc3600[Error]:#FFFFFF Shoma Nemitavanid Kamtar Az 1 Bime Bekharid!",thePlayer,255,255,255,true)
					end
				else
					outputChatBox("#cdcdcdSyntax: /bime <Meghdar> (Baraye Estelame Gheymate Bime Az /pbime Estefade Konid)",thePlayer,255,255,255,true)
				end
			else
				outputChatBox("#cdcdcdSyntax: /bime <Meghdar> (Baraye Estelame Gheymate Bime Az /pbime Estefade Konid)",thePlayer,255,255,255,true)
			end
		else
			outputChatBox("#fc3600[Error]:#FFFFFF In Khodro Male Shoma Nist!",thePlayer,255,255,255,true)
		end
	else
		outputChatBox("#fc3600[Error]:#FFFFFFBayad Dakhele Khodro Bashid!",thePlayer,255,255,255,true)
	end
end,false,false)


addCommandHandler("tamirekhodro",function(thePlayer,cmd)
	if isPedInVehicle(thePlayer) then
		local car = getPedOccupiedVehicle(thePlayer)
		local vehid = getElementModel(car)
		if getVehicleData(car,"vOwner") and tostring(getVehicleData(car,"vOwner")) == tostring(accSys:GetPlayerData(thePlayer,"pName")) then
			if getVehiclePrice(car) then
				if getElementData(car,"VehicleBime") == 0 then
					local GheymateHarBime = math.floor(tonumber(getVehiclePrice(car))/100*TamirDarsad)
					if getPlayerMoney(thePlayer) >= GheymateHarBime then
						setElementData(car,"VehicleBime",1)
						setVehicleData(car,"vBime",tonumber(getElementData(car,"VehicleBime")))
						outputChatBox("#00ff00Shoma In Khodro ra Tamir Kardid!",thePlayer,255,255,255,true)
						takePlayerMoney(thePlayer,GheymateHarBime)
					else
						outputChatBox("#fc3600[Error]:#FFFFFF Poole Shoma Kafi Nemibashad!",thePlayer,255,255,255,true)
					end
				else
					outputChatBox("#fc3600[Error]:#FFFFFF In Khodro Niazi Be Tamir Nadarad!",thePlayer,255,255,255,true)
				end
			else
				outputChatBox("#fc3600[Error]:#FFFFFF Baraye In Khodro Gheymate Bime Taein Nashode!",thePlayer,255,255,255,true)
			end
		else
			outputChatBox("#fc3600[Error]:#FFFFFF In Khodro Male Shoma Nist!",thePlayer,255,255,255,true)
		end
	else
		outputChatBox("#fc3600[Error]:#FFFFFFBayad Dakhele Khodro Bashid!",thePlayer,255,255,255,true)
	end
end,false,false)

addCommandHandler("pbime",function(thePlayer,cmd,meghdar)
	if isPedInVehicle(thePlayer) then
		local car = getPedOccupiedVehicle(thePlayer)
		local vehid = getElementModel(car)
		if getVehicleData(car,"vOwner") and tostring(getVehicleData(car,"vOwner")) == tostring(accSys:GetPlayerData(thePlayer,"pName")) then
			if meghdar then
				local meghdar = math.floor(tonumber(meghdar))
				if meghdar then
					if getVehiclePrice(car) then
						if meghdar >= 1 then
						local GheymateHarBime = math.floor(tonumber(getVehiclePrice(car))/100*BimeDarsad)
						local GheymatTamir = math.floor(tonumber(getVehiclePrice(car))/100*TamirDarsad)
						local totalPrice = GheymateHarBime * meghdar
						outputChatBox("#00ff00[Server]:#FFFFFF Gheymate Har Bime Baraye #ff0000"..getVehicleRealName(car).."#FFFFFF: $"..convertNumber(GheymateHarBime).."",thePlayer,255,255,255,true)
						outputChatBox("#00ff00[Server]:#FFFFFF Gheymate #ff0000"..meghdar.." Adad#FFFFFF Bime Baraye #ff0000"..getVehicleRealName(car).."#FFFFFF: $"..convertNumber(totalPrice).."",thePlayer,255,255,255,true)
						outputChatBox("#00ff00[Server]:#FFFFFF Gheymate #ff0000 Gheymat Tamir in Khodro : "..GheymatTamir.." ",thePlayer,255,255,255,true)
						end
					else
						outputChatBox("#fc3600[Error]:#FFFFFF Baraye In Khodro Gheymate Bime Taein Nashode!",thePlayer,255,255,255,true)
					end
				else
					outputChatBox("#cdcdcdSyntax: /"..cmd.." <Meghdar>",thePlayer,255,255,255,true)
				end
			else
				outputChatBox("#cdcdcdSyntax: /"..cmd.." <Meghdar>",thePlayer,255,255,255,true)
			end
		else
			outputChatBox("#fc3600[Error]:#FFFFFF In Khodro Male Shoma Nist!",thePlayer,255,255,255,true)
		end
	else
		outputChatBox("#fc3600[Error]:#FFFFFFBayad Dakhele Khodro Bashid!",thePlayer,255,255,255,true)
	end
end,false,false)

-- Admin Commands


addCommandHandler("setvehprice",function(thePlayer,cmd,vehid,newprice)
	if tonumber(accSys:GetPlayerData(thePlayer,"pAdmin")) >= 12 then
	if vehid and newprice then
		local vehid = math.floor(tonumber(vehid))
		local new = math.floor(tonumber(newprice))
		if IsValidVehicle(vehid) then
			if new >= 0 then
				local xml = xmlLoadFile("price.xml")
				local xmlRoot = xmlFindChild (xml,"price",0)
				if (xmlRoot) then
					for i,v in ipairs (xmlNodeGetChildren(xmlRoot)) do
						if tonumber(xmlNodeGetAttribute(v, "ID")) then
							if tonumber(xmlNodeGetAttribute(v, "ID")) == vehid then
								xmlNodeSetAttribute ( v, "Price", new)
								prices[tonumber(xmlNodeGetAttribute(v, "ID"))] = tonumber(new)
								outputChatBox("#00FF00[ADM]:#FFFFFF Shoma Gheymate #00FF00"..getModelRealName(vehid).."#FFFFFF ra be #00FF00"..new.."#FFFFFF Taghir Dadid!",thePlayer,255,255,255,true)
								xmlSaveFile(xml)
								xmlUnloadFile(xml)
								return
							end
						end
					end
				end
				
				local createdXml = xmlCreateChild ( xmlRoot, "price" )
				xmlNodeSetAttribute ( createdXml, "ID", tonumber(vehid))
				xmlNodeSetAttribute ( createdXml, "Price", tonumber(new))
				outputChatBox("#00FF00[ADM]:#FFFFFF Shoma Gheymate #00FF00"..getModelRealName(vehid).."#FFFFFF ra be #00FF00"..new.."#FFFFFF Taghir Dadid!",thePlayer,255,255,255,true)
				xmlSaveFile(xml)
				xmlUnloadFile(xml)
				
				prices[tonumber(vehid)] = tonumber(new)
				return
			else
				outputChatBox("#FF0000[Error]:#FFFFFF Meqdare Gheymate Jadid bayad Bishtar az $1 Bashe!",thePlayer,255,255,255,true)
			end
		else
			outputChatBox("#FF0000[Error]:#FFFFFF ID khodro Eshtebah ast!",thePlayer,255,255,255,true)
		end
	else
		outputChatBox("#CDCDCDBezan: /setvehprice <Vehicle-ID> <New-Price>",thePlayer,255,255,255,true)
	end
	else 
		sendPlayerMessage("#FF0000Shoma Dastresi Be In Dastor Ra Nadarid!",thePlayer) 
	end
end,false,false)


addCommandHandler("delcar",function(thePlayer,cmd)
	if tonumber(accSys:GetPlayerData(thePlayer,"pAdmin")) >= 11	then
	if isPedInVehicle(thePlayer) then
		local car = getPedOccupiedVehicle(thePlayer)
		if getVehicleData(car,"vOwner") then
			local ownerref = tostring(getVehicleData(car,"vOwner"))
			local vid = tonumber(getVehicleData(car,"vID"))
			for index,allpl in ipairs(getElementsByType("player")) do
				if getElementData(allpl,"loggedIn") == true then
					if tostring(accSys:GetPlayerData(allpl,"pName")) == ownerref then
						local deleteQuery = dbQuery(accSys:getMySQLC(), "DELETE FROM `vehicles` WHERE `vID` = '"..vid.."' ")
						dbFree(deleteQuery)
						destroyElement(car)						
						sortVehicles(allpl)
						
						outputChatBox("#FF0000[ADM]:#FFFFFF Shoma in khodro ra Delete Kardid! (Owner: "..ownerref..")",thePlayer,255,255,255,true)
						return
					end
				end
			end
		else
			outputChatBox("#ff0000[Error]:#FFFFFF in Khodro Owner Nadarad!",thePlayer,255,255,255,true)
		end
	else
		outputChatBox("#ff0000[Error]:#FFFFFF lotfan Savare yek Khodro Shavid!",thePlayer,255,255,255,true)
	end
	else 
		sendPlayerMessage("#FF0000Shoma Dastresi Be In Dastor Ra Nadarid!",thePlayer) 
	end
end,false,false)


addCommandHandler("addcar",function(thePlayer,cmd,target,id)
	if tonumber(accSys:GetPlayerData(thePlayer,"pAdmin")) >= 11 then
	if target and id then
		local taraf = miscSys:findPlayer(thePlayer,target)
		local id = math.floor(tonumber(id))
		if taraf then
			if id then
				if IsValidVehicle(id) then
					local tarafSlot = tonumber(accSys:GetPlayerData(taraf,"pCarSlot"))
					local tarafCars = tonumber(accSys:GetPlayerData(taraf,"pCars"))
					if tarafSlot > tarafCars then
						if not deliveryCar[taraf] then
							triggerClientEvent("toggleDS",thePlayer,thePlayer,false,"all")
							accSys:SetPlayerData(taraf,"pCars",accSys:GetPlayerData(taraf,"pCars") + 1)
							local x,y,z = getElementPosition(taraf)
							local nowtarikh = getTarikh()
							local c1,c2,c3,c4,c5,c6 = math.random(1,255),math.random(1,255),math.random(1,255),math.random(1,255),math.random(1,255),math.random(1,255)
							local l1,l2,l3 = math.random(1,255),math.random(1,255),math.random(1,255)
							local vehicleGenerator = dbQuery(accSys:getMySQLC(), "INSERT INTO `vehicles` SET `vOwner` = ?, `vModel`= ?, `vLocationX` = ?, `vLocationY` = ?, `vLocationZ` = ?, `vRotationX` = ?, `vRotationY` = ?, `vRotationZ` = ?, `vPrice` = ?, `vLock` = ?,`vFuel` = ?, `vSlot` = ?, `vDate` = ?, `vMod` = ?, `vColor1R` = ?, `vColor1G` = ?, `vColor1B` = ?, `vColor2R` = ?, `vColor2G` = ?, `vColor2B` = ?, `vLightsR` = ?, `vLightsG` = ?, `vLightsB` = ?", tostring(accSys:GetPlayerData(taraf,"pName")),id,x,y,z,0,0,0,0, 1, 100,tonumber(accSys:GetPlayerData(taraf,"pCars")),nowtarikh,3,c1,c2,c3,c4,c5,c6,l1,l2,l3)
							dbFree(vehicleGenerator)
							
							deliveryCar[taraf] = setTimer(function(taraf)
								generateVehicle(taraf,tonumber(accSys:GetPlayerData(taraf,"pCars")))
								deliveryCar[taraf] = nil
							end,1000,1,taraf)
							
							outputChatBox("#00FF00[Done]:#FFFFFF Shoma in khodro ra Be "..getPlayerName(taraf).." Dadid!",thePlayer,255,255,255,true)
						end
					else
						outputChatBox("#FF0000[Error]:#FFFFFF Car-Slote in fard #ff0000"..tarafCars.."/"..tarafSlot.."#ffffff Ast!",thePlayer,255,255,255,true)
					end
				else
					outputChatBox("#FF0000[Error]:#FFFFFF ID Car eshtebast!",thePlayer,255,255,255,true)
				end
			else
				outputChatBox("#00FF00Bezan: #FFFFFF/addcar <Partofname/ID> <Model-ID> <Sellable>",thePlayer,255,255,255,true)
			end
		end
	else
		outputChatBox("#00FF00Bezan: #FFFFFF/addcar <Partofname/ID> <Model-ID> <Sellable>",thePlayer,255,255,255,true)
	end
	end
end,false,false)


addCommandHandler("setowner",function(thePlayer,cmd,target)
	if tonumber(accSys:GetPlayerData(thePlayer,"pAdmin")) >= 11 then
	if target then
		local taraf = miscSys:findPlayer(thePlayer,target)
		if taraf then
			if isPedInVehicle(thePlayer) then
				local car = getPedOccupiedVehicle(thePlayer)
				local tarafSlot = tonumber(accSys:GetPlayerData(taraf,"pCarSlot"))
				local tarafCars = tonumber(accSys:GetPlayerData(taraf,"pCars"))
				if tarafSlot > tarafCars then
					local tarafID = tostring(accSys:GetPlayerData(taraf,"pName"))
					if getVehicleData(car,"vOwner") then
						for index,ppl in ipairs(getElementsByType("player")) do
							if getElementData(ppl,"loggedIn") then
								if tostring(getVehicleData(car,"vOwner")) == tostring(accSys:GetPlayerData(ppl,"pName")) then
									if deliveryCar[ppl] then
										return
									end
									
									setVehicleData(car,"vOwner",tostring(tarafID))
									sortVehicles(ppl)
									prOwner = ppl
								end
							end
						end
						
						outputChatBox("#00FF00[ADM]:#ffffff Shoma in Khodro ra be #00ff00"..getPlayerName(taraf).."#FFFFFF Dadid! (Owner Qabli: "..getPlayerName(prOwner)..")",thePlayer,255,255,255,true)
					else
						outputChatBox("#FF0000[Error]:#FFFFFF in khodro saheb nadarad!",thePlayer,255,255,255,true)
					end
				else
					outputChatBox("#FF0000[Error]:#FFFFFF Car-Slote in fard #ff0000"..tarafCars.."/"..tarafSlot.."#ffffff Ast!",thePlayer,255,255,255,true)
				end
			else
				outputChatBox("#FF0000[Error]:#FFFFFF Shoma dar Mashin nistid!",thePlayer,255,255,255,true)
			end
		end
	else
		outputChatBox("#00FF00Bezan: #FFFFFF/setowner <Partofname/ID>",thePlayer,255,255,255,true)
	end
	end
end,false,false)
--MarkerPlate = createMarker(632.796875,-1399.7998046875,13.326494216919,"cylinder",4,255,255,255,255)



addCommandHandler("estelam",function(thePlayer,cmd,target)
	if tonumber(accSys:GetPlayerData(thePlayer,"pAdmin")) >= 11 then
		if isPedInVehicle(thePlayer) then
			local car = getPedOccupiedVehicle(thePlayer)
				if getVehicleData(car,"vOwner") then
					outputChatBox("#00FF00[ADM]:#ffffff Malek In Mashin #00ff00"..getVehicleData(car,"vOwner").." #ffffffAst.",thePlayer,255,255,255,true)
				else
					outputChatBox("#FF0000[Error]:#FFFFFF In Khodro Malek Nadarad!",thePlayer,255,255,255,true)
				end
		else
			outputChatBox("#FF0000[Error]:#FFFFFF Shoma Dar Mashin Nistid!",thePlayer,255,255,255,true)
		end
	end
end)

addCommandHandler("getcarhere",function (thePlayer,cmd,target)
	local car = getPedOccupiedVehicle(thePlayer)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 11 then
		if (target) then
			local plate = string.sub( table.concat({target}, " "), 1, 90 )
			if ( string.find( string.sub ( plate, 1, 1 ), " " ) ) then 
				return
			end
			for _,cars in ipairs (getElementsByType("vehicle")) do
				if cars then
					if getVehiclePlateText ( cars ) == plate then
						local x , y , z = getElementPosition(thePlayer)
						setElementPosition ( cars, x, tonumber(y)+2, z )
						outputChatBox("#00ff00Khodro Ba Pelak'e #ffffff"..plate.." #00ff00Teleport Shod.", thePlayer, 255, 255, 255, true)
					end
				end
			end
		else
			outputChatBox("#C0C0C0Bezan: /getcarhere <Pelak>", thePlayer, 255, 0, 0, true)
		end
	else
		outputChatBox("#ff0000Shoma Dastresi Be In Dastoor Nadarid.", thePlayer, 255, 255, 255, true)
	end
end
)

sellcarto = {}

local vehSys = exports["[4L]DS"]

--getVehicleData(car,"vPlate")

addCommandHandler("getcarhere",function (thePlayer,cmd,target)
	local car = getPedOccupiedVehicle(thePlayer)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 11 then
		if (target) then
			local plate = string.sub( table.concat({target}, " "), 1, 90 )
			if ( string.find( string.sub ( plate, 1, 1 ), " " ) ) then 
				return
			end
			for _,cars in ipairs (getElementsByType("vehicle")) do
				if cars then
					if getVehiclePlateText ( cars ) == plate then
						local x , y , z = getElementPosition(thePlayer)
						setElementPosition ( cars, x, tonumber(y)+2, z )
						outputChatBox("#00ff00Khodro Ba Pelak'e #ffffff"..plate.." #00ff00Teleport Shod.", thePlayer, 255, 255, 255, true)
					end
				end
			end
		else
			outputChatBox("#C0C0C0Bezan: /getcarhere <Pelak>", thePlayer, 255, 0, 0, true)
		end
	else
		outputChatBox("#ff0000Shoma Dastresi Be In Dastoor Nadarid.", thePlayer, 255, 255, 255, true)
	end
end
)

addCommandHandler("sellcarto",function(thePlayer,cmd,target,meghdar)
	if not inSellCar[thePlayer] then	
		if not sellcarto[thePlayer] then
			if isPedInVehicle(thePlayer) then
				local car = getPedOccupiedVehicle(thePlayer)
				local vehid = getElementModel(car)
				if vehSys:getVehicleData(car,"vOwner") and tostring(vehSys:getVehicleData(car,"vOwner")) == tostring(accSys:GetPlayerData(thePlayer,"pName")) then
					if target and meghdar then
						if tonumber(vehSys:getVehicleData(car,"vMod")) ~= 1 then
							sendPlayerMessage("#FF0000[Error]:#FFFFFF In Mashin ra Nemishe Forookht!",thePlayer)
							return
						end
						if getElementData(thePlayer,"befrooshmode") then
							return
						end
						local meghdar = math.floor(tonumber(meghdar))
						local taraf = miscSys:findPlayer(thePlayer,target)
						if taraf then
							if thePlayer == taraf then
								sendPlayerMessage("#FF0000[Error]:#FFFFFFMashino Be Khodet Nemitooni Befrooshi.",thePlayer)
								return
							end
							if sellcarto[taraf] then
								sendPlayerMessage("#FF0000[Error]:#FFFFFFIn Player Yek Darkhaste Digar Darad.",thePlayer)
								return
							end
							if meghdar then
								local tarafSlot = tonumber(accSys:GetPlayerData(taraf,"pCarSlot"))
								local tarafCars = tonumber(accSys:GetPlayerData(taraf,"pCars"))
								if tarafSlot > tarafCars then
									if vehSys:getVehiclePrice(car) then
										local price = tonumber(vehSys:getVehiclePrice(car))
										local HadaghalSellcar = price/100*50
										local HadaksarSellCar = price
										local HadaksarSellCar = math.floor(HadaksarSellCar)
										local HadaghalSellcar = math.floor(HadaghalSellcar)
										if tonumber(meghdar) < HadaghalSellcar or tonumber(meghdar) > HadaksarSellCar then
											outputChatBox("#ff0000[Error] #ffffffQeymat Foroshe In Mashin Bayad Beyne $"..convertNumber(HadaghalSellcar).." Ta "..convertNumber(HadaksarSellCar).." Bashad!", thePlayer, 255, 255, 255, true)
											return false 
										else
											setElementFrozen(car,true)
											setVehicleDamageProof(car,true)
											
											sellcarto[thePlayer] = {1,car,meghdar,taraf}
											sellcarto[taraf] = {0,car,meghdar,thePlayer}
											
											sendPlayerMessage("#00FF00[Sellcarto]:#FFFFFF Darkhaste Forooshe in Khodro Baraye #00FF00"..getPlayerName(taraf).."#FFFFFF Ersal Shod. ($"..convertNumber(meghdar)..")",thePlayer)
											
											sendPlayerMessage("#00FF00[Sellcarto]:#FFFFFF Player #00FF00"..getPlayerName(thePlayer).."#FFFFFF Mikhad In Khodro ra Be Shoma Befrooshe ($"..convertNumber(meghdar)..")",taraf)
											sendPlayerMessage("#00FF00[Sellcarto]:#FFFFFF Ghabool Kardan: #00FF00/asell#FFFFFF Rad Kardan:#FF0000 /rsell",taraf)
										end
											--[[if tonumber(accSys:GetPlayerData(thePlayer,"pEpic")) >= 1 then
												setElementFrozen(car,true)
												setVehicleDamageProof(car,true)
												
												sellcarto[thePlayer] = {1,car,meghdar,taraf}
												sellcarto[taraf] = {0,car,meghdar,thePlayer}
												
												sendPlayerMessage("#00FF00[Sellcarto]:#FFFFFF Darkhaste Forooshe in Khodro Baraye #00FF00"..getPlayerName(taraf).."#FFFFFF Ersal Shod. ($"..convertNumber(meghdar)..")",thePlayer)
												
												sendPlayerMessage("#00FF00[Sellcarto]:#FFFFFF Player #00FF00"..getPlayerName(thePlayer).."#FFFFFF Mikhad In Khodro ra Be Shoma Befrooshe ($"..convertNumber(meghdar)..")",taraf)
												sendPlayerMessage("#00FF00[Sellcarto]:#FFFFFF Ghabool Kardan: #00FF00/asell#FFFFFF Rad Kardan:#FF0000 /rsell",taraf)
												
											else
												sendPlayerMessage("#FF0000[Error]:#FFFFFF Baraye Forooshe In khodro Bayad (( VIP )) Bashid!",thePlayer)
											end]]
										
											
									else
										sendPlayerMessage("#fc3600[Error]:#FFFFFF Baraye In Khodro Gheymate Bime Taein Nashode!",thePlayer)
									end
								else
									sendPlayerMessage("#fc3600[Error]:#FFFFFF In Player Slote Kafi Baraye Kharide Khodro Nadarad!",thePlayer)
								end
							else
								sendPlayerMessage("#cdcdcdSyntax: /"..cmd.." <Partofname/ID> <Meghdar>",thePlayer)
							end
						end
					else
						sendPlayerMessage("#cdcdcdSyntax: /"..cmd.." <Partofname/ID> <Meghdar>",thePlayer)
					end
				else
					sendPlayerMessage("#fc3600[Error]:#FFFFFF In Khodro Male Shoma Nist!",thePlayer)
				end
			else
				sendPlayerMessage("#fc3600[Error]:#FFFFFFBayad Dakhele Khodro Bashid!",thePlayer)
			end
		end
		end
end,false,false)

addCommandHandler("asell",function(thePlayer,cmd)
	if sellcarto[thePlayer] then
		if sellcarto[thePlayer][1] == 0 then
			local tarafSlot = tonumber(accSys:GetPlayerData(thePlayer,"pCarSlot"))
			local tarafCars = tonumber(accSys:GetPlayerData(thePlayer,"pCars"))
			if tarafSlot > tarafCars then
				local qeymat = tonumber(sellcarto[thePlayer][3])
				if tonumber(getPlayerMoney(thePlayer)) >= tonumber(qeymat) then
					local taraf = sellcarto[thePlayer][4]
					local car = sellcarto[thePlayer][2]
					if isElement(taraf) and getElementType(taraf) == "player" then
						if isElement(taraf) and getElementType(taraf) == "player" then
							takePlayerMoney(thePlayer,qeymat)
							givePlayerMoney(taraf,qeymat)
							inSellCar[taraf] = nil
							sellcarto[taraf] = nil
							sellcarto[thePlayer] = nil
							
							vehSys:setVehicleData(car,"vOwner",tostring(accSys:GetPlayerData(thePlayer,"pName")))
							vehSys:setVehicleData(car,"vSecondOwner",tonumber(0))
							print(vehSys:getVehicleData(car,"vOwner"))
							setElementFrozen(car,false)
							setVehicleDamageProof(car,false)
							
							sendPlayerMessage("#00FF00Mobarak Bashe , Shoma In Mashin ro Kharidari Kardid!",thePlayer)
							sendPlayerMessage("#00FF00Mashine Shoma Be Foroosh Raft , Movafaq Bashid!",taraf)
							
							setTimer(function()
								vehSys:sortVehicles(thePlayer)
								vehSys:sortVehicles(taraf)
							end,200,1)
						else
							sellcarto[taraf] = nil
							inSellCar[taraf] = nil
							sellcarto[thePlayer] = nil
						end
					else
						sellcarto[thePlayer] = nil
						inSellCar[taraf] = nil
					end
				else
					sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Poole Kafi Baraye Kharide In Khodro Nadarid!",thePlayer)
				end
			else
				sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Slote Car Nadarid!",thePlayer)
			end
		else
			sendPlayerMessage("#FF0000[Error]:#FFFFFF Shoma Nemitoonid Darkhaste Khodetoon ra Accept Konid!",thePlayer)
		end
	else
		sendPlayerMessage("#FF0000Shoma Darkhasti Nadarid!",thePlayer)
	end
end,false,false)

addCommandHandler("rsell",function(thePlayer,cmd)
	if sellcarto[thePlayer] then
		local taraf = sellcarto[thePlayer][4]
		local car = sellcarto[thePlayer][2]
		sellcarto[taraf] = nil
		sellcarto[thePlayer] = nil
		setElementFrozen(car,false)
		setVehicleDamageProof(car,false)
	else
		sendPlayerMessage("#FF0000Shoma Darkhasti Nadarid!",thePlayer)
	end
end,false,false)

addEventHandler("onPlayerQuit",getRootElement(),function()
	if sellcarto[source] then
		local taraf = sellcarto[source][4]
		local car = sellcarto[source][2]
		sellcarto[taraf] = nil
		sellcarto[source] = nil
		setElementFrozen(car,false)
		setVehicleDamageProof(car,false)
	end
end)


addEventHandler("onVehicleStartExit",getRootElement(),function(thePlayer)
	if sellcarto[thePlayer] then
		local taraf = sellcarto[thePlayer][4]
		local car = sellcarto[thePlayer][2]
		sellcarto[taraf] = nil
		sellcarto[thePlayer] = nil
		setElementFrozen(car,false)
		setVehicleDamageProof(car,false)
	end
end)

addCommandHandler("get",function(thePlayer)
	if isPedInVehicle(thePlayer) then
		local Vehicle = getPedOccupiedVehicle(thePlayer)
		local HPCar = getElementHealth(Vehicle)
		outputChatBox("#cccccc(Health-Vehicle): #ffffffHealth Mashin Shoma #cccccc"..HPCar.." #ffffffAst",thePlayer,255,255,255,true)
	else
		outputChatBox("#ff0000(Error): #ffffffShoma Dar Mashin Nistid!",thePlayer,255,255,255,true)
	end
end)

function getVehData(Pelak,data)
	local data = tostring(data)
	local CheckQuery = dbQuery(accSys:getMySQLC(), "SELECT * FROM vehicles;" )
	local result, numrows = dbPoll(CheckQuery, 500)
	if (result and numrows > 0) then
		for index, row in pairs(result) do
			if tonumber(row["vPlate"]) == tonumber(Pelak) then
				if row[data] then
					return row[data]
				end
			end
		end
	end
	dbFree(CheckQuery)
	return false
end

function setVehData(Pelak,data,value)
	local data = tostring(data)
	local myQH = dbQuery(accSys:getMySQLC(), "UPDATE `vehicles` SET `"..data.."` = '"..value.."' WHERE `vPlate` = '"..Pelak.."'")
	if myQH then
		dbFree(myQH)
		return true
	else
		return false
	end
	return false
end

addCommandHandler("setpvid",function(thePlayer,cmd,Pelak,IDVeh)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 7 then
		if Pelak then
			if IDVeh then
				setVehData(Pelak,"vModel",IDVeh)
				outputChatBox("#00ff00(Vehicle-Plate): #ffffffShoma Mashin Ba Pelake #cccccc"..Pelak.." #ffffffRa Be ID #cccccc"..tonumber(IDVeh).." #ffffffSet Kardid",thePlayer,255,255,255,true)
			else
				outputChatBox("Bezan : /"..cmd.." <Pelak> <IDVeh>",thePlayer,255,255,255,true)
			end
		else
			outputChatBox("Bezan : /"..cmd.." <Pelak> <IDVeh>",thePlayer,255,255,255,true)
		end
	end
end)