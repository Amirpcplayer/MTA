local screenW,screenH = guiGetScreenSize()

--outputChatBox(screenW.."x"..screenH)

addEventHandler("onClientResourceStart", getResourceRootElement(),
function()
	guiSetInputMode("no_binds_when_editing")
end)

if screenW <= 1024 and screenH <= 768 then
	FontRage = guiCreateFont("assets/Font.ttf", 12)
	font0_rage = guiCreateFont("assets/Font.ttf", 11)
	font1_rage = guiCreateFont("assets/Font.ttf", 17)
	font2_rage = guiCreateFont("assets/Font.ttf", 9)
else
	FontRage = guiCreateFont("assets/Font.ttf", 12)
	font0_rage = guiCreateFont("assets/Font.ttf", 14)
	font1_rage = guiCreateFont("assets/Font.ttf", 20)
	font2_rage = guiCreateFont("assets/Font.ttf", 12)
end

function convertNumber( number )  
	local formatted = number  
	while true do      
		formatted, k = string.gsub( formatted, "^(-?%d+)(%d%d%d)", '%1,%2' )    
		if ( k==0 ) then      
			break   
		end  
	end  
	return formatted
end
CreateEventBackground = guiCreateStaticImage(0.20,0.10,0.60,0.80,"assets/BackGround.png",true)
guiBringToFront ( CreateEventBackground )
NameEdit = guiCreateEdit(0.13, 0.11, 0.3, 0.04, "", true, CreateEventBackground)
PrizeEdit = guiCreateEdit(0.6, 0.82, 0.3, 0.04, "", true, CreateEventBackground)
DescriptionEdit = guiCreateEdit(0.13, 0.82, 0.3, 0.04, "", true, CreateEventBackground)
NormalType = true 
AdminNeededType = false
Normal = guiCreateRadioButton(0.5, 0.11, 0.25, 0.04, "Normal", false, CreateEventBackground)
AdminNeeded = guiCreateRadioButton(0.7, 0.11, 0.25, 0.04, "Admin Needed", false, CreateEventBackground)
guiRadioButtonSetSelected( Normal, true )
TypeLable = guiCreateLabel(0.06, 0.18, 0.24, 0.08, "Type:",true ,CreateEventBackground )
RaceType = guiCreateStaticImage(0.1+0.05, 0.22, 0.15, 0.15, "assets/Race.png", true,CreateEventBackground)
DuelType = guiCreateStaticImage(0.3+0.05, 0.22, 0.15, 0.15, "assets/duel.png", true,CreateEventBackground)
LCSType = guiCreateStaticImage(0.3+0.2+0.05, 0.22, 0.15, 0.15, "assets/LCS.png", true,CreateEventBackground)
PaintballType = guiCreateStaticImage(0.3+0.4+0.05, 0.22, 0.15, 0.15, "assets/paintball.png", true,CreateEventBackground)
DerbyType = guiCreateStaticImage(0.1+0.05, 0.45, 0.15, 0.15, "assets/derby.png", true,CreateEventBackground)
DiceType = guiCreateStaticImage(0.3+0.05, 0.45, 0.13, 0.13, "assets/dice.png", true,CreateEventBackground)
FirstKillType = guiCreateStaticImage(0.3+0.2+0.05, 0.45, 0.13, 0.13, "assets/first.png", true,CreateEventBackground)
StuntType = guiCreateStaticImage(0.3+0.4+0.05, 0.45, 0.13, 0.13, "assets/stunt.png", true,CreateEventBackground)
ParkourType = guiCreateStaticImage(0.1+0.05, 0.65, 0.13, 0.13, "assets/parkour.png", true,CreateEventBackground)
WarType = guiCreateStaticImage(0.3+0.05, 0.65, 0.13, 0.13, "assets/war.png", true,CreateEventBackground)
HideType = guiCreateStaticImage(0.3+0.2+0.05, 0.65, 0.13, 0.13, "assets/hide.png", true,CreateEventBackground)
CustomType = guiCreateStaticImage(0.3+0.4+0.05, 0.67, 0.10, 0.10, "assets/custom.png", true,CreateEventBackground)


