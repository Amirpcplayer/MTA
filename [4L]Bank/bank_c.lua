---------- Code By Thunderking ----------
---------- Thunderking Always Is Here ----------
------------------------------------------------------

sx, sy = guiGetScreenSize()

local BankBG = {}
local NameBank = {}
local SayHi = {}


BankBG[1] = guiCreateStaticImage(sx*0.2, sy*0.19, sx*0.6, sy*0.62, "Files/BankBG.png", false) -- BankBG
NameBank[1] = guiCreateLabel(0.345, 0.05, 1, 0.17, "4LifeMTA Bank", true, BankBG[1])
guiSetProperty(BankBG[1],"Visible","False")
SayHi[1] = guiCreateLabel(0.075, 0.1, 1, 0.17, "Salam", true, BankBG[1])

Variz = guiCreateStaticImage(sx*0.14, sy*0.19, sx*0.15, sy*0.09, "Files/Variz.png", false,BankBG[1]) -- Variz
Bardasht = guiCreateStaticImage(sx*0.325, sy*0.19, sx*0.15, sy*0.09, "Files/Bardasht.png", false,BankBG[1]) -- Bardasht
Mojoodi = guiCreateStaticImage(sx*0.14, sy*0.31, sx*0.15, sy*0.09, "Files/Mojoodi.png", false,BankBG[1]) -- Mojoodi
Enteghal = guiCreateStaticImage(sx*0.325, sy*0.31, sx*0.15, sy*0.09, "Files/Enteghal.png", false,BankBG[1]) -- Enteghal
Bazgasht = guiCreateStaticImage(sx*0.225, sy*0.43, sx*0.15, sy*0.09, "Files/Bazgasht.png", false,BankBG[1]) -- Bazgasht

 -------- Variz Page --------
BankBG[2] = guiCreateStaticImage(sx*0.2, sy*0.19, sx*0.6, sy*0.62, "Files/BankBG.png", false) -- BankBG
NameBank[2] = guiCreateLabel(0.345, 0.05, 1, 0.17, "4LifeMTA Bank", true, BankBG[2])
guiSetProperty(BankBG[2],"Visible","False")
SayHi[2] = guiCreateLabel(0.075, 0.1, 1, 0.17, "Salam", true, BankBG[2])

VarizV = guiCreateStaticImage(sx*0.14, sy*0.4, sx*0.15, sy*0.09, "Files/Variz.png", false,BankBG[2])
BazgashtV = guiCreateStaticImage(sx*0.325, sy*0.4, sx*0.15, sy*0.09, "Files/Bazgasht.png", false,BankBG[2])
VarizEditV = guiCreateEdit(0.26, 0.375, 0.5, 0.125, "Meghdar", true , BankBG[2])
guiSetFont(VarizEditV, guiCreateFont("IranSans.ttf", 25))
-------------------------------

-------- Bardasht Page --------
BankBG[3] = guiCreateStaticImage(sx*0.2, sy*0.19, sx*0.6, sy*0.62, "Files/BankBG.png", false) -- BankBG
NameBank[3] = guiCreateLabel(0.345, 0.05, 1, 0.17, "4LifeMTA Bank", true, BankBG[3])
guiSetProperty(BankBG[3],"Visible","False")
SayHi[3] = guiCreateLabel(0.075, 0.1, 1, 0.17, "Salam", true, BankBG[3])

BardashtB = guiCreateStaticImage(sx*0.14, sy*0.4, sx*0.15, sy*0.09, "Files/Bardasht.png", false,BankBG[3])
BazgashtB = guiCreateStaticImage(sx*0.325, sy*0.4, sx*0.15, sy*0.09, "Files/Bazgasht.png", false,BankBG[3])
BardashtEditB = guiCreateEdit(0.26, 0.375, 0.5, 0.125, "Meghdar", true , BankBG[3])
guiSetFont(BardashtEditB, guiCreateFont("IranSans.ttf", 25))
-------------------------------

-------- Mojoodi Page --------
BankBG[4] = guiCreateStaticImage(sx*0.2, sy*0.19, sx*0.6, sy*0.62, "Files/BankBG.png", false) -- BankBG
NameBank[4] = guiCreateLabel(0.345, 0.05, 1, 0.17, "4LifeMTA Bank", true, BankBG[4])
guiSetProperty(BankBG[4],"Visible","False")
SayHi[4] = guiCreateLabel(0.075, 0.1, 1, 0.17, "Salam", true, BankBG[4])

