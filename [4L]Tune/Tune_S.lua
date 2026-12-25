local accSys = exports["[4L]Accounts"]
addEventHandler("onResourceStart",resourceRoot,function(res)
	if res ~= getThisResource() then return false end
    if dbExec(CanactionMysql,"CREATE TABLE IF NOT EXISTS `"..DataBaseName.."`.`tunes` ( `vehID` INT NOT NULL , `Engine` INT NOT NULL , `RightPanel` JSON NOT NULL DEFAULT '[ {} ]', `LeftPanel` JSON NOT NULL DEFAULT '[ {} ]') ENGINE = InnoDB;") then 
       -- dbExec(CanactionMysql,"ALTER TABLE `"..DataBaseName.."`.`tunes` ADD PRIMARY KEY(`vehID`);")
		print("[Panel-Tune]: DataBase Connected")
        print("Tel: Thunderking")
	else
        print("DataBase Error")
        cancelEvent()
	end
end)
TestSystem = {
    Testes = {},
    Timers = {},
}
TestSystemTable = {
    Testes = {},
    Timers = {},
}

function SendAdmin(Str)
	for index,allAdmins in ipairs(getElementsByType("player")) do
		if getElementData(allAdmins,"loggedIn") == true then
		local rank = tonumber(accSys:GetPlayerData(allAdmins, "pAdmin"))
			if rank >= 1 then
				outputChatBox(tostring(Str),allAdmins,255,255,255,true)
			end
		end
	end
end

addCommandHandler("tune",function(player,cmd)
    if isPlayerInGrage(player) ~= true then
        outputChatBox("Shoma Dar Garage Nistid !", player, 255, 0, 0, true)
        return
    end
    if isPlayerinMechanicFaction(player) ~= true then
        outputChatBox("Shoma Mechanic Nistid !", player, 255, 0, 0, true)
        return
    end
    if not isPedInVehicle(player) then
        outputChatBox("Shoma Savar Mashin Nistid !", player, 255, 0, 0, true)
        return
    end

    local vehicle = getPedOccupiedVehicle(player)
    local controller = getVehicleController(vehicle)
    if not controller then
        outputChatBox("Kasi Ranande Nis !", player, 255, 0, 0, true)
        return
    end
    if isVehicleTypeMotor(getElementModel(vehicle)) then
        outputChatBox("Motor Ro Nemishe Tune Zad !", player, 255, 0, 0, true)
        return
    end

    -- Allow the mechanic to tune their own personal vehicle from the driver
    -- seat, or a customer's vehicle while seated as a passenger.
    if isFactionOrGangTuneVehicle(vehicle) then
        outputChatBox("Tune Faghat Baraye Mashin Shakhsi Mojaz Ast !", player, 255, 0, 0, true)
        return
    end

    local owner = tostring(getVehicleOwner(vehicle) or "")
    if owner == "" or owner ~= getPlayerName(controller) then
        outputChatBox("Mashin Bayad Maleke Ranande Bashad !", player, 255, 0, 0, true)
        return
    end
    if getPedOccupiedVehicleSeat(player) == 0 and controller ~= player then
        outputChatBox("Shoma Nabayd Ranande Bashid !", player, 255, 0, 0, true)
        return
    end

    local vehicleID = getVehicleDataID(vehicle)
    if not vehicleID or vehicleID == false then
        outputChatBox("Vehicle ID is not valid.", player, 255, 0, 0, true)
        return
    end

    dbExec(CanactionMysql,
        "INSERT INTO tunes (vehID) SELECT ? WHERE NOT EXISTS (SELECT 1 FROM tunes WHERE vehID = ?)",
        vehicleID, vehicleID
    )
    triggerClientEvent(player, "TuneSystem:OepnTuneningPanel", player, player,
        getPlayerName(controller), vehicleID, getVehicleHandling(vehicle),
        tunining_suport[getElementModel(vehicle)])
end)