NameLabel = guiCreateLabel(0.07, 0.11, 0.27, 0.08, "Name:", true, CreateEventBackground)
PrizeLabel = guiCreateLabel(0.54, 0.82, 0.24, 0.08, "Prize:", true, CreateEventBackground)
DescriptionLabel = guiCreateLabel(0.08, 0.82, 0.3, 0.05, "Info:", true, CreateEventBackground)

RaceInfo = guiCreateLabel(0.205, 0.20, 0.3, 0.05, "Race", true, CreateEventBackground)
DuelInfo = guiCreateLabel(0.405, 0.20, 0.3, 0.05, "Duel", true, CreateEventBackground)
LCSInfo = guiCreateLabel(0.405+0.205, 0.20, 0.3, 0.05, "LCS", true, CreateEventBackground)
PaintballInfo = guiCreateLabel(0.405+0.405, 0.20, 0.3, 0.05, "Paintball", true, CreateEventBackground)

DerbyInfo = guiCreateLabel(0.205, 0.41, 0.3, 0.05, "Derby", true, CreateEventBackground)
DiceInfo = guiCreateLabel(0.405 -0.01, 0.41, 0.3, 0.05, "Dice", true, CreateEventBackground)
FirstKillInfo = guiCreateLabel(0.405+0.205-0.01, 0.41, 0.3, 0.05, "First Kill", true, CreateEventBackground)
StuntInfo = guiCreateLabel(0.405+0.405-0.01, 0.41, 0.3, 0.05, "Stunt", true, CreateEventBackground)

ParkourInfo = guiCreateLabel(0.205-0.01, 0.61, 0.3, 0.05, "Parkour", true, CreateEventBackground)
WarInfo = guiCreateLabel(0.405 -0.01, 0.61, 0.3, 0.05, "War", true, CreateEventBackground)
HideInfo = guiCreateLabel(0.405+0.205-0.01, 0.61, 0.3, 0.05, "Hide", true, CreateEventBackground)
CustomInfo = guiCreateLabel(0.405+0.405-0.04, 0.61, 0.3, 0.05, "Custom", true, CreateEventBackground)

CheckRace = guiCreateStaticImage(0.6, 0.6, 0.3, 0.3, "assets/check.png", true,RaceType)
CheckDuel = guiCreateStaticImage(0.7, 0.6, 0.3, 0.3, "assets/check.png", true,DuelType)
CheckLCS = guiCreateStaticImage(0.73, 0.6, 0.3, 0.3, "assets/check.png", true,LCSType)
CheckPaintball = guiCreateStaticImage(0.73, 0.6, 0.3, 0.3, "assets/check.png", true,PaintballType)

CheckDerby = guiCreateStaticImage(0.6, 0.67, 0.3, 0.3, "assets/check.png", true,DerbyType)
CheckDice = guiCreateStaticImage(0.7, 0.67, 0.3, 0.3, "assets/check.png", true,DiceType)
CheckFirstKill = guiCreateStaticImage(0.73, 0.67, 0.3, 0.3, "assets/check.png", true,FirstKillType)
CheckStunt = guiCreateStaticImage(0.73, 0.67, 0.3, 0.3, "assets/check.png", true,StuntType)

CheckParkour = guiCreateStaticImage(0.6, 0.75, 0.3, 0.3, "assets/check.png", true,ParkourType)
CheckWar = guiCreateStaticImage(0.7, 0.75, 0.3, 0.3, "assets/check.png", true,WarType)
CheckHide = guiCreateStaticImage(0.73, 0.75, 0.3, 0.3, "assets/check.png", true,HideType)
CheckCustom = guiCreateStaticImage(0.65, 0.65, 0.4, 0.4, "assets/check.png", true,CustomType)
guiSetProperty(CreateEventBackground,"Visible","false")
guiSetVisible(CheckRace ,false)
guiSetVisible(CheckDuel ,false)
guiSetVisible(CheckLCS ,false)
guiSetVisible(CheckPaintball ,false)
guiSetVisible(CheckDerby ,false)
guiSetVisible(CheckFirstKill ,false)
guiSetVisible(CheckStunt ,false)
guiSetVisible(CheckParkour ,false)
guiSetVisible(CheckWar ,false)
guiSetVisible(CheckHide ,false)
guiSetVisible(CheckCustom ,false)
guiSetVisible(CheckDice ,false)

