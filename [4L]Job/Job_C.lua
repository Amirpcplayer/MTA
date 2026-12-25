addEventHandler("onClientResourceStart",getResourceRootElement(getThisResource()),function() 
  txd = engineLoadTXD("Object/Kolang.txd",337)
  engineImportTXD(txd,337)
  dff = engineLoadDFF("Object/Kolang.dff",337)
  engineReplaceModel(dff,337)
end)

local screenW, screenH = guiGetScreenSize()

local BG = {}
local Timer = {}
local TimerTime = {}
local Prog = {}

addEvent("JobYaqiStarted",true)
addEventHandler("JobYaqiStarted",getLocalPlayer(),function(p,pl)
	BG[pl] = guiCreateStaticImage((screenW-400)/2,(screenH-1000)/2,400,55, "Files/Box.png", false)
	Timer[pl] = guiCreateLabel(0.0,0.175,1,0.6,"120s For Next Location",true,BG[pl])
	guiLabelSetColor(Timer[pl],255,0,0,0)
	guiLabelSetHorizontalAlign(Timer[pl],"center")
	guiSetFont(Timer[pl],guiCreateFont("Files/Font.ttf",22))
	Prog[pl] = 0 
	pls = pl
	setTimer(function()
		if getElementData(pls,"inJobYaqigari") == true then
			color = math.sin(getTickCount()/1750)*255
			guiLabelSetColor(Timer[pl],255,255,-color)
			Prog[pls] = math.min(Prog[pls]+0.005,0.6) 
			_,Position,_ = interpolateBetween(0,0,0,0,-200,0,Prog[pls],"OutInBack") 
			guiSetPosition(BG[pls],(screenW-400)/2,(screenH-1000)/2-Position)
		end
	end,0,0)
	TimeKamKon()
end)

addEvent("BeMarkerResid",true)
addEventHandler("BeMarkerResid",getLocalPlayer(),function(p,pl)
	TimerTime[pl] = 121
end)

function TimeKamKon()
	if getElementData(localPlayer,"inJobYaqigari") == true then
		if TimerTime[localPlayer] == nil then
			TimerTime[localPlayer] = 120
		elseif TimerTime[localPlayer] == 0 then
			guiSetText(Timer[localPlayer],"0s For Next Location")
			if getElementData(localPlayer,"inJobYaqigari") == true then
				if BG[localPlayer] then
					triggerServerEvent("JobYaqiFinished",localPlayer,localPlayer)
					Prog[localPlayer] = 0
					TimerTime[localPlayer] = 121
					destroyElement(BG[localPlayer])
				end
			end
		else
			TimerTime[localPlayer] = TimerTime[localPlayer]-1
			guiSetText(Timer[localPlayer],""..TimerTime[localPlayer].."s For Next Location")
		end
		setTimer(TimeKamKon,math.random(1000,1000),1)
	end
end

BGInv = {}
LabelInv = {}
PositionInv = {}
ProgInv = {}
sx, sy = guiGetScreenSize()

BGInv[1] = guiCreateStaticImage(sx*0.8425,sy*0.25,sx*0.135,sy*0.525, "Files/BoxJobInv.png", false)
guiSetProperty(BGInv[1],"Visible","False")
LabelInv[1] = guiCreateLabel(0.0,0.0375,1,0.6,"Job Inventory",true,BGInv[1])
LabelInv[2] = guiCreateLabel(0.0,0.125,1,0.6,"Lamp = 0",true,BGInv[1])
LabelInv[3] = guiCreateLabel(0.0,0.2,1,0.6,"Sang = 0",true,BGInv[1])
LabelInv[4] = guiCreateLabel(0.0,0.275,1,0.6,"Oil = 0",true,BGInv[1])
LabelInv[5] = guiCreateLabel(0.0,0.35,1,0.6,"Raffin = 0",true,BGInv[1])

addEvent("PanelJobInv",true)
addEventHandler("PanelJobInv",getLocalPlayer(),function(player,pJobYaqigari,pJobMineri,pJobOil,pJobRaffin)
	local State = guiGetProperty(BGInv[1], "Visible")
	if State == "False" then 
		guiSetProperty(BGInv[1],"Visible","True")
		guiSetText(LabelInv[2],"Lamp = "..pJobYaqigari.."")
		guiSetText(LabelInv[3],"Sang = "..pJobMineri.."")
		guiSetText(LabelInv[4],"Oil = "..pJobOil.."")
		guiSetText(LabelInv[5],"Raffin = "..pJobRaffin.."")
		setElementData(player,"inJobInv",true)
		ProgInv[player] = 0
		PositionInv[player] = 0
		player = player
		setTimer(function()
			if getElementData(player,"inJobInv") == true then
				ProgInv[player] = math.min(ProgInv[player]+0.005,0.6) 
				_,PositionInv[player],_ = interpolateBetween(0,0,0,0,1500,0,ProgInv[player],"OutInBack") 
				guiSetPosition(BGInv[1],sx*0.8425,sy*1.05-PositionInv[player])
			end
		end,0,0)
		setTimer(function()
			ProgInv[player] = 0
			PositionInv[player] = 0
			setElementData(player,"inJobInv",false)
		end,2000,1)
		for i=1,#LabelInv do
			guiLabelSetHorizontalAlign(LabelInv[i],"center")
			guiSetFont(LabelInv[i],guiCreateFont("Files/Font.ttf", 20))
		end
	else
		player = player
		setElementData(player,"inJobInv",true)
		setTimer(function()
			if getElementData(player,"inJobInv") == true then
				ProgInv[player] = math.min(ProgInv[player]+0.002,0.6) 
				_,PositionInv[player],_ = interpolateBetween(0,0,0,0,-1500,0,ProgInv[player],"OutInBack") 
				guiSetPosition(BGInv[1],sx*0.8425,sy*0.25-PositionInv[player])
			end
		end,0,0)
		setTimer(function()
			guiSetProperty(BGInv[1],"Visible","False")
			setElementData(player,"inJobInv",false)
			ProgInv[player] = 0
			PositionInv[player] = 0
		end,2000,1)
	end
end)