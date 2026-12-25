---------- Code By Thunderking ----------
---------- Thunderking Always Is Here ----------
------------------------------------------------------

sx, sy = guiGetScreenSize()

PanelCreateMafia = guiCreateWindow(sx*0.25, sy*0.2, sx*0.5, sy*0.6, "4Life MTA Mafia System - V2.0", false) -- PanelCreateMafia
guiSetProperty(PanelCreateMafia, "HoverTextColour", "FFFE0000" )
guiSetVisible(PanelCreateMafia,false)
ButBastan = guiCreateButton(sx*0.015, sy*0.548, sx*0.468, sy*0.033, "Bastan", false,PanelCreateMafia) -- Dokme Bastan
guiSetProperty(ButBastan, "HoverTextColour", "FFFE0000" )
guiSetProperty(ButBastan, "NormalTextColour", "FFFE0000")

SakhtMafiaTab = guiCreateTabPanel(0.031, 0.05, 0.933, 0.838, true, PanelCreateMafia) -- Tab Create Mafia

------------------------------------------------------------------------------------------------- Moshkhasat Mafia
MoshakhasatMafia = guiCreateTab("Moshakhasat Mafia", SakhtMafiaTab)

EsmMafia = guiCreateLabel(0.1, 0.08, 1, 0.17, "Esm Mafia Shoma:", true, MoshakhasatMafia) -- Esm Mafia

DescriptionCreateMafia = guiCreateLabel(0.045, 0.18, 1, 0.17, "Description Mafia Shoma:", true, MoshakhasatMafia) -- Description Mafia

ColorMafia = guiCreateLabel(0.09, 0.28, 1, 0.17, "Color Mafia Shoma:", true, MoshakhasatMafia) -- Color Mafia

BoxEsmMafia = guiCreateEdit(0.26, 0.078, 0.35, 0.06, "", true , MoshakhasatMafia) -- Box Esm Mafia
guiEditSetMaxLength ( BoxEsmMafia, 128 )

LogoMafia = guiCreateLabel(0.065, 0.38, 1, 0.17, " ID Logo Mafia Shoma:", true, MoshakhasatMafia) -- Logo Mafia

BoxDescriptionMafia = guiCreateEdit(0.26, 0.178, 0.35, 0.06, "", true , MoshakhasatMafia) -- Box Description Mafia
guiEditSetMaxLength ( BoxDescriptionMafia, 128 )

BoxColorMafia1 = guiCreateEdit(0.26, 0.278, 0.08, 0.06, "255", true , MoshakhasatMafia) -- Box Color Mafia
guiEditSetMaxLength ( BoxColorMafia1, 128 )

BoxColorMafia2 = guiCreateEdit(0.36, 0.278, 0.08, 0.06, "255", true , MoshakhasatMafia) -- Box Color Mafia
guiEditSetMaxLength ( BoxColorMafia2, 128 )

BoxColorMafia3 = guiCreateEdit(0.46, 0.278, 0.08, 0.06, "255", true , MoshakhasatMafia) -- Box Color Mafia
guiEditSetMaxLength ( BoxColorMafia3, 128 )

BoxIDLogoMafia = guiCreateEdit(0.26, 0.375, 0.08, 0.06, "", true , MoshakhasatMafia) -- Box ID Logo Mafia
guiEditSetMaxLength ( BoxIDLogoMafia, 2 )

------------------------------------------------------------------------------------------------- Logo Ha
LogoAks = guiCreateStaticImage(sx*0.0425, sy*0.255 , 120, 120, "Logo/1.png",false,MoshakhasatMafia)
EsmLogo = guiCreateLabel(-0.333, 0.5, 1, 0.17, "(( 1 ))", true, MoshakhasatMafia)
guiLabelSetHorizontalAlign(EsmLogo,"center")
LogoID = 1

DokmeLogoBadi = guiCreateButton(sx*0.0825, sy*0.4, sx*0.04, sy*0.0275, ">>",false,MoshakhasatMafia)
DokmeLogoGhabli = guiCreateButton(sx*0.04125, sy*0.4, sx*0.04, sy*0.0275, "<<",false,MoshakhasatMafia)
guiSetProperty(DokmeLogoBadi, "HoverTextColour", "FFFFFFFF" )
guiSetProperty(DokmeLogoBadi, "NormalTextColour", "FFFFFFFF")
guiSetProperty(DokmeLogoGhabli, "HoverTextColour", "FFFFFFFF" )
guiSetProperty(DokmeLogoGhabli, "NormalTextColour", "FFFFFFFF")

addEventHandler("onClientGUIClick", getRootElement(),function()
	if (source == DokmeLogoBadi) then
		destroyElement(LogoAks)
		destroyElement(EsmLogo)
		LogoID = LogoID + 1
		LogoAks = guiCreateStaticImage(sx*0.0425, sy*0.255 , 120, 120, "Logo/"..LogoID..".png",false,MoshakhasatMafia)
		EsmLogo = guiCreateLabel(-0.333, 0.5, 1, 0.17, "(( "..LogoID.." ))", true, MoshakhasatMafia)
		guiSetFont(EsmLogo,guiCreateFont("IranSans.ttf", 9)) --Esm Logo Mafia
		guiLabelSetHorizontalAlign(EsmLogo,"center")
		if LogoID == 84 then
			guiSetEnabled(DokmeLogoBadi,false)
		else
			guiSetEnabled(DokmeLogoBadi,true)
		end
		if LogoID == 1 then
			guiSetEnabled(DokmeLogoGhabli,false)
		else
			guiSetEnabled(DokmeLogoGhabli,true)
		end
	elseif (source == DokmeLogoGhabli) then
		destroyElement(LogoAks)
		destroyElement(EsmLogo)
		LogoID = LogoID - 1
		LogoAks = guiCreateStaticImage(sx*0.0425, sy*0.255 , 120, 120, "Logo/"..LogoID..".png",false,MoshakhasatMafia)
		EsmLogo = guiCreateLabel(-0.333, 0.5, 1, 0.17, "(( "..LogoID.." ))", true, MoshakhasatMafia)
		guiSetFont(EsmLogo,guiCreateFont("IranSans.ttf", 9)) --Esm Logo Mafia
		guiLabelSetHorizontalAlign(EsmLogo,"center")
		if LogoID == 1 then
			guiSetEnabled(DokmeLogoGhabli,false)
		else
			guiSetEnabled(DokmeLogoGhabli,true)
		end
		if LogoID == 84 then
			guiSetEnabled(DokmeLogoBadi,false)
		else
			guiSetEnabled(DokmeLogoBadi,true)
		end
	end
end)

------------------------------------------------------------------------------------------------- Tab Rank Mafia
RankMafia = guiCreateTab("Rank Mafia", SakhtMafiaTab)