local Type = ""

addEventHandler("onClientGUIClick", root, function()
	if source == RaceType then
		guiSetVisible(CheckRace ,true)
		guiSetVisible(CheckDuel ,false)
		guiSetVisible(CheckLCS ,false)
		guiSetVisible(CheckPaintball ,false)
		guiSetVisible(CheckDerby ,false)
		guiSetVisible(CheckFirstKill ,false)
		guiSetVisible(CheckStunt ,false)
		guiSetVisible(CheckParkour ,false)
		guiSetVisible(CheckWar ,false)
		guiSetVisible(CheckHide ,false)
		guiSetVisible(CheckCustom ,false)
		guiSetVisible(CheckDice ,false)
		Type = "Race"
	elseif source == DuelType then 
		guiSetVisible(CheckRace ,false)
		guiSetVisible(CheckDuel ,true)
		guiSetVisible(CheckLCS ,false)
		guiSetVisible(CheckPaintball ,false)
		guiSetVisible(CheckDerby ,false)
		guiSetVisible(CheckFirstKill ,false)
		guiSetVisible(CheckStunt ,false)
		guiSetVisible(CheckParkour ,false)
		guiSetVisible(CheckWar ,false)
		guiSetVisible(CheckHide ,false)
		guiSetVisible(CheckCustom ,false)
		guiSetVisible(CheckDice ,false)
		Type = "Duel"
	elseif source == LCSType then 
		guiSetVisible(CheckRace ,false)
		guiSetVisible(CheckDuel ,false)
		guiSetVisible(CheckLCS ,true)
		guiSetVisible(CheckPaintball ,false)
		guiSetVisible(CheckDerby ,false)
		guiSetVisible(CheckFirstKill ,false)
		guiSetVisible(CheckStunt ,false)
		guiSetVisible(CheckParkour ,false)
		guiSetVisible(CheckWar ,false)
		guiSetVisible(CheckHide ,false)
		guiSetVisible(CheckCustom ,false)
		guiSetVisible(CheckDice ,false)
		Type = "LCS"
	elseif source == PaintballType then 
		guiSetVisible(CheckRace ,false)
		guiSetVisible(CheckDuel ,false)
		guiSetVisible(CheckLCS ,false)
		guiSetVisible(CheckPaintball ,true)
		guiSetVisible(CheckDerby ,false)
		guiSetVisible(CheckFirstKill ,false)
		guiSetVisible(CheckStunt ,false)
		guiSetVisible(CheckParkour ,false)
		guiSetVisible(CheckWar ,false)
		guiSetVisible(CheckHide ,false)
		guiSetVisible(CheckCustom ,false)
		guiSetVisible(CheckDice ,false)
		Type = "Paintball"
	elseif source == DerbyType then 
		guiSetVisible(CheckRace ,false)
		guiSetVisible(CheckDuel ,false)
		guiSetVisible(CheckLCS ,false)
		guiSetVisible(CheckPaintball ,false)
		guiSetVisible(CheckDerby ,true)
		guiSetVisible(CheckFirstKill ,false)
		guiSetVisible(CheckStunt ,false)
		guiSetVisible(CheckParkour ,false)
		guiSetVisible(CheckWar ,false)
		guiSetVisible(CheckHide ,false)
		guiSetVisible(CheckCustom ,false)
		guiSetVisible(CheckDice ,false)
		Type = "Derby"
	elseif source == DiceType then 
		guiSetVisible(CheckRace ,false)
		guiSetVisible(CheckDuel ,false)
		guiSetVisible(CheckLCS ,false)
		guiSetVisible(CheckPaintball ,false)
		guiSetVisible(CheckDerby ,false)
		guiSetVisible(CheckFirstKill ,false)
		guiSetVisible(CheckStunt ,false)
		guiSetVisible(CheckParkour ,false)
		guiSetVisible(CheckWar ,false)
		guiSetVisible(CheckHide ,false)
		guiSetVisible(CheckCustom ,false)
		guiSetVisible(CheckDice ,true)
		Type = "Dice"
	elseif source == FirstKillType then 
		guiSetVisible(CheckRace ,false)
		guiSetVisible(CheckDuel ,false)
		guiSetVisible(CheckLCS ,false)
		guiSetVisible(CheckPaintball ,false)
		guiSetVisible(CheckDerby ,false)
		guiSetVisible(CheckFirstKill ,true)
		guiSetVisible(CheckStunt ,false)
		guiSetVisible(CheckParkour ,false)
		guiSetVisible(CheckWar ,false)
		guiSetVisible(CheckHide ,false)
		guiSetVisible(CheckCustom ,false)
		guiSetVisible(CheckDice ,false)
		Type = "FirstKill"
	elseif source == StuntType then 
		guiSetVisible(CheckRace ,false)
		guiSetVisible(CheckDuel ,false)
		guiSetVisible(CheckLCS ,false)
		guiSetVisible(CheckPaintball ,false)
		guiSetVisible(CheckDerby ,false)
		guiSetVisible(CheckFirstKill ,false)
		guiSetVisible(CheckStunt ,true)
		guiSetVisible(CheckParkour ,false)
		guiSetVisible(CheckWar ,false)
		guiSetVisible(CheckHide ,false)
		guiSetVisible(CheckCustom ,false)
		guiSetVisible(CheckDice ,false)
		Type = "Stunt"
	elseif source == ParkourType then 
		guiSetVisible(CheckRace ,false)
		guiSetVisible(CheckDuel ,false)
		guiSetVisible(CheckLCS ,false)
		guiSetVisible(CheckPaintball ,false)
		guiSetVisible(CheckDerby ,false)
		guiSetVisible(CheckFirstKill ,false)
		guiSetVisible(CheckStunt ,false)
		guiSetVisible(CheckParkour ,true)
		guiSetVisible(CheckWar ,false)
		guiSetVisible(CheckHide ,false)
		guiSetVisible(CheckCustom ,false)
		guiSetVisible(CheckDice ,false)
		Type = "Parkour"
	elseif source == WarType then 
		guiSetVisible(CheckRace ,false)
		guiSetVisible(CheckDuel ,false)
		guiSetVisible(CheckLCS ,false)
		guiSetVisible(CheckPaintball ,false)
		guiSetVisible(CheckDerby ,false)
		guiSetVisible(CheckFirstKill ,false)
		guiSetVisible(CheckStunt ,false)
		guiSetVisible(CheckParkour ,false)
		guiSetVisible(CheckWar ,true)
		guiSetVisible(CheckHide ,false)
		guiSetVisible(CheckCustom ,false)
		guiSetVisible(CheckDice ,false)
		Type = "war"
	elseif source == HideType then 
		guiSetVisible(CheckRace ,false)
		guiSetVisible(CheckDuel ,false)
		guiSetVisible(CheckLCS ,false)
		guiSetVisible(CheckPaintball ,false)
		guiSetVisible(CheckDerby ,false)
		guiSetVisible(CheckFirstKill ,false)
		guiSetVisible(CheckStunt ,false)
		guiSetVisible(CheckParkour ,false)
		guiSetVisible(CheckWar ,false)
		guiSetVisible(CheckHide ,true)
		guiSetVisible(CheckCustom ,false)
		guiSetVisible(CheckDice ,false)
		Type = "Hide And Seek"
	elseif source == CustomType then 
		guiSetVisible(CheckRace ,false)
		guiSetVisible(CheckDuel ,false)
		guiSetVisible(CheckLCS ,false)
		guiSetVisible(CheckPaintball ,false)
		guiSetVisible(CheckDerby ,false)
		guiSetVisible(CheckFirstKill ,false)
		guiSetVisible(CheckStunt ,false)
		guiSetVisible(CheckParkour ,false)
		guiSetVisible(CheckWar ,false)
		guiSetVisible(CheckHide ,false)
		guiSetVisible(CheckCustom ,true)
		guiSetVisible(CheckDice ,false)
		Type = "Custom"
	end


end)


