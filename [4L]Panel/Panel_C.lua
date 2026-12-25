sx, sy = guiGetScreenSize()
Status = guiCreateStaticImage(sx*0.1, sy*0.05, sx*0.8, sy*0.9, "Imgs/bg.png", false)
guiSetAlpha(Status,1)

ClickNext = guiCreateStaticImage(sx*0.41, sy*0.725+35, sx*0.08, sy*0.055, "Imgs/ClickNext.png", false, Status)

function playClick()
	local ClickSound = playSound("Sounds/Click.mp3",false)
	setSoundVolume(ClickSound,1.00)
end

Labels = {}
-- Player avatar uses the same numbered skin artwork as the /id resource.
local StatsAvatar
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
StatsAvatar = guiCreateStaticImage(0.445, 0.19, 0.105, 0.19, ":ID/Files/Avatars/0.png", true, Status)
StatsAvatarFrame = guiCreateStaticImage(0.445, 0.19, 0.105, 0.19, "Imgs/avatar_overlay.png", true, Status)
guiSetAlpha(StatsAvatar, 1)
guiSetAlpha(StatsAvatarFrame, 1)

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
    if isElement(StatsAvatar) then
        local skinID = tonumber(getElementModel(localPlayer)) or 0
        local skinPath = ":ID/Files/Avatars/" .. tostring(skinID) .. ".png"
        if not fileExists(skinPath) then skinPath = ":ID/Files/Avatars/0.png" end
        guiStaticImageLoadImage(StatsAvatar, skinPath)
    end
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

-- Shared page header for the refreshed F1 theme.
local function addF1Header(page, activePage, pageTitle)
    local title = guiCreateLabel(0.04, 0.045, 0.92, 0.055, pageTitle, true, page)
    guiSetFont(title, "default-bold-small")
    guiLabelSetColor(title, 245, 247, 255)
    guiLabelSetHorizontalAlign(title, "center", false)
    local tabs = {"STATS", "SHOP", "VIP SHOP", "SETTINGS", "SKILLS"}
    for index, tabName in ipairs(tabs) do
        local x = 0.205 + (index - 1) * 0.12
        local tab = guiCreateLabel(x, 0.115, 0.115, 0.035, tabName, true, page)
        guiSetFont(tab, "default-bold-small")
        guiLabelSetHorizontalAlign(tab, "center", true)
        guiLabelSetVerticalAlign(tab, "center")
        if index == activePage then
            guiLabelSetColor(tab, 80, 190, 255)
        else
            guiLabelSetColor(tab, 125, 132, 150)
        end
    end
end

addF1Header(Status, 1, "PLAYER OVERVIEW")

-- Main SHOP page and VIP SHOP are separate pages.
ShopMain = guiCreateStaticImage(sx*0.1, sy*0.05, sx*0.8, sy*0.9, "Imgs/bg.png", false)
addF1Header(ShopMain, 2, "PREMIUM STORE")
-- Main SHOP items restored (Car Slot, Change Name, VIP, Color Name, Clear FP, Money).
CarSlot = guiCreateStaticImage(sx*0.08, sy*0.225, sx*0.15, sy*0.225, "Imgs/VehicleSlot.png", false, ShopMain)
ChangeName = guiCreateStaticImage(sx*0.24, sy*0.225, sx*0.15, sy*0.225, "Imgs/ChangeName.png", false, ShopMain)
VIP7 = guiCreateStaticImage(sx*0.40, sy*0.225, sx*0.15, sy*0.225, "Imgs/VIP-7.png", false, ShopMain)
VIP30 = guiCreateStaticImage(sx*0.56, sy*0.225, sx*0.15, sy*0.225, "Imgs/VIP-30.png", false, ShopMain)
ColorName = guiCreateStaticImage(sx*0.16, sy*0.465, sx*0.15, sy*0.225, "Imgs/ColorrName.png", false, ShopMain)
ClearFP = guiCreateStaticImage(sx*0.32, sy*0.465, sx*0.15, sy*0.225, "Imgs/Clear30FP.png", false, ShopMain)
Money = guiCreateStaticImage(sx*0.48, sy*0.465, sx*0.15, sy*0.225, "Imgs/Money.png", false, ShopMain)