function refreshVehicleUpGrade(theVehcile)
    if theVehcile and isElement(theVehcile) then
        if getVehicleDataID(theVehcile) == false then return false end
        Query = dbQuery(CanactionMysql, "SELECT * FROM tunes WHERE vehID = "..getVehicleDataID(theVehcile)..";" )
	    result, rows = dbPoll(Query, 500)
        if (result and rows > 0) then
            for index, row in pairs(result) do
                if row["RightPanel"] ~= "[]" then 
                    RightPanelForTuneRefreshVehicle = fromJSON(row["RightPanel"])
                    for i,v in pairs(RightPanelForTuneRefreshVehicle) do
						setVehicleHandling(theVehcile,i,v)
                    end
                end 
                if row["LeftPanel"] ~= "[]" then 
                    LeftPanelForTuneRefreshVehicle = fromJSON(row["LeftPanel"])
                    for i,v in pairs(LeftPanelForTuneRefreshVehicle) do 
                        if v == true then 
                            addVehicleUpgrade(theVehcile,i)
                        end
                    end
                end
                if tonumber(row["Engine"]) ~= 0 then 
                    if getElementData(theVehcile,"Tune:Motor") == 0 or getElementData(theVehcile,"Tune:Motor") == false then 
                        setElementData(theVehcile,"Tune:Motor",tonumber(row["Engine"]))
                        local oldSpeedo = getVehicleHandling(theVehcile).maxVelocity
                        setVehicleHandling(theVehcile,RightSideG.Engines[tonumber(row["Engine"])][4],oldSpeedo+RightSideG.Engines[tonumber(row["Engine"])][6])
                        oldSpeedo = nil
                    end
                else 
                    setElementData(theVehcile,"Tune:Motor",0)
                end
            end
            LeftPanelForTuneRefreshVehicle = nil
            RightPanelForTuneRefreshVehicle = nil
        end
        dbFree(Query)
    end
end
function getPlayerMoneys(LeftSide,RightSide,Engine)
    Jame = 0
    for i=1,#LeftSide do 
        if getVehicleUpgradeSlotName(LeftSide[i][1]) ~= "Nitro" then 
            Jame = Jame+tonumber(LeftSidePrices[getVehicleUpgradeSlotName(LeftSide[i][1])][1]+LeftSidePrices[getVehicleUpgradeSlotName(LeftSide[i][1])][2])
        else
            Jame = Jame+tonumber(LeftSidePrices[getVehicleUpgradeSlotName(LeftSide[i][1])][LeftSide[i][1]][1]+LeftSidePrices[getVehicleUpgradeSlotName(LeftSide[i][1])][LeftSide[i][1]][2])
        end
    end
    for i=1,#RightSide do 
        if getHandelingSpeckFa(RightSide[i][1]) == "DragMultipler" or getHandelingSpeckFa(RightSide[i][1]) == "TractionMultipler" or getHandelingSpeckFa(RightSide[i][1]) == "TractionLoss" or getHandelingSpeckFa(RightSide[i][1]) == "Ertefa" or getHandelingSpeckFa(RightSide[i][1]) == "SuspensionHSDamping" or getHandelingSpeckFa(RightSide[i][1]) == "SuspensionADMultipler" then
            Jame = Jame+tonumber(RightSidePrices[getHandelingSpeckFa(RightSide[i][1])][1]+RightSidePrices[getHandelingSpeckFa(RightSide[i][1])][2])
        else 
            Jame = Jame+tonumber(RightSidePrices[getHandelingSpeckFa(RightSide[i][1])][RightSide[i][2]][1]+RightSidePrices[getHandelingSpeckFa(RightSide[i][1])][RightSide[i][2]][2])
        end
    end
    if Engine ~= 0 then 
        Jame = Jame+RightSideG.Engines[Engine][2]+RightSideG.Engines[Engine][3]
    end
    return Jame
end

function table.contains(table, element)
  for _, value in pairs(table) do
    if value == element then
      return true
    end
  end
  return false
end
 
