-- Drift kit system for [4L]Tune.
-- A kit is stored against the persistent vehicle data ID, not the element ID.
local DRIFT_TABLE = "vehicle_drift_kits"
local DRIFT_TRACTION_MULTIPLIER = 0.65
local DRIFT_TRACTION_LOSS_MULTIPLIER = 1.10

local function getDriftTableName()
    if type(DataBaseName) == "string" and DataBaseName ~= "" then
        return "`" .. DataBaseName .. "`.`" .. DRIFT_TABLE .. "`"
    end
    return "`" .. DRIFT_TABLE .. "`"
end

local function getVehiclePersistentID(vehicle)
    if not isElement(vehicle) or getElementType(vehicle) ~= "vehicle" then
        return false
    end
    local id = getVehicleDataID(vehicle)
    id = tonumber(id)
    if not id or id < 1 then
        return false
    end
    return id
end

local function getDriftRecord(vehicle)
    local vehicleID = getVehiclePersistentID(vehicle)
    if not vehicleID or not CanactionMysql then return false end

    local query = dbQuery(CanactionMysql,
        "SELECT * FROM " .. getDriftTableName() .. " WHERE vehID = ? LIMIT 1",
        vehicleID
    )
    local result, rows = dbPoll(query, -1)
    if not result or rows == 0 or not result[1] then
        return false
    end
    return result[1]
end

local DRIFT_BLOCKED_VEHICLE_IDS = {
    "LSPD", "PoliceFederal", "NationalGuard", "AmbulanceDep", "ICA",
    "FireDepartment", "Shahrdar", "NewsReporter", "SchoolInstructor",
    "TaxiCompanyCar", "HitmanAgencyCar", "MechanicVeh",
    "GroveMafia", "BallasMafia", "VagosMafia", "AztecasMafia", "Faction", "Gang"
}

local function isPersonalVehicleFor(vehicle, player)
    if not isElement(vehicle) or not isElement(player) then return false end

    -- Explicitly reject the faction and gang vehicle ID prefixes used by
    -- [4L]Faction, even if an owner field happens to contain a player name.
    local vehicleElementID = tostring(getElementID(vehicle) or "")
    for _, blockedPrefix in ipairs(DRIFT_BLOCKED_VEHICLE_IDS) do
        if string.find(vehicleElementID, blockedPrefix, 1, true) then
            return false
        end
    end

    -- Match the ownership convention already used by Tune_S.lua.
    local owner = getVehicleOwner(vehicle)
    return owner ~= nil and tostring(owner) == getPlayerName(player)
end

local function isNearVehicle(player, vehicle, maxDistance)
    if getElementDimension(player) ~= getElementDimension(vehicle)
        or getElementInterior(player) ~= getElementInterior(vehicle) then
        return false
    end
    local px, py, pz = getElementPosition(player)
    local vx, vy, vz = getElementPosition(vehicle)
    return getDistanceBetweenPoints3D(px, py, pz, vx, vy, vz) <= (maxDistance or 5)
end

local function applyDriftHandling(vehicle, record)
    if not isElement(vehicle) or not record then return false end
    if tonumber(record.enabled) ~= 1 then return false end

    local baseTraction = tonumber(record.baseTractionMultiplier)
    local baseLoss = tonumber(record.baseTractionLoss)
    if not baseTraction or not baseLoss then return false end

    setVehicleHandling(vehicle, "tractionMultiplier",
        math.max(0.1, baseTraction * DRIFT_TRACTION_MULTIPLIER))
    setVehicleHandling(vehicle, "tractionLoss",
        math.max(0.1, baseLoss * DRIFT_TRACTION_LOSS_MULTIPLIER))
    setElementData(vehicle, "DriftKit:Installed", true, true)
    setElementData(vehicle, "DriftKit:Enabled", true, true)
    return true
end

local function restoreDriftHandling(vehicle, record)
    if not isElement(vehicle) or not record then return false end
    local baseTraction = tonumber(record.baseTractionMultiplier)
    local baseLoss = tonumber(record.baseTractionLoss)
    if baseTraction then
        setVehicleHandling(vehicle, "tractionMultiplier", baseTraction)
    end
    if baseLoss then
        setVehicleHandling(vehicle, "tractionLoss", baseLoss)
    end
    setElementData(vehicle, "DriftKit:Installed", true, true)
    setElementData(vehicle, "DriftKit:Enabled", false, true)
    return true
end

