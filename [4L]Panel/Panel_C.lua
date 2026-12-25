sx, sy = guiGetScreenSize()
Status = guiCreateStaticImage(sx*0.1, sy*0.05, sx*0.8, sy*0.9, "Imgs/F1-Status.png", false)
guiSetAlpha(Status,1)

ClickNext = guiCreateStaticImage(sx*0.3575, sy*0.775, sx*0.08, sy*0.055, "Imgs/ClickNext.png", false, Status)

function playClick()
	local ClickSound = playSound("Sounds/Click.mp3",false)
	setSoundVolume(ClickSound,1.00)
end

Labels = {}
local StatsFont = guiCreateFont("Files/IranSans.ttf", 15)
Labels[1] = guiCreateLabel(0.12, 0.232, 0.26, 0.04, "Nickname:", true, Status)
Labels[2] = guiCreateLabel(0.12, 0.32, 0.27, 0.04, "Email:", true, Status)
Labels[3] = guiCreateLabel(0.12, 0.41, 0.26, 0.04, "Referral ID:", true, Status)
Labels[4] = guiCreateLabel(0.12, 0.50, 0.26, 0.04, "Level:", true, Status)
Labels[5] = guiCreateLabel(0.12, 0.59, 0.26, 0.04, "VIP Account:", true, Status)
Labels[6] = guiCreateLabel(0.12, 0.675, 0.26, 0.04, "Age:", true, Status)
Labels[7] = guiCreateLabel(0.12, 0.765, 0.26, 0.04, "Money:", true, Status)
Labels[8] = guiCreateLabel(0.6, 0.232, 0.26, 0.04, "Respects:", true, Status)
Labels[9] = guiCreateLabel(0.6, 0.32, 0.26, 0.04, "Play Time:", true, Status)
Labels[10] = guiCreateLabel(0.6, 0.41, 0.26, 0.04, "Phone Number:", true, Status)
Labels[11] = guiCreateLabel(0.6, 0.50, 0.26, 0.04, "Warns:", true, Status)
Labels[12] = guiCreateLabel(0.6, 0.59, 0.26, 0.04, "Gold:", true, Status)
Labels[13] = guiCreateLabel(0.6, 0.675, 0.26, 0.04, "Bank Money:", true, Status)
Labels[14] = guiCreateLabel(0.6, 0.765, 0.26, 0.04, "Car Slot:", true, Status)

DefText = {}
DefText[1] = "Nickname:"
DefText[2] = "Email:"
DefText[3] = "Referral ID:"
DefText[4] = "Level:"
DefText[5] = "VIP Account:"
DefText[6] = "Age:"
DefText[7] = "Money:"
DefText[8] = "Respects:"
DefText[9] = "Play Time:"
DefText[10] = "Phone Number:"
DefText[11] = "Warns:"
DefText[12] = "Gold:"
DefText[13] = "Bank Money:"
DefText[14] = "Car Slot:"

for i=1,14 do
	guiSetFont(Labels[i], StatsFont)
	guiLabelSetVerticalAlign(Labels[i], "center")
	guiLabelSetHorizontalAlign(Labels[i],"center")
	if DefText[i] == "Respects:" then 
	BuyLevel = guiCreateButton(0.82,0.235,0.075,0.03,"BuyLevel",true,Status)
	guiSetProperty(BuyLevel, "NormalTextColour", "FF00FF00")
	guiSetProperty(BuyLevel, "HoverTextColour", "FF00FF00")
	end
end

addEventHandler("onClientGUIClick",getRootElement(),function()
    if source == CarSlot then
        triggerServerEvent("CarSlot", localPlayer, localPlayer)
    elseif source == VIP7 then
        triggerServerEvent("VIP7", localPlayer, localPlayer)
    elseif source == VIP30 then
        triggerServerEvent("VIP30", localPlayer, localPlayer)
    elseif source == ColorName then
        triggerServerEvent("ColorName", localPlayer, localPlayer)
        exports["[4L]Cpicker2"]:openPicker(localPlayer, "#ffffff", "Change Color Name")
    elseif source == ClearFP then
        triggerServerEvent("ClearFP", localPlayer, localPlayer)
    elseif source == Money then
        triggerServerEvent("Money", localPlayer, localPlayer)
    elseif source == ClickNext then
        guiSetProperty(Status, "Visible", "False")
        guiSetProperty(Shop, "Visible", "True")
    elseif source == ClickNext2 then
        guiSetProperty(Shop, "Visible", "False")
        guiSetProperty(Setting, "Visible", "True")
    elseif source == ClickBack then
        guiSetProperty(Status, "Visible", "True")
        guiSetProperty(Shop, "Visible", "False")
    elseif source == ClickBack2 then
        guiSetProperty(Setting, "Visible", "False")
        guiSetProperty(Shop, "Visible", "True")
    elseif source == ClickNext3 then
        guiSetProperty(Setting, "Visible", "False")
        guiSetProperty(Skills, "Visible", "True")
    elseif source == ClickBackSkills then
        guiSetProperty(Skills, "Visible", "False")
        guiSetProperty(Setting, "Visible", "True")
    elseif source == House then
        triggerServerEvent("House", localPlayer, localPlayer)
        guiSetProperty(Setting, "Visible", "False")
        showCursor(false)
    elseif source == Faction then
        triggerServerEvent("Faction", localPlayer, localPlayer)
        guiSetProperty(Setting, "Visible", "False")
        showCursor(false)
    elseif source == Civilian then
        triggerServerEvent("Civilian", localPlayer, localPlayer)
        guiSetProperty(Setting, "Visible", "False")
        showCursor(false)
    end
end)

guiSetProperty(Status,"Visible","False")
guiSetProperty(Shop,"Visible","False")
guiSetProperty(Setting,"Visible","False")
guiSetProperty(Skills,"Visible","False")
spams = {}
bindKey("F1","down",function()
	if spams[getLocalPlayer()] then return 
		exports["[4L]Notification"]:addNotification("Lotfan Kami Sabr Konid!","error")
	end
	spams[getLocalPlayer()] = setTimer(function()
	spams[getLocalPlayer()] = nil
	end,2000,1,getLocalPlayer())
		guiSetProperty(Status,"Visible","True")
		showCursor(true)
		triggerServerEvent("requestDataFromServer",getLocalPlayer(),getLocalPlayer())
		setElementData(getLocalPlayer(),"disAll",true)
		showChat(not getElementData(getLocalPlayer(),"disAll"))
		if getElementData(getLocalPlayer(),"disAll") == false then
			setPlayerHudComponentVisible("radar", true)
		else
			setPlayerHudComponentVisible("radar", false)
		end
	else
		guiSetProperty(Status,"Visible","False")
		guiSetProperty(Shop,"Visible","False")
		guiSetProperty(Setting,"Visible","False")
		guiSetProperty(Skills,"Visible","False")
		showCursor(false)
		setElementData(getLocalPlayer(),"disAll",false)
		showChat(not getElementData(getLocalPlayer(),"disAll"))
		if getElementData(getLocalPlayer(),"disAll") == false then
			setPlayerHudComponentVisible("radar", true)
		else
			setPlayerHudComponentVisible("radar", false)
		end
	end
end)