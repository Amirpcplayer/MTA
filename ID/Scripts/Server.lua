local accSys = exports["[4L]Accounts"]

-- /id uses the live account fields maintained by the Accounts resource.
-- The old script queried obsolete pMember/pRank fields and used getPlayerAcc,
-- which did not match this gamemode's current pFaction/pFactionRank schema.
local factionNames = {
    [0] = "Civilian",
    [1] = "PD",
    [2] = "FBI",
    [3] = "NG",
    [4] = "Medic",
    [5] = "Civilian",
    [6] = "Training",
    [7] = "Khabar Negari",
    [9] = "Mechanic"
}

local function cleanName(name)
    return tostring(name or ""):gsub("#%x%x%x%x%x%x", "")
end

local function send(player, message, r, g, b)
    outputChatBox("#55c8ff[ID] #ffffff" .. message, player, r or 255, g or 255, b or 255, true)
end

addCommandHandler("id", function(player, _, search)
    if not search or search == "" then
        send(player, "Estefade: /id <ID ya esm player>", 255, 190, 60)
        return
    end

    local query = string.lower(cleanName(search))
    local matches, exact = {}, nil

    for _, target in ipairs(getElementsByType("player")) do
        local targetName = cleanName(getPlayerName(target))
        local visibleID = tonumber(getElementData(target, "ID"))
        local accountID = tonumber(accSys:GetPlayerData(target, "pID"))
        local isID = (visibleID and tostring(visibleID) == query)
            or (accountID and tostring(accountID) == query)
        local lowerName = string.lower(targetName)

        if isID or lowerName == query then
            exact = target
            break
        elseif lowerName:find(query, 1, true) then
            matches[#matches + 1] = target
        end
    end

    local target = exact
    if not target and #matches == 1 then
        target = matches[1]
    elseif not target and #matches > 1 then
        send(player, "Chand player ba in esm peyda shod. Lotfan esm daghigh-tar vared konid:", 255, 190, 60)
        for _, matched in ipairs(matches) do
            send(player, cleanName(getPlayerName(matched)) .. " (ID: " .. tostring(accSys:GetPlayerData(matched, "pID") or "?") .. ")")
        end
        return
    end

    if not isElement(target) then
        send(player, "Player peyda nashod. ID ya esm ra check konid.", 255, 90, 90)
        return
    end

    if getElementData(target, "loggedIn") ~= true then
        send(player, "Etelaate account-e in player dar dastres nist.", 255, 90, 90)
        return
    end

    local factionID = tonumber(accSys:GetPlayerData(target, "pFaction")) or 0
    local factionRank = tonumber(accSys:GetPlayerData(target, "pFactionRank")) or 0
    local level = accSys:GetPlayerData(target, "pLevel") or "?"
    local playerID = accSys:GetPlayerData(target, "pID") or "?"
    local registered = accSys:GetPlayerData(target, "pRegisterDate") or "?"
    local sexID = tonumber(accSys:GetPlayerData(target, "pGender"))
    local sex = sexID == 1 and "Mard" or (sexID == 2 and "Zan" or "Namaloom")
    local faction = factionNames[factionID] or "Civilian"
    local rankText = (factionID == 0 or factionID == 5) and "" or (factionRank >= 7 and " (Leader)" or (factionRank > 0 and (" (Rank " .. factionRank .. ")") or ""))

    triggerClientEvent(player, "showPlayerInfo", player,
        getPlayerName(target), level, registered, sex, playerID,
        faction .. rankText, getElementModel(target))
end)