addEventHandler("onClientMouseEnter", root, function()
    if source == CarSlot or source == ChangeName or source == VIP7 or source == VIP30
        or source == ColorName or source == ClearFP or source == Money then
        guiSetAlpha(source, 0.5)
        playClick()
    end
end)
addEventHandler("onClientMouseLeave", root, function()
    if source == CarSlot or source == ChangeName or source == VIP7 or source == VIP30
        or source == ColorName or source == ClearFP or source == Money then
        guiSetAlpha(source, 1)
    end
end)

ShopMainNext = guiCreateStaticImage(sx*0.41, sy*0.725+35, sx*0.08, sy*0.055, "Imgs/ClickNext.png", false, ShopMain)
ShopMainBack = guiCreateStaticImage(sx*0.31, sy*0.725+35, sx*0.08, sy*0.055, "Imgs/ClickBack.png", false, ShopMain)

Shop = guiCreateStaticImage(sx*0.1, sy*0.05, sx*0.8, sy*0.9, "Imgs/bg.png", false)
addF1Header(Shop, 3, "VIP STORE")

ClickNext2 = guiCreateStaticImage(sx*0.41, sy*0.725+35, sx*0.08, sy*0.055, "Imgs/ClickNext.png", false, Shop)

ClickBack = guiCreateStaticImage(sx*0.31, sy*0.725+35, sx*0.08, sy*0.055, "Imgs/ClickBack.png", false, Shop)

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

addEventHandler("onClientMouseEnter", getRootElement(), function()
    if source == ShopMainNext or source == ShopMainBack then
        guiSetAlpha(source, 0.5)
        playClick()
    end
end)
addEventHandler("onClientMouseLeave", getRootElement(), function()
    if source == ShopMainNext or source == ShopMainBack then
        guiSetAlpha(source, 1)
    end
end)

-- VIP Shop: only Speaker packages are available for purchase.
SpeakerMonth = guiCreateStaticImage(sx*0.21, sy*0.23, sx*0.19, sy*0.28, "Imgs/Speaker_1Month.png", false, Shop)
SpeakerYear = guiCreateStaticImage(sx*0.41, sy*0.23, sx*0.19, sy*0.28, "Imgs/Speaker_Lifetime.png", false, Shop)