EsmRank10 = guiCreateLabel(-0.1225, 0.1675, 1, 0.17, "(( 10 ))",true,RankMafia)
guiSetFont(EsmRank10,guiCreateFont("IranSans.ttf", 9))
guiLabelSetHorizontalAlign(EsmRank10,"center")
EsmRank9 = guiCreateLabel(-0.1225, 0.2375, 1, 0.17, "(( 9 ))",true,RankMafia)
guiSetFont(EsmRank9,guiCreateFont("IranSans.ttf", 9))
guiLabelSetHorizontalAlign(EsmRank9,"center")
EsmRank8 = guiCreateLabel(-0.1225, 0.3075, 1, 0.17, "(( 8 ))",true,RankMafia)
guiSetFont(EsmRank8,guiCreateFont("IranSans.ttf", 9))
guiLabelSetHorizontalAlign(EsmRank8,"center")
EsmRank7 = guiCreateLabel(-0.1225, 0.3775, 1, 0.17, "(( 7 ))",true,RankMafia)
guiSetFont(EsmRank7,guiCreateFont("IranSans.ttf", 9))
guiLabelSetHorizontalAlign(EsmRank7,"center")
EsmRank6 = guiCreateLabel(-0.1225, 0.4475, 1, 0.17, "(( 6 ))",true,RankMafia)
guiSetFont(EsmRank6,guiCreateFont("IranSans.ttf", 9))
guiLabelSetHorizontalAlign(EsmRank6,"center")
EsmRank5 = guiCreateLabel(-0.1225, 0.5175, 1, 0.17, "(( 5 ))",true,RankMafia)
guiSetFont(EsmRank5,guiCreateFont("IranSans.ttf", 9))
guiLabelSetHorizontalAlign(EsmRank5,"center")
EsmRank4 = guiCreateLabel(-0.1225, 0.5875, 1, 0.17, "(( 4 ))",true,RankMafia)
guiSetFont(EsmRank4,guiCreateFont("IranSans.ttf", 9))
guiLabelSetHorizontalAlign(EsmRank4,"center")
EsmRank3 = guiCreateLabel(-0.1225, 0.6575, 1, 0.17, "(( 3 ))",true,RankMafia)
guiSetFont(EsmRank3,guiCreateFont("IranSans.ttf", 9))
guiLabelSetHorizontalAlign(EsmRank3,"center")
EsmRank2 = guiCreateLabel(-0.1225, 0.7275, 1, 0.17, "(( 2 ))",true,RankMafia)
guiSetFont(EsmRank2,guiCreateFont("IranSans.ttf", 9))
guiLabelSetHorizontalAlign(EsmRank2,"center")
EsmRank1 = guiCreateLabel(-0.1225, 0.7975, 1, 0.17, "(( 1 ))",true,RankMafia)
guiSetFont(EsmRank1,guiCreateFont("IranSans.ttf", 9))
guiLabelSetHorizontalAlign(EsmRank1,"center")

BoxRank10 = guiCreateEdit(0.425,0.165,0.15,0.06,"Leader",true,RankMafia) -- BoxRank10
BoxRank9 = guiCreateEdit(0.425,0.235,0.15,0.06,"Co-Leader",true,RankMafia) -- BoxRank9
BoxRank8 = guiCreateEdit(0.425,0.305,0.15,0.06,"Rank-8",true,RankMafia) -- BoxRank8
BoxRank7 = guiCreateEdit(0.425,0.375,0.15,0.06,"Rank-7",true,RankMafia) -- BoxRank7
BoxRank6 = guiCreateEdit(0.425,0.445,0.15,0.06,"Rank-6",true,RankMafia) -- BoxRank6
BoxRank5 = guiCreateEdit(0.425,0.515,0.15,0.06,"Rank-5",true,RankMafia) -- BoxRank5
BoxRank4 = guiCreateEdit(0.425,0.585,0.15,0.06,"Rank-4",true,RankMafia) -- BoxRank4
BoxRank3 = guiCreateEdit(0.425,0.655,0.15,0.06,"Rank-3",true,RankMafia) -- BoxRank3
BoxRank2 = guiCreateEdit(0.425,0.725,0.15,0.06,"Rank-2",true,RankMafia) -- BoxRank2
BoxRank1 = guiCreateEdit(0.425,0.795,0.15,0.06,"Rank-1",true,RankMafia) -- BoxRank1
guiEditSetMaxLength(BoxRank10,15)
guiEditSetMaxLength(BoxRank9,15)
guiEditSetMaxLength(BoxRank8,15)
guiEditSetMaxLength(BoxRank7,15)
guiEditSetMaxLength(BoxRank6,15)
guiEditSetMaxLength(BoxRank5,15)
guiEditSetMaxLength(BoxRank4,15)
guiEditSetMaxLength(BoxRank3,15)
guiEditSetMaxLength(BoxRank2,15)
guiEditSetMaxLength(BoxRank1,15)

------------------------------------------------------------------------------------------------- Tab Create Mafia
ShakhtMTab = guiCreateTab("Sakht Mafia", SakhtMafiaTab)

GoldLabel = guiCreateLabel(0.025, 0.78, 0.82, 0.17, "Meghdar Hazine Sakht: 7,500 Gold", true, ShakhtMTab) -- Gheymat Create
guiLabelSetColor(GoldLabel,216,171,7)

GhavaninLabel = guiCreateLabel(0.02, 0.03, 0.82, 0.17, "(Ghavanin Mafia)", true, ShakhtMTab) -- Ghavanin

GhavaninLabelMatn1 = guiCreateLabel(0.02, 0.13, 1, 0.17, "Player Haye Aziz Tavajoh Dashte Bashid Ke Pas Az Sakhte Mafia Mablagh Goldi Ke Dar Zir Baraye Shoma", true, ShakhtMTab) -- Ghavanin
GhavaninLabelMatn2 = guiCreateLabel(0.02, 0.21, 1, 0.17, "Neveshte Shode Ast Az Hesab Shoma Kasr Mishavad Va Be Soorat Khodkar 30 Rooz Mafia Shoma Sharj", true, ShakhtMTab) -- Ghavanin
GhavaninLabelMatn3 = guiCreateLabel(0.02, 0.29, 1, 0.17, "Mishavad , Monteha Baraye Sharj Har 30 Rooz Mibayest 15% Hazine Sakht Mafia Khodra Be Onvan Hazine", true, ShakhtMTab) -- Ghavanin
GhavaninLabelMatn4 = guiCreateLabel(0.02, 0.37, 1, 0.17, "Tamdid Mafia Pardakht Konid. Tavajoh Dashte Bashid Ke Pas Az Sakht Mafia Mibayest Yeki Az Admin Haye", true, ShakhtMTab) -- Ghavanin
GhavaninLabelMatn5 = guiCreateLabel(0.02, 0.45, 1, 0.17, "Faal Dar Server Mafia Shomara Taeid Konad, Hamchenin Pas Az Sakht Mafia Khane Shoma Be Onvane HQ", true, ShakhtMTab) -- Ghavanin
GhavaninLabelMatn6 = guiCreateLabel(0.02, 0.53, 1, 0.17, "Mafia Set Mishavad. Baraye Kharid Gold Be Shop Server Moraje'e Konid,", true, ShakhtMTab) -- Ghavanin
GhavaninLabelMatn7 = guiCreateLabel(0.02, 0.61, 1, 0.17, "Lahazate Khoobi Ra Baraye Shoma Dar Server 4LifeMTA Arezoomandim.", true, ShakhtMTab) -- Ghavanin

GhavaninLabelTik = guiCreateLabel(0.045, 0.69, 1, 0.17, "Matn Balara (Ghavanin) Motale Kardam Va Mipaziram", true, ShakhtMTab) -- Ghavanin
guiLabelSetColor(GhavaninLabelTik,200,255,170)
KhodeTik = guiCreateCheckBox(sx*0.0095, sy*0.314, sx*0.16, sy*0.048, "", false,false, ShakhtMTab) -- Ghavanin