addCommandHandler("atune",function(Player,Cmd)
    if getElementData(Player,"Tune:TuneResusit") == false then outputChatBox("Shoma Az Kasi Darkhasti Nadarid !",Player,255,0,0,true) return end
    MechanicRequsit = FindPlayer(getElementData(Player,"Tune:TuneResusit"))
    if not MechanicRequsit then outputChatBox("Player Dar Server Nist !",Player,255,0,0,true) setElementData(Player,"Tune:LeftSideTunes",false) setElementData(Player,"Tune:RightSideTunes",false) setElementData(Player,"Tune:TuneResusit",false) setElementData(Player,"Tune:VehicleID",false) return end
    if isPedInVehicle(Player) ~= true then outputChatBox("Shoma Bayad Savar Mashin Bashid !",Player,255,0,0,true) return end 
    if isPedInVehicle(MechanicRequsit) ~= true then outputChatBox("Mechanic Bayad Savar Mashin Bashad !",Player,255,0,0,true) return end
    if getVehicleDataID(getPedOccupiedVehicle(Player)) ~= getElementData(Player,"Tune:VehicleID") then outputChatBox("Shoma Savar Mashini Ke Darkhast Tune Darad Savar Nashodid !",Player,255,0,0,true) return end
    if getVehicleDataID(getPedOccupiedVehicle(MechanicRequsit)) ~= getElementData(Player,"Tune:VehicleID") then outputChatBox("Mechanic Bayad Savar Mashini Ke Darkhast Tune Darad Savar Bashad !",Player,255,0,0,true) return end
    LeftSide = getElementData(Player,"Tune:LeftSideTunes")
    RightSide = getElementData(Player,"Tune:RightSideTunes")
    Engine = getElementData(Player,"Tune:EngineSelected")
    if getPlayerMoney(Player) < getPlayerMoneys(getElementData(Player,"Tune:LeftSideTunes"),getElementData(Player,"Tune:RightSideTunes"),Engine) then outputChatBox("Shoma Pool'e Kafi Nadarid !",Player,255,0,0,true) return end 
    Query = dbQuery(CanactionMysql, "SELECT * FROM tunes WHERE vehID = "..getVehicleDataID(getPedOccupiedVehicle(MechanicRequsit))..";" )
    result, rows = dbPoll(Query, 500)
    if (result and rows > 0) then
        for index, row in pairs(result) do
            RightPanelVehicleMoshtari = fromJSON(row["RightPanel"])
            for i=1,#RightSide do 
                RightPanelVehicleMoshtari[RightSide[i][1]] = RightSide[i][2]
                if #RightSidePrices[tostring(getHandelingSpeckFa(RightSide[i][1]))] ~= 2 then 
                    takePlayerMoney(Player,RightSidePrices[tostring(getHandelingSpeckFa(RightSide[i][1]))][RightSide[i][2]][1])
                    givePlayerMoney(MechanicRequsit,RightSidePrices[tostring(getHandelingSpeckFa(RightSide[i][1]))][RightSide[i][2]][2])
                else
                    takePlayerMoney(Player,RightSidePrices[tostring(getHandelingSpeckFa(RightSide[i][1]))][1])
                    givePlayerMoney(MechanicRequsit,RightSidePrices[tostring(getHandelingSpeckFa(RightSide[i][1]))][2])
                end
            end
            LeftPanelVehicleMoshtari = fromJSON(row["LeftPanel"])
            for i=1,#LeftSide do 
				wheels = {1025, 1073, 1074, 1075, 1076, 1077, 1078, 1079, 1080, 1081, 1082, 1083, 1084, 1085, 1096, 1097, 1098}
				spoilers = {1000, 1001, 1002, 1003, 1014, 1015, 1016, 1023, 1049, 1050, 1058, 1060, 1138, 1139, 1146, 1147, 1158, 1162, 1163, 1164}
				nitros = {1008, 1009, 1010}
				if table.contains(wheels, LeftSide[i][1]) then
					for _,b in pairs(wheels) do
						if LeftPanelVehicleMoshtari[tostring(b)] == true then
							LeftPanelVehicleMoshtari[tostring(b)] = false
						end
					end
				elseif table.contains(spoilers, LeftSide[i][1]) then
					for _,b in pairs(spoilers) do
						if LeftPanelVehicleMoshtari[tostring(b)] == true then
							LeftPanelVehicleMoshtari[tostring(b)] = false
						end
					end
				elseif table.contains(nitros, LeftSide[i][1]) then
					for _,b in pairs(nitros) do
						if LeftPanelVehicleMoshtari[tostring(b)] == true then
							LeftPanelVehicleMoshtari[tostring(b)] = false
						end
					end
				end
				LeftPanelVehicleMoshtari[tostring(LeftSide[i][1])] = true
                if getVehicleUpgradeSlotName(LeftSide[i][1]) ~= "Nitro" then 
                    takePlayerMoney(Player,tonumber(LeftSidePrices[getVehicleUpgradeSlotName(LeftSide[i][1])][1]+LeftSidePrices[getVehicleUpgradeSlotName(LeftSide[i][1])][2]))
                    givePlayerMoney(MechanicRequsit,tonumber(LeftSidePrices[getVehicleUpgradeSlotName(LeftSide[i][1])][2]))
                else
                    takePlayerMoney(Player,tonumber(LeftSidePrices[getVehicleUpgradeSlotName(LeftSide[i][1])][LeftSide[i][1]][1]+LeftSidePrices[getVehicleUpgradeSlotName(LeftSide[i][1])][LeftSide[i][1]][2]))
                    givePlayerMoney(MechanicRequsit,tonumber(LeftSidePrices[getVehicleUpgradeSlotName(LeftSide[i][1])][LeftSide[i][1]][2]))
                end
            end
        end
        if RightPanelVehicleMoshtari then 
            RightPanelVehicleMoshtariSaved = toJSON(RightPanelVehicleMoshtari)
            dbExec(CanactionMysql,"UPDATE `tunes` SET `RightPanel` = '"..RightPanelVehicleMoshtariSaved.."' WHERE vehID = "..getVehicleDataID(getPedOccupiedVehicle(Player)).."")
            RightPanelVehicleMoshtari = nil
            RightPanelVehicleMoshtariSaved = nil
        end 
        if LeftPanelVehicleMoshtari then 
            LeftPanelVehicleMoshtariSaved = toJSON(LeftPanelVehicleMoshtari)
            dbExec(CanactionMysql,"UPDATE `tunes` SET `LeftPanel` = '"..LeftPanelVehicleMoshtariSaved.."' WHERE vehID = "..getVehicleDataID(getPedOccupiedVehicle(Player)).."")
            LeftPanelVehicleMoshtari = nil
            LeftPanelVehicleMoshtariSaved = nil
        end
        if Engine ~= 0 then 
            takePlayerMoney(Player,RightSideG.Engines[tonumber(Engine)][2])
            givePlayerMoney(MechanicRequsit,RightSideG.Engines[tonumber(Engine)][3])
            dbExec(CanactionMysql,"UPDATE `tunes` SET `Engine` = '"..tonumber(Engine).."' WHERE vehID = "..getVehicleDataID(getPedOccupiedVehicle(Player)).."")
        end
    end
    dbFree(Query)
    RightSide,LeftSide = nil,nil
    refreshVehicleUpGrade(getPedOccupiedVehicle(Player))
    outputChatBox(TuneSystemThem.outputChatBoxColor[1].."[Tune-System]#ffffff: Tune Anjam Shod !#ff0000 -"..getPlayerMoneys(getElementData(Player,"Tune:LeftSideTunes"),getElementData(Player,"Tune:RightSideTunes"),Engine).."$",Player,0,0,0,true)
    outputChatBox(TuneSystemThem.outputChatBoxColor[1].."[Tune-System]#ffffff: Tune Anjam Shod !",MechanicRequsit,0,0,0,true)
	--givePlayerMoney(MechanicRequsit, tonumber(getElementData(Player,"Tune:LeftSideTunes"),getElementData(Player,"Tune:RightSideTunes"),Engine)/2.5)
    setElementData(Player,"Tune:VehicleID",false)
    setElementData(Player,"Tune:LeftSideTunes",false)
    setElementData(Player,"Tune:RightSideTunes",false)
    setElementData(MechanicRequsit,"Tune:SendTuneRequsit",false)
    setElementData(Player,"Tune:TuneResusit",false)
    setElementData(Player,"Tune:EngineSelected",false)
    setElementData(Player,"Tune:VehicleID",false)
    MechanicRequsit = nil
end)
addCommandHandler("rtune",function(Player,cmd)
    if getElementData(Player,"Tune:TuneResusit") == false then outputChatBox("Shoma Az Kasi Darkhasti Nadarid !",Player,255,0,0,true) return end
    MechanicRequsitForRejectTune = FindPlayer(getElementData(Player,"Tune:TuneResusit"))
    if MechanicRequsitForRejectTune then 
        setElementData(MechanicRequsitForRejectTune,"Tune:SendTuneRequsit",false)
        outputChatBox(TuneSystemThem.outputChatBoxColor[1].."[Tune-System]#ffffff: DarKhast Tune Tavasot "..TuneSystemThem.outputChatBoxColor[1]..""..getPlayerName(Player).."#ffffff Rad Shod !",MechanicRequsitForRejectTune,0,0,0,true)
        MechanicRequsitForRejectTune = nil
    end
    setElementData(Player,"Tune:VehicleID",false)
    setElementData(Player,"Tune:LeftSideTunes",false)
    setElementData(Player,"Tune:RightSideTunes",false)
    setElementData(Player,"Tune:TuneResusit",false)
    setElementData(Player,"Tune:VehicleID",false)
    setElementData(Player,"Tune:EngineSelected",false)
    outputChatBox(TuneSystemThem.outputChatBoxColor[1].."[Tune-System]#ffffff: Darkhast Tune Ra Rad Kardid !",Player,0,0,0,true)
end)
function addVehicleHandelingAndUpGrade(Player,Moshtari,VehicleID,LeftSide,RightSide,EngineSelected)
    if isPlayerInGrage(Player) ~= true then outputChatBox("Shoma Dar Garage Nistid !",Player,255,0,0,true) return end
    Find = FindPlayer(Moshtari)
	Vehicle = getPedOccupiedVehicle(Player)
    if Find then 
	    if getElementData(Vehicle,"Tune:Tested") == true then outputChatBox("In Mashin Dar Hale Hazer Tune Test Khorde Ast !",Player,255,0,0,true) return end
        if getElementData(Find,"Tune:Tested") == true then outputChatBox("Ghablan Yeki Dighe Barash Test Tune Ro Zade !",Player,255,0,0,true) return end 
        if getElementData(Find,"Tune:TuneResusit") ~= false then outputChatBox("Ishon Yek Darkhast Darand !",Player,255,0,0,true) return end
        if getElementData(Player,"Tune:SendTuneRequsit") ~= false then outputChatBox("Shoma Ghabalan Be Yek Nafar Dighar DarKhast Dadid !",Player,255,0,0,true) return end
        setElementData(Find,"Tune:LeftSideTunes",LeftSide)
        setElementData(Find,"Tune:RightSideTunes",RightSide)
        setElementData(Player,"Tune:SendTuneRequsit",getPlayerName(Find))
        setElementData(Find,"Tune:TuneResusit",getPlayerName(Player))
        setElementData(Find,"Tune:VehicleID",VehicleID)
        setElementData(Find,"Tune:EngineSelected",EngineSelected)
        outputChatBox("#ffffffDarKhast Baraye Player #00ff00"..getPlayerName(Find).."#ffffff Ersal Shod !",Player,0,255,0,true)
        if EngineSelected > 0 then 
            outputChatBox("#00ff00-|"..TuneSystemThem.outputChatBoxColor[1]..""..RightSideG.Engines[EngineSelected][1].."#ffffff , #00ff00 (#ffffffHazine:#00ff00 "..RightSideG.Engines[EngineSelected][2].."$#ffffff + #00ff00"..RightSideG.Engines[EngineSelected][3].."$#ffffff (Dastmozd) #00ff00) #ffffff!",Find,0,0,0,true)
        end
        for i=1,#LeftSide do 
            if getVehicleUpgradeSlotName(LeftSide[i][1]) ~= "Nitro" then 
                outputChatBox("#00ff00-|"..TuneSystemThem.outputChatBoxColor[1]..""..getVehicleUpgradeSlotName(LeftSide[i][1]).."#ffffff , #00ff00 (#ffffffHazine:#00ff00 "..LeftSidePrices[getVehicleUpgradeSlotName(LeftSide[i][1])][1].."$#ffffff + #00ff00"..LeftSidePrices[getVehicleUpgradeSlotName(LeftSide[i][1])][2].."$#ffffff (Dastmozd) #00ff00) #ffffff!",Find,0,0,0,true)
            else
                local NoeNitroe = "nil"
                if LeftSide[i][1] == 1008 then 
                    NoeNitroe = "1X"
                elseif LeftSide[i][1] == 1009 then 
                    NoeNitroe = "2X"
                elseif LeftSide[i][1] == 1010 then 
                    NoeNitroe = "3X"
                end
                outputChatBox("#00ff00-|"..TuneSystemThem.outputChatBoxColor[1]..""..getVehicleUpgradeSlotName(LeftSide[i][1]).." #ffffff"..NoeNitroe.."#ffffff , #00ff00 (#ffffffHazine:#00ff00 "..LeftSidePrices[getVehicleUpgradeSlotName(LeftSide[i][1])][LeftSide[i][1]][1].."$#ffffff + #00ff00"..LeftSidePrices[getVehicleUpgradeSlotName(LeftSide[i][1])][LeftSide[i][1]][2].."$#ffffff (Dastmozd)#00ff00 )#ffffff !",Find,0,0,0,true)
                NoeNitroe = nil
            end
        end
        for i=1,#RightSide do 			
            if getHandelingSpeckFa(RightSide[i][1]) == "DragMultipler" or getHandelingSpeckFa(RightSide[i][1]) == "TractionMultipler" or getHandelingSpeckFa(RightSide[i][1]) == "TractionLoss" or getHandelingSpeckFa(RightSide[i][1]) == "Ertefa" or getHandelingSpeckFa(RightSide[i][1]) == "SuspensionHSDamping" or getHandelingSpeckFa(RightSide[i][1]) == "SuspensionADMultipler" then
				outputChatBox(TuneSystemThem.outputChatBoxColor[1].."    "..getHandelingSpeckFa(RightSide[i][1]).."#ffffff ,#00ff00 (#ffffffHazine:#00ff00"..RightSidePrices[getHandelingSpeckFa(RightSide[i][1])][1].."$#ffffff + #00ff00 "..RightSidePrices[getHandelingSpeckFa(RightSide[i][1])][2].."$#ffffff (Dastmozd)#00ff00 )#ffffff !",Find,0,0,0,true)
			else 
                outputChatBox(TuneSystemThem.outputChatBoxColor[1].."    "..getHandelingSpeckFa(RightSide[i][1]).."#ffffff ,#00ff00 (#ffffffHazine:#00ff00"..RightSidePrices[getHandelingSpeckFa(RightSide[i][1])][RightSide[i][2]][1].."$#ffffff + #00ff00 "..RightSidePrices[getHandelingSpeckFa(RightSide[i][1])][RightSide[i][2]][2].."$#ffffff (Dastmozd)#00ff00 )#ffffff !",Find,0,0,0,true)
            end
        end
        outputChatBox(TuneSystemThem.outputChatBoxColor[1].."[Tune-System]:#ffffff Baraye Takmil'e Tune Az Cmd "..TuneSystemThem.outputChatBoxColor[1].."(( /atune ))#ffffff Esteafade Konid , Baraye Rad Kardan Darkhast "..TuneSystemThem.outputChatBoxColor[1].."(( /rtune ))!",Find,0,0,0,true)
    end
    Find = nil
