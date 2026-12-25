PaintballBG = guiCreateStaticImage(0.20, 0.16, 0.60, 0.69, "assets/PaintballBG.png", true)

PalmMap = guiCreateStaticImage(0.04, 0.16, 0.34, 0.46, "assets/BlackPalm.png", true, PaintballBG)
FarmMap = guiCreateStaticImage(0.61, 0.16, 0.34, 0.46, "assets/BlackFarm.png", true, PaintballBG)
CreateBtn = guiCreateStaticImage(0.03, 0.84, 0.15, 0.10, "assets/GreenCreate.png", true, PaintballBG)
CloseBtn = guiCreateStaticImage(0.19, 0.84, 0.15, 0.10, "assets/GreenClose.png", true, PaintballBG)
GunCombo = guiCreateComboBox(0.61, 0.65, 0.11, 0.28, "", true, PaintballBG)
guiComboBoxAddItem(GunCombo, "M4")
guiComboBoxAddItem(GunCombo, "Deagle")
guiComboBoxAddItem(GunCombo, "Sniper")
guiComboBoxAddItem(GunCombo, "UZI")

TimeCombo = guiCreateComboBox(0.79, 0.65, 0.11, 0.28, "", true, PaintballBG)
guiComboBoxAddItem(TimeCombo, "20 Min")
guiComboBoxAddItem(TimeCombo, "15 Min")
guiComboBoxAddItem(TimeCombo, "10 Min")
guiComboBoxAddItem(TimeCombo, "5 Min")
guiComboBoxAddItem(TimeCombo, "2 Min")


guiSetProperty(PaintballBG,"Visible","False")

notfSys = exports["[4L]Notification"]

addEvent("paintball:showPaintballPanel",true)
addEventHandler("paintball:showPaintballPanel",getLocalPlayer(),function(thePlayer)
	if thePlayer == getLocalPlayer() then
		guiSetProperty(PaintballBG,"Visible","True")
		showCursor(true)
	end
end)


addEvent("closePaintballpage",true)
addEventHandler("closePaintballpage",getLocalPlayer(),function(thePlayer)
	if thePlayer == getLocalPlayer() then
		guiSetProperty(PaintballBG,"Visible","False")
		showCursor(false)
	end
end)

function playClick()
	local ClickSound = playSound("assets/Click.mp3",false)
	setSoundVolume(ClickSound,1.00)
end

addEventHandler("onClientMouseEnter", getRootElement(), function()
	if (source == CreateBtn) then
		guiStaticImageLoadImage(source, "assets/RedCreate.png")
	elseif (source == CloseBtn) then
		guiStaticImageLoadImage(source, "assets/RedClose.png")
	end
end)

addEventHandler("onClientMouseLeave", getRootElement(), function()
	if (source == CreateBtn) then
		guiStaticImageLoadImage(source, "assets/GreenCreate.png")
	elseif (source == CloseBtn) then
		guiStaticImageLoadImage(source, "assets/GreenClose.png")
	end
end)

selectedMap = 0

addEventHandler("onClientGUIClick",getRootElement(),function()
	if source == CloseBtn then
		guiSetProperty(PaintballBG,"Visible","False")
		showCursor(false)
		playClick()
	elseif source == CreateBtn then
		playClick()
		if selectedMap >= 1 then
			local selectedTime = guiComboBoxGetSelected(TimeCombo)
			local selectedGun = guiComboBoxGetSelected(GunCombo)
			if selectedGun >= 0 then
				if selectedTime >= 0 then
					triggerServerEvent("createPaintballMatch",getLocalPlayer(),getLocalPlayer(),selectedMap,selectedGun,selectedTime)
				else
					exports["[4L]Notification"]:addNotification("Lotfan Time ro Entekhab Konid!","error")
				end
			else
				exports["[4L]Notification"]:addNotification("Lotfan Gun ro Entekhab Konid!","error")
			end
		else
			exports["[4L]Notification"]:addNotification("Lotfan Map ro Entekhab Konid!","error")
		end
	elseif source == FarmMap then
		playClick()
		if selectedMap == 1 then
			guiStaticImageLoadImage(source, "assets/BlackFarm.png")
			guiStaticImageLoadImage(PalmMap, "assets/BlackPalm.png")
			selectedMap = 0
		else
			guiStaticImageLoadImage(PalmMap, "assets/BlackPalm.png")
			guiStaticImageLoadImage(source, "assets/Farm.png")
			selectedMap = 1
			exports["[4L]Notification"]:addNotification("Map Entekhab Shod: Keshti","info")
		end
	elseif source == PalmMap then
		playClick()
		if selectedMap == 2 then
			guiStaticImageLoadImage(source, "assets/BlackPalm.png")
			guiStaticImageLoadImage(FarmMap, "assets/BlackFarm.png")
			selectedMap = 0
		else
			guiStaticImageLoadImage(FarmMap, "assets/BlackFarm.png")
			guiStaticImageLoadImage(source, "assets/Palm.png")
			selectedMap = 2
			exports["[4L]Notification"]:addNotification("Map Entekhab Shod: Stadium","info")
		end
	end
end)

-- 0.33, 0.17, 0.34, 0.66
PaintballScoreBG = guiCreateStaticImage(0.33, 0.17, 0.34, 0.66, "assets/BG_Box.png", true)

PaintballScores = guiCreateLabel(0.10, 0.28, 0.81, 0.63, "", true, PaintballScoreBG)
local font0_Font = guiCreateFont("assets/Font.ttf", 16)
guiSetFont(PaintballScores, font0_Font)
guiLabelSetHorizontalAlign(PaintballScores, "center", false)
guiLabelSetVerticalAlign(PaintballScores, "center")
myScore = guiCreateLabel(0.10, 0.13, 0.81, 0.13, "", true, PaintballScoreBG)
guiSetFont(myScore, font0_Font)
guiLabelSetColor(myScore, 210, 0, 4)
guiLabelSetHorizontalAlign(myScore, "center", false)
guiLabelSetVerticalAlign(myScore, "center")

guiSetProperty(PaintballScoreBG,"Visible","False")

addEvent("showScorePage",true)
addEvent("closeScorePage",true)


addEventHandler("showScorePage",getLocalPlayer(),function(thePlayer,ScoreString,ms)
	guiSetProperty(PaintballScoreBG,"Visible","True")
	guiSetText(myScore,"Your Score: "..ms.."")
	guiSetText(PaintballScores,ScoreString)
	
end)

addEventHandler("closeScorePage",getLocalPlayer(),function(thePlayer,ScoreString)
	guiSetProperty(PaintballScoreBG,"Visible","False")
end)