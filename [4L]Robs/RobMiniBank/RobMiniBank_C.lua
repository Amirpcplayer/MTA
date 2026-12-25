
-- -- -- -- -- -- -- -- -- -- -- -- [Thunderking] -- -- -- -- -- -- -- -- -- -- -- --
local screenW, screenH = guiGetScreenSize()

local BG = {}
local Timer = {}
local TimerTime = {}
local Prog = {}

addEvent("RobMiniBankStarted",true)
addEventHandler("RobMiniBankStarted",getLocalPlayer(),function(p,pl)
	BG[pl] = guiCreateStaticImage((screenW-400)/2,(screenH-1000)/2,400,55, "Files/Box.png", false)
	Timer[pl] = guiCreateLabel(0.0,0.15,1,0.6,"300s Ta Etmam Rob",true,BG[pl])
	guiLabelSetColor(Timer[pl],255,0,0,0)
	guiLabelSetHorizontalAlign(Timer[pl],"center")
	guiSetFont(Timer[pl],guiCreateFont("Files/Font.ttf", 25))
	setElementData(pl,"inRobMiniBank",true)
	Prog[pl] = 0 
	pls = pl
	setTimer(function()
		if getElementData(pls,"inRobMiniBank") == true then
			color = math.sin(getTickCount()/1750)*255
			guiLabelSetColor(Timer[pl],255,color,color)
			Prog[pls] = math.min(Prog[pls]+0.005,0.6) 
			_,Position,_ = interpolateBetween(0,0,0,0,-200,0,Prog[pls],"OutInBack") 
			guiSetPosition(BG[pls],(screenW-400)/2,(screenH-1000)/2-Position)
		end
	end,0,0)
	TimeKamKonMiniBank()
	Alarm1()
end)

function Alarm1()
    AlarmS = playSound3D("Files/Alarm.mp3",1401.9,-1628.8,12.7)
    setSoundVolume(AlarmS, 0.1)
    setSoundMinDistance(AlarmS, 0)
    setSoundMaxDistance(AlarmS, 100)
end

function TimeKamKonMiniBank()
	if getElementData(localPlayer,"inRobMiniBank") == true then
		if TimerTime[localPlayer] == nil then
			TimerTime[localPlayer] = 300
		elseif TimerTime[localPlayer] == 0 then
			guiSetText(Timer[localPlayer],"0s Ta Etmam Rob")
			if getElementData(localPlayer,"inRobMiniBank") == true then
				if BG[localPlayer] then
					triggerServerEvent("RobMiniBankFinished",localPlayer,localPlayer)
					setElementData(localPlayer,"inRobMiniBank",false)
					Prog[localPlayer] = 0
					TimerTime[localPlayer] = 301
					destroyElement(BG[localPlayer])
				end
			end
		else
			TimerTime[localPlayer] = TimerTime[localPlayer]-1
			guiSetText(Timer[localPlayer],""..TimerTime[localPlayer].."s Ta Etmam Rob")
		end
		setTimer(TimeKamKonMiniBank,math.random(1000,1000),1)
	end
end
-- -- -- -- -- -- -- -- -- -- -- -- [Thunderking] -- -- -- -- -- -- -- -- -- -- -- --