addEventHandler("onResourceStart", resourceRoot, function()
    if not CanactionMysql or type(DataBaseName) ~= "string" then
        outputDebugString("[DriftKit] Database connection is unavailable.", 1)
        return
    end

    local sql = "CREATE TABLE IF NOT EXISTS " .. getDriftTableName() .. " (" ..
        "`vehID` INT NOT NULL PRIMARY KEY, " ..
        "`installedBy` VARCHAR(64) NOT NULL, " ..
        "`enabled` TINYINT(1) NOT NULL DEFAULT 0, " ..
        "`baseTractionMultiplier` DOUBLE NULL, " ..
        "`baseTractionLoss` DOUBLE NULL" ..
        ") ENGINE=InnoDB;"
    if not dbExec(CanactionMysql, sql) then
        outputDebugString("[DriftKit] Could not create drift kit table.", 1)
        return
    end

    for _, vehicle in ipairs(getElementsByType("vehicle")) do
        local record = getDriftRecord(vehicle)
        if record then
            if tonumber(record.enabled) == 1 then
                applyDriftHandling(vehicle, record)
            else
                setElementData(vehicle, "DriftKit:Installed", true, true)
                setElementData(vehicle, "DriftKit:Enabled", false, true)
            end
        end
    end
end)

-- /installdrift ID
-- The mechanic installs a kit on the target player's own vehicle.
addCommandHandler("installdrift", function(mechanic, _, targetID)
    if not targetID or not tonumber(targetID) then
        outputChatBox("Use: /installdrift [Player ID]", mechanic, 255, 200, 0)
        return
    end
    if isPlayerinMechanicFaction(mechanic) ~= true then
        outputChatBox("Only Mechanic faction members can install a drift kit.", mechanic, 255, 0, 0)
        return
    end

    local target = false
    for _, candidate in ipairs(getElementsByType("player")) do
        if getElementData(candidate, "loggedIn") == true
            and tonumber(getElementData(candidate, "ID")) == tonumber(targetID) then
            target = candidate
            break
        end
    end
    if not isElement(target) or getElementType(target) ~= "player" then
        outputChatBox("Player not found.", mechanic, 255, 0, 0)
        return
    end
    if not isPedInVehicle(target) or getPedOccupiedVehicleSeat(target) ~= 0 then
        outputChatBox("The vehicle owner must be in the driver seat.", mechanic, 255, 0, 0)
        return
    end

    local vehicle = getPedOccupiedVehicle(target)
    if isVehicleTypeMotor(getElementModel(vehicle)) then
        outputChatBox("A drift kit cannot be installed on motorcycles.", mechanic, 255, 0, 0)
        return
    end
    if not isPersonalVehicleFor(vehicle, target) then
        outputChatBox("Drift kits can only be installed on personal vehicles, not faction or gang vehicles.", mechanic, 255, 0, 0)
        return
    end
    if not isNearVehicle(mechanic, vehicle, 5) then
        outputChatBox("Stand next to the vehicle to install the drift kit.", mechanic, 255, 0, 0)
        return
    end

    local vehicleID = getVehiclePersistentID(vehicle)
    if not vehicleID then
        outputChatBox("This vehicle has no valid persistent vehicle ID.", mechanic, 255, 0, 0)
        return
    end

    local existing = getDriftRecord(vehicle)
    if existing then
        outputChatBox("This vehicle already has a drift kit.", mechanic, 255, 0, 0)
        return
    end

    local handling = getVehicleHandling(vehicle)
    local ok = dbExec(CanactionMysql,
        "INSERT INTO " .. getDriftTableName() ..
        " (vehID, installedBy, enabled, baseTractionMultiplier, baseTractionLoss) VALUES (?, ?, 0, ?, ?)",
        vehicleID, getPlayerName(mechanic),
        tonumber(handling.tractionMultiplier) or 1,
        tonumber(handling.tractionLoss) or 1
    )
    if not ok then
        outputChatBox("Could not save the drift kit. Please contact an administrator.", mechanic, 255, 0, 0)
        return
    end

    setElementData(vehicle, "DriftKit:Installed", true, true)
    setElementData(vehicle, "DriftKit:Enabled", false, true)
    outputChatBox("Drift kit installed successfully on " .. getPlayerName(target) .. "'s personal vehicle.", mechanic, 0, 255, 0)
    outputChatBox("A drift kit has been installed on your vehicle. Use /drift to toggle it.", target, 0, 255, 0)
end)

-- /sellkit drift <PlayerID> <Price>
-- The customer must explicitly accept with /acceptkit before money is transferred.
local pendingDriftKitSales = {}

