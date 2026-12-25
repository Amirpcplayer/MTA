-- -- -- -- -- -- -- -- -- -- -- -- [Thunderking] -- -- -- -- -- -- -- -- -- -- -- --

local screenW, screenH = guiGetScreenSize()
sx, sy = guiGetScreenSize()

CaptureS = false

addEvent("CaptureStartedC",true)
addEventHandler("CaptureStartedC",getLocalPlayer(),function(p,pl)
	--BG = guiCreateStaticImage((screenW+1225)/2,(screenH+925)/2,170,70, "Files/Box.png", false)
	BG = guiCreateStaticImage(sx*0.89,sy*0.91,sx*0.1,sy*0.07, "Files/Box.png", false)
	Timer = guiCreateLabel(0.0,0.15,1,0.6,"1800s",true,BG)
	guiLabelSetColor(Timer,255,0,0,0)
	guiLabelSetHorizontalAlign(Timer,"center")
	guiSetFont(Timer,guiCreateFont("Files/Font.ttf", 30))
	Prog = 0 
	TimerTime = 1801
	CaptureS = true
	setTimer(function()
		if CaptureS == true then
			color = math.sin(getTickCount()/1750)*255
			guiLabelSetColor(Timer,255,color,color)
			Prog = math.min(Prog+0.005,0.6) 
			_,Position,_ = interpolateBetween(0,0,0,0,200,0,Prog,"OutInBack") 
			guiSetPosition(BG,sx*0.89,sy*1.01-Position)
		end
	end,0,0)
	TimeKamKon()
end)

function TimeKamKon()
	if getElementData(localPlayer,"inCapture") ~= nil and getElementData(localPlayer,"inCapture") >= 0 then
		if TimerTime ~= nil and TimerTime == 0 and CaptureS == true then
			guiSetText(Timer,"0s")
			if BG then
				triggerServerEvent("CaptureFinished",localPlayer,localPlayer)
				Prog = 0
				TimerTime = nil
				CaptureS = false
				destroyElement(Timer)
				destroyElement(BG)
			end
		elseif TimerTime ~= nil and TimerTime >= 1 and CaptureS == true then
			TimerTime = TimerTime-1
			guiSetText(Timer,""..TimerTime.."s")
		end
		setTimer(TimeKamKon,math.random(1000,1000),1)
	end
end

-- -- -- -- -- -- -- -- -- -- -- -- [Thunderking] -- -- -- -- -- -- -- -- -- -- -- --