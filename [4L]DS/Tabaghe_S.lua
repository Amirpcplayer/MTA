local accSys = exports["[4L]Accounts"]
local miscSys = exports["[4L]Core"]
local vehSys = exports["[4L]DS"]


local tbaghe1 = createPickup ( 154.23788452148,-3.4576172828674,1019.0078125 , 3, 1239, 0)
setElementInterior ( tbaghe1, 18 )
local tbaghe2 = createPickup ( 152.2890625 ,-82.815437316895 ,1025.0078125 , 3, 1239, 0)
setElementInterior ( tbaghe2, 18 )
local tbaghe3 = createPickup ( 151.13339233398,-155.80215454102,1031.0078125 , 3, 1239, 0)
setElementInterior ( tbaghe3, 18 )
local tbaghe4 = createPickup ( 165.25312805176,-219.0068359375,1037.0078125 , 3, 1239, 0)
setElementInterior ( tbaghe4, 18 )

local mTabaghe1 = createMarker ( 154.23788452148,-3.4576172828674,1019.0078125 +.8, "cylinder", 1.0, 0, 0, 0, 0 )
local mTabaghe2 = createMarker ( 152.2890625 ,-82.815437316895 ,1025.0078125 +.8, "cylinder", 1.0, 0, 0, 0, 0 )
local mTabaghe3 = createMarker ( 151.13339233398,-155.80215454102,1031.0078125 +.8, "cylinder", 1.0, 0, 0, 0, 0 )
local mTabaghe4 = createMarker ( 165.25312805176,-219.0068359375,1037.0078125 +.8, "cylinder", 1.0, 0, 0, 0, 0 )
setElementInterior ( mTabaghe1, 18 )
setElementInterior ( mTabaghe2, 18 )
setElementInterior ( mTabaghe3, 18 )
setElementInterior ( mTabaghe4, 18 )


addEventHandler("onMarkerHit",mTabaghe1,
function(hitElement,matchingDimension)
	if (hitElement and getElementType(hitElement)) == "player" then
		triggerClientEvent ( hitElement, "BiadPanelPD1", hitElement)
	else
	    exports["[4L]Notification"]:addNotification(hitElement, "Error" , 'info')
	end
end)

addEventHandler("onMarkerHit",mTabaghe2,
function(hitElement,matchingDimension)
	if (hitElement and getElementType(hitElement)) == "player" then
		triggerClientEvent ( hitElement, "BiadPanelPD1", hitElement)
	else
	    exports["[4L]Notification"]:addNotification(hitElement, "Error" , 'info')
	end
end)

addEventHandler("onMarkerHit",mTabaghe3,
function(hitElement,matchingDimension)
	if (hitElement and getElementType(hitElement)) == "player" then
		triggerClientEvent ( hitElement, "BiadPanelPD1", hitElement)
	else
	    exports["[4L]Notification"]:addNotification(hitElement, "Error" , 'info')
	end
end)

addEventHandler("onMarkerHit",mTabaghe4,
function(hitElement,matchingDimension)
	if (hitElement and getElementType(hitElement)) == "player" then
		triggerClientEvent ( hitElement, "BiadPanelPD1", hitElement)
	else
	    exports["[4L]Notification"]:addNotification(hitElement, "Error" , 'info')
	end
end)


function BoroTabaghe1(root)
	if getElementInterior(source) == 18 then
	    setElementPosition (source, 165.25312805176,-219.00648359375,1037.0078125)
		setElementInterior ( source, 18 )
	    setElementDimension ( source, 0 )
		setElementRotation( source, 0 ,0 ,267.05700683594, "default", true)
		exports["[4L]Notification"]:addNotification(source, "Be Tabaghe 4 Khosh Amadid!" , 'success')
	end
end
addEvent("BoroTabaghe1",true)
addEventHandler("BoroTabaghe1", root, BoroTabaghe1)

function BoroTabaghe2(root)
	if getElementInterior(source) == 18 then
	   setElementPosition (source, 151.13339233398,-155.80215454102,1031.0078125)
		setElementInterior ( source, 18 )
		setElementDimension ( source, 0 )
		setElementRotation( source, 0 ,0 ,267.05700683594, "default", true)
		exports["[4L]Notification"]:addNotification(source, "Be Tabaghe 3 Khosh Amadid!" , 'success')
	end
end
addEvent("BoroTabaghe2",true)
addEventHandler("BoroTabaghe2", root, BoroTabaghe2)

function BoroTabaghe3(root)
	if getElementInterior(source) == 18 then
	    setElementPosition (source, 152.2890625 ,-82.815437316895 ,1025.0078125)
		setElementInterior ( source, 18 )
		setElementDimension ( source, 0 )
		setElementRotation( source, 0 ,0 ,267.05700683594, "default", true)
		exports["[4L]Notification"]:addNotification(source, "Be Tabaghe 2 Khosh Amadid!" , 'success')
	end
end
addEvent("BoroTabaghe3",true)
addEventHandler("BoroTabaghe3", root, BoroTabaghe3)

function BoroTabaghe4(root)
	if getElementInterior(source) == 18 then
	    setElementPosition (source, 154.23788452148,-3.4576172828674,1019.00781254)
		setElementInterior ( source, 18 )
		setElementDimension ( source, 0 )
		setElementRotation( source, 0 ,0 ,267.05700683594, "default", true)
		exports["[4L]Notification"]:addNotification(source, "Be Tabaghe 1 Khosh Amadid!" , 'success')
	end
end
addEvent("BoroTabaghe4",true)
addEventHandler("BoroTabaghe4", root, BoroTabaghe4)





--[[local tbaghe2 = createPickup ( 152.2890625 ,-82.815437316895 ,1025.0078125 , 3, 1239, 0)
setElementInterior ( tbaghe2, 18 )
local tbaghe3 = createPickup ( 151.13339233398,-155.80215454102,1031.0078125 , 3, 1239, 0)
setElementInterior ( tbaghe3, 18 )
local tbaghe4 = createPickup ( 165.25312805176,-219.0068359375,1037.0078125 , 3, 1239, 0)
setElementInterior ( tbaghe4, 18 )]]