ButCreateMafia = guiCreateButton(sx*0.296, sy*0.37, sx*0.16, sy*0.048, "Sakht Mafia", false, ShakhtMTab) -- Dokme CreateMafia
guiSetProperty(ButCreateMafia, "NormalTextColour", "FF00FF00")
guiSetProperty(ButCreateMafia, "HoverTextColour", "FF00FF00")

------------------------------------------------------------------------------------------------- Font
local Font = guiCreateFont("IranSans.ttf", 14)
local Font2 = guiCreateFont("IranSans.ttf", 9)
local Font3 = guiCreateFont("IranSans.ttf", 17)
guiSetFont(ButBastan, Font)
guiSetFont(ButCreateMafia, Font2)
guiSetFont(GhavaninLabel, Font2)
guiSetFont(GhavaninLabelMatn1, Font2)
guiSetFont(GhavaninLabelMatn2, Font2)
guiSetFont(GhavaninLabelMatn3, Font2)
guiSetFont(GhavaninLabelMatn4, Font2)
guiSetFont(GhavaninLabelMatn5, Font2)
guiSetFont(GhavaninLabelMatn6, Font2)
guiSetFont(GhavaninLabelMatn7, Font2)
guiSetFont(EsmMafia, Font2)
guiSetFont(DescriptionCreateMafia, Font2)
guiSetFont(ColorMafia, Font2)
guiSetFont(LogoMafia, Font2)
guiSetFont(GhavaninLabelTik, Font2)
guiSetFont(GoldLabel, Font3)

guiSetFont(EsmLogo, Font2) --Esm Logo Mafia
guiSetFont(DokmeLogoBadi, Font) --Esm Logo Mafia
guiSetFont(DokmeLogoGhabli, Font) --Esm Logo Mafia
-------------------------------------------------------------------------------------------------

addEvent("PanelCreateMafia",true)
addEventHandler("PanelCreateMafia",getLocalPlayer(),function()
	guiSetVisible(PanelCreateMafia,true)
	showCursor(true)
end)

addEventHandler("onClientGUIClick", getRootElement(),function()
	if (source == ButBastan) then
		guiSetVisible(PanelCreateMafia,false)
		showCursor(false)
	elseif (source == ButCreateMafia) then
		if guiGetText(BoxEsmMafia) == "" then
			exports["[4L]Notification"]:addNotification("Baraye Create Mafia Bayad Yek Esm Entekhab Konid!","error")
		else
			if guiGetText(BoxDescriptionMafia) == "" then
				exports["[4L]Notification"]:addNotification("Baraye Create Mafia Bayad Yek Description Entekhab Konid!","error")
			else 
				if guiGetText(mColorMafia1) == "" then
					exports["[4L]Notification"]:addNotification("Baraye Create Mafia Bayad Yek Rang Entekhab Konid!","error")
				else
				if guiGetText(mColorMafia2) == "" then
					exports["[4L]Notification"]:addNotification("Baraye Create Mafia Bayad Yek Rang Entekhab Konid!","error")
				else
				if guiGetText(mColorMafia3) == "" then
					exports["[4L]Notification"]:addNotification("Baraye Create Mafia Bayad Yek Rang Entekhab Konid!","error")
				else
				if guiGetText(BoxIDLogoMafia) == "" then
					exports["[4L]Notification"]:addNotification("Baraye Create Mafia Bayad Yek ID Logo Entekhab Konid!","error")
				else
					local mEsmMafia = tostring(guiGetText(BoxEsmMafia))
					local mDescriptionMafia = tostring(guiGetText(BoxDescriptionMafia))
					local mColorMafia1 = tostring(guiGetText(BoxColorMafia1))
					local mColorMafia2 = tostring(guiGetText(BoxColorMafia2))
					local mColorMafia3 = tostring(guiGetText(BoxColorMafia3))
					local mLogoMafia = tostring(guiGetText(BoxIDLogoMafia))
					local mRank10 = tostring(guiGetText(BoxRank10))
					local mRank9 = tostring(guiGetText(BoxRank9))
					local mRank8 = tostring(guiGetText(BoxRank8))
					local mRank7 = tostring(guiGetText(BoxRank7))
					local mRank6 = tostring(guiGetText(BoxRank6))
					local mRank5 = tostring(guiGetText(BoxRank5))
					local mRank4 = tostring(guiGetText(BoxRank4))
					local mRank3 = tostring(guiGetText(BoxRank3))
					local mRank2 = tostring(guiGetText(BoxRank2))
					local mRank1 = tostring(guiGetText(BoxRank1))
					triggerServerEvent("CreateMafia",getLocalPlayer(),getLocalPlayer(),mEsmMafia,mDescriptionMafia,mColorMafia1,mColorMafia2,mColorMafia3,mLogoMafia,mRank10,mRank9,mRank8,mRank7,mRank6,mRank5,mRank4,mRank3,mRank2,mRank1)
					guiSetVisible(PanelCreateMafia,false)
					showCursor(false)
				end
				end
				end
				end
			end
		end
	end
end)
---------------------------------------------------------------------------My Mafia-------------------------------------------------------------------------------------------
sx, sy = guiGetScreenSize()

PanelMyMafia = guiCreateStaticImage(sx*0.2, sy*0.19, sx*0.6, sy*0.62, "Files/Box.png", false) -- PanelMyMafia
guiSetVisible(PanelMyMafia,false)
guiSetProperty(PanelMyMafia,"PanelMyMafia","False")
BoxMini = guiCreateStaticImage(sx*0.38, sy*0.028, sx*0.2, sy*0.559, "Files/BoxMini.png", false,PanelMyMafia) -- BoxMini

local OnlineMembersMafia = 0

OnlineMembers = guiCreateLabel(0.230, 0.05, 1, 0.17, "Mafia Members", true, PanelMyMafia) -- Onlines

ScoreMyMafia = guiCreateLabel(0.3, 0.515, 1, 0.17, "Score: ", true, PanelMyMafia) -- ScoreMyMafia
guiLabelSetHorizontalAlign(ScoreMyMafia,"center")
MaterialMafia = guiCreateLabel(0.3, 0.565, 1, 0.17, "Materials: ", true, PanelMyMafia) -- MaterialMafia
guiLabelSetHorizontalAlign(MaterialMafia,"center")
SlotMafia = guiCreateLabel(0.3, 0.615, 1, 0.17, "Slot: ", true, PanelMyMafia) -- SlotMafia
guiLabelSetHorizontalAlign(SlotMafia,"center")
MafiaName = guiCreateLabel(0.3, 0.4, 1, 0.17, "", true, PanelMyMafia) -- MafiaName
guiLabelSetHorizontalAlign(MafiaName,"center")
DescriptionMyMafia = guiCreateLabel(0.3, 0.465, 1, 0.17, "", true, PanelMyMafia) -- DescriptionMyMafia
guiLabelSetHorizontalAlign(DescriptionMyMafia,"center")
ExpireTime = guiCreateLabel(0.3, 0.875, 1, 0.17, "Expire Time: ", true, PanelMyMafia) -- ExpireTime
guiLabelSetHorizontalAlign(ExpireTime,"center")

DokmeVehicle = guiCreateStaticImage(sx*0.39, sy*0.45, sx*0.045, sy*0.08, "Files/VehicleIcon.png", false,PanelMyMafia) -- DokmeVehicle
DokmePardakhtMat = guiCreateStaticImage(sx*0.435, sy*0.451, sx*0.045, sy*0.08, "Files/PardakhtMatIcon.png", false,PanelMyMafia) -- DokmePardakhtMat
DokmeSetting = guiCreateStaticImage(sx*0.48, sy*0.45, sx*0.045, sy*0.08, "Files/SettingIcon.png", false,PanelMyMafia) -- DokmeSetting

