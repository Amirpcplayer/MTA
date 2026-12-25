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
	if source == BuyLevel then
		triggerServerEvent("[Stats]buyLevel",getLocalPlayer(),getLocalPlayer())
	end
end)

stat = {}

addEvent("SendDataToClientForStats",true)
addEventHandler("SendDataToClientForStats",getLocalPlayer(),function(thePlayer,Stats)
	for i=1,14 do
		guiSetText(Labels[i],DefText[i])
		stat[Labels[i]] = true
	end
	
	for i2=1,14 do
		if Labels[i2] then
			if Stats[thePlayer][i2] then
				guiSetText(Labels[i2],guiGetText(Labels[i2]).." "..Stats[thePlayer][i2])
			end
		end
	end
end)

addEventHandler("onClientMouseEnter",getRootElement(),function()
	if stat[source] then
		guiLabelSetColor(source,math.random(1,255),math.random(1,255),math.random(1,255))
		playClick()
	end
end)

addEventHandler("onClientMouseLeave",getRootElement(),function()
	if stat[source] then
		guiLabelSetColor(source,math.random(255,255),math.random(255,255),math.random(255,255))
	end
end)


addEventHandler("onClientMouseEnter", getRootElement(), function()
	if (source == ClickNext) then
		guiSetAlpha(ClickNext,0.5)
		playClick()
	elseif (source == BuyLevel) then
		playClick()
	end
end)
addEventHandler("onClientMouseLeave", getRootElement(), function()
	if (source == ClickNext) then
		guiSetAlpha(ClickNext,1)
	end
end)

Shop = guiCreateStaticImage(sx*0.1, sy*0.05, sx*0.8, sy*0.9, "Imgs/F1-Shop.png", false)

ClickNext2 = guiCreateStaticImage(sx*0.4, sy*0.775, sx*0.08, sy*0.055, "Imgs/ClickNext.png", false, Shop)

ClickBack = guiCreateStaticImage(sx*0.3, sy*0.775, sx*0.08, sy*0.055, "Imgs/ClickBack.png", false, Shop)

addEventHandler("onClientMouseEnter", getRootElement(), function()
	if (source == ClickNext2) then
		guiSetAlpha(ClickNext2,0.5)
		playClick()
	elseif (source == ClickBack) then
		guiSetAlpha(ClickBack,0.5)
		playClick()
	end
end)
addEventHandler("onClientMouseLeave", getRootElement(), function()
	if (source == ClickNext2) then
		guiSetAlpha(ClickNext2,1)
	elseif (source == ClickBack) then
		guiSetAlpha(ClickBack,1)
	end
end)

CarSlot = guiCreateStaticImage(sx*0.08, sy*0.225, sx*0.15, sy*0.225, "Imgs/CarSlot.png", false, Shop)
ChangeName = guiCreateStaticImage(sx*0.24, sy*0.225, sx*0.15, sy*0.225, "Imgs/ChangeName.png", false, Shop)
VIP7 = guiCreateStaticImage(sx*0.40, sy*0.225, sx*0.15, sy*0.225, "Imgs/VIP-7.png", false, Shop)
VIP30 = guiCreateStaticImage(sx*0.56, sy*0.225, sx*0.15, sy*0.225, "Imgs/VIP-30.png", false, Shop)

ColorName = guiCreateStaticImage(sx*0.16, sy*0.465, sx*0.15, sy*0.225, "Imgs/ColorName.png", false, Shop)
ClearFP = guiCreateStaticImage(sx*0.32, sy*0.465, sx*0.15, sy*0.225, "Imgs/ClearFP.png", false, Shop)
Money = guiCreateStaticImage(sx*0.48, sy*0.465, sx*0.15, sy*0.225, "Imgs/Money.png", false, Shop)

