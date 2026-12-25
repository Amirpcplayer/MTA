local localPlayer = getLocalPlayer()
local screenWidth, screenHeight = guiGetScreenSize()
local theBrowser = guiCreateBrowser(0, 0, screenWidth, screenHeight, true, true, false)
local Page = "http://mta/[4L]Link/Panel.html"
local DiscordLink = "discord.gg/evjk7jqUC2"
local InstagramLink = "instagram.com/4lifemta"
local TelegramLink = "t.me/@ForLifeMTA"
local show = 0

addEventHandler("onClientBrowserCreated",theBrowser,function()
	loadBrowserURL(source,Page)		
end)

addEventHandler("onClientRender",getRootElement(),function()
	if show == 0 then 
		guiSetVisible(theBrowser,false)
	elseif show == 1 then 
		guiSetVisible(theBrowser,true)
	end
end)

addEvent("showSocialPanel", true) 
addEventHandler("showSocialPanel",getRootElement(),function(target)
	if target == "instagram" then
		setClipboard(""..InstagramLink.."")
		outputChatBox("#ffa500(4Life-Links): #ffffffId Instagram #00ffff [#00ff00 "..InstagramLink.." #00ffff]#ffffff Ba Movafaghiat Copy Shod.",255,255,255,true)
	end
	if target == "telegram" then
		setClipboard(""..TelegramLink.."")
		outputChatBox("#ffa500(4Life-Links): #ffffffId Telegram #00ffff [#00ff00 "..TelegramLink.." #00ffff]#ffffff Ba Movafaghiat Copy Shod.",255,255,255,true)
	end
	if target == "discord" then
		setClipboard(""..DiscordLink.."")
		outputChatBox("#ffa500(4Life-Links): #ffffffLink Discord #00ffff [#00ff00 "..DiscordLink.." #00ffff]#ffffff Ba Movafaghiat Copy Shod.",255,255,255,true)
	end
end)

bindKey("F3","down",function()
	if show == 0 then 
		show = 1
		showCursor(true)
	elseif show == 1 then 
		showCursor(false)
		show = 0 
	end	  
end)