---------------------------------------- Score Mafia ----------------------------------------
addEvent("GetEtelaatMafia",true)
addEventHandler("GetEtelaatMafia",getLocalPlayer(),function(p,LogoMafiaPlayer,ScoreMafiaPlayer,NameMafiaPlayer,DecMafiaPlayer,Color1,Color2,Color3,MaterialMafiaPlayer,TimeMafia,SlotMafiaP,TedadMafia)
	LogoMafia = guiCreateStaticImage(sx*0.43, sy*0.07 , 150, 150, "Logo/"..LogoMafiaPlayer..".png",false,PanelMyMafia)
	guiSetText(ScoreMyMafia,"Score: "..ScoreMafiaPlayer)
	guiSetText(MaterialMafia,"Materials: "..MaterialMafiaPlayer)
	guiSetText(SlotMafia,"Slot: "..TedadMafia.."/"..SlotMafiaP.."")
	guiSetText(MafiaName,""..NameMafiaPlayer.."")
	guiSetText(DescriptionMyMafia,""..DecMafiaPlayer.."")
	guiLabelSetColor(MafiaName,Color1,Color2,Color3)
	
	guiSetText(ExpireTime,"Expire Time: "..TimeMafia.." h")
	if TimeMafia >= 100 then
		guiLabelSetColor(ExpireTime,0,255,0)
	elseif TimeMafia <= 99 and TimeMafia >= 50 then
		guiLabelSetColor(ExpireTime,255,255,0)
	elseif TimeMafia <= 49 then
		guiLabelSetColor(ExpireTime,255,0,0)
	end
end)
---------------------------------------- Score Mafia ----------------------------------------

MafiaList = guiCreateGridList(0.085, 0.125, 0.45, 0.7, true, PanelMyMafia)
guiGridListAddColumn(MafiaList, "PlayerName", 0.3)
guiGridListAddColumn(MafiaList, "MafiaRank", 0.3)
guiGridListAddColumn(MafiaList, "Status", 0.3)
addEvent("AddMafiaMemberOnList",true)
addEventHandler("AddMafiaMemberOnList",getLocalPlayer(),function(thePlayer,pName,pMafiaRank,pStat)
	local theID = guiGridListAddRow(MafiaList)
	guiGridListSetItemText(MafiaList, theID, 1, pName, false, false)
	guiGridListSetItemText(MafiaList, theID, 2, pMafiaRank, false, false)
	guiGridListSetItemText(MafiaList, theID, 3, pStat, false, false)
	if pStat == "Offline" then
		guiGridListSetItemColor(MafiaList, theID , 3, 255, 0, 0)
	elseif pStat == "Online" then
		guiGridListSetItemColor(MafiaList, theID , 3, 0, 255, 0)
	end
end)

Promote = guiCreateButton(sx*0.05, sy*0.53, sx*0.095, sy*0.0425, "Promote Selected", false,PanelMyMafia) -- Dokme Promote
guiSetProperty(Promote, "NormalTextColour", "FF00FF00")
guiSetProperty(Promote, "HoverTextColour", "FF00FF00")

Demote = guiCreateButton(sx*0.155, sy*0.53, sx*0.095, sy*0.0425, "Demote Selected", false,PanelMyMafia) -- Dokme Demote
guiSetProperty(Demote, "NormalTextColour", "FFFE0000")
guiSetProperty(Demote, "HoverTextColour", "FFFE0000")

Kick = guiCreateButton(sx*0.26, sy*0.53, sx*0.065, sy*0.0425, "Kick", false,PanelMyMafia) -- Dokme Kick
guiSetProperty(Kick, "HoverTextColour", "FFFE0000" )
guiSetProperty(Kick, "NormalTextColour", "FFFE0000")

--guiSetEnabled(Promote, false) --Gheyr Faal Kardan
--guiSetEnabled(Demote, false) --Gheyr Faal Kardan
--guiSetEnabled(Kick, false) --Gheyr Faal Kardan

addEventHandler("onClientGUIClick", getRootElement(),
function ()				
    if source == Kick then
        if guiGridListGetSelectedItem(MafiaList) >= 0 then
			if guiGridListGetItemText(MafiaList,guiGridListGetSelectedItem(MafiaList),1) == getPlayerName(localPlayer) then
				exports["[4L]Notification"]:addNotification("Shoma Nemitavanid Khodetoon Ro Kick Konid!","error")
			else
				triggerServerEvent("KickPlayer",localPlayer,localPlayer,guiGridListGetItemText(MafiaList,guiGridListGetSelectedItem(MafiaList),1))
				guiSetProperty(PanelMyMafia,"Visible","False")
				showCursor(false)
				guiGridListClear(MafiaList)
			end
		else
			exports["[4L]Notification"]:addNotification("Lotfan Yek Fard Ro Entekhab Konid!","error")
		end
	elseif source == Promote then
        if guiGridListGetSelectedItem(MafiaList) >= 0 then
			if guiGridListGetItemText(MafiaList,guiGridListGetSelectedItem(MafiaList),1) == getPlayerName(localPlayer) then
				exports["[4L]Notification"]:addNotification("Shoma Nemitavanid Khodetoon Ro Promote Konid!","error")
			else
				triggerServerEvent("PromotePlayer",localPlayer,localPlayer,guiGridListGetItemText(MafiaList,guiGridListGetSelectedItem(MafiaList),1))
				guiSetProperty(PanelMyMafia,"Visible","False")
				showCursor(false)
				guiGridListClear(MafiaList)
			end
		else
			exports["[4L]Notification"]:addNotification("Lotfan Yek Fard Ro Entekhab Konid!","error")
		end
	elseif source == Demote then
        if guiGridListGetSelectedItem(MafiaList) >= 0 then
			if guiGridListGetItemText(MafiaList,guiGridListGetSelectedItem(MafiaList),1) == getPlayerName(localPlayer) then
				exports["[4L]Notification"]:addNotification("Shoma Nemitavanid Khodetoon Ro Demote Konid!","error")
			else
				triggerServerEvent("DemotePlayer",localPlayer,localPlayer,guiGridListGetItemText(MafiaList,guiGridListGetSelectedItem(MafiaList),1))
				guiSetProperty(PanelMyMafia,"Visible","False")
				showCursor(false)
				guiGridListClear(MafiaList)
			end
		else
			exports["[4L]Notification"]:addNotification("Lotfan Yek Fard Ro Entekhab Konid!","error")
		end
	end
end
)

