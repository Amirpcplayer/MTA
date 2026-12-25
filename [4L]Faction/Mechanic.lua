-- Mechanic faction service commands.
-- Faction ID 9 is intentionally unchanged.
local accSys = exports["[4L]Accounts"]
local miscSys = exports["[4L]Core"]

local MECHANIC_FACTION_ID = 9
local SERVICE_DISTANCE = 5
local BLOCKED_VEHICLE_PREFIXES = {
    "LSPD", "PoliceFederal", "NationalGuard", "AmbulanceDep", "ICA",
    "FireDepartment", "Shahrdar", "NewsReporter", "SchoolInstructor",
    "TaxiCompanyCar", "HitmanAgencyCar", "MechanicVeh",
    "GroveMafia", "BallasMafia", "VagosMafia", "AztecasMafia",
    "Faction", "Gang"
}

local function isMechanic(player)
    return isElement(player)
        and getElementType(player) == "player"
        and getElementData(player, "loggedIn") == true
        and tonumber(accSys:GetPlayerData(player, "pFaction")) == MECHANIC_FACTION_ID
end

local function getPlayerByArgument(player, argument)
    if not argument or argument == "" then return false end
    return miscSys:findPlayer(player, argument)
end

local function isBlockedVehicle(vehicle)
    if not isElement(vehicle) or getElementType(vehicle) ~= "vehicle" then
        return true
    end
    local elementID = tostring(getElementID(vehicle) or "")
    for _, prefix in ipairs(BLOCKED_VEHICLE_PREFIXES) do
        if elementID:find(prefix, 1, true) then
            return true
        end
    end
    return false
end

local function isPersonalVehicle(vehicle, owner)
    if isBlockedVehicle(vehicle) or not isElement(owner) then
        return false
    end
    local vehicleOwner = getElementData(vehicle, "owner")
    return vehicleOwner ~= nil and tostring(vehicleOwner) == getPlayerName(owner)
end

local function isSameWorld(a, b)
    return getElementInterior(a) == getElementInterior(b)
        and getElementDimension(a) == getElementDimension(b)
end

local function distanceBetween(a, b)
    local ax, ay, az = getElementPosition(a)
    local bx, by, bz = getElementPosition(b)
    return getDistanceBetweenPoints3D(ax, ay, az, bx, by, bz)
end

local function getDrivenPersonalVehicle(player)
    if not isPedInVehicle(player) or getPedOccupiedVehicleSeat(player) ~= 0 then
        return false
    end
    local vehicle = getPedOccupiedVehicle(player)
    if not isPersonalVehicle(vehicle, player) then
        return false
    end
    return vehicle
end

local function clearRequest(target, requestType)
    if not isElement(target) then return end
    if requestType == "fix" then
        setElementData(target, "mechanicFixRequest", false, false)
    else
        setElementData(target, "mechanicFuelRequest", false, false)
    end
end

local function sendError(player, message)
    outputChatBox("#ff4040[Mechanic] #ffffff" .. message, player, 255, 255, 255, true)
end

local function selfService(player, serviceType)
    local vehicle = getDrivenPersonalVehicle(player)
    if not vehicle then
        sendError(player, "Bayad driver mashine shakhsi khodet bashid. Mashin faction/gang ghabele estefade nist.")
        return false
    end
    if getVehicleEngineState(vehicle) then
        sendError(player, "Baraye anjam in kar motor mashin ra khamosh kon.")
        return false
    end

    if serviceType == "fix" then
        fixVehicle(vehicle)
        outputChatBox("#00dd88[Mechanic] #ffffffMashin shakhsi shoma ba movafaghiat tamir shod.", player, 255, 255, 255, true)
    else
        setElementData(vehicle, "fuel", 100, true)
        outputChatBox("#00dd88[Mechanic] #ffffffBenzin mashin shakhsi shoma por shod.", player, 255, 255, 255, true)
    end
    return true
end