guiSetFont(DerbyInfo, FontRage)
guiSetFont(WarInfo, FontRage)
guiSetFont(HideInfo, FontRage)
guiSetFont(CustomInfo, FontRage)
guiSetFont(ParkourInfo, FontRage)
guiSetFont(DiceInfo, FontRage)
guiSetFont(FirstKillInfo, FontRage)
guiSetFont(StuntInfo, FontRage)
guiSetFont(RaceInfo, FontRage)
guiSetFont(DuelInfo, FontRage)
guiSetFont(LCSInfo, FontRage)
guiSetFont(PaintballInfo	, FontRage)
guiSetFont(PrizeLabel, FontRage)
guiSetFont(DescriptionLabel, FontRage)
guiSetFont(NameLabel, FontRage)


CECreateButton = guiCreateStaticImage(0.3+0.3+0.05, 0.87, 0.08, 0.08, "assets/confirm.png", true,CreateEventBackground)

CECloseButton = guiCreateStaticImage(0.3+0.5+0.05, 0.89, 0.06, 0.06, "assets/close.png", true,CreateEventBackground)

guiSetFont(CECloseButton, "default-bold-small")
guiSetProperty(CECloseButton, "NormalTextColour", "FFFD0005")
guiSetFont(CECreateButton, "default-bold-small")
guiSetProperty(CECreateButton, "NormalTextColour", "FF03FB15")