addEventHandler("onClientMouseEnter", getRootElement(), function()
    if source == SpeakerMonth or source == SpeakerYear then
        guiSetAlpha(source, 0.55)
        playClick()
    end
end)
addEventHandler("onClientMouseLeave", getRootElement(), function()
    if source == SpeakerMonth or source == SpeakerYear then guiSetAlpha(source, 1) end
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
        guiSetProperty( ShopMain, "Visible", "False" )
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

Setting = guiCreateStaticImage(sx*0.1, sy*0.05, sx*0.8, sy*0.9, "Imgs/bg.png", false)
addF1Header(Setting, 4, "SPAWN SETTINGS")

Civilian = guiCreateStaticImage(sx*0.16, sy*0.3, sx*0.15, sy*0.225, "Imgs/spawn_Civilian.png", false, Setting)
Faction = guiCreateStaticImage(sx*0.32, sy*0.3, sx*0.15, sy*0.225, "Imgs/spawn_FactionFamily.png", false, Setting)
House = guiCreateStaticImage(sx*0.48, sy*0.3, sx*0.15, sy*0.225, "Imgs/spawn_House.png", false, Setting)

-- The check PNG is a transparent overlay; matching each card's bounds keeps
-- its checkmark pinned to the card's upper-right corner.
SpawnActiveCivilian = guiCreateStaticImage(sx*0.16, sy*0.3, sx*0.15, sy*0.225, "Imgs/spawnactive.png", false, Setting)
SpawnActiveFaction = guiCreateStaticImage(sx*0.32, sy*0.3, sx*0.15, sy*0.225, "Imgs/spawnactive.png", false, Setting)
SpawnActiveHouse = guiCreateStaticImage(sx*0.48, sy*0.3, sx*0.15, sy*0.225, "Imgs/spawnactive.png", false, Setting)
guiSetProperty(SpawnActiveCivilian, "Visible", "False")
guiSetProperty(SpawnActiveFaction, "Visible", "False")
guiSetProperty(SpawnActiveHouse, "Visible", "False")

local function setActiveSpawn(spawnID)
    guiSetProperty(SpawnActiveCivilian, "Visible", tostring(tonumber(spawnID) or -1) == "0" and "True" or "False")
    guiSetProperty(SpawnActiveFaction, "Visible", tostring(tonumber(spawnID) or -1) == "1" and "True" or "False")
    guiSetProperty(SpawnActiveHouse, "Visible", tostring(tonumber(spawnID) or -1) == "2" and "True" or "False")
end

addEvent("F1SetSpawn", true)
addEventHandler("F1SetSpawn", root, setActiveSpawn)

ClickNext3 = guiCreateStaticImage(sx*0.41, sy*0.725+35, sx*0.08, sy*0.055, "Imgs/ClickNext.png", false, Setting)

ClickBack2 = guiCreateStaticImage(sx*0.31, sy*0.725+35, sx*0.08, sy*0.055, "Imgs/ClickBack.png", false, Setting)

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

-- Legacy VIP maket shop removed; use the dedicated MaketShop resource.

---------------------------------------------------------------------- Skills ----------------------------------------------------------------------

Skills = guiCreateStaticImage(sx*0.1, sy*0.05, sx*0.8, sy*0.9, "Imgs/bg.png", false)
addF1Header(Skills, 5, "WEAPON SKILLS")

ClickBackSkills = guiCreateStaticImage(sx*0.31, sy*0.725+35, sx*0.08, sy*0.055, "Imgs/ClickBack.png", false, Skills)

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
    elseif source == SpeakerMonth then
        triggerServerEvent("SpeakerMonth", localPlayer, localPlayer)
    elseif source == SpeakerYear then
        triggerServerEvent("SpeakerYear", localPlayer, localPlayer)
    elseif source == ClickNext then
        guiSetProperty(Status, "Visible", "False")
        guiSetProperty(ShopMain, "Visible", "True")
    elseif source == ShopMainNext then
        guiSetProperty(ShopMain, "Visible", "False")
        guiSetProperty(Setting, "Visible", "True")
    elseif source == ShopMainBack then
        guiSetProperty(ShopMain, "Visible", "False")
        guiSetProperty(Status, "Visible", "True")
    elseif source == ClickNext2 then
        guiSetProperty(Shop, "Visible", "False")
        guiSetProperty(Skills, "Visible", "True")
    elseif source == ClickBack then
        guiSetProperty(Shop, "Visible", "False")
        guiSetProperty(Setting, "Visible", "True")
    elseif source == ClickBack2 then
        guiSetProperty(Setting, "Visible", "False")
        guiSetProperty(ShopMain, "Visible", "True")
    elseif source == ClickNext3 then
        guiSetProperty(Setting, "Visible", "False")
        guiSetProperty(Shop, "Visible", "True")
    elseif source == ClickBackSkills then
        guiSetProperty(Skills, "Visible", "False")
        guiSetProperty(Shop, "Visible", "True")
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
guiSetProperty(ShopMain,"Visible","False")
guiSetProperty(Shop,"Visible","False")
guiSetProperty(Setting,"Visible","False")
guiSetProperty(Skills,"Visible","False")
local f1Open = false
local f1SpamTimer

local function closeF1()
    f1Open = false
    guiSetProperty(Status, "Visible", "False")
    guiSetProperty(ShopMain, "Visible", "False")
    guiSetProperty(Shop, "Visible", "False")
    guiSetProperty(Setting, "Visible", "False")
    guiSetProperty(Skills, "Visible", "False")
    if isElement(ChangeNameBG) then guiSetProperty(ChangeNameBG, "Visible", "False") end
    showCursor(false)
    setElementData(localPlayer, "disAll", false)
    showChat(true)
    setPlayerHudComponentVisible("radar", true)
end

bindKey("F1", "down", function()
    if isTimer(f1SpamTimer) then return end
    f1SpamTimer = setTimer(function() f1SpamTimer = nil end, 350, 1)
    if f1Open then closeF1(); return end
    f1Open = true
    guiSetProperty(Status, "Visible", "True")
    guiSetProperty(ShopMain, "Visible", "False")
    guiSetProperty(Shop, "Visible", "False")
    guiSetProperty(Setting, "Visible", "False")
    guiSetProperty(Skills, "Visible", "False")
    showCursor(true)
    triggerServerEvent("requestDataFromServer", localPlayer, localPlayer)
    setElementData(localPlayer, "disAll", true)
    showChat(false)
    setPlayerHudComponentVisible("radar", false)
end)

bindKey("escape", "down", function()
    if f1Open then closeF1(); cancelEvent() end
end)
