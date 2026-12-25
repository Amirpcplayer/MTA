local accSys = exports["[4L]Accounts"]
local core = exports["[4L]Core"]
local factionSys = exports["[4L]Faction"]

local allowedFactions = { [1]=true, [2]=true, [3]=true, [5]=true }
local MAX_DISTANCE = 10
local GET_DISTANCE = 20

local function msg(player, text, r, g, b)
    outputChatBox("#55c8ff[Cuff] #ffffff" .. text, player, r or 255, g or 255, b or 255, true)
end

local function factionID(player)
    return tonumber(accSys:GetPlayerData(player, "pFaction")) or 0
end

local function canCuff(player)
    if not isElement(player) or getElementData(player, "loggedIn") ~= true then return false end
    if not allowedFactions[factionID(player)] then
        msg(player, "Shoma ozv PD, FBI, NG ya ICA nistid.", 255, 90, 90)
        return false
    end
    return true
end

local function findTarget(player, value)
    if not value then return false end
    local byID = tonumber(value)
    -- Allow /cuff <own numeric ID> for testing without another online player.
    local ownVisibleID = tonumber(getElementData(player, "ID"))
    local ownAccountID = tonumber(accSys:GetPlayerData(player, "pID"))
    if byID and (byID == ownVisibleID or byID == ownAccountID) then
        return player
    end

    for _, target in ipairs(getElementsByType("player")) do
        if target ~= player then
            local visibleID = tonumber(getElementData(target, "ID"))
            local accountID = tonumber(accSys:GetPlayerData(target, "pID"))
            local name = getPlayerName(target):gsub("#%x%x%x%x%x%x", "")
            if (byID and (visibleID == byID or accountID == byID)) or name:lower() == tostring(value):lower() then
                return target
            end
        end
    end
    return core:findPlayer(player, value)
end

local function closeEnough(a, b, maxDistance)
    if getElementInterior(a) ~= getElementInterior(b) or getElementDimension(a) ~= getElementDimension(b) then
        return false
    end
    local ax, ay, az = getElementPosition(a)
    local bx, by, bz = getElementPosition(b)
    return getDistanceBetweenPoints3D(ax, ay, az, bx, by, bz) <= maxDistance
end

local function targetIsDuty(target)
    local id = factionID(target)
    if not allowedFactions[id] then return false end
    return factionSys:getPlayerDutyStatus(target) == true
end

local function applyCuff(target, officer)
    local stage = tonumber(getElementData(target, "cuff:stage")) or 0
    if stage >= 2 then
        msg(officer, "In player ghablan kamelan cuff shode ast.", 255, 190, 60)
        return
    end

    if stage == 0 then
        setElementData(target, "cuff:stage", 1, true)
        setElementData(target, "inCuffp", true, true)
        setElementData(target, "iscuff", true, true)
        toggleControl(target, "enter_exit", false)
        toggleControl(target, "enter_passenger", false)
        setPedAnimation(target, "POLICE", "CopTraf_Away", -1, true, false, false, false)
        msg(officer, "Player dastband zad shod (marhale 1).", 100, 255, 120)
        msg(target, "Dastband shodid. Baraye vared/kharj shodan az mashin mahdood hastid.", 255, 190, 60)
        return
    end

    if isPedInVehicle(target) then removePedFromVehicle(target) end
    setElementData(target, "cuff:stage", 2, true)
    setElementData(target, "inCuffp", true, true)
    setElementData(target, "iscuff", true, true)
    toggleAllControls(target, false)
    setElementFrozen(target, true)
    setPedAnimation(target, "CRACK", "crckdeth2", -1, false, false, false, true)
    msg(officer, "Player be zamin oftad va freeze shod.", 100, 255, 120)
    msg(target, "Dastband shoma kamel shod.", 255, 90, 90)
end

local function doCuff(officer, target)
    if not canCuff(officer) then return end
    if not isElement(target) or getElementType(target) ~= "player" then
        msg(officer, "Player morede nazar peyda nashod.", 255, 90, 90)
        return
    end
    -- Duty immunity applies to other players; own-ID self-test is permitted.
    if target ~= officer and targetIsDuty(target) then
        msg(officer, "In Fard Faction Duty Ast.", 255, 90, 90)
        return
    end
    if not closeEnough(officer, target, MAX_DISTANCE) then
        msg(officer, "Player kheili door ast.", 255, 190, 60)
        return
    end
    applyCuff(target, officer)