addEventHandler("onClientMouseEnter", getRootElement(), function()
	if (source == CarSlot) then
		guiSetAlpha(CarSlot,0.5)
		playClick()
	elseif (source == ChangeName) then
		guiSetAlpha(ChangeName,0.5)
		playClick()
	elseif (source == VIP7) then
		guiSetAlpha(VIP7,0.5)
		playClick()
	elseif (source == VIP30) then
		guiSetAlpha(VIP30,0.5)
		playClick()
	elseif (source == ColorName) then
		guiSetAlpha(ColorName,0.5)
		playClick()
	elseif (source == ClearFP) then
		guiSetAlpha(ClearFP,0.5)
		playClick()
	elseif (source == Money) then
		guiSetAlpha(Money,0.5)
		playClick()
	end
end)
addEventHandler("onClientMouseLeave", getRootElement(), function()
	if (source == CarSlot) then
		guiSetAlpha(CarSlot,1)
	elseif (source == ChangeName) then
		guiSetAlpha(ChangeName,1)
	elseif (source == VIP7) then
		guiSetAlpha(VIP7,1)
	elseif (source == VIP30) then
		guiSetAlpha(VIP30,1)
	elseif (source == ColorName) then
		guiSetAlpha(ColorName,1)
	elseif (source == ClearFP) then
		guiSetAlpha(ClearFP,1)
	elseif (source == Money) then
		guiSetAlpha(Money,1)
	end
end)

-- Change Name 
screenW,screenH = guiGetScreenSize()
ChangeNameBG = guiCreateStaticImage((screenW - 500) / 2, (screenH - 500) / 2, 500, 350, "Imgs/CName.png", false)
ChangeNameEdit = guiCreateEdit((500 - 450) / 2, (500 - 30) / 2, 263, 38, "", false, ChangeNameBG)
ChangeNameButton = guiCreateButton(15, 285, 140, 45, "Change-Name", false, ChangeNameBG)
guiSetAlpha(ChangeNameButton,0.0)
CheckNameButton = guiCreateButton(160, 285, 140, 45, "Check-Name", false, ChangeNameBG)
guiSetAlpha(CheckNameButton,0.0)
ChangeNameClose = guiCreateButton(465, 317, 25, 25, "Close", false, ChangeNameBG)
guiSetAlpha(ChangeNameClose,0.0)
guiSetProperty(ChangeNameBG, "Visible", "false")	
local supportedCharacters = {
	["q"] = true, ["w"] = true, ["x"] = true, ["4"] = true, ["T"] = true, ["Z"] = true, ["V"] = true,
	["e"] = true, ["r"] = true, ["c"] = true, ["5"] = true, ["U"] = true, ["I"] = true, ["B"] = true,
	["t"] = true, ["z"] = true, ["v"] = true, ["6"] = true, ["O"] = true, ["P"] = true, ["N"] = true,
	["u"] = true, ["i"] = true, ["b"] = true, ["7"] = true, ["A"] = true, ["S"] = true, ["M"] = true,
	["o"] = true, ["p"] = true, ["n"] = true, ["8"] = true, ["D"] = true, ["F"] = true, ["#"] = true,
	["a"] = true, ["s"] = true, ["m"] = true, ["9"] = true, ["G"] = true, ["H"] = true, ["@"] = true,
	["d"] = true, ["f"] = true, ["0"] = true, ["-"] = true, ["J"] = true, ["K"] = true, ["."] = true,
	["g"] = true, ["h"] = true, ["1"] = true, ["_"] = true, ["L"] = true, ["Y"] = true,
	["j"] = true, ["k"] = true, ["2"] = true, ["Q"] = true, ["W"] = true, ["X"] = true,
	["l"] = true, ["y"] = true, ["3"] = true, ["E"] = true, ["R"] = true, ["C"] = true,
}
-- End GUI 
addEventHandler("onClientGUIClick",root,function()
    if source == ChangeNameClose then
        guiSetProperty( ChangeNameBG, "Visible", "False" )
		showCursor(false)
	elseif source == ChangeName then 
        guiSetProperty( Shop, "Visible", "False" )
        guiSetProperty( ChangeNameBG, "Visible", "True" )
    elseif source == ChangeNameButton then
        local NewName = guiGetText(ChangeNameEdit)
        if NewName then
            if #tostring( NewName ) > 2 then
                for i=1 , tonumber(string.len(NewName)) do
                    local NowCharacter = string.sub( NewName, i, i )
                    if not supportedCharacters[NowCharacter] then
                        exports["[4L]Notification"]:addNotification( "* Faghat Character Haye (( A - Z , 1 - 9 , # , @ , . , - , _  )) Mojaz Hastan! *" , 'error')
                        return
                    end
                end
                triggerServerEvent("RequestChangeName", localPlayer, NewName )
            else
                exports["[4L]Notification"]:addNotification( "* Esme Jadid Bayad Hadaghal 3 Character Bashad! *" , 'error')
            end
        else
            exports["[4L]Notification"]:addNotification( "* Name Jadid Sahih Nist! *" , 'error')
        end
    elseif source == CheckNameButton then 
        local NewName = guiGetText(ChangeNameEdit)
		if NewName then
			if #tostring( NewName ) > 2 then
				for i=1 , tonumber(string.len(NewName)) do
					local NowCharacter = string.sub( NewName, i, i )
					if not supportedCharacters[NowCharacter] then
						exports["[4L]Notification"]:addNotification( "* Faghat Character Haye (( A - Z , 1 - 9 , # , @ , . , - , _  )) Mojaz Hastan! *" , 'error')
						return
					end
				end
				triggerServerEvent("RequestCheckName", localPlayer, NewName )
			else
				exports["[4L]Notification"]:addNotification( "* Esme Jadid Bayad Hadaghal 3 Character Bashad! *" , 'error')
			end
		else
			exports["[4L]Notification"]:addNotification( "* Name Jadid Sahih Nist! *" , 'error')
        end
    end
end)