addCommandHandler("sellkit", function(mechanic, _, kitName, targetID, price)
    if not isPlayerinMechanicFaction(mechanic) then
        outputChatBox("Only Mechanic faction members can sell kits.", mechanic, 255, 0, 0)
        return
    end
    if tostring(kitName or ""):lower() ~= "drift" or not tonumber(targetID)
        or not tonumber(price) or tonumber(price) < 1
        or tonumber(price) ~= math.floor(tonumber(price)) then
        outputChatBox("Use: /sellkit drift <PlayerID> <Price>", mechanic, 255, 200, 0)
        return
    end
    local target = false
    for _, candidate in ipairs(getElementsByType("player")) do
        if getElementData(candidate, "loggedIn") == true
            and tonumber(getElementData(candidate, "ID")) == tonumber(targetID) then
            target = candidate
            break
        end
    end
    if not isElement(target) or target == mechanic then
        outputChatBox("Player not found.", mechanic, 255, 0, 0)
        return
    end
    if not isPedInVehicle(target) or getPedOccupiedVehicleSeat(target) ~= 0 then
        outputChatBox("Customer must be driving their personal vehicle.", mechanic, 255, 0, 0)
        return
    end
    local vehicle = getPedOccupiedVehicle(target)
    if isVehicleTypeMotor(getElementModel(vehicle)) or not isPersonalVehicleFor(vehicle, target) then
        outputChatBox("Drift kits are only available for personal cars, not faction/gang vehicles or motorcycles.", mechanic, 255, 0, 0)
        return
    end
    if not isNearVehicle(mechanic, vehicle, 5) then
        outputChatBox("Stand next to the customer's vehicle.", mechanic, 255, 0, 0)
        return
    end
    if getDriftRecord(vehicle) then
        outputChatBox("This vehicle already has a drift kit.", mechanic, 255, 0, 0)
        return
    end
    if pendingDriftKitSales[target] then
        outputChatBox("This player already has a pending kit request.", mechanic, 255, 0, 0)
        return
    end

    local sale = {
        mechanic = mechanic,
        vehicle = vehicle,
        price = tonumber(price),
        timer = nil
    }
    sale.timer = setTimer(function(customer)
        local request = pendingDriftKitSales[customer]
        if request then
            pendingDriftKitSales[customer] = nil
            if isElement(customer) then
                outputChatBox("Drift kit request expired.", customer, 255, 100, 0)
            end
            if isElement(request.mechanic) then
                outputChatBox("Drift kit request expired.", request.mechanic, 255, 100, 0)
            end
        end
    end, 30000, 1, target)
    pendingDriftKitSales[target] = sale
    outputChatBox("Mechanic " .. getPlayerName(mechanic) .. " offers a drift kit for $" .. sale.price .. ". Type /acceptkit within 30 seconds.", target, 0, 255, 0)
    outputChatBox("Drift kit offer sent to " .. getPlayerName(target) .. ".", mechanic, 0, 255, 0)
end)

addCommandHandler("acceptkit", function(customer)
    local sale = pendingDriftKitSales[customer]
    if not sale then
        outputChatBox("You have no pending kit offer.", customer, 255, 0, 0)
        return
    end
    pendingDriftKitSales[customer] = nil
    if isTimer(sale.timer) then killTimer(sale.timer) end

    local mechanic, vehicle, price = sale.mechanic, sale.vehicle, sale.price
    if not isElement(mechanic) or not isPlayerinMechanicFaction(mechanic)
        or not isElement(vehicle) or not isPedInVehicle(customer)
        or getPedOccupiedVehicle(customer) ~= vehicle
        or getPedOccupiedVehicleSeat(customer) ~= 0
        or not isPersonalVehicleFor(vehicle, customer)
        or not isNearVehicle(mechanic, vehicle, 5) then
        outputChatBox("The kit offer is no longer valid.", customer, 255, 0, 0)
        if isElement(mechanic) then outputChatBox("Kit offer cancelled; conditions changed.", mechanic, 255, 0, 0) end
        return
    end
    if getDriftRecord(vehicle) then
        outputChatBox("This vehicle already has a drift kit.", customer, 255, 0, 0)
        return
    end
    if getPlayerMoney(customer) < price then
        outputChatBox("You do not have enough cash.", customer, 255, 0, 0)
        return
    end

    local vehicleID = getVehiclePersistentID(vehicle)
    if not vehicleID then
        outputChatBox("This vehicle has no valid persistent ID.", customer, 255, 0, 0)
        return
    end
    if not takePlayerMoney(customer, price) then
        outputChatBox("Payment failed.", customer, 255, 0, 0)
        return
    end

    local handling = getVehicleHandling(vehicle)
    local ok = dbExec(CanactionMysql,
        "INSERT INTO " .. getDriftTableName() ..
        " (vehID, installedBy, enabled, baseTractionMultiplier, baseTractionLoss) VALUES (?, ?, 0, ?, ?)",
        vehicleID, getPlayerName(mechanic),
        tonumber(handling.tractionMultiplier) or 1,
        tonumber(handling.tractionLoss) or 1
    )
    if not ok then
        givePlayerMoney(customer, price)
        outputChatBox("Could not save the drift kit. Your cash was refunded.", customer, 255, 0, 0)
        return
    end

    givePlayerMoney(mechanic, price)
    setElementData(vehicle, "DriftKit:Installed", true, true)
    setElementData(vehicle, "DriftKit:Enabled", false, true)
    outputChatBox("Drift kit installed. You can toggle it with /drift.", customer, 0, 255, 0)
    outputChatBox("You sold a drift kit to " .. getPlayerName(customer) .. " for $" .. price .. ".", mechanic, 0, 255, 0)
end)

