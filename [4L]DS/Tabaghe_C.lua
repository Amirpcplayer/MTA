local screenW, screenH = guiGetScreenSize()
panelpd1 = guiCreateStaticImage((screenW - 550) / 2, (screenH - 600) / 2, 512, 512, "gui/PanelT.png", false)
tabaghe1 = guiCreateButton(151, 165, 210, 54, "", false, panelpd1)
guiSetProperty(tabaghe1, "HoverTextColour", "FFFE0000" )
tabaghe2 = guiCreateButton(151, 229, 210, 54, "", false, panelpd1)
guiSetProperty(tabaghe2, "HoverTextColour", "FFFE0000" )
tabaghe3 = guiCreateButton(151, 291, 210, 54, "", false, panelpd1)
guiSetProperty(tabaghe3, "HoverTextColour", "FFFE0000" )
tabaghe4 = guiCreateButton(151, 353, 210, 54, "", false, panelpd1)
guiSetProperty(tabaghe4, "HoverTextColour", "FFFE0000" )
closebut = guiCreateButton(446, 24, 40, 40, "", false, panelpd1)
guiSetProperty(tabaghe3, "HoverTextColour", "FFFE0000" )

guiSetVisible(panelpd1, false)

guiSetAlpha(tabaghe1, 0.25)
guiSetAlpha(tabaghe2, 0.25)
guiSetAlpha(tabaghe3, 0.25)
guiSetAlpha(tabaghe4, 0.25)
guiSetAlpha(closebut, 0.25)
-- Vaghti Raft Too Maker Panel Biad
addEvent("BiadPanelPD1",true)
addEventHandler("BiadPanelPD1",getLocalPlayer(),function(player)

guiSetVisible(panelpd1, true)
showCursor(true)
  

end )

-- Click Kard Chikar Kone
addEventHandler("onClientGUIClick", getRootElement(),
function ()
	if source == tabaghe4 then
		triggerServerEvent("BoroTabaghe4", getLocalPlayer(),getLocalPlayer())
		guiSetVisible(panelpd1, false)
        showCursor(false)
	elseif source == tabaghe2 then
	    triggerServerEvent("BoroTabaghe2", getLocalPlayer(),getLocalPlayer())
		guiSetVisible(panelpd1, false)
        showCursor(false)
	elseif source == tabaghe3 then
	    triggerServerEvent("BoroTabaghe3", getLocalPlayer(),getLocalPlayer())
		guiSetVisible(panelpd1, false)
        showCursor(false)
	elseif source == tabaghe1 then
	    outputChatBox("#ff0000Coming Soon...",255,255,255,true)
		guiSetVisible(panelpd1, false)
        showCursor(false)
    elseif source == closebut then
        guiSetVisible(panelpd1, false)
        showCursor(false)
	end
end
)