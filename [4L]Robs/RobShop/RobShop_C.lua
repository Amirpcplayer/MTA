
-- -- -- -- -- -- -- -- -- -- -- -- [Thunderking] -- -- -- -- -- -- -- -- -- -- -- --

local screenW, screenH = guiGetScreenSize()

local BG = {}
local Timer = {}
local TimerTime = {}
local Prog = {}

addEvent("RobShopStarted",true)
addEventHandler("RobShopStarted",getLocalPlayer(),function(pl,StartRobPlayer)
	BG[pl] = guiCreateStaticImage((screenW-400)/2,(screenH-1000)/2,400,55, "Files/Box.png", false)
	Timer[pl] = guiCreateLabel(0.0,0.15,1,0.6,"180s Ta Etmam Rob",true,BG[pl])
	guiLabelSetColor(Timer[pl],255,0,0,0)
	guiLabelSetHorizontalAlign(Timer[pl],"center")
	guiSetFont(Timer[pl],guiCreateFont("Files/Font.ttf", 25))
	setElementData(pl,"inRobShop",true)
	Prog[pl] = 0 
	pls = pl
	setTimer(function()
		if getElementData(pls,"inRobShop") == true then
			color = math.sin(getTickCount()/1750)*255
			guiLabelSetColor(Timer[pl],255,color,color)
			Prog[pls] = math.min(Prog[pls]+0.005,0.6) 
			_,Position,_ = interpolateBetween(0,0,0,0,-200,0,Prog[pls],"OutInBack") 
			guiSetPosition(BG[pls],(screenW-400)/2,(screenH-1000)/2-Position)
		end
	end,0,0)
	TimeKamKonShop()
	if StartRobPlayer == 1 then
		AlarmS = playSound3D("Files/Alarm.mp3",605.15,-1507.2,14.1)
		setSoundVolume(AlarmS,0.1)
		setSoundMinDistance(AlarmS,0)
		setSoundMaxDistance(AlarmS,100)
	elseif StartRobPlayer == 2 then
		AlarmS = playSound3D("Files/Alarm.mp3",605.15+1219.25,-1507.2+113,14.1-1.5)
		setSoundVolume(AlarmS,0.1)
		setSoundMinDistance(AlarmS,0)
		setSoundMaxDistance(AlarmS,100)
	end
end)

function TimeKamKonShop()
	if getElementData(localPlayer,"inRobShop") == true then
		if TimerTime[localPlayer] == nil then
			TimerTime[localPlayer] = 180
		elseif TimerTime[localPlayer] == 0 then
			guiSetText(Timer[localPlayer],"0s Ta Etmam Rob")
			if getElementData(localPlayer,"inRobShop") == true then
				if BG[localPlayer] then
					triggerServerEvent("RobShopFinished",localPlayer,localPlayer)
					setElementData(localPlayer,"inRobShop",false)
					Prog[localPlayer] = 0
					TimerTime[localPlayer] = 181
					destroyElement(BG[localPlayer])
				end
			end
		else
			TimerTime[localPlayer] = TimerTime[localPlayer]-1
			guiSetText(Timer[localPlayer],""..TimerTime[localPlayer].."s Ta Etmam Rob")
		end
		setTimer(TimeKamKonShop,math.random(1000,1000),1)
	end
end

-- -- -- -- -- -- -- -- -- -- -- -- [Thunderking] -- -- -- -- -- -- -- -- -- -- -- --