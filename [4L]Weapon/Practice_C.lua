panels = {
	line = {},
	valueLabel	= {},
	image = {},
}

local RobotoFont = guiCreateFont("Files/roboto.ttf", 12)


SkillsBG = guiCreateStaticImage(0.19, 0.06, 0.63, 0.84, "Files/bg_box.png", true)

panels.line[1] = guiCreateStaticImage(0.62, 0.62, 0.26, 0.02, "Files/Line.png", true, SkillsBG)
panels.line[2] = guiCreateStaticImage(0.62, 0.75, 0.26, 0.02, "Files/Line.png", true, SkillsBG)
panels.line[3] = guiCreateStaticImage(0.36, 0.21, 0.26, 0.02, "Files/Line.png", true, SkillsBG)
panels.line[4] = guiCreateStaticImage(0.62, 0.49, 0.26, 0.02, "Files/Line.png", true, SkillsBG)
panels.line[5] = guiCreateStaticImage(0.09, 0.35, 0.26, 0.02, "Files/Line.png", true, SkillsBG)
panels.line[6] = guiCreateStaticImage(0.09, 0.21, 0.26, 0.02, "Files/Line.png", true, SkillsBG)
panels.line[7] = guiCreateStaticImage(0.09, 0.49, 0.26, 0.02, "Files/Line.png", true, SkillsBG)
panels.line[8] = guiCreateStaticImage(0.09, 0.62, 0.26, 0.02, "Files/Line.png", true, SkillsBG)
panels.line[9] = guiCreateStaticImage(0.09, 0.75, 0.26, 0.02, "Files/Line.png", true, SkillsBG)
panels.line[10] = guiCreateStaticImage(0.09, 0.88, 0.26, 0.02, "Files/Line.png", true, SkillsBG)
panels.line[11] = guiCreateStaticImage(0.36, 0.35, 0.26, 0.02, "Files/Line.png", true, SkillsBG)
panels.line[12] = guiCreateStaticImage(0.36, 0.49, 0.26, 0.02, "Files/Line.png", true, SkillsBG)
panels.line[13] = guiCreateStaticImage(0.62, 0.35, 0.26, 0.02, "Files/Line.png", true, SkillsBG)
panels.line[14] = guiCreateStaticImage(0.62, 0.21, 0.26, 0.02, "Files/Line.png", true, SkillsBG)
panels.line[15] = guiCreateStaticImage(0.36, 0.62, 0.26, 0.02, "Files/Line.png", true, SkillsBG)
panels.line[16] = guiCreateStaticImage(0.36, 0.75, 0.26, 0.02, "Files/Line.png", true, SkillsBG)
panels.line[17] = guiCreateStaticImage(0.62, 0.88, 0.26, 0.02, "Files/Line.png", true, SkillsBG)
panels.line[18] = guiCreateStaticImage(0.36, 0.88, 0.26, 0.02, "Files/Line.png", true, SkillsBG)

panels.image[22] = guiCreateStaticImage(0.16, 0.14, 0.22, 0.18, "Files/Guns/22.png", true, SkillsBG)
panels.image[24] = guiCreateStaticImage(0.40, 0.14, 0.24, 0.16, "Files/Guns/24.png", true, SkillsBG)
panels.image[25] = guiCreateStaticImage(0.38, 0.40, 0.25, 0.19, "Files/Guns/25.png", true, SkillsBG)
panels.image[26] = guiCreateStaticImage(0.13, 0.40, 0.23, 0.19, "Files/Guns/26.png", true, SkillsBG)
panels.image[29] = guiCreateStaticImage(0.66, 0.14, 0.23, 0.15, "Files/Guns/29.png", true, SkillsBG)
panels.image[30] = guiCreateStaticImage(0.13, 0.26, 0.20, 0.15, "Files/Guns/30.png", true, SkillsBG)
panels.image[31] = guiCreateStaticImage(0.40, 0.26, 0.22, 0.14, "Files/Guns/31.png", true, SkillsBG)
panels.image[32] = guiCreateStaticImage(0.65, 0.40, 0.27, 0.17, "Files/Guns/32.png", true, SkillsBG)
panels.image[33] = guiCreateStaticImage(0.65, 0.26, 0.24, 0.19, "Files/Guns/33.png", true, SkillsBG)


panels.valueLabel[29] = guiCreateLabel(0.66, 0.16, 0.16, 0.03, "0/1000", true, SkillsBG)
panels.valueLabel[30] = guiCreateLabel(0.13, 0.28, 0.16, 0.03, "0/1000", true, SkillsBG)
panels.valueLabel[31] = guiCreateLabel(0.40, 0.28, 0.16, 0.03, "0/1000", true, SkillsBG)
panels.valueLabel[33] = guiCreateLabel(0.66, 0.28, 0.16, 0.03, "0/1000", true, SkillsBG)

