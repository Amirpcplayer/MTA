sx, sy = guiGetScreenSize()
Status = guiCreateStaticImage(sx*0.08, sy*0.08, sx*0.84, sy*0.84, "Imgs/bg.png", false)
guiSetAlpha(Status,1)

ClickNext = guiCreateStaticImage(0.57, 0.82, 0.075, 0.055, "Imgs/ClickNext.png", true, Status)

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
		guiLabelSetColor(source,95,185,255)
		playClick()
	end
end)

addEventHandler("onClientMouseLeave",getRootElement(),function()
	if stat[source] then
		guiLabelSetColor(source,235,238,248)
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
local F1TitleFont = guiCreateFont("Files/IranSans.ttf", 20)
local F1TabFont = guiCreateFont("Files/IranSans.ttf", 14)
local function addF1Header(page, activePage, pageTitle)
    local title = guiCreateLabel(0.04, 0.045, 0.92, 0.055, pageTitle, true, page)
    guiSetFont(title, F1TitleFont)
    guiLabelSetColor(title, 245, 247, 255)
    guiLabelSetHorizontalAlign(title, "center", false)
    local tabs = {"STATS", "SHOP", "SETTINGS", "SKILLS"}
    for index, tabName in ipairs(tabs) do
        local x = 0.245 + (index - 1) * 0.17
        local tab = guiCreateLabel(x, 0.115, 0.115, 0.035, tabName, true, page)
        guiSetFont(tab, F1TabFont)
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

-- SHOP: Money Pack, Change Name and VIP offers are removed.
ShopMain = guiCreateStaticImage(sx*0.08, sy*0.08, sx*0.84, sy*0.84, "Imgs/bg.png", false)
addF1Header(ShopMain, 2, "PLAYER STORE")
-- Product artwork is 115x79; preserve its measured PNG ratio.
local shopCardW = 0.14
local shopCardH = shopCardW * (sx*0.84) / ((115/79) * (sy*0.84))
local shopCardY = 0.34
CarSlot = guiCreateStaticImage(0.17, shopCardY, shopCardW, shopCardH, "Imgs/VehicleSlot.png", true, ShopMain)
ColorName = guiCreateStaticImage(0.43, shopCardY, shopCardW, shopCardH, "Imgs/ColorrName.png", true, ShopMain)
ClearFP = guiCreateStaticImage(0.69, shopCardY, shopCardW, shopCardH, "Imgs/Clear30FP.png", true, ShopMain)
local function isShopProduct(e) return e == CarSlot or e == ColorName or e == ClearFP end
addEventHandler("onClientMouseEnter", root, function() if isShopProduct(source) then guiSetAlpha(source,0.72); playClick() end end)
addEventHandler("onClientMouseLeave", root, function() if isShopProduct(source) then guiSetAlpha(source,1) end end)
ShopMainNext = guiCreateStaticImage(0.57,0.82,0.075,0.055,"Imgs/ClickNext.png",true,ShopMain)
ShopMainBack = guiCreateStaticImage(0.35,0.82,0.075,0.055,"Imgs/ClickBack.png",true,ShopMain)
addEventHandler("onClientMouseEnter",root,function() if source==ShopMainNext or source==ShopMainBack then guiSetAlpha(source,0.65); playClick() end end)
addEventHandler("onClientMouseLeave",root,function() if source==ShopMainNext or source==ShopMainBack then guiSetAlpha(source,1) end end)
addEventHandler("onColorPickerOK2",root,function(element,hex) triggerServerEvent("setColorName",localPlayer,localPlayer,hex) end)

Setting = guiCreateStaticImage(sx*0.08,sy*0.08,sx*0.84,sy*0.84,"Imgs/bg.png",false)
addF1Header(Setting,3,"SPAWN SETTINGS")
-- Spawn artwork and its transparent check overlay are 97x79; preserve that ratio.
local spawnCardW=0.16
local spawnCardH=spawnCardW*(sx*0.84)/((97/79)*(sy*0.84))
local spawnCardY=0.32
Civilian=guiCreateStaticImage(0.15,spawnCardY,spawnCardW,spawnCardH,"Imgs/spawn_Civilian.png",true,Setting)
Faction=guiCreateStaticImage(0.42,spawnCardY,spawnCardW,spawnCardH,"Imgs/spawn_FactionFamily.png",true,Setting)
House=guiCreateStaticImage(0.69,spawnCardY,spawnCardW,spawnCardH,"Imgs/spawn_House.png",true,Setting)
SpawnActiveCivilian=guiCreateStaticImage(0.15,spawnCardY,spawnCardW,spawnCardH,"Imgs/spawnactive.png",true,Setting)
SpawnActiveFaction=guiCreateStaticImage(0.42,spawnCardY,spawnCardW,spawnCardH,"Imgs/spawnactive.png",true,Setting)
SpawnActiveHouse=guiCreateStaticImage(0.69,spawnCardY,spawnCardW,spawnCardH,"Imgs/spawnactive.png",true,Setting)
guiSetProperty(SpawnActiveCivilian,"Visible","False")
guiSetProperty(SpawnActiveFaction,"Visible","False")
guiSetProperty(SpawnActiveHouse,"Visible","False")
local function setActiveSpawn(id)
 id=tonumber(id) or -1
 guiSetProperty(SpawnActiveCivilian,"Visible",id==0 and "True" or "False")
 guiSetProperty(SpawnActiveFaction,"Visible",id==1 and "True" or "False")
 guiSetProperty(SpawnActiveHouse,"Visible",id==2 and "True" or "False")
end
addEvent("F1SetSpawn",true)
addEventHandler("F1SetSpawn",root,setActiveSpawn)
ClickNext3=guiCreateStaticImage(0.57,0.82,0.075,0.055,"Imgs/ClickNext.png",true,Setting)
ClickBack2=guiCreateStaticImage(0.35,0.82,0.075,0.055,"Imgs/ClickBack.png",true,Setting)
local function isSpawnOption(e) return e==Civilian or e==Faction or e==House end
addEventHandler("onClientMouseEnter",root,function() if isSpawnOption(source) or source==ClickNext3 or source==ClickBack2 then guiSetAlpha(source,0.7); playClick() end end)
addEventHandler("onClientMouseLeave",root,function() if isSpawnOption(source) or source==ClickNext3 or source==ClickBack2 then guiSetAlpha(source,1) end end)

---------------------------------------------------------------------- Skills ----------------------------------------------------------------------

Skills = guiCreateStaticImage(sx*0.08, sy*0.08, sx*0.84, sy*0.84, "Imgs/bg.png", false)
addF1Header(Skills, 4, "WEAPON SKILLS")

ClickBackSkills = guiCreateStaticImage(0.35, 0.82, 0.075, 0.055, "Imgs/ClickBack.png", true, Skills)

SkillsGun = {}
LabelSkillsGun = {}

SkillsGun[24] = guiCreateStaticImage(0.09, 0.245, 0.175, 0.175*(sx*0.84)/((880/600)*(sy*0.84)), "Weapons/Skills-24.png", true, Skills)
SkillsGun[25] = guiCreateStaticImage(0.30, 0.245, 0.175, 0.175*(sx*0.84)/((880/600)*(sy*0.84)), "Weapons/Skills-25.png", true, Skills)
SkillsGun[26] = guiCreateStaticImage(0.51, 0.245, 0.175, 0.175*(sx*0.84)/((880/600)*(sy*0.84)), "Weapons/Skills-26.png", true, Skills)
SkillsGun[28] = guiCreateStaticImage(0.72, 0.245, 0.175, 0.175*(sx*0.84)/((880/600)*(sy*0.84)), "Weapons/Skills-28.png", true, Skills)

SkillsGun[29] = guiCreateStaticImage(0.09, 0.505, 0.175, 0.175*(sx*0.84)/((880/600)*(sy*0.84)), "Weapons/Skills-29.png", true, Skills)
SkillsGun[30] = guiCreateStaticImage(0.30, 0.505, 0.175, 0.175*(sx*0.84)/((880/600)*(sy*0.84)), "Weapons/Skills-30.png", true, Skills)
SkillsGun[31] = guiCreateStaticImage(0.51, 0.505, 0.175, 0.175*(sx*0.84)/((880/600)*(sy*0.84)), "Weapons/Skills-31.png", true, Skills)
SkillsGun[33] = guiCreateStaticImage(0.72, 0.505, 0.175, 0.175*(sx*0.84)/((880/600)*(sy*0.84)), "Weapons/Skills-33.png", true, Skills)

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

addEventHandler("onClientGUIClick",root,function()
 if source==CarSlot then
  triggerServerEvent("CarSlot",localPlayer,localPlayer)
 elseif source==ColorName then
  triggerServerEvent("ColorName",localPlayer,localPlayer)
  exports["[4L]Cpicker2"]:openPicker(localPlayer,"#ffffff","Change Color Name")
 elseif source==ClearFP then
  triggerServerEvent("ClearFP",localPlayer,localPlayer)
 elseif source==ClickNext then
  guiSetProperty(Status,"Visible","False"); guiSetProperty(ShopMain,"Visible","True")
 elseif source==ShopMainNext then
  guiSetProperty(ShopMain,"Visible","False"); guiSetProperty(Setting,"Visible","True")
 elseif source==ShopMainBack then
  guiSetProperty(ShopMain,"Visible","False"); guiSetProperty(Status,"Visible","True")
 elseif source==ClickBack2 then
  guiSetProperty(Setting,"Visible","False"); guiSetProperty(ShopMain,"Visible","True")
 elseif source==ClickNext3 then
  guiSetProperty(Setting,"Visible","False"); guiSetProperty(Skills,"Visible","True")
 elseif source==ClickBackSkills then
  guiSetProperty(Skills,"Visible","False"); guiSetProperty(Setting,"Visible","True")
 elseif source==House then
  triggerServerEvent("House",localPlayer,localPlayer); guiSetProperty(Setting,"Visible","False"); showCursor(false)
 elseif source==Faction then
  triggerServerEvent("Faction",localPlayer,localPlayer); guiSetProperty(Setting,"Visible","False"); showCursor(false)
 elseif source==Civilian then
  triggerServerEvent("Civilian",localPlayer,localPlayer); guiSetProperty(Setting,"Visible","False"); showCursor(false)
 end
end)

guiSetProperty(Status,"Visible","False")
guiSetProperty(ShopMain,"Visible","False")

guiSetProperty(Setting,"Visible","False")
guiSetProperty(Skills,"Visible","False")
local f1Open = false
local f1SpamTimer

local function closeF1()
    f1Open = false
    guiSetProperty(Status, "Visible", "False")
    guiSetProperty(ShopMain, "Visible", "False")

    guiSetProperty(Setting, "Visible", "False")
    guiSetProperty(Skills, "Visible", "False")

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