-- /event

EventBG = guiCreateStaticImage(0.37, 0.20, 0.27, 0.60, "bg1.png", true)

EventNameLabel = guiCreateLabel(0.03, 0.10, 0.94, 0.06, "Name:", true, EventBG)
guiSetFont(EventNameLabel, font0_rage)
EventPrizeLabel = guiCreateLabel(0.03, 0.20, 0.94, 0.06, "Prize:", true, EventBG)
guiSetFont(EventPrizeLabel, font0_rage)
EventOrganizerLabel = guiCreateLabel(0.03, 0.30, 0.94, 0.06, "Organizer:", true, EventBG)
guiSetFont(EventOrganizerLabel, font0_rage)
EventPlayersLabel = guiCreateLabel(0.03, 0.40, 0.94, 0.06, "Players:", true, EventBG)
guiSetFont(EventPlayersLabel, font0_rage)
DescLabel = guiCreateLabel(0.03, 0.50, 0.94, 0.06, "Description:", true, EventBG)
guiSetFont(DescLabel, font0_rage)
EventTypeLabel = guiCreateLabel(0.3, 0.40, 0.94, 0.06, "", true, EventBG)
guiSetFont(EventTypeLabel, font0_rage)
EventDesc = guiCreateMemo(0.03, 0.57, 0.94, 0.21, "", true, EventBG)
guiMemoSetReadOnly(EventDesc, true)
TopLabel = guiCreateLabel(0.03, 0.01, 0.94, 0.09, "Event", true, EventBG)
guiSetFont(TopLabel, font1_rage)
guiLabelSetHorizontalAlign(TopLabel, "center", false)
guiLabelSetVerticalAlign(TopLabel, "center")
EventJoin = guiCreateButton(0.06, 0.77, 0.31, 0.08, "Join", true, EventBG)
guiSetFont(EventJoin, font2_rage)
guiSetProperty(EventJoin, "NormalTextColour", "FFFE0000")
guiSetProperty(EventJoin, "HoverTextColour", "FFFE0000")
guiSetProperty(EventJoin, "NormalTextColour", "FFFEFEFE")
EventClose = guiCreateButton(0.64, 0.87, 0.31, 0.08, "Close", true, EventBG)
guiSetFont(EventClose, font2_rage)
guiSetProperty(EventClose, "NormalTextColour", "FFFEFEFE")
JoinStatus = guiCreateLabel(0.06, 0.82, 0.39, 0.1, "Close Event", true, EventBG)
guiSetFont(JoinStatus, "default-bold-small")
guiLabelSetColor(JoinStatus, 254, 41, 46)

guiSetProperty(EventBG,"Visible","False")


