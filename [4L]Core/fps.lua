local function updateFPS(msSinceLastFrame)
fps = (1 / msSinceLastFrame) * 1000
end
addEventHandler("onClientPreRender", root, updateFPS)

addCommandHandler("fps",
function (thePlayer, command)
	exports["[4L]Notification"]:addNotification("FPS Shoma : ("..math.ceil(fps).."/"..getFPSLimit()..")" , 'info')
end)
--| Max FPS: ("..getFPSLimit()..")