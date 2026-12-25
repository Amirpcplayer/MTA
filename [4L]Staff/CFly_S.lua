local accSys = exports["[4L]Accounts"]

function airCars(thePlayer, commandName)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 13 then
		triggerClientEvent("airCars", thePlayer)
	else
		outputChatBox("#ff0000[Error] Shoma Dastresi Be In CMD Nadarid", thePlayer, 255, 255, 255, true)
	end
end
addCommandHandler("cfly", airCars)