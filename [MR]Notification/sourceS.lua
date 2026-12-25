function addNotification(player, text, type)
	if (player and text and type) then
		triggerClientEvent(player, 'addNotification', player, text, type);
		triggerClientEvent("beep", player, player)
	end
	return
end