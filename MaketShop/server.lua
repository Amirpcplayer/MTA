local accSys = exports["[4L]Accounts"]
local goldSys = exports["[4L]Gold-System"]
local attachSys = exports["[4L]Attach"]

local OUT = { x=2085.1189, y=2074.0269, z=11.0547, int=0, dim=0 }
local INSIDE = { x=206.4627, y=-137.7076, z=1003.0938, int=3, dim=0 }
local SHOP = { x=208.9, y=-137.7, z=1003.1, int=3, dim=0 }
local BOT = { x=211.4, y=-137.7, z=1003.1, int=3, dim=0 }

local items = {
    m4      = { name="M4", price=15000, models={356}, bones={5}, offsets={{0.10,-0.38,0.02,0,180,90}} },
    ak47    = { name="AK47", price=17000, models={355}, bones={5}, offsets={{0.10,-0.38,0.02,0,180,90}} },
    katana  = { name="Katana", price=20000, models={339,339}, bones={5,5}, offsets={{0.12,-0.30,-0.08,0,50,270},{-0.12,-0.30,-0.08,0,-50,90}} },
    sniper  = { name="Sniper", price=30000, models={358}, bones={5}, offsets={{0.02,-0.425,0,0,210,250}} },
    money   = { name="Money", price=10000, models={1550}, bones={3}, offsets={{0.0,-0.18,0.02,0,0,90}} },
    deagle  = { name="Deagle", price=5000, models={348,348}, bones={4,8}, offsets={{0.02,0.02,0.0,0,90,0},{-0.02,0.02,0.0,0,90,0}} }
}
local order = {"m4","ak47","katana","sniper","money","deagle"}
local owned = {}
local attached = {}
local mode = {}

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
    return isElement(player) and getElementType(player)=="player" and getElementData(player,"loggedIn")==true and playerID(player)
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
    for i, model in ipairs(data.models) do
        local object = createObject(model, 0,0,0)
        if object then
            setElementDoubleSided(object, true)
            setElementCollisionsEnabled(object, false)
            local o = data.offsets[i]
            local ok = attachSys:attachElementToBone(object, player, data.bones[i], o[1],o[2],o[3],o[4],o[5],o[6])
            if ok == false then destroyElement(object) else table.insert(attached[player][key], object) end
        end
    end
    setElementData(player, "maket:active:"..key, true, true)
end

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
    local rows = q and dbPoll(q, 5000) or false
    if rows == false then
        chat(player, "Jadval player_makets peyda nashod ya query khata dad. SQL 004 ra Import konid.", 255, 90, 90)
        rows = {}
    end
    owned[player] = {}
    if type(rows) == "table" then
        for _, row in ipairs(rows) do
            owned[player][row.item_key] = tonumber(row.enabled)==1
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
    dbExec(db(), "UPDATE player_makets SET enabled = ? WHERE player_id = ? AND item_key = ?", enabled and 1 or 0, playerID(player), key)
end

local function openShop(player, screenMode)
    if not validPlayer(player) then return end
    mode[player] = screenMode
    triggerClientEvent(player, "maket:open", resourceRoot, screenMode, items, owned[player] or {})
end

local function teleport(player, destination)
    if not isElement(player) or getElementType(player) ~= "player" then return end
    fadeCamera(player, false, 0.25)
    setTimer(function(p, dest)
        if not isElement(p) then return end
        setElementInterior(p, dest.int)
        setElementDimension(p, dest.dim)
        setElementPosition(p, dest.x, dest.y, dest.z)
        setElementRotation(p, 0, 0, 180)
        setTimer(function(pp) if isElement(pp) then fadeCamera(pp, true, 0.25) end end, 250, 1, p)
    end, 250, 1, player, destination)
end

local outsideMarker = createMarker(OUT.x,OUT.y,OUT.z-1,"cylinder",1.5,40,170,255,140)
setElementInterior(outsideMarker,OUT.int)
setElementDimension(outsideMarker,OUT.dim)

