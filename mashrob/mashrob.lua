local mashrobmarker1 = createMarker(-1260.5,2302.65,68.61 , "cylinder", 1.2,0,246,255,25)
setElementInterior ( mashrobmarker1, 1 )
local mashrobmarker2 = createMarker(-1260.5,2303.85,68.61 , "cylinder", 1.2,0,246,255,25)
setElementInterior ( mashrobmarker2, 1 )
local mashrobmarker3 = createMarker(-1260.5,2305.05,68.61 , "cylinder", 1.2,0,246,255,25)
setElementInterior ( mashrobmarker3, 1 )
local mashrobmarker4 = createMarker(2260.5,2301.45,68.61 , "cylinder", 1.2,0,246,255,25)
setElementInterior ( mashrobmarker4, 1 )
local mashrobmarker5 = createMarker( 499.4443359375,-18.47265625,1000.6796875  , "cylinder", 1.0,0,246,255,0)
setElementInterior ( mashrobmarker5, 17 )
local mashrobmarker6 = createMarker( 1139.510703125,-6.2255859375,999.671875  , "cylinder", 1.1,0,246,255,25)
setElementInterior ( mashrobmarker6, 12 )
local mashrobmarker7 = createMarker( 1139.517578125,-3.9716796875,999.671875 , "cylinder", 1.1,0,246,255,25)
setElementInterior ( mashrobmarker7, 12 )

function mashrobrobindkon( hitElement, matchingDimension )
exports["[4L]Notification"]:addNotification(hitElement, "Mashti Baraye Kharid Aragh Sagi ( B ) Ro Bezan!" , 'info')
bindKey( hitElement, "B", "down", mashrobrobekhar )
end
addEventHandler( "onMarkerHit", mashrobmarker1, mashrobrobindkon )
addEventHandler( "onMarkerHit", mashrobmarker2, mashrobrobindkon )
addEventHandler( "onMarkerHit", mashrobmarker3, mashrobrobindkon )
addEventHandler( "onMarkerHit", mashrobmarker4, mashrobrobindkon )
addEventHandler( "onMarkerHit", mashrobmarker5, mashrobrobindkon )
addEventHandler( "onMarkerHit", mashrobmarker6, mashrobrobindkon )
addEventHandler( "onMarkerHit", mashrobmarker7, mashrobrobindkon )

function mashrobrobekhar( thePlayer )
	if tonumber(getPlayerMoney(thePlayer)) > 49 then
	--unbindKey( thePlayer, "Z", "down", mashrobrobekhar )
	takePlayerMoney ( thePlayer, 5000 )
	local bottle = createObject(1512, 0,0,0)
	setElementInterior ( bottle, getElementInterior(thePlayer) )
	setElementDimension(bottle, getElementDimension ( thePlayer ))
	local bone = exports["[4L]Attach"]
	bone:attachElementToBone(bottle,thePlayer,11,-0.14,0.01,0.1,0,90,0)
	setPedAnimation( thePlayer, "vending", "vend_drink_p", -1, true, false )
	setTimer( function()
	setPedAnimation ( thePlayer )
	destroyElement (bottle)
	triggerClientEvent ( thePlayer, "shake", thePlayer )
	setPedWalkingStyle(thePlayer,126) 
	toggleControl ( thePlayer, "sprint", false )
	toggleControl ( thePlayer, "jump", false )
	setControlState ( thePlayer, "walk", true )
	end, 7000, 1)
	else
	exports["[4L]Notification"]:addNotification(thePlayer, "Shoma Poole Kafi Nadarid!" , 'error')
	unbindKey( thePlayer, "B", "down", mashrobrobekhar )
	end
end
--addCommandHandler( "NxNxPizzaNxNx", pizzarobekhar )

function mashrobrounbindkon( leaveElement, matchingDimension )
unbindKey( leaveElement, "B", "down", mashrobrobekhar )
end
addEventHandler( "onMarkerLeave", mashrobmarker1, mashrobrounbindkon )
addEventHandler( "onMarkerLeave", mashrobmarker2, mashrobrounbindkon )
addEventHandler( "onMarkerLeave", mashrobmarker3, mashrobrounbindkon )
addEventHandler( "onMarkerLeave", mashrobmarker4, mashrobrounbindkon )
addEventHandler( "onMarkerLeave", mashrobmarker5, mashrobrounbindkon )
addEventHandler( "onMarkerLeave", mashrobmarker6, mashrobrounbindkon )
addEventHandler( "onMarkerLeave", mashrobmarker7, mashrobrounbindkon )

function resetkon(root)
	setPedWalkingStyle(root,0) 
	setControlState ( root, "walk", false )
	toggleControl ( root, "sprint", true )
	toggleControl ( root, "jump", true )
end
addEvent("resetkon",true)
addEventHandler("resetkon", root, resetkon)

function getPointFromDistanceRotation(x, y, dist, angle)
    local a = math.rad(angle + 90)
    local dx = math.cos(a) * dist
    local dy = math.sin(a) * dist
    return x+dx, y+dy
end

addCommandHandler("ball",
function ( thePlayer, command )
	 if getElementData(thePlayer,"ball") and getElementData(thePlayer,"ball") ~=true or not getElementData(thePlayer,"ball") then
		local x,y,z = getElementPosition(thePlayer)
		local Dim = getElementDimension(thePlayer)
		local Int = getElementInterior(thePlayer)
		local rx, ry, rz = getElementRotation(thePlayer)
		local xv, yv = getPointFromDistanceRotation(x, y, 1.0, rz)
		local rx = math.random(0, 360)
		local ry = math.random(0, 360)
		local rz = math.random(0, 360)
		local Ball = createObject(1598, xv, yv, z-0.5, rx, ry, rz)
		setElementDimension(Ball,Dim)
		setElementInterior(Ball,Int)
		setElementData(Ball,"BallOwner",getPlayerName(thePlayer))
		setElementData(thePlayer,"ball",true)
	 else
		outputChatBox("#ff0000Shoma Az Ghabl 1 Toop Sakhteid Baraye Delete Kardan Az /dball Estefade Konid!", thePlayer, 255, 255, 255, true)
	 end
end)

addCommandHandler("dball",
function ( thePlayer, command )
	 if getElementData(thePlayer,"ball") and getElementData(thePlayer,"ball") ==true then
		for _,Object in ipairs (getElementsByType("object")) do
			if Object then
				if getElementModel(Object) == 1598 then
					if getElementData(Object,"BallOwner") and getElementData(Object,"BallOwner") == getPlayerName(thePlayer) then
						destroyElement(Object)
						outputChatBox("#00ff00Shoma Ba Movafaghiat Toop Khod Ra Destroy Kardid!", thePlayer, 255, 255, 255, true)
					end
				end
			end
		end
		setElementData(thePlayer,"ball",nil)
	 else
		outputChatBox("#ff0000Shoma Ke Toop Nazashtin Zamin!", thePlayer, 255, 255, 255, true)
		
	 end
end)
 
  
  skinshop = createPed( 203, -1258.2822265625,2303.806640625,69.614059448242)
setElementRotation ( skinshop, 0 ,0 ,90 )
setElementInterior ( skinshop, 1 )
setElementData(skinshop,"PedGM",true)
setElementFrozen(skinshop, true)

function skinshopnpc()
	setTimer ( function()
		setPedAnimation(skinshop,"dealer","dealer_idle",1,true,false)
		
	end, 1000, 0 )
end
skinshopnpc()



