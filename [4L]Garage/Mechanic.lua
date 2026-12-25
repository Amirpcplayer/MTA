local accSys = exports["[4L]Accounts"]

local Gate1 = createObject(3095, 876,-1173.900390625,15.5, 0, 0, 0)
local MarkerGate1 = createMarker(876.4794921875,-1173.7431640625,17.055364608765, 'cylinder', 5, 0, 0, 0, 0,thePlayer)

local Gate2 = createObject(3095, 876,-1191.2001953125,24.29, 0, 0, 0)
local MarkerGate2 = createMarker(876.4794921875,-1191.2001953125,23.29, 'cylinder', 5, 0, 0, 0, 0,thePlayer)

local easing = "InOutQuad"

addEventHandler("onMarkerHit",MarkerGate1,function(thePlayer)
	if accSys:GetPlayerData(thePlayer,"pFaction") == 9 then
		moveObject(Gate1,3095,876,-1173.900390625,24.29,0,0,0,easing)
		for index,allplayers in ipairs(getElementsByType("player")) do
			triggerClientEvent('Gate1', root,allplayers)
		end
		setTimer(function()
			moveObject(Gate1,3095,876,-1173.900390625,15.5,0,0,0,easing)
		end, 6000, 1)
	end
end)

addEventHandler("onMarkerHit",MarkerGate2,function(thePlayer)
	if accSys:GetPlayerData(thePlayer,"pFaction") == 9 then
		moveObject(Gate2,3095,876,-1191.2001953125,15.5,0,0,0,easing)
		for index,allplayers in ipairs(getElementsByType("player")) do
			triggerClientEvent('Gate2', root,allplayers)
		end
		setTimer(function()
			moveObject(Gate2,3095,876,-1191.2001953125,24.29,0,0,0,easing)
		end, 6000, 1)
	end
end)
