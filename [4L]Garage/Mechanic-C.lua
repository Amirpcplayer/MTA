function Gate1(root)
	if ( root == getLocalPlayer() ) then
		playSound3D("Asansor.mp3",876,-1173.900390625,15.5, false)
	end
end
addEvent("Gate1",true)
addEventHandler("Gate1", root, Gate1)

function Gate2(root)
	if ( root == getLocalPlayer() ) then
		playSound3D("Asansor.mp3",876,-1191.2001953125,24.29, false)
	end
end
addEvent("Gate2",true)
addEventHandler("Gate2", root, Gate2)