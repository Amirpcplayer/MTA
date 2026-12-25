function shake ( )
setCameraShakeLevel(255)
setTimer( function()
setCameraShakeLevel(1)
setCameraShakeLevel(0)
triggerServerEvent("resetkon", getLocalPlayer(), getLocalPlayer() )
end, 60000, 1)
end
addEvent( "shake", true )
addEventHandler( "shake", localPlayer, shake )



--addEventHandler( "onClientResourceStart", getResourceRootElement( getThisResource()),
--function()
--local ds2sound =playSound3D("mmd.mp3",1215.6845703125 ,-3.392578125 ,1000.9293212891 , true)
--setSoundMaxDistance(ds2sound, 100)
--setElementInterior(ds2sound, 2)
--end
---)