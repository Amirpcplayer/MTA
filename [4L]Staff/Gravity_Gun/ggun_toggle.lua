local accSys = exports["[4L]Accounts"]
local adminSys = exports["[4L]Staff"]

function toggleGGun(player)
	if accSys:GetPlayerData(player,"pAdmin") >= 7 then
		local on = not adminSys:isGravityGunEnabled(player)
		adminSys:togglePlayerGravityGun(player,on)
		outputChatBox((on and "#ff0000[ADM-System]: #ffffffGravity Gun #00ff00Faal#ffffff Shod!" or "#ff0000[ADM-System]: #ffffffGravity Gun #ff0000Qeyre Faal#ffffff Shod!"),player, 255, 255, 255, true)
	else
	outputChatBox("#ff0000Shoma Be In CMD Dastresi Nadarid", player, 255, 255, 255, true)
	--return false
	end
end
addCommandHandler("ggun",toggleGGun)