---------------------------------------------------- Font -----------------------------------------------------
local FontGood = guiCreateFont("IranSans.ttf", 9)
local FontBig = guiCreateFont("IranSans.ttf", 15)
local FontOK = guiCreateFont("IranSans.ttf", 14)
local FontLit = guiCreateFont("IranSans.ttf", 10)
guiSetFont(Promote, FontGood)
guiSetFont(Demote, FontGood)
guiSetFont(Kick, FontGood)
guiSetFont(OnlineMembers, FontBig)
guiSetFont(MafiaName, FontOK)
guiSetFont(DescriptionMyMafia, FontLit)
guiSetFont(ScoreMyMafia, FontOK)
guiSetFont(MaterialMafia, FontOK)
guiSetFont(SlotMafia, FontOK)
guiSetFont(ExpireTime, guiCreateFont("IranSans.ttf", 11))
---------------------------------------------------- Font -----------------------------------------------------
-------------------------------------------------- Time Mats --------------------------------------------------
KamionPool_17 = guiCreateStaticImage(sx*0.0, sy*0.028, sx*0.055, sy*0.12, "TimeMats/KamionPool_17.png", false,PanelMyMafia) -- KamionPool_17
Kamion_18 = guiCreateStaticImage(sx*0.0, sy*0.158, sx*0.055, sy*0.12, "TimeMats/Kamion_18.png", false,PanelMyMafia) -- Kamion_18
Kamion_23 = guiCreateStaticImage(sx*0.0, sy*0.288, sx*0.055, sy*0.12, "TimeMats/Kamion_23.png", false,PanelMyMafia) -- Kamion_23
Keshti_20 = guiCreateStaticImage(sx*0.0, sy*0.418, sx*0.055, sy*0.12, "TimeMats/Keshti_20.png", false,PanelMyMafia) -- Keshti_20

AirPlane_16 = guiCreateStaticImage(sx*0.32, sy*0.028, sx*0.052, sy*0.12, "TimeMats/AirPlane_16.png", false,PanelMyMafia) -- AirPlane_16
Capture_15 = guiCreateStaticImage(sx*0.32, sy*0.158, sx*0.052, sy*0.12, "TimeMats/Capture_15.png", false,PanelMyMafia) -- Capture_15
AirDrop_19 = guiCreateStaticImage(sx*0.32, sy*0.288, sx*0.052, sy*0.12, "TimeMats/AirDrop_19.png", false,PanelMyMafia) -- AirDrop_19
AirDrop_22 = guiCreateStaticImage(sx*0.32, sy*0.418, sx*0.052, sy*0.12, "TimeMats/AirDrop_22.png", false,PanelMyMafia) -- AirDrop_22
-------------------------------------------------- Time Mats --------------------------------------------------

addEvent("PanelMyMafia",true)
addEventHandler("PanelMyMafia",getLocalPlayer(),function(p)
	local State = guiGetProperty(PanelMyMafia, "Visible")
	if State == "False" then 
		guiGridListClear(MafiaList)
		guiSetProperty(PanelMyMafia,"Visible","True")
		showCursor(true)
	else 
		guiSetProperty(PanelMyMafia,"Visible","False")
		showCursor(false)
		guiGridListClear(MafiaList)
	end
end)

function playSound1()
	local ClickSound = playSound("Sound/Sound1.wav",false)
	setSoundVolume(ClickSound,0.25)
end
function playSound2()
	local ClickSound = playSound("Sound/Sound2.wav",false)
	setSoundVolume(ClickSound,0.25)
end

addEventHandler("onClientMouseEnter", getRootElement(), function()
	if (source == DokmeVehicle) then
		guiSetAlpha(DokmeVehicle,0.5)
		playSound1()
	elseif (source == DokmePardakhtMat) then
		guiSetAlpha(DokmePardakhtMat,0.5)
		playSound1()
	elseif (source == DokmeSetting) then
		guiSetAlpha(DokmeSetting,0.5)
		playSound1()
	elseif (source == KamionPool_17) then
		guiSetAlpha(KamionPool_17,0.5)
		playSound1()
	elseif (source == Kamion_18) then
		guiSetAlpha(Kamion_18,0.5)
		playSound1()
	elseif (source == Kamion_23) then
		guiSetAlpha(Kamion_23,0.5)
		playSound1()
	elseif (source == Keshti_20) then
		guiSetAlpha(Keshti_20,0.5)
		playSound1()
	elseif (source == AirPlane_16) then
		guiSetAlpha(AirPlane_16,0.5)
		playSound1()
	elseif (source == Capture_15) then
		guiSetAlpha(Capture_15,0.5)
		playSound1()
	elseif (source == AirDrop_19) then
		guiSetAlpha(AirDrop_19,0.5)
		playSound1()
	elseif (source == AirDrop_22) then
		guiSetAlpha(AirDrop_22,0.5)
		playSound1()
	end
end)
addEventHandler("onClientMouseLeave", getRootElement(), function()
	if (source == DokmeVehicle) then
		guiSetAlpha(DokmeVehicle,1)
		playSound2()
	elseif (source == DokmePardakhtMat) then
		guiSetAlpha(DokmePardakhtMat,1)
		playSound2()
	elseif (source == DokmeSetting) then
		guiSetAlpha(DokmeSetting,1)
		playSound2()
	elseif (source == KamionPool_17) then
		guiSetAlpha(KamionPool_17,1)
		playSound2()
	elseif (source == Kamion_18) then
		guiSetAlpha(Kamion_18,1)
		playSound2()
	elseif (source == Kamion_23) then
		guiSetAlpha(Kamion_23,1)
		playSound2()
	elseif (source == Keshti_20) then
		guiSetAlpha(Keshti_20,1)
		playSound2()
	elseif (source == AirPlane_16) then
		guiSetAlpha(AirPlane_16,1)
		playSound2()
	elseif (source == Capture_15) then
		guiSetAlpha(Capture_15,1)
		playSound2()
	elseif (source == AirDrop_19) then
		guiSetAlpha(AirDrop_19,1)
		playSound2()
	elseif (source == AirDrop_22) then
		guiSetAlpha(AirDrop_22,1)
		playSound2()
	end
end)
---------------------------------------------------------------------------My Mafia-------------------------------------------------------------------------------------------
---------------------------------------------------------------------------Mafias-------------------------------------------------------------------------------------------

PanelMafias = guiCreateStaticImage(sx*0.25, sy*0.19, sx*0.5, sy*0.62, "Files/Box.png", false) -- PanelMafias
NameMafias = guiCreateLabel(0.325, 0.05, 1, 0.17, "4LifeMTA Mafias", true, PanelMafias) -- Onlines
local FontMafias = guiCreateFont("IranSans.ttf", 25)
guiSetFont(NameMafias, FontMafias)
guiSetProperty(PanelMafias,"Visible","False")

MafiasList = guiCreateGridList(0.06, 0.17, 0.875, 0.75, true, PanelMafias)
guiGridListAddColumn(MafiasList, "MafiaID", 0.06)
guiGridListAddColumn(MafiasList, "MafiaName", 0.12)
guiGridListAddColumn(MafiasList, "MafiaScore", 0.08)
guiGridListAddColumn(MafiasList, "MafiaLeader", 0.11)
guiGridListAddColumn(MafiasList, "MafiaDescription", 0.3)
guiGridListAddColumn(MafiasList, "MafiaMats", 0.1)
addEvent("AddMafiasInList",true)
addEventHandler("AddMafiasInList",getLocalPlayer(),function(thePlayer,mID,mName,mScore,mLeader,mDescription,mMats,mR,mG,mB)
	local theID = guiGridListAddRow(MafiasList)
	guiGridListSetItemText(MafiasList, theID, 1, mID, false, false)
	guiGridListSetItemText(MafiasList, theID, 2, mName, false, false)
	guiGridListSetItemText(MafiasList, theID, 3, mScore, false, false)
	guiGridListSetItemText(MafiasList, theID, 4, mLeader, false, false)
	guiGridListSetItemText(MafiasList, theID, 5, mDescription, false, false)
	guiGridListSetItemText(MafiasList, theID, 6, mMats, false, false)
	guiGridListSetItemColor(MafiasList, theID , 2, mR,mG,mB)
end)

