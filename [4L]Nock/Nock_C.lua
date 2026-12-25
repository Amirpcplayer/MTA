local screenW, screenH = guiGetScreenSize()

local BG = {}
local Timer = {}
local TimerM = {}
local TimerTime = {}
local Prog = {}

addEvent("Mord",true)
addEventHandler("Mord",getLocalPlayer(),function(p,pl)
	BG[pl] = guiCreateStaticImage((screenW-400)/2,(screenH-1000)/2,400,55, "Files/Box.png", false)
	Timer[pl] = guiCreateLabel(0.025,0.15,1,0.5,"600 Sanie Ta ReSpawn Shodan",true,BG[pl])
	TimerM[pl] = guiCreateLabel(0.025,0.5,1,0.5,"Baraye Darkhast Medic Az /medic Estefade Konid",true,BG[pl])
	guiLabelSetHorizontalAlign(Timer[pl],"center")
	guiLabelSetHorizontalAlign(TimerM[pl],"center")
	guiSetFont(Timer[pl],guiCreateFont("Files/Font.ttf", 12))
	guiSetFont(TimerM[pl],guiCreateFont("Files/Font.ttf", 9))
	setElementData(pl,"inDie",true)
	Prog[pl] = 0 
	pls = pl 
	setTimer(function()
		if getElementData(pls,"inDie") == true then
			color = math.sin(getTickCount()/1750)*255
			guiLabelSetColor(Timer[pl],255,color,color)
			guiLabelSetColor(TimerM[pl],255,color,color)
			Prog[pls] = math.min(Prog[pls]+0.002,0.6) 
			_,Position,_ = interpolateBetween(0,0,0,0,-250,0,Prog[pls],"OutInBack") 
			guiSetPosition(BG[pls],(screenW-400)/2,(screenH-1000)/2-Position)
		end
	end,0,0)
	TimeKamKon()
end)

addEvent("ReviveShodCancelKon",true)
addEventHandler("ReviveShodCancelKon",getRootElement(),function(p,pl)
	Prog[pl] = 0
	TimerTime[pl] = 601
	if BG[pl] ~= nil then
		destroyElement(BG[pl])
	end
end)

function TimeKamKon()
	if getElementData(localPlayer,"inDie") == true then
		if TimerTime[localPlayer] == nil then
			TimerTime[localPlayer] = 600
		elseif TimerTime[localPlayer] == 0 then
			guiSetText(Timer[localPlayer],"0 Sanie Ta ReSpawn Shodan")
			if getElementData(localPlayer,"inDie") == true then
				if BG[localPlayer] then
					triggerServerEvent("TimeMargTamom",localPlayer,localPlayer)
					setElementData(localPlayer,"inDie",false)
					Prog[localPlayer] = 0
					TimerTime[localPlayer] = 601
					destroyElement(BG[localPlayer])
				end
			end
		else
			TimerTime[localPlayer] = TimerTime[localPlayer]-1
			guiSetText(Timer[localPlayer],""..TimerTime[localPlayer].." Sanie Ta ReSpawn Shodan")
		end
		setTimer(TimeKamKon,math.random(1000,1000),1)
	end
end

addEventHandler("onClientPlayerDamage",root,function(attackeresh)
	if getElementData(source,"inDie") then
        cancelEvent()
    end
end)
addEventHandler("onClientPlayerStealthKill",localPlayer,function(targetPlayer)
	if getElementData(targetPlayer,"inDie") then
        cancelEvent()
    end
end)