addEventHandler("onColorPickerOK2", root,
function(element, hex)
triggerServerEvent("setColorName", getLocalPlayer(), getLocalPlayer(), hex)
end)

Setting = guiCreateStaticImage(sx*0.1, sy*0.05, sx*0.8, sy*0.9, "Imgs/F1-Settings.png", false)

Civilian = guiCreateStaticImage(sx*0.16, sy*0.3, sx*0.15, sy*0.225, "Imgs/Civilian.png", false, Setting)
Faction = guiCreateStaticImage(sx*0.32, sy*0.3, sx*0.15, sy*0.225, "Imgs/Faction.png", false, Setting)
House = guiCreateStaticImage(sx*0.48, sy*0.3, sx*0.15, sy*0.225, "Imgs/House.png", false, Setting)

ClickNext3 = guiCreateStaticImage(sx*0.4, sy*0.775, sx*0.08, sy*0.055, "Imgs/ClickNext.png", false, Setting)

ClickBack2 = guiCreateStaticImage(sx*0.3, sy*0.775, sx*0.08, sy*0.055, "Imgs/ClickBack.png", false, Setting)

addEventHandler("onClientMouseEnter", getRootElement(), function()
	if (source == Civilian) then
		guiSetAlpha(Civilian,0.5)
		playClick()
	elseif (source == Faction) then
		guiSetAlpha(Faction,0.5)
		playClick()
	elseif (source == House) then
		guiSetAlpha(House,0.5)
		playClick()
	elseif (source == ClickNext3) then
		guiSetAlpha(ClickNext3,0.5)
		playClick()
	elseif (source == ClickBack2) then
		guiSetAlpha(ClickBack2,0.5)
		playClick()
	end
end)
addEventHandler("onClientMouseLeave", getRootElement(), function()
	if (source == Civilian) then
		guiSetAlpha(Civilian,1)
	elseif (source == Faction) then
		guiSetAlpha(Faction,1)
	elseif (source == House) then
		guiSetAlpha(House,1)
	elseif (source == ClickNext3) then
		guiSetAlpha(ClickNext3,1)
	elseif (source == ClickBack2) then
		guiSetAlpha(ClickBack2,1)
	end
end)

---------------------------------------------------------------------- VIPShop ---------------------------------------------------------------------

VIPShop = guiCreateStaticImage(sx*0.1, sy*0.05, sx*0.8, sy*0.9, "Imgs/F1-VIPShop.png", false)

ClickNextMaket = guiCreateStaticImage(sx*0.4, sy*0.775, sx*0.08, sy*0.055, "Imgs/ClickNext.png", false, VIPShop)

ClickBackMaket = guiCreateStaticImage(sx*0.3, sy*0.775, sx*0.08, sy*0.055, "Imgs/ClickBack.png", false, VIPShop)