end
addEvent("TuneSystem:TuneVehicle",true)
addEventHandler("TuneSystem:TuneVehicle",root,addVehicleHandelingAndUpGrade)
function TestSystem(Player,Moshtari,pLeftSide,pRightSide)
    if isPlayerInGrage(Player) ~= true then outputChatBox("Shoma Dar Garage Nistid !",Player,255,0,0,true) return end
    Find = FindPlayer(Moshtari)
    if Find then 
        --if not isPlayerInVehicle(Player) then outputChatBox("Shoma Savar Mashin Nistid !",Player,255,0,0,true) return end
        if not isPedInVehicle(Player) then outputChatBox("Shoma Savar Mashin Nistid !",Player,255,0,0,true) return end
        --if not isPlayerInVehicle(Find) then outputChatBox("Moshtari Savar Mashin Nist !",Player,255,0,0,true) return end
        if not isPedInVehicle(Find) then outputChatBox("Moshtari Savar Mashin Nist !",Player,255,0,0,true) return end
        if tostring(getVehicleOwner(getPedOccupiedVehicle(Player))) ~= getPlayerName(Find) then outputChatBox("Bayad Malek In Mashin Savar Bashad !",Player,255,0,0,true) return end
        Vehicle = getPedOccupiedVehicle(Player)
        if getElementData(Find,"Tune:Tested") == true then outputChatBox("Ghablan Yeki Dighe Barash Test Tune Ro Zade !",Player,255,0,0,true) return end 
        if getElementData(Vehicle,"Tune:Tested") == true then outputChatBox("In Mashin Dar Hale Hazer Tune Test Khorde Ast !",Player,255,0,0,true) return end
        setElementData(Player,"Tune:Tested",getPlayerName(Find))
        setElementData(Find,"Tune:Tested",getPlayerName(Player))
        setElementData(Vehicle,"Tune:Tested",true)
        if type(TestSystemTable.Testes[getVehicleDataID(Vehicle)]) ~= "table" then
            TestSystemTable.Testes[getVehicleDataID(Vehicle)] = {}
        end
        TestSystemTable.Testes[getVehicleDataID(Vehicle)][1] = getVehicleUpgrades(Vehicle)
        TestSystemTable.Testes[getVehicleDataID(Vehicle)][2] = getVehicleHandling(Vehicle)
        for i=1,#pLeftSide do 
            addVehicleUpgrade(Vehicle,pLeftSide[i][1])
        end
        for i=1,#pRightSide do
			setVehicleHandling(Vehicle,pRightSide[i][1],pRightSide[i][2])
		end
        outputChatBox(TuneSystemThem.outputChatBoxColor[1].."[Tune-System]#ffffff: Test Car Shoro Shod ! #9c9c9c[ Baraye Cancel Kardan => /testcancel ]",Player,0,0,0,true)
        outputChatBox(TuneSystemThem.outputChatBoxColor[1].."[Tune-System]#ffffff: Test Car Shoro Shod !",Find,0,0,0,true)
        TestSystemTable.Timers[Find] = setTimer(function()
            if isElement(Vehicle) then 
				if getElementData(Vehicle, "Tune:Tested") == true then
					for i,v in pairs(TestSystemTable.Testes[getVehicleDataID(Vehicle)][2]) do
						setVehicleHandling(Vehicle,i,v)
					end
					for _,up in ipairs(getVehicleUpgrades(Vehicle)) do 
						removeVehicleUpgrade(Vehicle,up)
					end
					for _,upgrades in ipairs(TestSystemTable.Testes[getVehicleDataID(Vehicle)][1]) do 
						addVehicleUpgrade(Vehicle,upgrades)
					end
					if isElement(Player) then 
						setElementData(Player,"Tune:Tested",false)
						outputChatBox(TuneSystemThem.outputChatBoxColor[1].."[Tune-System]#ffffff: Test Car Be Etmam Resid !",Player,0,0,0,true)
					end
					if isElement(Find) then 
						setElementData(Find,"Tune:Tested",false)
						outputChatBox(TuneSystemThem.outputChatBoxColor[1].."[Tune-System]#ffffff: Test Car Be Etmam Resid !",Find,0,0,0,true)
					end
					setElementData(Vehicle,"Tune:Tested",false)
					Vehicle = nil
				end
            end
        end,TestTuningTimer,1) 
    end