addEvent("PanelMafias",true)
addEventHandler("PanelMafias",getLocalPlayer(),function(p)
	local State = guiGetProperty(PanelMafias, "Visible")
	if State == "False" then 
		guiGridListClear(MafiasList)
		guiSetProperty(PanelMafias,"Visible","True")
		showCursor(false)
	else 
		guiSetProperty(PanelMafias,"Visible","False")
		guiGridListClear(MafiasList)
	end
end)

---------------------------------------------------------------------------Mafias-------------------------------------------------------------------------------------------

---------------------------------------------------------------------------Mafia Card-------------------------------------------------------------------------------------------

PanelMafiaCard = guiCreateStaticImage(sx*0.385, sy*0.225, sx*0.22, sy*0.55, "Files/BoxMini.png", false) -- PanelMafiaCard
guiSetVisible(PanelMafiaCard,false)

ButClose = guiCreateButton(sx*0.19, sy*0.025, sx*0.02, sy*0.035, "X", false,PanelMafiaCard) -- Dokme Bastan
guiSetProperty(ButClose, "HoverTextColour", "FFFE0000" )
guiSetProperty(ButClose, "NormalTextColour", "FFFE0000")

--LogoMafia = guiCreateStaticImage(sx*0.065, sy*0.04 , 150, 150, "Logo/2.png",false,PanelMafiaCard)
NameMafia = guiCreateLabel(0.0, 0.4 ,1, 0.17, "", true, PanelMafiaCard) -- NameMafia
guiLabelSetHorizontalAlign(NameMafia,"center")
DescriptionMafia = guiCreateLabel(0.0, 0.475 ,1, 0.17, "", true, PanelMafiaCard) -- DescriptionMafia
guiLabelSetHorizontalAlign(DescriptionMafia,"center")
ScoreMafia = guiCreateLabel(0.0, 0.525 ,1, 0.17, "Score: ", true, PanelMafiaCard) -- ScoreMafia
guiLabelSetHorizontalAlign(ScoreMafia,"center")

MafiaPlayerList = guiCreateGridList(0.34, 0.6, 0.31, 0.35, true, PanelMafiaCard)
guiGridListAddColumn(MafiaPlayerList, "PlayerName", 0.85)
guiSetAlpha(MafiaPlayerList, 0.85)

addEvent("GetDataMafiaCard",true)
addEventHandler("GetDataMafiaCard",getLocalPlayer(),function(p,LogoMafiaPlayer,ScoreMafiaPlayer,NameMafiaPlayer,DecMafiaPlayer,Color1,Color2,Color3)
	LogoMafia = guiCreateStaticImage(sx*0.065, sy*0.04 , 150, 150, "Logo/"..LogoMafiaPlayer..".png",false,PanelMafiaCard)
	guiSetText(ScoreMafia,"Score: "..ScoreMafiaPlayer)
	guiSetText(NameMafia,""..NameMafiaPlayer.."")
	guiSetText(DescriptionMafia,""..DecMafiaPlayer.."")
	guiLabelSetColor(NameMafia,Color1,Color2,Color3)
end)

addEvent("AddMafiaCardMember",true)
addEventHandler("AddMafiaCardMember",getLocalPlayer(),function(thePlayer,pName)
	local theID = guiGridListAddRow(MafiaPlayerList)
	guiGridListSetItemText(MafiaPlayerList, theID, 1, pName, false, false)
end)

---------------------------------------------------- Font -----------------------------------------------------
local FontGood = guiCreateFont("IranSans.ttf", 9)
local FontBig = guiCreateFont("IranSans.ttf", 15)
local FontOK = guiCreateFont("IranSans.ttf", 14)
local FontLit = guiCreateFont("IranSans.ttf", 10)
guiSetFont(ButClose, FontBig)
guiSetFont(NameMafia, FontBig)
guiSetFont(DescriptionMafia, FontLit)
guiSetFont(ScoreMafia, FontOK)
---------------------------------------------------- Font -----------------------------------------------------
addEventHandler("onClientGUIClick", getRootElement(),
function ()				
    if source == ButClose then
        guiSetVisible(PanelMafiaCard, false)
		destroyElement(LogoMafia)
		guiGridListClear(MafiaPlayerList)
   	end
end
)
addEvent("PanelMafiaCard",true)
addEventHandler("PanelMafiaCard",getLocalPlayer(),function(p)
	guiGridListClear(MafiaPlayerList)
	guiSetVisible(PanelMafiaCard, true)
end)
---------------------------------------------------------------------------Mafia Card-------------------------------------------------------------------------------------------
---------------------------------------------------------------------------GarageMashin-------------------------------------------------------------------------------------------
PanelGarageMafia = guiCreateStaticImage(sx*0.385, sy*0.225, sx*0.22, sy*0.55, "Files/BoxMini.png", false) -- PanelGarageMafia
guiSetVisible(PanelGarageMafia, false)

GarageName = guiCreateLabel(0.0, 0.05 ,1, 0.17, "4LifeMTA Garage", true, PanelGarageMafia) -- GarageName
guiLabelSetHorizontalAlign(GarageName,"center")

DokmeBastan = guiCreateButton(sx*0.19, sy*0.025, sx*0.02, sy*0.035, "X", false,PanelGarageMafia) -- Dokme Bastan
guiSetProperty(DokmeBastan, "HoverTextColour", "FFFE0000" )
guiSetProperty(DokmeBastan, "NormalTextColour", "FFFE0000")

Remington = guiCreateButton(sx*0.05, sy*0.13, sx*0.12, sy*0.05, "Remington", false,PanelGarageMafia)
guiSetProperty(Remington, "HoverTextColour", "FFFEFFFF" )
guiSetProperty(Remington, "NormalTextColour", "FFFEFFFF")

GClass = guiCreateButton(sx*0.05, sy*0.19, sx*0.12, sy*0.05, "G-Class", false,PanelGarageMafia)
guiSetProperty(GClass, "HoverTextColour", "FFFEFFFF" )
guiSetProperty(GClass, "NormalTextColour", "FFFEFFFF")

Linerunner = guiCreateButton(sx*0.05, sy*0.25, sx*0.12, sy*0.05, "Linerunner", false,PanelGarageMafia)
guiSetProperty(Linerunner, "HoverTextColour", "FFFEFFFF" )
guiSetProperty(Linerunner, "NormalTextColour", "FFFEFFFF")

BenzSLR = guiCreateButton(sx*0.05, sy*0.31, sx*0.12, sy*0.05, "Benz-SLR", false,PanelGarageMafia)
guiSetProperty(BenzSLR, "HoverTextColour", "FFFEFFFF" )
guiSetProperty(BenzSLR, "NormalTextColour", "FFFEFFFF")

Buggati = guiCreateButton(sx*0.05, sy*0.37, sx*0.12, sy*0.05, "Buggati", false,PanelGarageMafia)
guiSetProperty(Buggati, "HoverTextColour", "FFFEFFFF" )
guiSetProperty(Buggati, "NormalTextColour", "FFFEFFFF")

Savanna = guiCreateButton(sx*0.05, sy*0.43, sx*0.12, sy*0.05, "Savanna", false,PanelGarageMafia)
guiSetProperty(Savanna, "HoverTextColour", "FFFEFFFF" )
guiSetProperty(Savanna, "NormalTextColour", "FFFEFFFF")