addEvent("ShowCreateEventPage",true)
addEventHandler("ShowCreateEventPage",getLocalPlayer(),function(thePlayer)
	if ( thePlayer == getLocalPlayer() ) then
		guiSetProperty(CreateEventBackground,"Visible","True")
		showCursor(true)
		
		guiSetText(NameEdit,"")
		guiSetText(PrizeEdit,"")
		guiSetText(DescriptionEdit,"")
	end
end)


addEvent("CloseEventPanel",true)
addEventHandler("CloseEventPanel",getLocalPlayer(),function(thePlayer)
	if ( thePlayer == getLocalPlayer() ) then
		guiSetProperty(CreateEventBackground,"Visible","False")
		showCursor(false)
		
		guiSetText(NameEdit,"")
		guiSetText(PrizeEdit,"")
		guiSetText(DescriptionEdit,"")
	end
end)


addEvent("events:CloseEventPage",true)
addEventHandler("events:CloseEventPage",getLocalPlayer(),function(thePlayer)
	guiSetProperty(EventBG,"Visible","False")
	showCursor(false)
end)

addEvent("events:JoinBastas",true)
addEventHandler("events:JoinBastas",getLocalPlayer(),function(thePlayer)
	guiSetText(JoinStatus,"Close Event!")
end)

addEvent("events:RefreshPlayersForEveryone",true)
addEventHandler("events:RefreshPlayersForEveryone",getRootElement(),function(thePlayer,PlayersNumber2)
	guiSetText(EventPlayersLabel,"Players: "..PlayersNumber2.." Nafar")
end)



addEvent("showEventPageForPlayer",true)
addEventHandler("showEventPageForPlayer",getLocalPlayer(),function(thePlayer,EName,EPrize,EDesc,EOrg,EORGName,OrganizerID,PlayersNumber,TypeE)
	guiSetProperty(EventBG,"Visible","True")
	showCursor(true)
	--guiSetText(EventTypeLabel,"Type :"..TypeE)
	guiSetText(EventOrganizerLabel,"Organizer: "..EORGName.." ("..OrganizerID..")")
	guiSetText(EventNameLabel,"Name: "..EName)
	guiSetText(EventPrizeLabel,"Prize: $"..convertNumber(EPrize))
	guiSetText(EventPlayersLabel,"Players: "..PlayersNumber.." Nafar")
	guiSetText(EventDesc,EDesc)
	
	guiSetText(JoinStatus,"")
end)

function ClickSound()
	local TempSound = playSound("assets/Click.mp3",false)
	--setSoundVolume(TempSound,1.00)
end

addEventHandler("onClientGUIClick",getRootElement(),function()
	if source == CECloseButton then
		ClickSound()
		guiSetProperty(CreateEventBackground,"Visible","False")
		showCursor(false)
		guiSetText(NameEdit,"")
		guiSetText(PrizeEdit,"")
		guiSetText(DescriptionEdit,"")
	elseif source == CECreateButton then
		local EName = guiGetText(NameEdit)
		local EPrize = guiGetText(PrizeEdit)
		local EDesc = guiGetText(DescriptionEdit)
		if #EName >= 1 and not string.find(EName," ") then
			if tonumber(EPrize) and tonumber(EPrize) >= 5000 then
				if #EDesc >= 1 then
					triggerServerEvent("createEvent",getLocalPlayer(),getLocalPlayer(),EName,EPrize,EDesc,Type)
				else
					exports["[4L]Notification"]:addNotification("Lotfan Description Event Ra Entekhab Konid!","warning")
				end
			else
				exports["[4L]Notification"]:addNotification("Jayeze Event Hade Aghal Bayad $5,000 Bashad!","warning")
			end
		else
			exports["[4L]Notification"]:addNotification("Lotfan Esme Event Ra Entekhab Konid!","warning")
		end
	elseif source == EventJoin then
		triggerServerEvent("onPlayerJoinEvent",getLocalPlayer(),getLocalPlayer())
	elseif source == EventClose then
		guiSetProperty(EventBG,"Visible","False")
		showCursor(false)
	end
end)
--EventLogo = guiCreateStaticImage(0.33, 0.30, 0.34, 0.17, "assets/Event.png", true)    

local g_Window = nil