BazgashtM = guiCreateStaticImage(sx*0.225, sy*0.4, sx*0.15, sy*0.09, "Files/Bazgasht.png", false,BankBG[4])
MojoodiM = guiCreateLabel(0.0, 0.4, 1, 0.17, "Mojoodi :", true, BankBG[4])
guiLabelSetHorizontalAlign(MojoodiM,"center")
guiSetFont(MojoodiM, guiCreateFont("IranSans.ttf", 25))

addEvent("MojoodiBede",true)
addEventHandler("MojoodiBede",getRootElement(),function(p,Mojoodi)
	guiSetText(MojoodiM,"Mojoodi : $"..Mojoodi.."")
end)
-------------------------------

-------- Enteghal Page --------
BankBG[5] = guiCreateStaticImage(sx*0.2, sy*0.19, sx*0.6, sy*0.62, "Files/BankBG.png", false) -- BankBG
NameBank[5] = guiCreateLabel(0.345, 0.05, 1, 0.17, "4LifeMTA Bank", true, BankBG[5])
guiSetProperty(BankBG[5],"Visible","False")
SayHi[5] = guiCreateLabel(0.075, 0.1, 1, 0.17, "Salam", true, BankBG[5])

EnteghalE = guiCreateStaticImage(sx*0.14, sy*0.4, sx*0.15, sy*0.09, "Files/Enteghal.png", false,BankBG[5])
BazgashtE = guiCreateStaticImage(sx*0.325, sy*0.4, sx*0.15, sy*0.09, "Files/Bazgasht.png", false,BankBG[5])
EsmEditE = guiCreateEdit(0.26, 0.475, 0.5, 0.1, "Name", true , BankBG[5])
MeghdarEditE = guiCreateEdit(0.26, 0.35, 0.5, 0.1, "Meghdar", true , BankBG[5])
guiSetFont(EsmEditE, guiCreateFont("IranSans.ttf", 25))
guiSetFont(MeghdarEditE, guiCreateFont("IranSans.ttf", 25))

-------------------------------

addEventHandler("onClientMouseEnter", getRootElement(), function()
	if (source == Variz) then
		guiSetAlpha(Variz,0.75)
	elseif (source == Bardasht) then
		guiSetAlpha(Bardasht,0.75)
	elseif (source == Mojoodi) then
		guiSetAlpha(Mojoodi,0.75)
	elseif (source == Enteghal) then
		guiSetAlpha(Enteghal,0.75)
	elseif (source == Bazgasht) then
		guiSetAlpha(Bazgasht,0.75)
	elseif (source == VarizV) then
		guiSetAlpha(VarizV,0.75)
	elseif (source == BazgashtV) then
		guiSetAlpha(BazgashtV,0.75)
	elseif (source == BardashtB) then
		guiSetAlpha(BardashtB,0.75)
	elseif (source == BazgashtB) then
		guiSetAlpha(BazgashtB,0.75)
	elseif (source == BazgashtM) then
		guiSetAlpha(BazgashtM,0.75)
	elseif (source == EnteghalE) then
		guiSetAlpha(EnteghalE,0.75)
	elseif (source == BazgashtE) then
		guiSetAlpha(BazgashtE,0.75)
	end
end)
addEventHandler("onClientMouseLeave", getRootElement(), function()
	if (source == Variz) then
		guiSetAlpha(Variz,1)
	elseif (source == Bardasht) then
		guiSetAlpha(Bardasht,1)
	elseif (source == Mojoodi) then
		guiSetAlpha(Mojoodi,1)
	elseif (source == Enteghal) then
		guiSetAlpha(Enteghal,1)
	elseif (source == Bazgasht) then
		guiSetAlpha(Bazgasht,1)
	elseif (source == VarizV) then
		guiSetAlpha(VarizV,1)
	elseif (source == BazgashtV) then
		guiSetAlpha(BazgashtV,1)
	elseif (source == BardashtB) then
		guiSetAlpha(BardashtB,1)
	elseif (source == BazgashtB) then
		guiSetAlpha(BazgashtB,1)
	elseif (source == BazgashtM) then
		guiSetAlpha(BazgashtM,1)
	elseif (source == EnteghalE) then
		guiSetAlpha(EnteghalE,1)
	elseif (source == BazgashtE) then
		guiSetAlpha(BazgashtE,1)
	end
end)

