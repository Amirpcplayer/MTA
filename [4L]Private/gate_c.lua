addEvent("reloadbreakables",true)
addEventHandler("reloadbreakables",getRootElement(),function()
	for i,v in ipairs(getElementsByType("object")) do
		if getElementModel(v) == 2933 then
			setObjectBreakable(v,false)
		end
	end
end)

for i2,v2 in ipairs(getElementsByType("object")) do
	if getElementModel(v2) == 2933 then
		setObjectBreakable(v2,false)
	end
end
--[[

addEventHandler( "onClientResourceStart", getRootElement( ),
    function ()
	

		-- local dcgg2 = playSound3D("data/mahmodkarimi.mp3",2313.8000488281 ,-2002.1999511719 ,15.199999809265 , true)
		-- setSoundVolume(dcgg2,10)
		-- setSoundMaxDistance(dcgg2, 1000)
		
		local dcgg = playSound3D("https://vgmdownloads.com/soundtracks/rocket-league-official-game-soundtrack/ttzolrzn/11.%20Whiplash.mp3",168.64022827148,-3.4097657203674,1019.0078125, true)
		setSoundVolume(dcgg,0.4)
		setSoundMaxDistance(dcgg, 200)

     end
) ]]