addEventHandler("onClientMouseEnter", getRootElement(), function()
	if (source == ClickNextMaket) then
		guiSetAlpha(ClickNextMaket,0.5)
		playClick()
	elseif (source == ClickBackMaket) then
		guiSetAlpha(ClickBackMaket,0.5)
		playClick()
	end
end)
addEventHandler("onClientMouseLeave", getRootElement(), function()
	if (source == ClickNextMaket) then
		guiSetAlpha(ClickNextMaket,1)
	elseif (source == ClickBackMaket) then
		guiSetAlpha(ClickBackMaket,1)
	end
end)

Katana = guiCreateStaticImage(sx*0.16, sy*0.225, sx*0.15, sy*0.225, "Imgs/Katana.png", false, VIPShop)
Sniper = guiCreateStaticImage(sx*0.32, sy*0.225, sx*0.15, sy*0.225, "Imgs/Sniper.png", false, VIPShop)
Minigun = guiCreateStaticImage(sx*0.48, sy*0.225, sx*0.15, sy*0.225, "Imgs/Minigun.png", false, VIPShop)

MoneyMaket = guiCreateStaticImage(sx*0.16, sy*0.465, sx*0.15, sy*0.225, "Imgs/MoneyMaket.png", false, VIPShop)
SpeakerMonth = guiCreateStaticImage(sx*0.32, sy*0.465, sx*0.15, sy*0.225, "Imgs/SpeakerMonth.png", false, VIPShop)
SpeakerYear = guiCreateStaticImage(sx*0.48, sy*0.465, sx*0.15, sy*0.225, "Imgs/SpeakerYear.png", false, VIPShop)


addEventHandler("onClientMouseEnter", getRootElement(), function()
	if (source == Katana) then
		guiSetAlpha(Katana,0.5)
		playClick()
	elseif (source == Sniper) then
		guiSetAlpha(Sniper,0.5)
		playClick()
	elseif (source == Minigun) then
		guiSetAlpha(Minigun,0.5)
		playClick()
	elseif (source == MoneyMaket) then
		guiSetAlpha(MoneyMaket,0.5)
		playClick()
	elseif (source == SpeakerMonth) then
		guiSetAlpha(SpeakerMonth,0.5)
		playClick()
	elseif (source == SpeakerYear) then
		guiSetAlpha(SpeakerYear,0.5)
		playClick()
	end
end)
addEventHandler("onClientMouseLeave", getRootElement(), function()
	if (source == Katana) then
		guiSetAlpha(Katana,1)
	elseif (source == Sniper) then
		guiSetAlpha(Sniper,1)
	elseif (source == Minigun) then
		guiSetAlpha(Minigun,1)
	elseif (source == MoneyMaket) then
		guiSetAlpha(MoneyMaket,1)
	elseif (source == SpeakerMonth) then
		guiSetAlpha(SpeakerMonth,1)
	elseif (source == SpeakerYear) then
		guiSetAlpha(SpeakerYear,1)
	end
end)

---------------------------------------------------------------------- VIPShop ----------------------------------------------------------------------
---------------------------------------------------------------------- Skills ----------------------------------------------------------------------

Skills = guiCreateStaticImage(sx*0.1, sy*0.05, sx*0.8, sy*0.9, "Imgs/F1-Skills.png", false)

ClickBackSkills = guiCreateStaticImage(sx*0.3575, sy*0.775, sx*0.08, sy*0.055, "Imgs/ClickBack.png", false, Skills)

SkillsGun = {}
LabelSkillsGun = {}

SkillsGun[24] = guiCreateStaticImage(sx*0.04, sy*0.225, sx*0.175, sy*0.225, "Weapons/Skills-24.png", false, Skills)
SkillsGun[25] = guiCreateStaticImage(sx*0.22, sy*0.225, sx*0.175, sy*0.225, "Weapons/Skills-25.png", false, Skills)
SkillsGun[26] = guiCreateStaticImage(sx*0.40, sy*0.225, sx*0.175, sy*0.225, "Weapons/Skills-26.png", false, Skills)
SkillsGun[28] = guiCreateStaticImage(sx*0.58, sy*0.225, sx*0.175, sy*0.225, "Weapons/Skills-28.png", false, Skills)

