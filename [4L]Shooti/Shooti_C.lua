local screenW, screenH = guiGetScreenSize()
PanelShooti = guiCreateStaticImage((screenW - 550) / 2, (screenH - 600) / 2, 512, 612, "File/Panel.png", false)
Shooti = guiCreateButton(155, 368, 207, 54, "", false, PanelShooti)
guiSetProperty(Shooti, "HoverTextColour", "FFFE0000" )
closebut = guiCreateButton(155, 465, 207, 54, "", false, PanelShooti)
guiSetProperty(closebut, "HoverTextColour", "FFFE0000" )

guiSetVisible(PanelShooti, false)

guiSetAlpha(Shooti, 0)
guiSetAlpha(closebut, 0)
-- Vaghti Raft Too Maker Panel Biad
addEvent("BiadPanelShooti",true)
addEventHandler("BiadPanelShooti",getLocalPlayer(),function(player)

guiSetVisible(PanelShooti, true)
showCursor(true)
  

end )

-- Click Kard Chikar Kone
addEventHandler("onClientGUIClick", getRootElement(),
function ()
	if source == Shooti then
		triggerServerEvent("BoroShooti", getLocalPlayer(),getLocalPlayer())	
		guiSetVisible(PanelShooti, false)
        showCursor(false)
    elseif source == closebut then
        guiSetVisible(PanelShooti, false)
        showCursor(false)
	end
end
)