panels.valueLabel[22] = guiCreateLabel(0.16, 0.16, 0.16, 0.03, "0/1000", true, SkillsBG)
panels.valueLabel[24] = guiCreateLabel(0.40, 0.16, 0.16, 0.03, "0/1000", true, SkillsBG)
panels.valueLabel[25] = guiCreateLabel(0.38, 0.42, 0.16, 0.03, "0/1000", true, SkillsBG)
panels.valueLabel[26] = guiCreateLabel(0.13, 0.42, 0.16, 0.03, "0/1000", true, SkillsBG)
panels.valueLabel[32] = guiCreateLabel(0.65, 0.42, 0.16, 0.03, "0/1000", true, SkillsBG)


guiSetFont(panels.valueLabel[29], RobotoFont)
guiSetFont(panels.valueLabel[30], RobotoFont)
guiSetFont(panels.valueLabel[31], RobotoFont)
guiSetFont(panels.valueLabel[33], RobotoFont)

guiSetFont(panels.valueLabel[22], RobotoFont)
guiSetFont(panels.valueLabel[24], RobotoFont)
guiSetFont(panels.valueLabel[25], RobotoFont)
guiSetFont(panels.valueLabel[26], RobotoFont)
guiSetFont(panels.valueLabel[32], RobotoFont)


guiSetProperty(SkillsBG,"Visible","False")

addEvent("ShowMySkills",true)
addEventHandler("ShowMySkills",getLocalPlayer(),function()
	guiSetVisible(SkillsBG,not guiGetVisible(SkillsBG))
end)

sx, sy = guiGetScreenSize()
MyScorePanel = guiCreateStaticImage(sx*0.45, sy*0.025, sx*0.1, sy*0.07, "Box.png",false)
MyScoreLabel = guiCreateLabel(0.1, 0.2, 0.8, 0.5, "Emtiaz: 0/50", true,MyScorePanel)
local font0_font = guiCreateFont("Files/roboto.ttf", 16)
guiSetFont(MyScoreLabel, font0_font)
guiLabelSetColor(MyScoreLabel, 255, 255, 255)
guiLabelSetHorizontalAlign(MyScoreLabel,"center",false)
guiLabelSetVerticalAlign(MyScoreLabel,"center")
guiSetProperty(MyScorePanel,"Visible","False")



function cancelPedDamage ( attacker ,weapon,bodypart)
	if isElement(attacker) and getElementType(attacker) == "player" then
	local id = getElementModel ( source )
	if id == 116 then 
		triggerServerEvent("CheckPedAttacking",getLocalPlayer(),attacker,weapon,bodypart,source)
	end
	end 
end
addEventHandler ( "onClientPedDamage", getRootElement(), cancelPedDamage )


addEvent("HideScores",true)
addEventHandler("HideScores",getLocalPlayer(),function()
	guiSetVisible(MyScoreLabel,false)
end)

addEvent("RefreshPracticeScore",true)
addEventHandler("RefreshPracticeScore",getLocalPlayer(),function(p,s)
	guiSetText(MyScoreLabel,"Emtiaz: "..s.."/50")
end)

addEvent("ShowScoreLabel",true)
addEventHandler("ShowScoreLabel",getLocalPlayer(),function(p,s)
	guiSetVisible(MyScoreLabel,true)
	guiSetText(MyScoreLabel,"Emtiaz: "..s.."/50")
end)

--[[addEvent("LoadThisGunSkill",true)
addEventHandler("LoadThisGunSkill",getLocalPlayer(),function(p,s,x)
	guiSetText(panels.valueLabel[x],""..s.."/1000")
end)]]


local width, height = guiGetScreenSize( );
local enable = false;
local keys = { 
	"vehicle_right", "vehicle_left", 
	"vehicle_look_right", "vehicle_look_left",
	"special_control_right", "special_control_left",
	"left", "right",
};

function renderEffect( )
	dxSetRenderTarget( );
	dxUpdateScreenSource( screenSrc );
	dxDrawImage( 0, 0, width, height, screenShader );
end

function shaderstart ( )
	enable = not enable;
	if enable then
	    setCameraShakeLevel(255)
		screenShader = dxCreateShader( "Files/horizontal_flip.fx" );
		screenSrc = dxCreateScreenSource( width, height );
		if screenShader and screenSrc then
			for _, key in pairs( keys ) do
				bindKey( key, "both", invertedKeys );
				toggleControl( key, false );
			end
			dxSetShaderValue( screenShader, "ScreenTexture", screenSrc );
			addEventHandler( "onClientHUDRender", getRootElement( ), renderEffect );
		end
		
	else
		if screenShader and screenSrc then
			for _, key in pairs( keys ) do
				unbindKey( key, "both", invertedKeys );
				toggleControl( key, true );
			end
			setCameraShakeLevel(1)
			destroyElement( screenShader );
			destroyElement( screenSrc );
			screenShader, screenSrc = nil, nil;
			removeEventHandler( "onClientHUDRender", getRootElement( ), renderEffect );
		end
	end
end
addEvent( "shaderesh", true )
addEventHandler( "shaderesh", localPlayer, shaderstart )

function invertedKeys( key, state )
	local s,e = key:find( "right" ) and key:find( "right" ) or key:find("left" );
	local dir = key:sub( s, e );
	local newkey = key:gsub( dir, ( dir == "right" and "left" or "right" ) );
	local enabledControl = ( state == "down" and true or false )
	setPedControlState( newkey, enabledControl );
end