SkillsGun[29] = guiCreateStaticImage(sx*0.04, sy*0.465, sx*0.175, sy*0.225, "Weapons/Skills-29.png", false, Skills)
SkillsGun[30] = guiCreateStaticImage(sx*0.22, sy*0.465, sx*0.175, sy*0.225, "Weapons/Skills-30.png", false, Skills)
SkillsGun[31] = guiCreateStaticImage(sx*0.40, sy*0.465, sx*0.175, sy*0.225, "Weapons/Skills-31.png", false, Skills)
SkillsGun[33] = guiCreateStaticImage(sx*0.58, sy*0.465, sx*0.175, sy*0.225, "Weapons/Skills-33.png", false, Skills)

LabelSkillsGun[24] = guiCreateLabel(0.325, 0.635, 0.35, 0.2, "", true,SkillsGun[24])
LabelSkillsGun[25] = guiCreateLabel(0.325, 0.635, 0.35, 0.2, "", true,SkillsGun[25])
LabelSkillsGun[26] = guiCreateLabel(0.325, 0.635, 0.35, 0.2, "", true,SkillsGun[26])
LabelSkillsGun[28] = guiCreateLabel(0.325, 0.635, 0.35, 0.2, "", true,SkillsGun[28])

LabelSkillsGun[29] = guiCreateLabel(0.325, 0.635, 0.35, 0.2, "", true,SkillsGun[29])
LabelSkillsGun[30] = guiCreateLabel(0.325, 0.635, 0.35, 0.2, "", true,SkillsGun[30])
LabelSkillsGun[31] = guiCreateLabel(0.325, 0.635, 0.35, 0.2, "", true,SkillsGun[31])
LabelSkillsGun[33] = guiCreateLabel(0.325, 0.635, 0.35, 0.2, "", true,SkillsGun[33])

for i=24,26 do
	guiSetFont(LabelSkillsGun[i],guiCreateFont("Files/IranSans.ttf",13))
	guiLabelSetVerticalAlign(LabelSkillsGun[i], "center")
	guiLabelSetHorizontalAlign(LabelSkillsGun[i],"center")
end
for i=28,31 do
	guiSetFont(LabelSkillsGun[i],guiCreateFont("Files/IranSans.ttf",13))
	guiLabelSetVerticalAlign(LabelSkillsGun[i], "center")
	guiLabelSetHorizontalAlign(LabelSkillsGun[i],"center")
end
guiSetFont(LabelSkillsGun[33],guiCreateFont("Files/IranSans.ttf",13))
guiLabelSetVerticalAlign(LabelSkillsGun[33], "center")
guiLabelSetHorizontalAlign(LabelSkillsGun[33],"center")

addEvent("LoadSkillGuns",true)
addEventHandler("LoadSkillGuns",getLocalPlayer(),function(p,s,x)
	if x == 32 then
		guiSetText(LabelSkillsGun[28],""..s.."/1000")
	else
		guiSetText(LabelSkillsGun[x],""..s.."/1000")
	end
end)

addEventHandler("onClientMouseEnter", getRootElement(), function()
	if (source == ClickBackSkills) then
		guiSetAlpha(ClickBackSkills,0.5)
		playClick()
	end
end)
addEventHandler("onClientMouseLeave", getRootElement(), function()
	if (source == ClickBackSkills) then
		guiSetAlpha(ClickBackSkills,1)
	end
end)

---------------------------------------------------------------------- Skills ----------------------------------------------------------------------

