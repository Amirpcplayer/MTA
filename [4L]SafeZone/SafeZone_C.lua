safezones = {
	--{x, y, z, width, depth, height}
	{1330,-1305,13, 50, 50, 30},
	{1165,-1355,13, 50, 50, 30},
}

function createSafeZonesAroundSanAndreas ()
	for i, v in ipairs (safezones) do
		x, y, z, w, d, h = unpack(v)
		safezone = createColCuboid(x, y, z - 1, w, d, h)
		addEventHandler("onClientColShapeHit", safezone, onSafeZoneHit)
		addEventHandler("onClientColShapeLeave", safezone, onSafeZoneLeave)
	end
end
addEventHandler("onClientResourceStart", resourceRoot, createSafeZonesAroundSanAndreas)

function onSafeZoneHit (theElement)
	if theElement == localPlayer then
		local pname = getPlayerName (theElement)
		if pname == "Thunderking" then
		cancelEvent()
		else
			if pname == "HAJ-ALI" then
			cancelEvent()
			else
				toggleControl("fire", false)
				toggleControl("aim_weapon", false)
				toggleControl("next_weapon", false)
				toggleControl("previous_weapon", false)
				addEventHandler("onClientPlayerDamage", root, cancelEvent)
				exports["[4L]Notification"]:addNotification("Shoma Vared Safe Zone Shodid","info")
			end
		end
	end
end

function onSafeZoneLeave (theElement)
	if theElement == localPlayer then
		local pname = getPlayerName (theElement)
		if pname == "Thunderking" then
		cancelEvent()
		else
			if pname == "HAJ-ALI" then
			cancelEvent()
			else
				toggleControl("fire", true)
				toggleControl("aim_weapon", true)
				toggleControl("next_weapon", true)
				toggleControl("previous_weapon", true)
				exports["[4L]Notification"]:addNotification("Shoma Az Safe Zone Kharej Shodid","info")
				removeEventHandler("onClientPlayerDamage", root, cancelEvent)
			end
		end
	end
end