end
addEvent("TuneSystem:Test",true)
addEventHandler("TuneSystem:Test",root,TestSystem)
--cancel test 
addCommandHandler("testcancel", function(mechanic,cmd)
	if isPlayerInGrage(mechanic) ~= true then outputChatBox("Shoma Dar Garage Nistid !",mechanic,255,0,0,true) return end
    if isPlayerinMechanicFaction(mechanic) ~= true then outputChatBox("Shoma Mechanic Nistid !",mechanic,255,0,0,true) return end
    --if isPlayerInVehicle(mechanic) ~= true then outputChatBox("Shoma Savar Mashin Nistid !",mechanic,255,0,0,true) return end
    if isPedInVehicle(mechanic) ~= true then outputChatBox("Shoma Savar Mashin Nistid !",mechanic,255,0,0,true) return end
	if not getVehicleController(getPedOccupiedVehicle(mechanic)) then outputChatBox("Kasi Ranande Nis !",mechanic,255,0,0,true) return end 
    if getPedOccupiedVehicleSeat(mechanic) == 0 then outputChatBox("Shoma Nabayd Ranande Bashid !",mechanic,255,0,0,true) return end
    if tostring(getVehicleOwner(getPedOccupiedVehicle(mechanic))) ~= getPlayerName(getVehicleController(getPedOccupiedVehicle(mechanic))) then outputChatBox("Ranande Bayad Maleke Mashin Bashad !",mechanic,255,0,0,true) return end
	if getElementData(mechanic,"Tune:Tested") ~= getPlayerName(getVehicleController(getPedOccupiedVehicle(mechanic))) then outputChatBox("Shoma Dar Hale Test Nistid !",mechanic,255,0,0,true) return end
	Vehicle = getPedOccupiedVehicle(mechanic)
	Find = getVehicleController(getPedOccupiedVehicle(mechanic))
	if getElementData(Vehicle,"Tune:Tested") ~= true then outputChatBox("In Mashin Dar Hale Test Nistid !",mechanic,255,0,0,true) return end
	if isElement(Vehicle) then 
		for i,v in pairs(TestSystemTable.Testes[getVehicleDataID(Vehicle)][2]) do
			setVehicleHandling(Vehicle,i,v)
		end
		for _,up in ipairs(getVehicleUpgrades(Vehicle)) do 
			removeVehicleUpgrade(Vehicle,up)
		end
		for _,upgrades in ipairs(TestSystemTable.Testes[getVehicleDataID(Vehicle)][1]) do 
			addVehicleUpgrade(Vehicle,upgrades)
		end
		if isElement(mechanic) then 
			setElementData(mechanic,"Tune:Tested",false)
			outputChatBox(TuneSystemThem.outputChatBoxColor[1].."[Tune-System]#ffffff: Test Car Cancel Shod !",mechanic,0,0,0,true)
		end
		if isElement(Find) then 
			setElementData(Find,"Tune:Tested",false)
			outputChatBox(TuneSystemThem.outputChatBoxColor[1].."[Tune-System]#ffffff: Test Car Cancel Shod !",Find,0,0,0,true)
		end
		setElementData(Vehicle,"Tune:Tested",false)
		Vehicle = nil
	end
end)