end

addCommandHandler("cuff", function(player, _, targetArg)
    if not targetArg then msg(player, "Estefade: /cuff <ID>", 255, 190, 60); return end
    doCuff(player, findTarget(player, targetArg))
end)

addCommandHandler("uncuff", function(player, _, targetArg)
    if not canCuff(player) then return end
    if not targetArg then msg(player, "Estefade: /uncuff <ID>", 255, 190, 60); return end
    local target = findTarget(player, targetArg)
    if not isElement(target) or not closeEnough(player, target, GET_DISTANCE) then
        msg(player, "Player peyda nashod ya kheili door ast.", 255, 90, 90)
        return
    end
    if (tonumber(getElementData(target, "cuff:stage")) or 0) == 0 then
        msg(player, "In player cuff nist.", 255, 190, 60)
        return
    end
    setElementData(target, "cuff:stage", 0, true)
    setElementData(target, "inCuffp", false, true)
    setElementData(target, "iscuff", false, true)
    setElementFrozen(target, false)
    toggleAllControls(target, true)
    toggleControl(target, "enter_exit", true)
    toggleControl(target, "enter_passenger", true)
    setPedAnimation(target, false)
    msg(player, "Dastband player baz shod.", 100, 255, 120)
    msg(target, "Dastband shoma baz shod.", 100, 255, 120)
end)

local function nearestVehicle(player, maxDistance)
    local px, py, pz = getElementPosition(player)
    local best, bestDistance
    for _, vehicle in ipairs(getElementsByType("vehicle")) do
        if getElementInterior(vehicle) == getElementInterior(player) and getElementDimension(vehicle) == getElementDimension(player) then
            local x, y, z = getElementPosition(vehicle)
            local distance = getDistanceBetweenPoints3D(px, py, pz, x, y, z)
            if distance <= maxDistance and (not bestDistance or distance < bestDistance) then
                best, bestDistance = vehicle, distance
            end
        end
    end
    return best
end

local function emptySeat(vehicle)
    for seat = 0, getVehicleMaxPassengers(vehicle) do
        if not getVehicleOccupant(vehicle, seat) then return seat end
    end
    return false
end

addCommandHandler("getcuff", function(player, _, targetArg)
    if not canCuff(player) then return end
    if not targetArg then msg(player, "Estefade: /getcuff <ID>", 255, 190, 60); return end
    local target = findTarget(player, targetArg)
    if not isElement(target) or (tonumber(getElementData(target, "cuff:stage")) or 0) == 0 then
        msg(player, "Player peyda nashod ya cuff nist.", 255, 90, 90)
        return
    end
    if not closeEnough(player, target, GET_DISTANCE) then
        msg(player, "Player kheili door ast.", 255, 190, 60)
        return
    end
    local vehicle = getPedOccupiedVehicle(player) or nearestVehicle(player, 5)
    if not vehicle then
        msg(player, "Hich mashin-e nazdiki peyda nashod.", 255, 90, 90)
        return
    end
    local seat = emptySeat(vehicle)
    if seat == false then
        msg(player, "Mashin jaaye khali nadarad.", 255, 90, 90)
        return
    end
    if isPedInVehicle(target) then removePedFromVehicle(target) end
    detachElements(target)
    setElementFrozen(target, false)
    warpPedIntoVehicle(target, vehicle, seat)
    if tonumber(getElementData(target, "cuff:stage")) == 2 then
        toggleAllControls(target, false)
        setElementFrozen(target, true)
    end
    msg(player, "Player cuff shode be mashin montaghel shod.", 100, 255, 120)
end)

addEvent("cuff:requestTarget", true)
addEventHandler("cuff:requestTarget", resourceRoot, function(target)
    local officer = client
    if not isElement(officer) or not isElement(target) then return end
    doCuff(officer, target)
end)

addEventHandler("onPlayerQuit", root, function()
    if getElementData(source, "cuff:stage") then
        setElementData(source, "cuff:stage", 0)
    end
end)
