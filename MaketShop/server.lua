local accSys = exports["[4L]Accounts"]
local goldSys = exports["[4L]Gold-System"]
local attachSys = exports["[4L]Attach"]
local notify = exports["[4L]Notification"]

-- The Biz resource handles all entrance/exit teleport markers.
local SHOP = { x=207.1016, y=-127.6844, z=1003.5078, int=3, dim=0 }
local BOT = { x=207.1016, y=-127.6844, z=1003.5078, int=3, dim=0 }

-- Every accessory is attached to the same back bone as the Sniper.
-- Offsets are individually adjusted for each model so the props sit on the back.
-- =========================================================
-- ACCESSORY ATTACH SETTINGS - edit values in this section only
--
-- All requested accessories use Bone 5. Legacy saved Bone 3 values are ignored by using positions_v2.json.
-- pos:  x = left/right, y = forward/back, z = up/down.
-- rot:  rx/ry/rz = rotation in degrees.
-- scale: object size.
-- Each entry inside parts = one attached object (Katana uses two).
-- =========================================================
local items = {
    m4 = {
        name="M4", price=15000,
        parts={
            -- Same attachment transform as the Sniper from the reference resource.
            { model=356, bone=5, scale=1.0, pos={0.02,-0.425,0}, rot={0,210,250} }
        }
    },
    ak47 = {
        name="AK47", price=17000,
        parts={
            -- Same attachment transform as the Sniper from the reference resource.
            { model=355, bone=5, scale=1.0, pos={0.02,-0.425,0}, rot={0,210,250} }
        }
    },
    katana = {
        name="Katana", price=20000,
        parts={
            -- First Katana: reference position and rotation.
            { model=339, bone=5, scale=0.92, pos={0.1,0.3,-0.2}, rot={0,50,270} },
            -- Second Katana: mirrored across the player's center line.
            { model=339, bone=5, scale=0.92, pos={-0.1,0.3,-0.2}, rot={0,-50,90} }
        }
    },
    sniper = {
        name="Sniper", price=30000,
        parts={
            { model=358, bone=5, scale=1.0, pos={0.02,-0.425,0}, rot={0,210,250} }
        }
    },
    money = {
        name="Money", price=10000,
        parts={
            { model=1550, bone=5, scale=0.68, pos={0.15,-0.25,0}, rot={-100,0,0} }
        }
    },
    deagle = {
        name="Deagle", price=5000,
        parts={
            -- Bone 5, positioned at the usual waist/belt-side pistol location.
            { model=348, bone=5, scale=0.9, pos={0.075,-0.105,-0.075}, rot={0,90,90} }
        }
    }
}
-- Position editor persistence. The server.lua defaults remain the source defaults;
-- runtime edits are stored in positions.json and loaded by this resource.
local POSITION_FILE = "positions_v2.json"

local function loadSavedPositions()
    if not fileExists(POSITION_FILE) then return end
    local f = fileOpen(POSITION_FILE)
    if not f then return end
    local raw = fileRead(f, fileGetSize(f))
    fileClose(f)
    local saved = raw and fromJSON(raw)
    if type(saved) ~= "table" then return end

    for key, parts in pairs(saved) do
        if items[key] and type(parts) == "table" then
            for index, values in pairs(parts) do
                local part = items[key].parts[tonumber(index)]
                if part and type(values) == "table" then
                    if tonumber(values.bone) then part.bone = math.floor(tonumber(values.bone)) end
                    if tonumber(values.scale) then part.scale = math.max(0.1, math.min(3, tonumber(values.scale))) end
                    for _, field in ipairs({"pos", "rot"}) do
                        if type(values[field]) == "table" then
                            part[field] = part[field] or {}
                            for axis = 1, 3 do
                                local n = tonumber(values[field][axis])
                                if n then part[field][axis] = n end
                            end
                        end
                    end
                end
            end
        end
    end
end

