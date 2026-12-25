local isSpeaker = false
local accSys = exports["[4L]Accounts"]

function print ( player, message, r, g, b )
	outputChatBox ( message, player, r, g, b,true )
end

-----------------------------------------------------
--[[local speakermarker = createMarker(-20.6513671875,-56.716796875,1002.546875, 'cylinder', 1.5, 255, 255, 0, 50, thePlayer)
 
function tts (thePlyaer)
	setElementInterior(speakermarker,6)
end
addEventHandler("onResourceStart", root, tts)
-----------------------------------------------------
addEventHandler("onMarkerHit",speakermarker,
function(hitElement,matchingDimension)
	if (hitElement and getElementType(hitElement)) == "player" then
		triggerClientEvent ( hitElement, "BiadPanelSpeaker", hitElement)
	else
	    exports["[4L]Notification"]:addNotification(hitElement, "Error" , 'info')
	end
end)
-----------------------------------------------------
function BefroshSpeaker(root, thePlayer)
	if accSys:GetPlayerData(thePlayer,"pGold") >= 4999 then
	local kamkong = tonumber(accSys:GetPlayerData(source,"pGold"))
	local speakerss = tonumber(accSys:GetPlayerData(source,"pSpeaker"))
	local mohkamkari = accSys:SetPlayerData(source,"pGold", kamkong - 5000)
	if (mohkamkari) then
	accSys:SetPlayerData(source,"pSpeaker", speakerss + 1)
	exports["[4L]Notification"]:addNotification(source, "Shoma Ba Movafaghiat Speaker Kharidid!" , 'success')
	exports["[4L]Notification"]:addNotification(source, "CMD Estefade Az Speaker /speaker" , 'info')
	else
	    exports["[4L]Notification"]:addNotification(hitElement, "Shoma Gold Kafi Nadarid" , 'error')
	end
	else
	    exports["[4L]Notification"]:addNotification(hitElement, "Shoma Gold Kafi Nadarid" , 'error')
	end
end
addEvent("BefroshSpeaker",true)
addEventHandler("BefroshSpeaker", root, BefroshSpeaker)]]
-----------------------------------------------------

speakerBox = { }
--[[addCommandHandler ( "speaker", function ( thePlayer  )
	if accSys:GetPlayerData(thePlayer,"pSpeaker") >= 1 then
		if ( isElement ( speakerBox [ thePlayer] ) ) then isSpeaker = true end
		triggerClientEvent ( thePlayer, "onPlayerViewSpeakerManagment", thePlayer, isSpeaker )
	else
		outputChatBox("#ff0000[Tavajoh] Shoma Speaker Nadarid!",thePlayer,255,255,255,true)
	end
end )]]

addCommandHandler ( "speaker", function ( thePlayer  )
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 1 or accSys:GetPlayerData(thePlayer,"pSpeaker") >= 1 then
		if ( isElement ( speakerBox [ thePlayer] ) ) then isSpeaker = true end
		triggerClientEvent ( thePlayer, "onPlayerViewSpeakerManagment", thePlayer, isSpeaker )
	else
		outputChatBox("#ff0000(Error): Shoma Speaker Nadarid!",thePlayer,255,255,255,true)
	end
end )

addEvent ( "onPlayerPlaceSpeakerBox", true )
addEventHandler ( "onPlayerPlaceSpeakerBox", root, function ( url, isCar ) 
	if ( url ) then
		if ( isElement ( speakerBox [ source ] ) ) then
			local x, y, z = getElementPosition ( speakerBox [ source ] ) 
			print ( source, "#ff0000[Speaker] #ffffffHazf Shod!", 255, 0, 0 )
			destroyElement ( speakerBox [ source ] )
			removeEventHandler ( "onPlayerQuit", source, destroySpeakersOnPlayerQuit )
		end
		local x, y, z = getElementPosition ( source )
		local rx, ry, rz = getElementRotation ( source )
		local dimension,interior = getElementDimension(source),getElementInterior(source)
		speakerBox [ source ] = createObject ( 2229, x-1000.0, y+2.5, z - 10, 0, 0, rx )
		setElementDimension(speakerBox [ source ],dimension)
		setElementInterior(speakerBox [ source ],interior)
		print ( source, "#ff0000[Speaker] #ffb90aIjad Shode!", 0, 255, 0 )
		addEventHandler ( "onPlayerQuit", source, destroySpeakersOnPlayerQuit )
		triggerClientEvent ( root, "onPlayerStartSpeakerBoxSound", root, source, url, isCar,dimension )
		if ( isCar ) then
			local car = getPedOccupiedVehicle ( source )
			attachElements ( speakerBox [ source ], car, -0.7, -1.5, -0.5, 0, 90, 0 )
		end
	end
end )

addEvent ( "onPlayerDestroySpeakerBox", true )
addEventHandler ( "onPlayerDestroySpeakerBox", root, function ( )
	if ( isElement ( speakerBox [ source ] ) ) then
		destroyElement ( speakerBox [ source ] )
		triggerClientEvent ( root, "onPlayerDestroySpeakerBox", root, source )
		removeEventHandler ( "onPlayerQuit", source, destroySpeakersOnPlayerQuit )
		print ( source, "#ff0000[Speaker] #ffffffHazf Shod", 255, 0, 0 )
	else
		print ( source, "#ff0000[Speaker] #ffffffGhablan Bardashte Shode!", 255, 255, 0 )
	end
end )

addEvent ( "onPlayerChangeSpeakerBoxVolume", true ) 
addEventHandler ( "onPlayerChangeSpeakerBoxVolume", root, function ( to )
	triggerClientEvent ( root, "onPlayerChangeSpeakerBoxVolumeC", root, source, to )
end )

function destroySpeakersOnPlayerQuit ( )
	if ( isElement ( speakerBox [ source ] ) ) then
		destroyElement ( speakerBox [ source ] )
		triggerClientEvent ( root, "onPlayerDestroySpeakerBox", root, source )
	end
end