addEvent("showEventAnimation",true)
addEventHandler("showEventAnimation",getLocalPlayer(),
function (t)
	if g_Window then return end
	
	g_Window = {}
	
	local screenWidth, screenHeight = guiGetScreenSize()
	g_Window.windowWidth, g_Window.windowHeight = 340, 170
	local left = screenWidth/2 - g_Window.windowWidth/2
	local top = screenHeight/2 - g_Window.windowHeight/2
	
	g_Window.window = guiCreateStaticImage(left, top, g_Window.windowWidth, g_Window.windowHeight, "assets/event.png", false)    
	playSound("assets/sound.mp3",false)
	--g_Window.closeBtn = guiCreateButton(320, 285, 75, 23, "Close", false, g_Window.window)
	
	guiSetEnabled(g_Window.window, false)
	guiSetVisible(g_Window.window, false)
	
	g_Window.startTime = getTickCount()
	g_Window.startSize = {0, 0}
	g_Window.endSize = {g_Window.windowWidth, g_Window.windowHeight}
	g_Window.endTime = g_Window.startTime + 1500
	addEventHandler("onClientRender", getRootElement(), popWindowUp)
end)

function on_closeBtn_clicked()

	if not g_Window then return end
	
	guiSetEnabled(g_Window.window, false)
	
	local screenWidth, screenHeight = guiGetScreenSize()
	local posX, posY = guiGetPosition(g_Window.window, false)
	
	g_Window.startTime = getTickCount()
	g_Window.startSize = {g_Window.windowWidth, g_Window.windowHeight}
	g_Window.startCenter = 
	{
		posX + g_Window.windowWidth/2,
		posY + g_Window.windowHeight/2,
	}
	
	g_Window.endSize = {0, 0}
	g_Window.endTime = g_Window.startTime + 1000
	g_Window.endCenter = 
	{
		screenWidth, 
		screenHeight
	}
	
	addEventHandler("onClientRender", getRootElement(), popWindowDown)
end

function popWindowUp()
	local now = getTickCount()
	local elapsedTime = now - g_Window.startTime
	local duration = g_Window.endTime - g_Window.startTime
	local progress = elapsedTime / duration
		
	local width, height, _ = interpolateBetween ( 
		g_Window.startSize[1], g_Window.startSize[2], 0, 
		g_Window.endSize[1], g_Window.endSize[2], 0, 
		progress, "OutInElastic") -- OutElastic
		
	guiSetSize(g_Window.window, width, height, false)
	
	local screenWidth, screenHeight = guiGetScreenSize()
	guiSetPosition(g_Window.window, screenWidth/2 - width/2, screenHeight/2 - height/2, false)
	
	if not guiGetVisible(g_Window.window) then
		guiSetVisible(g_Window.window, true)
		guiBringToFront(g_Window.window)
	end
	
	if now >= g_Window.endTime then
		guiSetEnabled(g_Window.window, true)
		
		guiBringToFront(g_Window.window)
		removeEventHandler("onClientRender", getRootElement(), popWindowUp)
		--addEventHandler("onClientGUIClick", g_Window.closeBtn, on_closeBtn_clicked, false)
		setTimer(on_closeBtn_clicked,850,1)
		--guiWindowSetMovable(g_Window.window, true)
	end
end

function popWindowDown()
	local now = getTickCount()
	local elapsedTime = now - g_Window.startTime
	local duration = g_Window.endTime - g_Window.startTime
	local progress = elapsedTime / duration
	
	local width, height, _ = interpolateBetween ( 
		g_Window.startSize[1], g_Window.startSize[2], 0, 
		g_Window.endSize[1], g_Window.endSize[2], 0, 
		progress, "InQuad")
		
	guiSetSize(g_Window.window, width, height, false)
	
	local centerX, centerY, _ = interpolateBetween ( 
		g_Window.startCenter[1], g_Window.startCenter[2], 0, 
		g_Window.endCenter[1], g_Window.endCenter[2], 0, 
		progress, "InQuad")
	
	guiSetPosition(g_Window.window, centerX - width/2, centerY - height/2, false)
	
	if now >= g_Window.endTime then
		removeEventHandler("onClientRender", getRootElement(), popWindowDown)
		destroyElement(g_Window.window)
		g_Window = nil
	end
end