local screenW, screenH = guiGetScreenSize()
PanelReport = guiCreateStaticImage((screenW - 550) / 2, (screenH - 600) / 2, 512, 512, "Files/BG_Report.png", false)
Sabt = guiCreateStaticImage(280 ,415 , 160, 55, "Files/Sabt.png", false,PanelReport)
Close = guiCreateStaticImage(70 ,415 , 160, 55, "Files/Close.png", false,PanelReport)
guiSetVisible(PanelReport, false)

BoxReport = guiCreateEdit(0.135, 0.3, 0.725, 0.1, "", true , PanelReport) -- Box Report
guiEditSetMaxLength ( BoxReport, 128 )

addEvent("BiadPanelReport",true)
addEventHandler("BiadPanelReport",getLocalPlayer(),function(player)
	guiSetVisible(PanelReport, true)
	showCursor(true)
end )

addEventHandler("onClientMouseEnter", getRootElement(), function()
	if (source == Sabt) then
		guiSetAlpha(Sabt,0.5)
	elseif (source == Close) then
		guiSetAlpha(Close,0.5)
	end
end)
addEventHandler("onClientMouseLeave", getRootElement(), function()
	if (source == Sabt) then
		guiSetAlpha(Sabt,1)
	elseif (source == Close) then
		guiSetAlpha(Close,1)
	end
end)

addEventHandler("onClientGUIClick", getRootElement(),
function ()
	if source == Sabt then
		if guiGetText(BoxReport) == "" then
			exports["[4L]Notification"]:addNotification("Shoma Nemitavanid Report Khali Sabt Konid!","error")
		else
			local MatnReport = tostring(guiGetText(BoxReport))
			triggerServerEvent("ReportErsalKon",getLocalPlayer(),getLocalPlayer(),MatnReport)
			outputChatBox("#33FFE5Server: Darkhaste Komak'e Shoma Baraye Ma Ersal Shod.", 255, 255, 255, true)
			guiSetVisible(PanelReport, false)
			showCursor(false)
		end
    elseif source == Close then
        guiSetVisible(PanelReport, false)
        showCursor(false)
	end
end)