local function createCustomerRequest(mechanic, target, requestType)
    if not isElement(target) or target == mechanic then
        sendError(mechanic, "Player mored nazar peyda nashod.")
        return false
    end
    if not isSameWorld(mechanic, target) or distanceBetween(mechanic, target) > SERVICE_DISTANCE then
        sendError(mechanic, "Bayad nazdike player bashid.")
        return false
    end
    if not isPedInVehicle(target) or getPedOccupiedVehicleSeat(target) ~= 0 then
        sendError(mechanic, "Player bayad driver mashin khodash bashad.")
        return false
    end

    local vehicle = getPedOccupiedVehicle(target)
    if not isPersonalVehicle(vehicle, target) then
        sendError(mechanic, "In service faghat baraye mashin shakhsi ast; mashin faction/gang ghabele service nist.")
        return false
    end
    if requestType == "fix" and getElementHealth(vehicle) >= 999 then
        sendError(mechanic, "Mashin niaz be tamir nadarad.")
        return false
    end
    if requestType == "fuel" and (tonumber(getElementData(vehicle, "fuel")) or 0) >= 99 then
        sendError(mechanic, "Benzin mashin por ast.")
        return false
    end

    local key = requestType == "fix" and "mechanicFixRequest" or "mechanicFuelRequest"
    if isElement(getElementData(target, key)) then
        sendError(mechanic, "In player yek darkhast service dige darad.")
        return false
    end

    setElementData(target, key, mechanic, false)
    local command = requestType == "fix" and "/afix" or "/arefill"
    outputChatBox("#00dd88[Mechanic] #ffffffMechanic " .. getPlayerName(mechanic)
        .. " darkhast " .. (requestType == "fix" and "tamir" or "por kardan benzin")
        .. " ferestade ast. Baraye ghabool " .. command .. " ra bezanid.", target, 255, 255, 255, true)
    outputChatBox("#00dd88[Mechanic] #ffffffDarkhast baraye " .. getPlayerName(target) .. " ersal shod.", mechanic, 255, 255, 255, true)
    return true
end

local function acceptCustomerRequest(target, requestType)
    local key = requestType == "fix" and "mechanicFixRequest" or "mechanicFuelRequest"
    local mechanic = getElementData(target, key)
    if not isElement(mechanic) or not isMechanic(mechanic) then
        clearRequest(target, requestType)
        sendError(target, "Darkhast fa'ali peyda nashod.")
        return false
    end
    if not isSameWorld(target, mechanic) or distanceBetween(target, mechanic) > SERVICE_DISTANCE then
        sendError(target, "Mechanic bayad kenare shoma bashad.")
        return false
    end
    if not isPedInVehicle(target) or getPedOccupiedVehicleSeat(target) ~= 0 then
        sendError(target, "Bayad driver mashin khodet bashid.")
        return false
    end

    local vehicle = getPedOccupiedVehicle(target)
    if not isPersonalVehicle(vehicle, target) then
        clearRequest(target, requestType)
        sendError(target, "In mashin shakhsi shoma nist ya faction/gang ast.")
        return false
    end
    if getVehicleEngineState(vehicle) then
        sendError(target, "Baraye service motor mashin ra khamosh konid.")
        return false
    end

    if requestType == "fix" then
        fixVehicle(vehicle)
        outputChatBox("#00dd88[Mechanic] #ffffffMashin shoma tamir shod.", target, 255, 255, 255, true)
        outputChatBox("#00dd88[Mechanic] #ffffffMashin " .. getPlayerName(target) .. " ra tamir kardid.", mechanic, 255, 255, 255, true)
    else
        setElementData(vehicle, "fuel", 100, true)
        outputChatBox("#00dd88[Mechanic] #ffffffBenzin mashin shoma por shod.", target, 255, 255, 255, true)
        outputChatBox("#00dd88[Mechanic] #ffffffBenzin mashin " .. getPlayerName(target) .. " ra por kardid.", mechanic, 255, 255, 255, true)
    end
    clearRequest(target, requestType)
    return true
end

addCommandHandler("fixcar", function(player, _, targetArg)
    if not isMechanic(player) then
        sendError(player, "Baraye estefade bayad ozve faction Mechanic bashid.")
        return
    end
    if not targetArg then
        selfService(player, "fix")
        return
    end
    local target = getPlayerByArgument(player, targetArg)
    if not target then
        sendError(player, "Syntax: /fixcar [ID/PartOfName] - bedune ID baraye mashin khodet.")
        return
    end
    createCustomerRequest(player, target, "fix")
end)

addCommandHandler("afix", function(player)
    acceptCustomerRequest(player, "fix")
end)

addCommandHandler("refill", function(player, _, targetArg)
    if not isMechanic(player) then
        sendError(player, "Baraye estefade bayad ozve faction Mechanic bashid.")
        return
    end
    if not targetArg then
        selfService(player, "fuel")
        return
    end
    local target = getPlayerByArgument(player, targetArg)
    if not target then
        sendError(player, "Syntax: /refill [ID/PartOfName] - bedune ID baraye mashin khodet.")
        return
    end
    createCustomerRequest(player, target, "fuel")
end)

addCommandHandler("arefill", function(player)
    acceptCustomerRequest(player, "fuel")
end)

addEventHandler("onPlayerQuit", root, function()
    for _, player in ipairs(getElementsByType("player")) do
        if getElementData(player, "mechanicFixRequest") == source then
            clearRequest(player, "fix")
        end
        if getElementData(player, "mechanicFuelRequest") == source then
            clearRequest(player, "fuel")
        end
    end
end)
