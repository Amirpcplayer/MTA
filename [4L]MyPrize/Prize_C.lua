sx, sy = guiGetScreenSize()
PrizePanel = guiCreateStaticImage(sx*0.34,sy*0.225,520,520,"Files/MyPrizeBG.png",false)
guiSetProperty(PrizePanel,"Visible","False")
ClosePanel = guiCreateStaticImage(sx*0.27,sy*0.04,40,40,"Files/Close.png",false,PrizePanel)
Collect = guiCreateButton(sx*0.115,sy*0.45,150,40,"Collect",false,PrizePanel)
guiSetFont(Collect,guiCreateFont("Files/IranSans.ttf", 17))
guiSetProperty(Collect, "HoverTextColour", "FF00FF00" )
guiSetProperty(Collect, "NormalTextColour", "FF00FF00")

addEventHandler("onClientMouseEnter", getRootElement(), function()
	if (source == ClosePanel) then
		guiSetAlpha(ClosePanel,0.5)
	end
end)
addEventHandler("onClientMouseLeave", getRootElement(), function()
	if (source == ClosePanel) then
		guiSetAlpha(ClosePanel,1)
	end
end)

addEventHandler("onClientGUIClick",getRootElement(),function()
	if source == ClosePanel then
		guiSetProperty(PrizePanel,"Visible","False")
	elseif source == Collect then
		triggerServerEvent("Collect", getLocalPlayer(),getLocalPlayer())
		guiSetProperty(PrizePanel,"Visible","False")
	end
end)

addEvent("BiadPanelPrize",true)
addEventHandler("BiadPanelPrize",getLocalPlayer(),function()
	guiSetProperty(PrizePanel,"Visible","True")
end)

addEvent("CheckKonPrize",true)
addEventHandler("CheckKonPrize",getLocalPlayer(),function(p,Prize)
	if Prize == 0 then
		guiSetEnabled(Collect,true)
		guiSetText(Collect,"Collect")
	elseif Prize >= 1 then
		guiSetEnabled(Collect,false)
		guiSetText(Collect,"Collected")
	end
end)