local function savePositions()
    local saved = {}
    for key, data in pairs(items) do
        saved[key] = {}
        for index, part in ipairs(data.parts or {}) do
            saved[key][index] = {
                bone = part.bone, scale = part.scale,
                pos = {part.pos[1], part.pos[2], part.pos[3]},
                rot = {part.rot[1], part.rot[2], part.rot[3]}
            }
        end
    end

    local encoded = toJSON(saved, true)
    if type(encoded) ~= "string" or encoded == "" then
        outputDebugString("[MaketShop/posbag] Save failed: toJSON returned no data.", 1)
        return false
    end

    -- positions.json is declared in meta.xml so MTA allows this resource to write it.
    local f
    if fileExists(POSITION_FILE) then
        f = fileOpen(POSITION_FILE, false)
    else
        f = fileCreate(POSITION_FILE)
    end
    if not f then
        outputDebugString("[MaketShop/posbag] Save failed: cannot open/create positions.json. Check resource file permissions.", 1)
        return false
    end

    fileSetPos(f, 0)
    local written = fileWrite(f, encoded)
    if not written or written < #encoded then
        fileClose(f)
        outputDebugString("[MaketShop/posbag] Save failed: incomplete fileWrite ("..tostring(written).."/"..#encoded..").", 1)
        return false
    end
    fileSetSize(f, #encoded)
    fileFlush(f)
    fileClose(f)
    outputDebugString("[MaketShop/posbag] Positions saved immediately to positions.json.", 3)
    return true
end

loadSavedPositions()

local order = {"m4","ak47","katana","sniper","money","deagle"}
local owned, attached, mode, nearNPC = {}, {}, {}, {}

local function chat(player, text, r, g, b)
    outputChatBox("#55c8ff[Maket] #ffffff"..text, player, r or 255, g or 255, b or 255, true)
end

local function playerID(player)
    return tonumber(accSys:GetPlayerData(player, "pID"))
end

local function db()
    return accSys:getMySQLC()
end

local function validPlayer(player)
    return isElement(player) and getElementType(player)=="player"
        and getElementData(player,"loggedIn")==true and playerID(player)
end

local function destroyAttachments(player, key)
    if not attached[player] then return end
    if key then
        for _, object in ipairs(attached[player][key] or {}) do
            if isElement(object) then destroyElement(object) end
        end
        attached[player][key] = nil
    else
        for _, objects in pairs(attached[player]) do
            for _, object in ipairs(objects) do
                if isElement(object) then destroyElement(object) end
            end
        end
        attached[player] = nil
    end
end

local function applyItem(player, key)
    local data = items[key]
    if not data then return end
    attached[player] = attached[player] or {}
    destroyAttachments(player, key)
    attached[player][key] = {}

    for _, part in ipairs(data.parts or {}) do
        local object = createObject(part.model, 0, 0, 0)
        if object then
            setElementDoubleSided(object, true)
            setElementCollisionsEnabled(object, false)
            setObjectScale(object, part.scale or 1)
            setElementInterior(object, getElementInterior(player))
            setElementDimension(object, getElementDimension(player))
            local p, r = part.pos, part.rot
            local ok = attachSys:attachElementToBone(
                object, player, part.bone,
                p[1],p[2],p[3],r[1],r[2],r[3]
            )
            if not ok then
                destroyElement(object)
            else
                table.insert(attached[player][key], object)
            end
        end
    end
    setElementData(player, "maket:active:"..key, true, true)
end

-- Temporary in-game accessory position editor (/posbag).
local posEditors, posPreview = {}, {}
local posEditorSelected = {}

local function getAdminRank(player)
    -- Use the same exported account API used by the Staff resource.
    local ok, value = pcall(function()
        return exports["[4L]Accounts"]:GetPlayerData(player, "pAdmin")
    end)
    if ok then return tonumber(value) or 0 end
    outputDebugString("[MaketShop/posbag] GetPlayerData failed: "..tostring(value), 1)
    return 0
end

local function canUsePosBag(player)
    return getAdminRank(player) >= 12
end

local function destroyPosPreview(player)
    for _, object in ipairs(posPreview[player] or {}) do
        if isElement(object) then destroyElement(object) end
    end
    posPreview[player] = nil
end

local function createPosPreview(player, key)
    destroyPosPreview(player)
    local data = items[key]
    if not data then return end
    posPreview[player] = {}
    for _, part in ipairs(data.parts or {}) do
        local object = createObject(part.model, 0, 0, 0)
        if object then
            setElementCollisionsEnabled(object, false)
            setElementDoubleSided(object, true)
            setObjectScale(object, part.scale or 1)
            setElementInterior(object, getElementInterior(player))
            setElementDimension(object, getElementDimension(player))
            local p, r = part.pos, part.rot
            local ok = attachSys:attachElementToBone(
                object, player, part.bone,
                p[1], p[2], p[3], r[1], r[2], r[3]
            )
            if ok then
                table.insert(posPreview[player], object)
            else
                destroyElement(object)
            end
        end
    end
end

local function getEditorData()
    local result = {}
    for key, data in pairs(items) do
        result[key] = {name = data.name, parts = {}}
        for index, part in ipairs(data.parts or {}) do
            result[key].parts[index] = {
                bone = part.bone, scale = part.scale,
                pos = {part.pos[1], part.pos[2], part.pos[3]},
                rot = {part.rot[1], part.rot[2], part.rot[3]}
            }
        end
    end
    return result
end

local function openPosBag(player)
    if not isElement(player) or getElementType(player) ~= "player" then return end

    local loggedIn = getElementData(player, "loggedIn") == true
    local rank = getAdminRank(player)
    outputDebugString("[MaketShop/posbag] command reached; player="..getPlayerName(player)
        .."; loggedIn="..tostring(loggedIn).."; pAdmin="..tostring(rank), 3)

    if not loggedIn then
        chat(player, "Hesab shoma login nist; lotfan relog konid.", 255, 90, 90)
        return
    end
    if rank < 12 then
        chat(player, "Dastresi nadarid. Admin rank detect shode: "..tostring(rank).." (niyaz: 12+)", 255, 90, 90)
        return
    end

    posEditors[player] = true
    local firstKey = order[1]
    posEditorSelected[player] = firstKey
    createPosPreview(player, firstKey)
    local sent = triggerClientEvent(player, "maket:posbag:open", resourceRoot, getEditorData(), order)
    outputDebugString("[MaketShop/posbag] open event sent="..tostring(sent), 3)
    chat(player, sent and "Darkhast baz kardan panel ersal shod." or "Ersal panel be client namovafagh bood; F8/server log ra check konid.", sent and 100 or 255, sent and 255 or 90, sent and 120 or 90)
end
addCommandHandler("posbag", openPosBag)

addEvent("maket:posbag:select", true)
addEventHandler("maket:posbag:select", resourceRoot, function(key)
    local player = client
    if not posEditors[player] or not canUsePosBag(player) or not items[key] then return end
    posEditorSelected[player] = key
    createPosPreview(player, key)
end)

addEvent("maket:posbag:adjust", true)
addEventHandler("maket:posbag:adjust", resourceRoot, function(key, partIndex, field, delta)
    local player = client
    if not posEditors[player] or not canUsePosBag(player) or not items[key] then return end
    partIndex, delta = tonumber(partIndex), tonumber(delta)
    local part = partIndex and items[key].parts[partIndex]
    if not part or not delta or math.abs(delta) > 10 then return end

    local axisFields = {
        posX = {"pos", 1}, posY = {"pos", 2}, posZ = {"pos", 3},
        rotX = {"rot", 1}, rotY = {"rot", 2}, rotZ = {"rot", 3}
    }
    if axisFields[field] then
        local target = axisFields[field]
        local limits = target[1] == "pos" and 2 or 360
        part[target[1]][target[2]] = math.max(-limits,
            math.min(limits, (tonumber(part[target[1]][target[2]]) or 0) + delta))
    elseif field == "scale" then
        part.scale = math.max(0.1, math.min(3, (tonumber(part.scale) or 1) + delta))
    elseif field == "bone" then
        part.bone = math.max(1, math.min(100, math.floor((tonumber(part.bone) or 1) + delta)))
    else
        return
    end

    createPosPreview(player, key)
    triggerClientEvent(player, "maket:posbag:update", resourceRoot, getEditorData())
end)

addEvent("maket:posbag:save", true)
addEventHandler("maket:posbag:save", resourceRoot, function()
    local player = client
    if not posEditors[player] or not canUsePosBag(player) then return end
    local ok = savePositions()
    if ok then
        -- Rebuild active accessories immediately so the saved offsets are visible
        -- without reopening /bag or restarting the resource.
        for _, target in ipairs(getElementsByType("player")) do
            if owned[target] then
                for _, key in ipairs(order) do
                    if owned[target][key] then
                        applyItem(target, key)
                    end
                end
            end
        end
        -- Refresh this editor's live preview using the current selected item.
        createPosPreview(player, posEditorSelected[player] or order[1])
        chat(player, "Movagha'an save shod! Jaye maket-ha hamin alan update shod.", 100, 255, 120)
    else
        chat(player, "Save nashod! Dastresi file positions.json ra check konid.", 255, 90, 90)
    end
    triggerClientEvent(player, "maket:posbag:saved", resourceRoot, ok)
end)

addEvent("maket:posbag:close", true)
addEventHandler("maket:posbag:close", resourceRoot, function()
    local player = client
    posEditors[player] = nil
    posEditorSelected[player] = nil
    destroyPosPreview(player)
end)

local function disableItem(player, key)
    destroyAttachments(player, key)
    setElementData(player, "maket:active:"..key, false, true)
end

local function loadPlayer(player)
    if not validPlayer(player) then return false end
    local connection = db()
    if not connection then
        chat(player, "Database connection vojood nadarad. Resource Accounts ra check konid.", 255, 90, 90)
        return false
    end

    local q = dbQuery(connection, "SELECT item_key, enabled FROM player_makets WHERE player_id = ?", playerID(player))
    local result = q and dbPoll(q, 5000) or false
    if result == false then
        chat(player, "Jadval player_makets peyda nashod ya query khata dad. SQL 004 ra Import konid.", 255, 90, 90)
        result = {}
    end

    owned[player] = {}
    if type(result) == "table" then
        for _, row in ipairs(result) do
            if items[row.item_key] then
                owned[player][row.item_key] = tonumber(row.enabled)==1
            end
        end
    end

    destroyAttachments(player)
    for _, key in ipairs(order) do
        if owned[player][key] then applyItem(player, key) end
    end
    triggerClientEvent(player, "maket:owned", resourceRoot, owned[player])
    return true
end

local function saveEnabled(player, key, enabled)
    dbExec(db(), "UPDATE player_makets SET enabled = ? WHERE player_id = ? AND item_key = ?",
        enabled and 1 or 0, playerID(player), key)
end

local function openShop(player, screenMode)
    if not validPlayer(player) then return end
    mode[player] = screenMode
    triggerClientEvent(player, "maket:open", resourceRoot, screenMode, items, owned[player] or {})
end

local function closeShop(player)
    if mode[player] then
        mode[player] = nil
        triggerClientEvent(player, "maket:close", resourceRoot)
    end
end

-- NPC interaction zone. No shop marker/elevator is created here.
local npc = createPed(254, BOT.x, BOT.y, BOT.z, 180)
setElementInterior(npc, BOT.int)
setElementDimension(npc, BOT.dim)
-- Keep the NPC idle through a looping crossed-arms guard animation. Do not freeze it: freezing can stop ped animation updates.
setPedAnimation(npc, "COP_AMBIENT", "Coplook_loop", -1, true, false, false, false, 250, true)
setTimer(function()
    if isElement(npc) then
        setPedAnimation(npc, "COP_AMBIENT", "Coplook_loop", -1, true, false, false, false, 250, true)
    end
end, 1000, 1)
-- COP_AMBIENT/Coplook_loop: crossed-arms guard idle.

local npcZone = createColSphere(BOT.x, BOT.y, BOT.z, 2.4)
setElementInterior(npcZone, BOT.int)
setElementDimension(npcZone, BOT.dim)

-- Safe Zone for the complete Maket Shop room.
-- Players inside this area cannot damage anyone or fire weapons.
-- The shop NPC is always protected from damage, including damage from outside.
local safeZone = createColSphere(BOT.x, BOT.y, BOT.z, 18)
setElementInterior(safeZone, BOT.int)
setElementDimension(safeZone, BOT.dim)
local safePlayers = {}

local function setShopSafeState(player, state)
    if not isElement(player) or getElementType(player) ~= "player" then return end
    safePlayers[player] = state and true or nil
    if state then
        setPedWeaponSlot(player, 0)
    end
    triggerClientEvent(player, "maket:safezone", resourceRoot, state == true)
end

addEventHandler("onColShapeHit", safeZone, function(element, matchingDimension)
    if matchingDimension and isElement(element) and getElementType(element) == "player" then
        setShopSafeState(element, true)
    end
end)

addEventHandler("onColShapeLeave", safeZone, function(element)
    if isElement(element) and getElementType(element) == "player" then
        setShopSafeState(element, false)
    end
end)

-- Permanent NPC god mode: cancel every damage event before health is reduced.
-- Do not call setPedDamageProof/setElementProofs here: these functions are
-- unavailable in some server builds and would stop this resource from loading.
addEventHandler("onPedDamage", npc, function()
    cancelEvent()
end)

-- Safe-zone damage protection for players.
addEventHandler("onPlayerDamage", root, function(attacker)
    if safePlayers[source] or (isElement(attacker) and getElementType(attacker) == "player" and safePlayers[attacker]) then
        cancelEvent()
    end
end)

-- Server-side weapon lock: players inside the shop cannot equip or fire weapons.
addEventHandler("onPlayerWeaponSwitch", root, function()
    if safePlayers[source] then
        cancelEvent()
        setPedWeaponSlot(source, 0)
    end
end)

addEventHandler("onPlayerWeaponFire", root, function()
    if safePlayers[source] then
        cancelEvent()
        setPedWeaponSlot(source, 0)
    end
end)

-- Cover players who are already inside when the resource starts.
addEventHandler("onResourceStart", resourceRoot, function()
    for _, player in ipairs(getElementsWithinColShape(safeZone, "player")) do
        setShopSafeState(player, true)
    end
end)

addEventHandler("onColShapeHit", npcZone, function(hit, matchingDimension)
    if not matchingDimension or not isElement(hit) or getElementType(hit) ~= "player" then return end
    if getElementInterior(hit) ~= BOT.int or getElementDimension(hit) ~= BOT.dim then return end
    nearNPC[hit] = true
    notify:addNotification(hit, "Baraye kharid az dokmeye E estefade konid.", "info")
    triggerClientEvent(hit, "maket:nearby", resourceRoot, true)
end)

addEventHandler("onColShapeLeave", npcZone, function(hit)
    if not isElement(hit) or getElementType(hit) ~= "player" then return end
    nearNPC[hit] = nil
    triggerClientEvent(hit, "maket:nearby", resourceRoot, false)
    closeShop(hit)
end)

addEvent("maket:requestOpen", true)
addEventHandler("maket:requestOpen", resourceRoot, function()
    local player = client
    if not validPlayer(player) or not nearNPC[player] then return end
    if getElementInterior(player) ~= SHOP.int or getElementDimension(player) ~= SHOP.dim then return end
    local x,y,z = getElementPosition(player)
    if getDistanceBetweenPoints3D(x,y,z,BOT.x,BOT.y,BOT.z) > 3.2 then return end
    if not loadPlayer(player) then return end
    openShop(player, "shop")
end)

addCommandHandler("bag", function(player)
    if not validPlayer(player) then
        chat(player, "Baraye estefade az /bag bayad login bashid.", 255, 90, 90)
        return
    end
    if not loadPlayer(player) then return end
    if not owned[player] or next(owned[player]) == nil then
        notify:addNotification(player, "Shoma BAG nadarid.", "warning")
        return
    end
    openShop(player, "bag")
end)

addEvent("maket:buy", true)
addEventHandler("maket:buy", resourceRoot, function(key)
    local player = client
    if not validPlayer(player) or mode[player]~="shop" or not nearNPC[player] or not items[key] then return end
    if getElementInterior(player) ~= SHOP.int or getElementDimension(player) ~= SHOP.dim then return end
    local px,py,pz = getElementPosition(player)
    if getDistanceBetweenPoints3D(px,py,pz,BOT.x,BOT.y,BOT.z) > 3.2 then return end

    owned[player] = owned[player] or {}
    if owned[player][key] ~= nil then
        chat(player, "In maket ra ghablan kharidari kardeid.", 255, 190, 60)
        return
    end

    local price = items[key].price
    if (tonumber(goldSys:getPlayerGold(player)) or 0) < price then
        chat(player, "Gold-e shoma kafi nist.", 255, 90, 90)
        return
    end

    local ok = dbExec(db(), "INSERT IGNORE INTO player_makets (player_id,item_key,enabled) VALUES (?,?,0)",
        playerID(player), key)
    if not ok then
        chat(player, "Kharid anjam nashod. Database ra check konid.", 255, 90, 90)
        return
    end

    goldSys:takePlayerGold(player, price)
    owned[player][key] = false
    chat(player, items[key].name.." ba movafaghiat kharidari shod.", 100, 255, 120)
    triggerClientEvent(player, "maket:owned", resourceRoot, owned[player])
end)

addEvent("maket:toggle", true)
addEventHandler("maket:toggle", resourceRoot, function(key)
    local player = client
    if not validPlayer(player) or mode[player]~="bag" or not items[key] then return end
    owned[player] = owned[player] or {}
    if owned[player][key] == nil then return end

    if owned[player][key] then
        saveEnabled(player,key,false)
        owned[player][key]=false
        disableItem(player,key)
        chat(player,items[key].name.." OFF shod.")
    else
        saveEnabled(player,key,true)
        owned[player][key]=true
        applyItem(player,key)
        chat(player,items[key].name.." ON shod.")
    end
    triggerClientEvent(player,"maket:owned",resourceRoot,owned[player])
end)

-- Keep accessory objects in the same interior/dimension as their owner.
local function refreshPlayerAttachments(player)
    if not owned[player] then return end
    for _, key in ipairs(order) do
        if owned[player][key] then
            applyItem(player, key)
        end
    end
end

addEventHandler("onElementInteriorChange", root, function()
    if getElementType(source) ~= "player" then return end
    refreshPlayerAttachments(source)
    if mode[source] and getElementInterior(source) ~= SHOP.int then
        closeShop(source)
    end
end)

addEventHandler("onElementDimensionChange", root, function()
    if getElementType(source) == "player" then
        refreshPlayerAttachments(source)
    end
end)

addEventHandler("onPlayerLoggedIn", root, function()
    setTimer(loadPlayer, 1500, 1, source)
end)

addEventHandler("onPlayerQuit", root, function()
    destroyAttachments(source)
    destroyPosPreview(source)
    posEditors[source] = nil
    posEditorSelected[source] = nil
    owned[source], mode[source], nearNPC[source], safePlayers[source] = nil, nil, nil, nil
end)
