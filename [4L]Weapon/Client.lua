
GunsBG = guiCreateStaticImage(0.32, 0.08, 0.37, 0.85, "Files/Guns1.png", true)
GunsPage = guiCreateStaticImage(0.81, 0.07, 0.08, 0.07, "Files/BG_Box.png", true, GunsBG)
GunsClose = guiCreateStaticImage(0.09, 0.07, 0.09, 0.07, "Files/BG_Box.png", true, GunsBG)
guiSetAlpha(GunsPage, 0.00)
guiSetAlpha(GunsClose, 0.00)

guiSetProperty(GunsBG,"Visible","False")

nowpage = 1

function showgunspage(p,cmd)
	nowpage = 1
	guiSetProperty(GunsBG,"Visible","True")
	showCursor(true)
	guiStaticImageLoadImage(GunsBG,"Files/Guns"..nowpage..".png")
end
addCommandHandler("guns",showgunspage)
addCommandHandler("weapons",showgunspage)


addEventHandler("onClientGUIClick",getRootElement(),function()
	if source == GunsPage then
		if nowpage == 1 then
			nowpage = 2
		else
			nowpage = 1
		end
		guiStaticImageLoadImage(GunsBG,"Files/Guns"..nowpage..".png")
	elseif source == GunsClose then
		nowpage = 1
		guiSetProperty(GunsBG,"Visible","False")
		showCursor(false)
		guiStaticImageLoadImage(GunsBG,"Files/Guns"..nowpage..".png")
	end
end)





--- panel kharid skill ---------------
local fonts = guiCreateFont("Verdanab.ttf", 12)
windowSkill = guiCreateStaticImage(220, 140, 800, 500, "sbg.png", false)

guiSetVisible(windowSkill, false)
closees = guiCreateButton(730, 450, 50, 30, "Cancel", false, windowSkill)
guiSetProperty(closees, "NormalTextColour", "FFFE0000")


ak47s = guiCreateStaticImage(25, 35, 130, 120, "Gunicon/ak47s.png", false, windowSkill)
Deagles = guiCreateStaticImage(175, 35, 130, 125, "Gunicon/Deagles.png", false, windowSkill)
m4s = guiCreateStaticImage(330, 35, 130, 125, "Gunicon/m4s.png", false, windowSkill)
mp5s = guiCreateStaticImage(485, 35, 130, 125, "Gunicon/mp5s.png", false, windowSkill)
uzis = guiCreateStaticImage(640, 35, 130, 125, "Gunicon/uzis.png", false, windowSkill)


spaz12s = guiCreateStaticImage(25, 245, 130, 125, "Gunicon/spaz12s.png", false, windowSkill)
Saweds = guiCreateStaticImage(175, 245, 130, 125, "Gunicon/Saweds.png", false, windowSkill)
Shutguns = guiCreateStaticImage(330, 245, 130, 125, "Gunicon/Shutguns.png", false, windowSkill)
pistols = guiCreateStaticImage(485, 245, 130, 125, "Gunicon/pistols.png", false, windowSkill)
snips = guiCreateStaticImage(640, 245, 130, 125, "Gunicon/snips.png", false, windowSkill)


ak47sb = guiCreateButton(40, 170, 105, 50, "Ak47 \n1000 Gold", false, windowSkill)
guiSetFont(ak47sb,fonts)
guiSetProperty(ak47sb, "NormalTextColour", "f2bdb366")

Deaglesb = guiCreateButton(186, 170, 105, 50, "Deagle \n1000 Gold", false, windowSkill)
guiSetFont(Deaglesb,fonts)
guiSetProperty(Deaglesb, "NormalTextColour", "f2bdb366")

M4sb = guiCreateButton(341, 170, 105, 50, "M4 \n1000 Gold", false, windowSkill)
guiSetFont(M4sb,fonts)
guiSetProperty(M4sb, "NormalTextColour", "f2bdb366")


Mp5sb = guiCreateButton(496, 170, 105, 50, "Mp5 \n900 Gold", false, windowSkill)
guiSetFont(Mp5sb,fonts)
guiSetProperty(Mp5sb, "NormalTextColour", "f2bdb366")

Uzisb = guiCreateButton(651, 170, 105, 50, "Uzi & Tec-9 \n1000 Gold", false, windowSkill)
guiSetFont(Uzisb,fonts)
guiSetProperty(Uzisb, "NormalTextColour", "f2bdb366")

spaz12sb = guiCreateButton(40, 380, 105, 50, "Spaz12 \n1000 Gold", false, windowSkill)
guiSetFont(spaz12sb,fonts)
guiSetProperty(spaz12sb, "NormalTextColour", "f2bdb366")


Sawedsb = guiCreateButton(186, 380, 105, 50, "Sawed Off \n1000 Gold", false, windowSkill)
guiSetFont(Sawedsb,fonts)
guiSetProperty(Sawedsb, "NormalTextColour", "f2bdb366")



Shutgunsb = guiCreateButton(341, 380, 105, 50, "Shutgun \n1000 Gold", false, windowSkill)
guiSetFont(Shutgunsb,fonts)
guiSetProperty(Shutgunsb, "NormalTextColour", "f2bdb366")


pistolsb = guiCreateButton(496, 380, 105, 50, "Pistol \n800 Gold", false, windowSkill)
guiSetFont(pistolsb,fonts)
guiSetProperty(pistolsb, "NormalTextColour", "f2bdb366")


snipsb = guiCreateButton(651, 380, 105, 50, "Sniper \n1100 Gold", false, windowSkill)
guiSetFont(snipsb,fonts)
guiSetProperty(snipsb, "NormalTextColour", "f2bdb366")


addEventHandler("onClientGUIClick", getRootElement(),
function ()

	if source == closees then
		guiSetVisible(windowSkill, false)
		showCursor(false)
	elseif source == ak47sb then
		triggerServerEvent( "Skillak47",localPlayer )
	elseif source == Deaglesb then
		triggerServerEvent( "SkillDeagle",localPlayer )
	elseif source == M4sb then
		triggerServerEvent( "SkillM4",localPlayer )
	elseif source == Mp5sb then
		triggerServerEvent( "SkillMp5",localPlayer )
	elseif source == Uzisb then
		triggerServerEvent( "SkillUzi",localPlayer )
	elseif source == spaz12sb then
		exports["[4L]Notification"]:addNotification("in Gun Dar Dastres Nist!" , 'error')
	elseif source == Sawedsb then
		triggerServerEvent( "SkillSawed",localPlayer )	
	elseif source == Shutgunsb then
		triggerServerEvent( "SkillShutgun",localPlayer )	
	elseif source == snipsb then
		triggerServerEvent( "SkillRifel",localPlayer )	
	elseif source == pistolsb then
		triggerServerEvent( "Skillpistol",localPlayer )	
	end
end)


addEvent("ShowBuySkills",true)
addEventHandler("ShowBuySkills",getLocalPlayer(),function()
guiSetProperty(windowSkill,"Visible","True")
showCursor(true)
end)