addEventHandler("onClientGUIClick",getRootElement(),function()
	if source == CarSlot then
		triggerServerEvent("CarSlot", getLocalPlayer(),getLocalPlayer())
	elseif source == VIP7 then
		triggerServerEvent("VIP7", getLocalPlayer(),getLocalPlayer())
	elseif source == VIP30 then
		triggerServerEvent("VIP30", getLocalPlayer(),getLocalPlayer())
	elseif source == ColorName then
		triggerServerEvent("ColorName", getLocalPlayer(),getLocalPlayer())
		exports["[4L]Cpicker2"]:openPicker(getLocalPlayer(), "#ffffff", "Change Color Name")
	elseif source == ClearFP then
		triggerServerEvent("ClearFP", getLocalPlayer(),getLocalPlayer())
	elseif source == Money then
		triggerServerEvent("Money", getLocalPlayer(),getLocalPlayer())
	elseif source == ClickNext then
		guiSetProperty(Status,"Visible","False")
		guiSetProperty(Shop,"Visible","True")
	elseif source == ClickNext2 then
		guiSetProperty(Shop,"Visible","False")
		guiSetProperty(Setting,"Visible","True")
	elseif source == ClickBack then
		guiSetProperty(Status,"Visible","True")
		guiSetProperty(Shop,"Visible","False")
	elseif source == ClickBack2 then
		guiSetProperty(Setting,"Visible","False")
		guiSetProperty(Shop,"Visible","True")
	elseif source == ClickNext3 then
		guiSetProperty(VIPShop,"Visible","True")
		guiSetProperty(Setting,"Visible","False")
	elseif source == ClickBackMaket then
		guiSetProperty(Setting,"Visible","True")
		guiSetProperty(VIPShop,"Visible","False")
	elseif source == ClickNextMaket then
		guiSetProperty(Skills,"Visible","True")
		guiSetProperty(VIPShop,"Visible","False")
	elseif source == ClickBackSkills then
		guiSetProperty(VIPShop,"Visible","True")
		guiSetProperty(Skills,"Visible","False")
	elseif source == House then
		triggerServerEvent("House", getLocalPlayer(),getLocalPlayer())
		guiSetProperty(VIPShop,"Visible","False")
		showCursor(false)
	elseif source == Faction then
		triggerServerEvent("Faction", getLocalPlayer(),getLocalPlayer())
		guiSetProperty(VIPShop,"Visible","False")
		showCursor(false)
	elseif source == Civilian then
		triggerServerEvent("Civilian", getLocalPlayer(),getLocalPlayer())
		guiSetProperty(VIPShop,"Visible","False")
		showCursor(false)
	--------------------------- Shop Maket ----------------------------
	elseif source == Katana then
		triggerServerEvent("Katana", getLocalPlayer(),getLocalPlayer())
		guiSetProperty(VIPShop,"Visible","False")
		showCursor(false)
	elseif source == Sniper then
		triggerServerEvent("Sniper", getLocalPlayer(),getLocalPlayer())
		guiSetProperty(VIPShop,"Visible","False")
		showCursor(false)
	elseif source == Minigun then
		triggerServerEvent("Minigun", getLocalPlayer(),getLocalPlayer())
		guiSetProperty(VIPShop,"Visible","False")
		showCursor(false)
	elseif source == MoneyMaket then
		triggerServerEvent("MoneyMaket", getLocalPlayer(),getLocalPlayer())
		guiSetProperty(VIPShop,"Visible","False")
		showCursor(false)
	elseif source == SpeakerMonth then
		triggerServerEvent("SpeakerMonth", getLocalPlayer(),getLocalPlayer())
		guiSetProperty(VIPShop,"Visible","False")
		showCursor(false)
	elseif source == SpeakerYear then
		triggerServerEvent("SpeakerYear", getLocalPlayer(),getLocalPlayer())
		guiSetProperty(VIPShop,"Visible","False")
		showCursor(false)
	--------------------------- Shop Maket ----------------------------
	end
end)

guiSetProperty(Status,"Visible","False")
guiSetProperty(Shop,"Visible","False")
guiSetProperty(Setting,"Visible","False")
guiSetProperty(VIPShop,"Visible","False")
guiSetProperty(Skills,"Visible","False")
spams = {}
bindKey("F1","down",function()
	if spams[getLocalPlayer()] then return 
		exports["[4L]Notification"]:addNotification("Lotfan Kami Sabr Konid!","error")
	end
	spams[getLocalPlayer()] = setTimer(function()
	spams[getLocalPlayer()] = nil
	end,2000,1,getLocalPlayer())
	if guiGetProperty(Status,"Visible") == "False" and guiGetProperty(Shop,"Visible") == "False" and guiGetProperty(Setting,"Visible") == "False" and guiGetProperty(VIPShop,"Visible") == "False" and guiGetProperty(Skills,"Visible") == "False" then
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
		guiSetProperty(VIPShop,"Visible","False")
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