addEventHandler("onPlayerQuit",root,function(quitType)
    if isTimer(TestSystemTable.Timers[source]) then
        killTimer(TestSystemTable.Timers[source])
        MechanicForQuitKillTimer = FindPlayer(getElementData(source,"Tune:Tested"))
        if MechanicForQuitKillTimer then 
            setElementData(MechanicForQuitKillTimer,"Tune:Tested",false)
            --outputChatBox(TuneSystemThem.outputChatBoxColor[1].."[Tune-System]#ffffff: Player "..TuneSystemThem.outputChatBoxColor[1]..""..getPlayerName(source).."#ffffff Az Server Raft Va Test Tune Mashin Cancel Shod !",MechanicRequsitForQuitPlayeer,0,0,0,true)
        end
    end
    if getElementData(source,"Tune:TuneResusit") == false then return end
    MechanicRequsitForQuitPlayeer = FindPlayer(getElementData(source,"Tune:TuneResusit"))
    if MechanicRequsitForQuitPlayeer then 
        setElementData(MechanicRequsitForQuitPlayeer,"Tune:SendTuneRequsit",false)
        --outputChatBox(TuneSystemThem.outputChatBoxColor[1].."[Tune-System]#ffffff: Player "..TuneSystemThem.outputChatBoxColor[1]..""..getPlayerName(source).."#ffffff Az Server Raft !",MechanicRequsitForQuitPlayeer,0,0,0,true)
        MechanicRequsitForQuitPlayeer = nil
    end
    setElementData(source,"Tune:VehicleID",false)
    setElementData(source,"Tune:LeftSideTunes",false)
    setElementData(source,"Tune:RightSideTunes",false)
    setElementData(source,"Tune:TuneResusit",false)
    setElementData(source,"Tune:VehicleID",false)
end)