local exitMarker = createMarker(INSIDE.x-2.5,INSIDE.y,INSIDE.z-1,"cylinder",1.2,255,180,30,120)
setElementInterior(exitMarker,INSIDE.int)
setElementDimension(exitMarker,INSIDE.dim)

local shopMarker = createMarker(SHOP.x,SHOP.y,SHOP.z-1,"cylinder",1.25,40,220,140,130)
setElementInterior(shopMarker,SHOP.int)
setElementDimension(shopMarker,SHOP.dim)

local bot = createPed(0, BOT.x,BOT.y,BOT.z, 180 )
setElementInterior(bot,BOT.int)
setElementDimension(bot,BOT.dim)
setElementFrozen(bot,true)
setPedAnimation(bot,"COP_AMBIENT","Coplook_loop", -1, true, false, false, false)

addEventHandler("onMarkerHit", outsideMarker, function(hit, matching)
    if matching and isElement(hit) and getElementType(hit)=="player" and not isPedInVehicle(hit) then
        teleport(hit, INSIDE)
        chat(hit,"Elevator: be Maket Shop vared shodid. Baraye bazgasht az marker-e khorooj estefade konid.")
    end
end)

addEventHandler("onMarkerHit", exitMarker, function(hit, matching)
    if matching and isElement(hit) and getElementType(hit)=="player" and not isPedInVehicle(hit) then
        if mode[hit] then triggerClientEvent(hit,"maket:close",resourceRoot) end
        mode[hit] = nil
        teleport(hit, OUT)
        chat(hit,"Az Maket Shop kharej shodid.")
    end
end)

addEventHandler("onMarkerHit", shopMarker, function(hit, matching)
    if matching and getElementType(hit)=="player" then
        loadPlayer(hit)
        openShop(hit,"shop")
    end
end)

addCommandHandler("bag", function(player)
    if not validPlayer(player) then
        chat(player, "Baraye estefade az /bag bayad login bashid.", 255, 90, 90)
        return
    end
    if not loadPlayer(player) then return end
    if not owned[player] or next(owned[player]) == nil then
        exports["[4L]Notification"]:addNotification(player, "Shoma BAG nadarid.", "warning")
        return
    end
    openShop(player, "bag")
end)

addEvent("maket:buy", true)
addEventHandler("maket:buy", resourceRoot, function(key)
    local player = client
    if not validPlayer(player) or mode[player]~="shop" or not items[key] then return end
    if getElementInterior(player) ~= SHOP.int or getElementDimension(player) ~= SHOP.dim then return end
    local px,py,pz = getElementPosition(player)
    if getDistanceBetweenPoints3D(px,py,pz,SHOP.x,SHOP.y,SHOP.z) > 5 then return end
    owned[player] = owned[player] or {}
    if owned[player][key] ~= nil then chat(player,"In maket ra ghablan kharidari kardeid.",255,190,60); return end
    local price = items[key].price
    if (tonumber(goldSys:getPlayerGold(player)) or 0) < price then chat(player,"Gold-e shoma kafi nist.",255,90,90); return end
    local ok = dbExec(db(), "INSERT IGNORE INTO player_makets (player_id,item_key,enabled) VALUES (?,?,0)", playerID(player), key)
    if not ok then chat(player,"Kharid anjam nashod. Database ra check konid.",255,90,90); return end
    goldSys:takePlayerGold(player, price)
    owned[player][key] = false
    chat(player, items[key].name.." ba movafaghiat kharidari shod.",100,255,120)
    triggerClientEvent(player,"maket:owned",resourceRoot,owned[player])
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

addEventHandler("onPlayerLoggedIn", root, function() setTimer(loadPlayer,1500,1,source) end)
addEventHandler("onPlayerQuit", root, function()
    destroyAttachments(source)
    owned[source], mode[source] = nil, nil
end)