---------------------------------------------------- Font -----------------------------------------------------
local FontGBig = guiCreateFont("IranSans.ttf", 16)
local FontGBigger = guiCreateFont("IranSans.ttf", 18)
guiSetFont(DokmeBastan, FontGBig)
guiSetFont(GarageName, FontGBigger)
guiSetFont(Remington, FontGBigger)
guiSetFont(GClass, FontGBigger)
guiSetFont(Linerunner, FontGBigger)
guiSetFont(BenzSLR, FontGBigger)
guiSetFont(Buggati, FontGBigger)
guiSetFont(Savanna, FontGBigger)


addEventHandler("onClientGUIClick", getRootElement(),
function ()				
    if source == DokmeBastan then
        guiSetVisible(PanelGarageMafia, false)
   	elseif source == Remington then
		triggerServerEvent("Remington",getLocalPlayer(),getLocalPlayer())
		guiSetVisible(PanelGarageMafia, false)
   	elseif source == GClass then
		triggerServerEvent("GClass",getLocalPlayer(),getLocalPlayer())
		guiSetVisible(PanelGarageMafia, false)
   	elseif source == Linerunner then
		triggerServerEvent("Linerunner",getLocalPlayer(),getLocalPlayer())
		guiSetVisible(PanelGarageMafia, false)
   	elseif source == BenzSLR then
		triggerServerEvent("BenzSLR",getLocalPlayer(),getLocalPlayer())
		guiSetVisible(PanelGarageMafia, false)
   	elseif source == Buggati then
		triggerServerEvent("Buggati",getLocalPlayer(),getLocalPlayer())
		guiSetVisible(PanelGarageMafia, false)
   	elseif source == Savanna then
		triggerServerEvent("Savanna",getLocalPlayer(),getLocalPlayer())
		guiSetVisible(PanelGarageMafia, false)
	end
end
)
addEvent("PanelGarageMafia",true)
addEventHandler("PanelGarageMafia",getLocalPlayer(),function(p)
	guiSetVisible(PanelGarageMafia, true)
end)

addEvent("PanelGarageMafiaClose",true)
addEventHandler("PanelGarageMafiaClose",getLocalPlayer(),function(p)
	guiSetVisible(PanelGarageMafia, false)
end)

PanelGarageMafiaVorood = guiCreateStaticImage(sx*0.445, sy*0.33, sx*0.11, sy*0.25, "Files/BoxMini.png", false) -- PanelGarageMafiaVorood
guiSetVisible(PanelGarageMafiaVorood, false)

GarageVoroodName = guiCreateLabel(0.0, 0.075 ,1, 0.17, "4LifeMTA Garage", true, PanelGarageMafiaVorood) -- GarageVoroodName
guiLabelSetHorizontalAlign(GarageVoroodName,"center")

DokmeBastanVorood = guiCreateButton(sx*0.01, sy*0.19, sx*0.09, sy*0.04, "Bastan", false,PanelGarageMafiaVorood) -- Dokme Bastan
guiSetProperty(DokmeBastanVorood, "HoverTextColour", "FFFE0000" )
guiSetProperty(DokmeBastanVorood, "NormalTextColour", "FFFE0000")

DokmeVorood = guiCreateButton(sx*0.01, sy*0.14, sx*0.09, sy*0.0425, "Vorood", false,PanelGarageMafiaVorood) -- DokmeVorood
guiSetProperty(DokmeVorood, "HoverTextColour", "FF00FF00" )
guiSetProperty(DokmeVorood, "NormalTextColour", "FF00FF00")

local FontGV = guiCreateFont("IranSans.ttf", 14)
guiSetFont(DokmeBastanVorood, FontGV)
guiSetFont(DokmeVorood, FontGV)
guiSetFont(GarageVoroodName, FontGV)

addEventHandler("onClientGUIClick", getRootElement(),
function ()				
    if source == DokmeBastanVorood then
        guiSetVisible(PanelGarageMafiaVorood, false)
   	elseif source == DokmeVorood then
		triggerServerEvent("VoroodBeGarage",getLocalPlayer(),getLocalPlayer())
		guiSetVisible(PanelGarageMafiaVorood, false)
	end
end
)
addEvent("PanelGarageMafiaVorood",true)
addEventHandler("PanelGarageMafiaVorood",getLocalPlayer(),function(p)
	guiSetVisible(PanelGarageMafiaVorood, true)
end)

addEvent("PanelGarageMafiaVoroodClose",true)
addEventHandler("PanelGarageMafiaVoroodClose",getLocalPlayer(),function(p)
	guiSetVisible(PanelGarageMafiaVorood, false)
end)

---------------------------------------------------- Shop -----------------------------------------------------

PanelShopGarageMafia = guiCreateStaticImage(sx*0.385, sy*0.225, sx*0.22, sy*0.55, "Files/BoxMini.png", false) -- PanelShopGarageMafia
guiSetVisible(PanelShopGarageMafia, false)

GarageShopName = guiCreateLabel(0.0, 0.05 ,1, 0.17, "Vehicle Shop", true, PanelShopGarageMafia) -- GarageShopName
guiLabelSetHorizontalAlign(GarageShopName,"center")

DokmeBastanShopGarage = guiCreateButton(sx*0.19, sy*0.025, sx*0.02, sy*0.035, "X", false,PanelShopGarageMafia) -- DokmeBastanShopGarage
guiSetProperty(DokmeBastanShopGarage, "HoverTextColour", "FFFE0000" )
guiSetProperty(DokmeBastanShopGarage, "NormalTextColour", "FFFE0000")

RemingtonShop = guiCreateButton(sx*0.036, sy*0.13, sx*0.15, sy*0.05, "Remington : 500k", false,PanelShopGarageMafia)
guiSetProperty(RemingtonShop, "HoverTextColour", "FF00FF00" )
guiSetProperty(RemingtonShop, "NormalTextColour", "FF00FF00")

GClassShop = guiCreateButton(sx*0.036, sy*0.19, sx*0.15, sy*0.05, "G-Class : 5000", false,PanelShopGarageMafia)
guiSetProperty(GClassShop, "HoverTextColour", "FFFFFF00" )
guiSetProperty(GClassShop, "NormalTextColour", "FFFFFF00")

LinerunnerShop = guiCreateButton(sx*0.036, sy*0.25, sx*0.15, sy*0.05, "Linerunner : 500", false,PanelShopGarageMafia)
guiSetProperty(LinerunnerShop, "HoverTextColour", "FFFFFF00" )
guiSetProperty(LinerunnerShop, "NormalTextColour", "FFFFFF00")

BenzSLRShop = guiCreateButton(sx*0.036, sy*0.31, sx*0.15, sy*0.05, "Benz-SLR : 20Mil", false,PanelShopGarageMafia)
guiSetProperty(BenzSLRShop, "HoverTextColour", "FF00FF00" )
guiSetProperty(BenzSLRShop, "NormalTextColour", "FF00FF00")

BuggatiShop = guiCreateButton(sx*0.036, sy*0.37, sx*0.15, sy*0.05, "Buggati : 25Mil", false,PanelShopGarageMafia)
guiSetProperty(BuggatiShop, "HoverTextColour", "FF00FF00" )
guiSetProperty(BuggatiShop, "NormalTextColour", "FF00FF00")

