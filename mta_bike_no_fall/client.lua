-- Bike No Fall v2.0
-- This must run client-side. Each player's client protects its own local player.

local function isBike(vehicle)
    if not isElement(vehicle) or getElementType(vehicle) ~= "vehicle" then
        return false
    end

    local vehicleType = getVehicleType(vehicle)
    return vehicleType == "Bike" or vehicleType == "Quad"
end

local function applyBikeProtection()
    if not isElement(localPlayer) then
        return
    end

    local vehicle = getPedOccupiedVehicle(localPlayer)
    if isBike(vehicle) then
        -- false = player cannot be knocked off the bike
        setPedCanBeKnockedOffBike(localPlayer, false)
    end
end

-- Apply when entering a bike as the driver or passenger.
addEventHandler("onClientVehicleEnter", root, function(player, seat)
    if player == localPlayer and isBike(source) then
        setPedCanBeKnockedOffBike(localPlayer, false)
    end
end)

-- Re-apply immediately before the game processes a collision.
addEventHandler("onClientVehicleCollision", root, function()
    if source == getPedOccupiedVehicle(localPlayer) and isBike(source) then
        setPedCanBeKnockedOffBike(localPlayer, false)
    end
end)

-- Re-apply after resource start and on vehicle changes, in case another
-- client resource has reset the setting.
addEventHandler("onClientResourceStart", resourceRoot, applyBikeProtection)
addEventHandler("onClientPlayerVehicleEnter", localPlayer, applyBikeProtection)
addEventHandler("onClientPlayerVehicleExit", localPlayer, function()
    -- No action needed outside a bike. Protection is applied again on entry.
end)
