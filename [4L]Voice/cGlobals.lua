SETTINGS_REFRESH = 2000 -- Interval in which team channels are refreshed, in MS.
bShowChatIcons = true

voicePlayers = {}
globalMuted = {}

--[[
local nearbyPlayers = {} 
  
addEventHandler("onPlayerVoiceStart", root, 
    function() 
        local r = 40 
        local posX, posY, posZ = getElementPosition(source) 
        local chatSphere = createColSphere(posX, posY, posZ, r) 
        nearbyPlayers = getElementsWithinColShape(chatSphere, "player") 
        destroyElement(chatSphere) 
        local empty = exports.voice:getNextEmptyChannel() 
        exports.voice:setPlayerChannel(source, empty) 
        for index, player in ipairs(nearbyPlayers) do 
            exports.voice:setPlayerChannel(player, empty) 
        end 
    end 
) 

addEventHandler("onPlayerVoiceStop", root, 
    function() 
        exports.voice:setPlayerChannel(source) 
        for index, player in ipairs(nearbyPlayers) do 
            exports.voice:setPlayerChannel(player) 
        end 
        nearbyPlayers = {} 
    end 
) 
]]

local range = 30

addEventHandler ( "onClientPlayerVoiceStart", root, 
function() 
    if (source and isElement(source) and getElementType(source) == "player") then 
		--[[if getElementData(source,"GV") then
			if isPlayerVoiceMuted ( source ) then
				cancelEvent()
			end
            voicePlayers[source] = true 
			return
		end]]
        local sX, sY, sZ = getElementPosition(localPlayer) 
        local rX, rY, rZ = getElementPosition(source) 
        local distance = getDistanceBetweenPoints3D(sX, sY, sZ, rX, rY, rZ) 
        if distance <= range then 
            voicePlayers[source] = true 
		elseif getElementData(localPlayer,"inCall") and getElementData(localPlayer,"inCall") == source then
			if isPlayerVoiceMuted ( source ) then
				cancelEvent()
				return
			end
            voicePlayers[source] = true 
		elseif getElementData(localPlayer,"InShonod") then
			if isPlayerVoiceMuted ( source ) then
				cancelEvent()
				return
			end
            voicePlayers[source] = true 
        else 
			cancelEvent()--This was the shit 
        end 
    end 
end 
) 

-- Sync Voice
setTimer(function()
	for player,_ in pairs(voicePlayers) do
		if (player and isElement(player) and getElementType(player) == "player") then 
			--[[if getElementData(player,"GV") then
				voicePlayers[player] = true 
				return
			end]]
			if getElementData(player,"loggedIn") == false or getElementData(player,"loggedIn") == nil then
				voicePlayers[player] = nil
				exports.voice:setPlayerChannel(player,empty) 
			end
			local sX, sY, sZ = getElementPosition(localPlayer) 
			local rX, rY, rZ = getElementPosition(player) 
			local distance = getDistanceBetweenPoints3D(sX, sY, sZ, rX, rY, rZ) 
			if distance <= range and player.interior == localPlayer.interior and player.dimension == localPlayer.dimension then 
			elseif not getElementData(localPlayer,"inShonod") then
			else
				voicePlayers[player] = nil
			end 
		end 
	end
end,1000,0)

addEventHandler ( "onClientPlayerVoiceStop", root,
	function()
		if getElementData(source,"loggedIn") == true then
			voicePlayers[source] = nil
		end
	end
)

addEventHandler ( "onClientPlayerQuit", root,
	function()
		if getElementData(source,"loggedIn") == true then
			voicePlayers[source] = nil
		end
	end
)
---

function checkValidPlayer ( player )
	if not isElement(player) or getElementType(player) ~= "player" then
		outputDebugString ( "is/setPlayerVoiceMuted: Bad 'player' argument", 2 )
		return false
	end
	return true
end

---

setTimer ( 
	function()
		bShowChatIcons = getElementData ( resourceRoot, "show_chat_icon", show_chat_icon )
	end,
SETTINGS_REFRESH, 0 )