addEventHandler("onPlayerQuit", root, function()
    local sale = pendingDriftKitSales[source]
    if sale then
        if isTimer(sale.timer) then killTimer(sale.timer) end
        pendingDriftKitSales[source] = nil
        if isElement(sale.mechanic) then
            outputChatBox("Drift kit request cancelled because the customer left.", sale.mechanic, 255, 100, 0)
        end
    end
    for customer, request in pairs(pendingDriftKitSales) do
        if request.mechanic == source then
            if isTimer(request.timer) then killTimer(request.timer) end
            pendingDriftKitSales[customer] = nil
            if isElement(customer) then
                outputChatBox("Drift kit request cancelled because the mechanic left.", customer, 255, 100, 0)
            end
        end
    end
end)

-- /drift: the personal vehicle owner toggles the installed kit.
addCommandHandler("drift", function(player)
    if not isPedInVehicle(player) or getPedOccupiedVehicleSeat(player) ~= 0 then
        outputChatBox("You must be driving your personal vehicle.", player, 255, 0, 0)
        return
    end

    local vehicle = getPedOccupiedVehicle(player)
    if not isPersonalVehicleFor(vehicle, player) then
        outputChatBox("Drift mode is only available in your personal vehicle.", player, 255, 0, 0)
        return
    end

    local record = getDriftRecord(vehicle)
    if not record then
        outputChatBox("This vehicle does not have a drift kit installed.", player, 255, 0, 0)
        return
    end

    local vehicleID = getVehiclePersistentID(vehicle)
    if tonumber(record.enabled) == 1 then
        if not restoreDriftHandling(vehicle, record) then return end
        dbExec(CanactionMysql, "UPDATE " .. getDriftTableName() .. " SET enabled = 0 WHERE vehID = ?", vehicleID)
        outputChatBox("Drift mode disabled.", player, 255, 200, 0)
    else
        local handling = getVehicleHandling(vehicle)
        local baseTraction = tonumber(handling.tractionMultiplier) or 1
        local baseLoss = tonumber(handling.tractionLoss) or 1
        local ok = dbExec(CanactionMysql,
            "UPDATE " .. getDriftTableName() ..
            " SET enabled = 1, baseTractionMultiplier = ?, baseTractionLoss = ? WHERE vehID = ?",
            baseTraction, baseLoss, vehicleID
        )
        if not ok then
            outputChatBox("Could not save drift mode state.", player, 255, 0, 0)
            return
        end
        record.enabled = 1
        record.baseTractionMultiplier = baseTraction
        record.baseTractionLoss = baseLoss
        applyDriftHandling(vehicle, record)
        outputChatBox("Drift mode enabled.", player, 0, 255, 0)
    end
end)

-- Reapply persisted state after a vehicle respawns or a player enters it.
addEventHandler("onVehicleRespawn", root, function()
    local record = getDriftRecord(source)
    if record and tonumber(record.enabled) == 1 then
        applyDriftHandling(source, record)
    end
end)

addEventHandler("onVehicleEnter", root, function()
    local record = getDriftRecord(source)
    if record then
        if tonumber(record.enabled) == 1 then
            applyDriftHandling(source, record)
        else
            setElementData(source, "DriftKit:Installed", true, true)
            setElementData(source, "DriftKit:Enabled", false, true)
        end
    end
end)
