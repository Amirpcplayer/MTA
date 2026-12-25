-- Secure faction manager server-side logic.
local accSys = exports["[4L]Accounts"]
local dbpTime = -1

local ACTIVE_FACTIONS = {
    [1]=true, [2]=true, [3]=true, [4]=true,
    [5]=true, [6]=true, [7]=true, [9]=true
}

local function getFaction(player)
    return tonumber(accSys:GetPlayerData(player, "pFaction")) or 0
end

local function getRank(player)
    return tonumber(accSys:GetPlayerData(player, "pFactionRank")) or 0
end

local function canManage(player)
    return isElement(player)
        and getElementType(player) == "player"
        and getElementData(player, "loggedIn") == true
        and ACTIVE_FACTIONS[getFaction(player)] == true
        and getRank(player) >= 6
end

local function notify(player, message, kind)
    if isElement(player) then
        exports["[4L]Notification"]:addNotification(player, message, kind or "info")
    end
end

local function getOnlineByAccountName(name)
    for _, player in ipairs(getElementsByType("player")) do
        if getElementData(player, "loggedIn") == true
            and tostring(accSys:GetPlayerData(player, "pName") or "") == tostring(name) then
            return player
        end
    end
    return false
end

local function getAccountRow(name)
    local query = dbQuery(accSys:getMySQLC(),
        "SELECT pID,pName,pFaction,pFactionRank,pFactionWarn,pLastLogin,pLevel,pSpawn FROM accounts WHERE pName = ? LIMIT 1",
        tostring(name))
    local result = dbPoll(query, dbpTime)
    if result and result[1] then return result[1] end
    return false
end

local function getRankLabel(rank)
    rank = tonumber(rank) or 0
    if rank == 7 then return "Leader" end
    if rank == 6 then return "Sub-Leader" end
    return "Rank " .. tostring(rank)
end

local function sendMemberList(actor)
    if not canManage(actor) then return end
    local factionID = getFaction(actor)
    local query = dbQuery(accSys:getMySQLC(),
        "SELECT pID,pName,pLevel FROM accounts WHERE pFaction = ? ORDER BY pFactionRank DESC,pName ASC",
        factionID)
    local result = dbPoll(query, dbpTime) or {}
    for _, row in ipairs(result) do
        local online = getOnlineByAccountName(row.pName) ~= false
        triggerClientEvent(actor, "infoFactionPanel", actor, tostring(row.pName), tostring(row.pLevel or 0), online, tostring(row.pID or ""))
    end
end

local function refreshPanel(actor)
    if not canManage(actor) then return end
    triggerClientEvent(actor, "reloadPageEvent", actor)
end

local function openPanel(actor)
    if not canManage(actor) then
        notify(actor, "Shoma dastresi modiriat faction ra nadarid.", "error")
        return false
    end
    triggerClientEvent(actor, "toggleFcPanel", actor, actor)
    return true
end

addEvent("openFactionPanel", true)
addEventHandler("openFactionPanel", root, function()
    if not client or source ~= client then return end
    openPanel(client)
end)

addCommandHandler("fpanel", function(player)
    openPanel(player)
end)

addEvent("infoFaction", true)
addEventHandler("infoFaction", root, function()
    if not client or source ~= client or not canManage(client) then return end
    sendMemberList(client)
end)

addEvent("getPlayerFactionData", true)
addEventHandler("getPlayerFactionData", root, function(finalName)
    local actor = client
    if not actor or source ~= actor or not canManage(actor) then return end
    if type(finalName) ~= "string" or #finalName > 64 then return end

    local row = getAccountRow(finalName)
    if not row or tonumber(row.pFaction) ~= getFaction(actor) then
        notify(actor, "In player ozve faction shoma nist.", "error")
        return
    end

    local rank = tonumber(row.pFactionRank) or 0
    local onlinePlayer = getOnlineByAccountName(row.pName)
    local isOnline = onlinePlayer ~= false
    local level = row.pLevel or 0
    local warns = row.pFactionWarn or 0
    local lastLogin = row.pLastLogin or "-"
    triggerClientEvent(actor, "SetPlayerDataOnGui", actor, actor,
        level, warns, lastLogin, getRankLabel(rank), isOnline)
end)

local function validateTarget(actor, name)
    if not canManage(actor) then return false, "Dastresi nadarid." end
    if type(name) ~= "string" or name == "" or #name > 64 then
        return false, "Player entekhab shode motabar nist."
    end
    local row = getAccountRow(name)
    if not row then return false, "Player peyda nashod." end
    if tonumber(row.pFaction) ~= getFaction(actor) then
        return false, "In player ozve faction shoma nist."
    end
    local targetRank = tonumber(row.pFactionRank) or 0
    if targetRank >= getRank(actor) then
        return false, "Shoma nemitavanid in rank ra modiriat konid."
    end
    return row
