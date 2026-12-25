local accSys = exports["[4L]Accounts"]

addEvent("[Stats]buyLevel", true)
addEventHandler("[Stats]buyLevel", root, function(player)
    executeCommandHandler("buylevel", player)
end)

local function convertNumber(number)
    local formatted = tostring(number or 0)
    while true do
        local changed
        formatted, changed = string.gsub(formatted, "^(-?%d+)(%d%d%d)", "%1,%2")
        if changed == 0 then break end
    end
    return formatted
end

local allowedGuns = {
    [24] = true, [25] = true, [26] = true, [29] = true,
    [30] = true, [31] = true, [32] = true, [33] = true
}

addEvent("requestDataFromServer", true)
addEventHandler("requestDataFromServer", root, function()
    local player = client
    if not isElement(player) then return end

    local stats = {}
    local function getData(key)
        local value = accSys:GetPlayerData(player, key)
        return value == nil and 0 or value
    end

    stats[1] = getData("pName")
    stats[2] = "$" .. convertNumber(getData("pMoney"))
    stats[3] = "$" .. convertNumber(getData("pBank"))
    stats[4] = getData("pID")
    stats[5] = getData("pLevel")
    stats[6] = getData("pGold")
    local membership = tonumber(getData("pEpic")) or 0
    stats[7] = membership > 0 and (membership .. " Days") or "No"
    stats[8] = getData("pRespect")
    stats[9] = getData("pNumber")
    stats[10] = tostring(getData("pWarns")) .. "/3"
    stats[11] = getData("pCarSlot")

    triggerClientEvent(player, "SendDataToClientForStats", player, player, {[player] = stats})
    triggerClientEvent(player, "F1SetSpawn", player, tonumber(getData("pSpawn")) or 0)

    for weaponID in pairs(allowedGuns) do
        triggerClientEvent(player, "LoadSkillGuns", player, player, getData("pSkill" .. weaponID), weaponID)
    end
end)

