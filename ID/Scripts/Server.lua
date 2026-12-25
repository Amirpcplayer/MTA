local accSys = exports["[4L]Accounts"]
local miscSys = exports["[4L]Core"]

local Factions = {
	[0] = {name = "Civilian"},
	[1] = {name = "Edare Police"},
	[2] = {name = "Civilian"},
	[3] = {name = "Gard Meli"},
	[4] = {name = "Pezeshk"},
	[5] = {name = "Civilian"},
	[6] = {name = "BlackHat Hackers"},
	[7] = {name = "Khabar Negar"},
	[8] = {name = "Shahrdar"},
	[9] = {name = "Sherkat Khadamat Khodro"},
	[10] = {name = "FaMouS"},
	[11] = {name = "Azeroth"},
	[12] = {name = "Fury"},
	[13] = {name = "Avengers"},
	[14] = {name = "DarkSaints"},
	[15] = {name = "Yakuza"}
}

addCommandHandler("id",
    function(player, command, playerName)
        if not playerName or playerName == "" then
            outputChatBox("Usage: /id [player name]", player, 255, 180, 0)
            return
        end

        -- Search online players directly; do not depend on Core:findPlayer.
        local searchText = string.lower(tostring(playerName)):gsub("#%x%x%x%x%x%x", "")
        local find, matches = nil, {}

        for _, onlinePlayer in ipairs(getElementsByType("player")) do
            local cleanName = getPlayerName(onlinePlayer):gsub("#%x%x%x%x%x%x", "")
            local lowerName = string.lower(cleanName)

            if lowerName == searchText then
                find = onlinePlayer
                matches = { onlinePlayer }
                break
            elseif string.find(lowerName, searchText, 1, true) then
                table.insert(matches, onlinePlayer)
            end
        end

        if not find and #matches == 1 then
            find = matches[1]
        elseif not find and #matches > 1 then
            outputChatBox("More than one player matches. Enter a longer name.", player, 255, 180, 0)
            for _, matchedPlayer in ipairs(matches) do
                outputChatBox("- " .. getPlayerName(matchedPlayer), player, 255, 255, 255)
            end
            return
        end

        if not isElement(find) then
            outputChatBox("Player not found. Check the player's online name.", player, 255, 80, 80)
            return
        end

        local account = accSys:getPlayerAcc(find)
        if not isElement(account) then
            outputChatBox("Player account data is not available.", player, 255, 80, 80)
            return
        end

        local skinID = getElementModel(find)
        local memberID = tonumber(getElementData(account, "pMember")) or 0
        local factionInfo = Factions[memberID] or Factions[0]
        local factionRank = tonumber(getElementData(account, "pRank")) or 0
        local rank = ""
        if factionRank == 7 then
            rank = " (Leader)"
        elseif factionRank == 6 then
            rank = " (Sub Leader)"
        elseif factionRank > 0 then
            rank = " (Rank " .. factionRank .. ")"
        end

        local pLevel = getElementData(account, "pLevel")
        local pID = getElementData(account, "pID")
        local targetName = getPlayerName(find)
        local pReg = getElementData(account, "pRegistredDate")
        local pSex = tonumber(getElementData(account, "pSex"))
        if pSex == 1 then
            pSex = "Male"
        elseif pSex == 2 then
            pSex = "Female"
        else
            pSex = "Unknown"
        end

        triggerClientEvent(player, "showPlayerInfo", player, targetName, pLevel, pReg, pSex, pID, factionInfo.name .. rank, skinID)
    end
)