end

local function removeMember(actor, row, fp)
    local db = accSys:getMySQLC()
    dbExec(db,
        "UPDATE accounts SET pFaction=0,pFactionRank=0,pFactionSkin=0,pFactionWarn=0,pFactionPunish=?,pSpawn=0 WHERE pID=?",
        fp, row.pID)

    local target = getOnlineByAccountName(row.pName)
    if target then
        accSys:SetPlayerData(target, "pFaction", 0)
        accSys:SetPlayerData(target, "pFactionRank", 0)
        accSys:SetPlayerData(target, "pFactionSkin", 0)
        accSys:SetPlayerData(target, "pFactionWarn", 0)
        accSys:SetPlayerData(target, "pFactionPunish", fp)
        accSys:SetPlayerData(target, "pSpawn", 0)
        setPlayerNametagColor(target, 255, 255, 255)
        local personalSkin = tonumber(accSys:GetPlayerData(target, "pSkin")) or 0
        if personalSkin > 0 then setElementModel(target, personalSkin) end
        takeAllWeapons(target)
        notify(target, "Shoma ba " .. tostring(fp) .. " FP az faction kick shodid.", "warning")
    end
end

addEvent("KickFromFaction", true)
addEventHandler("KickFromFaction", root, function(finalName, factionPunish)
    local actor = client
    if not actor or source ~= actor then return end
    local fp = tonumber(factionPunish)
    if not fp or fp < 0 or fp > 60 or fp ~= math.floor(fp) then
        notify(actor, "Faction Punish bayad adad 0 ta 60 bashad.", "error")
        return
    end
    local row, err = validateTarget(actor, finalName)
    if not row then notify(actor, err, "error") return end
    removeMember(actor, row, fp)
    notify(actor, "Player " .. tostring(finalName) .. " az faction kharej shod.", "success")
    refreshPanel(actor)
end)

addEvent("GiveFW", true)
addEventHandler("GiveFW", root, function(finalName)
    local actor = client
    if not actor or source ~= actor then return end
    local row, err = validateTarget(actor, finalName)
    if not row then notify(actor, err, "error") return end

    local warns = (tonumber(row.pFactionWarn) or 0) + 1
    if warns >= 3 then
        removeMember(actor, row, 60)
        notify(actor, tostring(finalName) .. " ba 3 FW az faction kick shod (60 FP).", "warning")
    else
        dbExec(accSys:getMySQLC(),
            "UPDATE accounts SET pFactionWarn=? WHERE pID=?", warns, row.pID)
        local target = getOnlineByAccountName(row.pName)
        if target then
            accSys:SetPlayerData(target, "pFactionWarn", warns)
            notify(target, "Shoma yek Faction Warn gereftid (" .. warns .. "/3).", "warning")
        end
        notify(actor, "Faction Warn baraye " .. tostring(finalName) .. " sabt shod.", "success")
    end
    refreshPanel(actor)
end)

addEvent("removeFw", true)
addEventHandler("removeFw", root, function(finalName)
    local actor = client
    if not actor or source ~= actor then return end
    local row, err = validateTarget(actor, finalName)
    if not row then notify(actor, err, "error") return end

    local warns = tonumber(row.pFactionWarn) or 0
    if warns <= 0 then
        notify(actor, "In player Faction Warn nadarad.", "error")
        return
    end
    warns = warns - 1
    dbExec(accSys:getMySQLC(),
        "UPDATE accounts SET pFactionWarn=? WHERE pID=?", warns, row.pID)
    local target = getOnlineByAccountName(row.pName)
    if target then
        accSys:SetPlayerData(target, "pFactionWarn", warns)
        notify(target, "Yek Faction Warn az shoma hazf shod.", "info")
    end
    notify(actor, "Yek FW az " .. tostring(finalName) .. " hazf shod.", "success")
    refreshPanel(actor)
end)


addEvent("factionPanelInvite", true)
addEventHandler("factionPanelInvite", root, function(targetArgument)
    local actor = client
    if not actor or source ~= actor or not canManage(actor) then return end
    if type(targetArgument) ~= "string" or targetArgument == "" or #targetArgument > 64 then
        notify(actor, "ID ya name player motabar nist.", "error")
        return
    end
    -- Reuse the canonical /invite checks in the faction resource.
    executeCommandHandler("invite", actor, targetArgument)
end)
