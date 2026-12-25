addEvent("airCars", true)
addEventHandler("airCars", getLocalPlayer(),
function ()
		local thePlayer = getLocalPlayer()
        if not flyEnabled then
            setWorldSpecialPropertyEnabled ( "aircars", true )
            flyEnabled = true
			outputChatBox("#00ff00[Fly-CARS] #ffffffHalat Parvaz Mashin Shoma #00ff00Faal #ffffffShod!", 231, 217, 176, true)
        else
            setWorldSpecialPropertyEnabled ( "aircars", false )
            flyEnabled = false
			outputChatBox("#00ff00[Fly-CARS] #ffffffHalat Parvaz Mashin Shoma #ff0000Gheir Faal #ffffffShod!", 231, 217, 176, true)
        end
    end
)