SavannaShop = guiCreateButton(sx*0.036, sy*0.43, sx*0.15, sy*0.05, "Savanna : 750k", false,PanelShopGarageMafia)
guiSetProperty(SavannaShop, "HoverTextColour", "FF00FF00" )
guiSetProperty(SavannaShop, "NormalTextColour", "FF00FF00")

local FontGBiggerN = guiCreateFont("IranSans.ttf", 20)
guiSetFont(GarageShopName, FontGBiggerN)
guiSetFont(DokmeBastanShopGarage, FontGBig)
guiSetFont(RemingtonShop, FontGBigger)
guiSetFont(GClassShop, FontGBigger)
guiSetFont(LinerunnerShop, FontGBigger)
guiSetFont(BenzSLRShop, FontGBigger)
guiSetFont(BuggatiShop, FontGBigger)
guiSetFont(SavannaShop, FontGBigger)

addEventHandler("onClientGUIClick", getRootElement(),
function ()				
    if source == DokmeBastanShopGarage then
        guiSetVisible(PanelShopGarageMafia, false)
		showCursor(false)
	elseif source == DokmeVehicle then
		guiSetVisible(PanelMyMafia, false)
		guiSetVisible(PanelShopGarageMafia, true)
		showCursor(true)
	elseif source == DokmeSetting then
		guiSetVisible(PanelMyMafia, false)
		guiSetVisible(PanelSettingMafia, true)
		showCursor(true)
	elseif source == DokmePardakhtMat then
		triggerServerEvent("PardakhtMat",getLocalPlayer(),getLocalPlayer())
		guiSetVisible(PanelMyMafia, false)
		showCursor(false)
   	elseif source == RemingtonShop then
		triggerServerEvent("RemingtonShop",getLocalPlayer(),getLocalPlayer())
		guiSetVisible(PanelShopGarageMafia, false)
		showCursor(false)
   	elseif source == GClassShop then
		triggerServerEvent("GClassShop",getLocalPlayer(),getLocalPlayer())
		guiSetVisible(PanelShopGarageMafia, false)
		showCursor(false)
   	elseif source == LinerunnerShop then
		triggerServerEvent("LinerunnerShop",getLocalPlayer(),getLocalPlayer())
		guiSetVisible(PanelShopGarageMafia, false)
		showCursor(false)
   	elseif source == BenzSLRShop then
		triggerServerEvent("BenzSLRShop",getLocalPlayer(),getLocalPlayer())
		guiSetVisible(PanelShopGarageMafia, false)
		showCursor(false)
   	elseif source == BuggatiShop then
		triggerServerEvent("BuggatiShop",getLocalPlayer(),getLocalPlayer())
		guiSetVisible(PanelShopGarageMafia, false)
		showCursor(false)
   	elseif source == SavannaShop then
		triggerServerEvent("SavannaShop",getLocalPlayer(),getLocalPlayer())
		guiSetVisible(PanelShopGarageMafia, false)
		showCursor(false)
	end
end
)

---------------------------------------------------- Shop ----------------------------------------------------- 

---------------------------------------------------- Setting ----------------------------------------------------- 

PanelSettingMafia = guiCreateStaticImage(sx*0.385, sy*0.225, sx*0.22, sy*0.55, "Files/BoxMini.png", false) -- PanelSettingMafia
guiSetVisible(PanelSettingMafia, false)

SettingName = guiCreateLabel(0.0, 0.05 ,1, 0.17, "Mafia Setting", true, PanelSettingMafia) -- SettingName
guiLabelSetHorizontalAlign(SettingName,"center")

DokmeBastanSetting = guiCreateButton(sx*0.19, sy*0.025, sx*0.02, sy*0.035, "X", false,PanelSettingMafia) -- DokmeBastanSetting
guiSetProperty(DokmeBastanSetting, "HoverTextColour", "FFFE0000" )
guiSetProperty(DokmeBastanSetting, "NormalTextColour", "FFFE0000")

DokmeTamdidMafia = guiCreateButton(sx*0.036, sy*0.13, sx*0.15, sy*0.05, "Tamdid Mafia", false,PanelSettingMafia)
guiSetProperty(DokmeTamdidMafia, "HoverTextColour", "FF00FF00" )
guiSetProperty(DokmeTamdidMafia, "NormalTextColour", "FF00FF00")

DokmeSlot10 = guiCreateButton(sx*0.036, sy*0.19, sx*0.15, sy*0.05, "Slot Mafia 10 Nafare 2000G", false,PanelSettingMafia)
guiSetProperty(DokmeSlot10, "HoverTextColour", "FFFFFF00" )
guiSetProperty(DokmeSlot10, "NormalTextColour", "FFFFFF00")

DokmeSlot25 = guiCreateButton(sx*0.036, sy*0.25, sx*0.15, sy*0.05, "Slot Mafia 25 Nafare 5000G", false,PanelSettingMafia)
guiSetProperty(DokmeSlot25, "HoverTextColour", "FFFFFF00" )
guiSetProperty(DokmeSlot25, "NormalTextColour", "FFFFFF00")

guiSetFont(SettingName, FontGBiggerN)
guiSetFont(DokmeBastanSetting, FontGBig)
guiSetFont(DokmeTamdidMafia, guiCreateFont("IranSans.ttf",9))
guiSetFont(DokmeSlot10, guiCreateFont("IranSans.ttf",11))
guiSetFont(DokmeSlot25, guiCreateFont("IranSans.ttf",11))

addEvent("GetSettingMafia",true)
addEventHandler("GetSettingMafia",getLocalPlayer(),function(p,TimeMafia,SlotMafia)
	guiSetText(DokmeTamdidMafia,"Tamdid Mafia 2000G ("..TimeMafia.." h + 720)")
	if TimeMafia <= 24 then
		guiSetEnabled(DokmeTamdidMafia,true)
	elseif TimeMafia >= 25 then
		guiSetEnabled(DokmeTamdidMafia,false)
	end
	if SlotMafia <= 9 then
		guiSetEnabled(DokmeSlot10,true)
	elseif SlotMafia >= 10 then
		guiSetEnabled(DokmeSlot10,false)
	end
	if SlotMafia <= 24 then
		guiSetEnabled(DokmeSlot25,true)
	elseif SlotMafia >= 25 then
		guiSetEnabled(DokmeSlot25,false)
	end
end)

addEventHandler("onClientGUIClick", getRootElement(),
function ()				
    if source == DokmeBastanSetting then
        guiSetVisible(PanelSettingMafia, false)
		showCursor(false)
	elseif source == DokmeSetting then
		guiSetVisible(PanelMyMafia, false)
		guiSetVisible(PanelSettingMafia, true)
		showCursor(true)
	elseif source == DokmeTamdidMafia then
		triggerServerEvent("TamdidMafia",getLocalPlayer(),getLocalPlayer())
		guiSetVisible(PanelSettingMafia,false)
		showCursor(false)
	elseif source == DokmeSlot10 then
		triggerServerEvent("Slot10",getLocalPlayer(),getLocalPlayer())
		guiSetVisible(PanelSettingMafia,false)
		showCursor(false)
	elseif source == DokmeSlot25 then
		triggerServerEvent("Slot25",getLocalPlayer(),getLocalPlayer())
		guiSetVisible(PanelSettingMafia,false)
		showCursor(false)
	end
end
)


---------------------------------------------------- Setting ----------------------------------------------------- 


---------------------------------------------------------------------------GarageMashin-------------------------------------------------------------------------------------------

------------------------------------------------------
---------- Code By Thunderking ----------
---------- Thunderking Always Is Here ----------