addEventHandler("onClientGUIClick", getRootElement(),function()
	if (source == Bazgasht) then
		guiSetProperty(BankBG[1],"Visible","False")
		showCursor(false)
	elseif (source == Variz) then
		guiSetProperty(BankBG[1],"Visible","False")
		guiSetProperty(BankBG[2],"Visible","True")
	elseif (source == VarizV) then
		if guiGetText(VarizEditV) == "" then
			exports["[4L]Notification"]:addNotification("Lotfan Mablagh Ra Vared Konid!","error")
		else
			Mablagh = tonumber(guiGetText(VarizEditV))
			triggerServerEvent("VarizKon",getLocalPlayer(),getLocalPlayer(),Mablagh)
			guiSetProperty(BankBG[2],"Visible","False")
			guiSetProperty(BankBG[1],"Visible","True")
		end
	elseif (source == BazgashtV) then
		guiSetProperty(BankBG[2],"Visible","False")
		guiSetProperty(BankBG[1],"Visible","True")
	elseif (source == Bardasht) then
		guiSetProperty(BankBG[1],"Visible","False")
		guiSetProperty(BankBG[3],"Visible","True")
	elseif (source == BardashtB) then
		if guiGetText(BardashtEditB) == "" then
			exports["[4L]Notification"]:addNotification("Lotfan Mablagh Ra Vared Konid!","error")
		else
			Mablagh = tonumber(guiGetText(BardashtEditB))
			triggerServerEvent("BardashtKon",getLocalPlayer(),getLocalPlayer(),Mablagh)
			guiSetProperty(BankBG[3],"Visible","False")
			guiSetProperty(BankBG[1],"Visible","True")
		end
	elseif (source == BazgashtB) then
		guiSetProperty(BankBG[3],"Visible","False")
		guiSetProperty(BankBG[1],"Visible","True")
	elseif (source == Mojoodi) then
		guiSetProperty(BankBG[1],"Visible","False")
		guiSetProperty(BankBG[4],"Visible","True")
	elseif (source == BazgashtM) then
		guiSetProperty(BankBG[4],"Visible","False")
		guiSetProperty(BankBG[1],"Visible","True")
	elseif (source == Enteghal) then
		guiSetProperty(BankBG[1],"Visible","False")
		guiSetProperty(BankBG[5],"Visible","True")
	elseif (source == EnteghalE) then
		if guiGetText(MeghdarEditE) == "" then
			exports["[4L]Notification"]:addNotification("Lotfan Mablagh Ra Vared Konid!","error")
		elseif guiGetText(EsmEditE) == "" then
			exports["[4L]Notification"]:addNotification("Lotfan Esm Ra Vared Konid!","error")
		else
			Mablagh = tonumber(guiGetText(MeghdarEditE))
			Name = tostring(guiGetText(EsmEditE))
			triggerServerEvent("EnteghalBede",getLocalPlayer(),getLocalPlayer(),Mablagh,Name)
			guiSetProperty(BankBG[5],"Visible","False")
			guiSetProperty(BankBG[1],"Visible","True")
		end
	elseif (source == BazgashtE) then
		guiSetProperty(BankBG[5],"Visible","False")
		guiSetProperty(BankBG[1],"Visible","True")
	end
end)

addEvent("PanelBank",true)
addEventHandler("PanelBank",getLocalPlayer(),function(p)
	guiSetProperty(BankBG[1],"Visible","True")
	showCursor(true)
	for i = 1,#SayHi do
		guiSetText(SayHi[i],"Salam, "..getPlayerName(p))
		guiSetFont(SayHi[i], guiCreateFont("IranSans.ttf", 15))
	end
	for i = 1,#NameBank do
		guiSetFont(NameBank[i], guiCreateFont("IranSans.ttf", 35))
	end
end)

------------------------------------------------------
---------- Code By Thunderking ----------
---------- Thunderking Always Is Here ----------