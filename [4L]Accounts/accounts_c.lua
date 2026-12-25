local resoureName = getResourceName(getThisResource())
local sx, sy = guiGetScreenSize()
local notification = false
local link = "http://mta/[4L]Accounts/html/login.html"
guiSetInputMode("no_binds_when_editing")
welcomeBG = guiCreateStaticImage(0.25, 0.22, 0.49, 0.55, "assets/welcome.png", true)    
guiSetVisible(welcomeBG,false)
mainMusic = nil
inLogin = true
soundstatus = "stopped"

initBrowser = guiCreateBrowser(0, 0, sx, sy, true, false, false)
browser = guiGetBrowser(initBrowser)

function isEventHandlerAdded( sEventName, pElementAttachedTo, func )
    if type( sEventName ) == 'string' and isElement( pElementAttachedTo ) and type( func ) == 'function' then
        local aAttachedFunctions = getEventHandlers( sEventName, pElementAttachedTo )
        if type( aAttachedFunctions ) == 'table' and #aAttachedFunctions > 0 then
            for i, v in ipairs( aAttachedFunctions ) do
                if v == func then
                    return true
                end
            end
        end
    end
    return false
end



function checkTransfer()
	if isTransferBoxActive() then
		setTimer(checkTransfer, 2000, 1)
	else 
		fadeCamera(false,0)
		loadBrowserURL(source, link)
		exports["[4L]Notification"]:addNotification("Baraye Mute Kardan Music Az Dokme ((Space)) Estefade Konid","warning")
		mainMusic = playSound("sounds/login.mp3",true)
		setSoundVolume(mainMusic,1.00)
		inLogin = true
		soundstatus = "played"
	end
end
--addEventHandler("onClientResourceStart", browser, checkTransfer)
addEventHandler("onClientBrowserCreated", browser, checkTransfer)
	
addEventHandler("onClientBrowserDocumentReady", browser,function ()
	fadeCamera(true)
	showCursor(true)
	local username, password = loginFile("get")
	if not (username == "" or password == "") then
		executeBrowserJavascript(source, "document.getElementById('loginUser').value = '" .. username .. "'");
		executeBrowserJavascript(source, "document.getElementById('loginPass').value = '" .. password .. "'");
		executeBrowserJavascript(source, "document.getElementById('loginSave').checked = true");
	else
		executeBrowserJavascript(source, "document.getElementById('loginSave').checked = false");
	end
end)

bindKey("space","down",function()
	if inLogin then
		if mainMusic then
			if soundstatus == "played" then
				setSoundVolume(mainMusic,0.00)
				soundstatus = "stopped"
			elseif soundstatus == "stopped" then
				setSoundVolume(mainMusic,1.00)
				soundstatus = "played"
			end
		end
	end
end)

addEvent("onClientPlayerLoginX", true)
addEventHandler("onClientPlayerLoginX", resourceRoot,
	function()
		if isTimer ( notification ) then killTimer ( notification ) end
		if isElement(initBrowser) then
			destroyElement(initBrowser)
		end
		showCursor(false)
		inLogin = nil
		if isElement(mainMusic) then
			stopSound(mainMusic)
			soundstatus = "end"
		end
	end
)

addEvent("submitLogin", true)
addEventHandler("submitLogin", resourceRoot,
	function(username, password, checksave)
		triggerServerEvent("onRequestLogin", resourceRoot, username, password, checksave)
	end
)

addEvent("submitRegister", true)
addEventHandler("submitRegister", resourceRoot,
	function(username, password, repassword)
		triggerServerEvent("onRequestRegister", resourceRoot, username, password, repassword)
	end
)

function loginFile(action, username, password)
	local xml = xmlLoadFile ("@login.xml")
	if not xml then xml = xmlCreateFile("@login.xml", "login") end
	
	local usernameNode = xmlFindChild (xml, "username", 0)
	local passwordNode = xmlFindChild (xml, "password", 0)
	
	if not usernameNode then usernameNode = xmlCreateChild(xml, "username") end
	if not passwordNode then passwordNode = xmlCreateChild(xml, "password") end	
	
	if (action == "get") then
		if usernameNode and passwordNode then
			return xmlNodeGetValue(usernameNode), xmlNodeGetValue(passwordNode)
		else
			return "", ""
		end
	elseif (action == "set") then
		xmlNodeSetValue (usernameNode, tostring(username))
		xmlNodeSetValue (passwordNode, tostring(password))
		xmlSaveFile(xml)
	elseif (action == "remove") then
		xmlNodeSetValue (usernameNode, "")
		xmlNodeSetValue (passwordNode, "")
		xmlSaveFile(xml)
	end
	xmlUnloadFile (xml)
end
addEvent("useLoginFile", true)
addEventHandler("useLoginFile", resourceRoot, loginFile)

addEvent("setNotification",true)
addEventHandler("setNotification",getLocalPlayer(),
	function(text)
		local js = "<div class='error-box alert'> <div class='msg'>"..tostring(text).."</div> <p><a class='toggle-alert' href='#' onclick='closeAlert()'></a></p> </div>"
		executeBrowserJavascript(browser, 'document.getElementById("alert").innerHTML = "' .. js ..'"')
		if isTimer ( notification ) then killTimer ( notification ) end
		notification = setTimer(
			executeBrowserJavascript,
			5000,
			1,
			browser,
			'document.getElementById("alert").innerHTML = ""'
		)
	end
)

function PlayClickSound()
	local sound = playSound("sounds/click.wav",false)
	setSoundVolume(sound,1.00)
end

addEvent("accounts:requestLogin",true)
addEvent("accounts:requestRegister",true)
addEvent("accounts:forgotPassword",true)

addEventHandler("accounts:requestLogin",resourceRoot,function(user,pass,check)
	PlayClickSound()
	triggerServerEvent("accounts:onLogin", getLocalPlayer(),getLocalPlayer(), user, pass, check)
end)


addEventHandler("accounts:requestRegister",resourceRoot,function(user,pass,email,rules)
	PlayClickSound()
	
	-- To user Alamat Nabashe
	if ( string.find ( user, '~' ) ) or ( string.find ( user, '"' ) ) or ( string.find ( user, 'no-one' ) ) or ( string.find ( user, '`' ) ) or ( string.find ( user, "'" ) ) or ( string.find ( user, '!' ) )  or ( string.find ( user, '@' ) ) or ( string.find ( user, '#' ) ) or ( string.find ( user, '&' ) ) or ( string.find ( user, '*' ) ) or ( string.find ( user, '-' ) ) or ( string.find ( user, '=' ) ) or ( string.find ( user, '+' ) ) or ( string.find ( user, '\\' ) ) or ( string.find ( user, '|' ) ) or ( string.find ( user, '{' ) ) or ( string.find ( user, '}' ) ) or ( string.find ( user, ';' ) ) or ( string.find ( user, ':' ) ) or ( string.find ( user, '"' ) ) or ( string.find ( user, '<' ) ) or ( string.find ( user, '>' ) ) or ( string.find ( user, '/' ) ) or ( string.find ( user, '?' ) ) or ( string.find ( user, "'" ) ) then	
		exports["[4L]Notification"]:addNotification("user Sahih Nist!", "error")
		return false	
	end
	-- user Farsi Nabashe
	if ( string.find ( user, 'ض' ) ) or ( string.find ( user, 'ص' ) )  or ( string.find ( user, 'ث' ) ) or ( string.find ( user, 'ق' ) ) or ( string.find ( user, 'ف' ) ) or ( string.find ( user, 'غ' ) ) or ( string.find ( user, 'ع' ) ) or ( string.find ( user, 'ه' ) ) or ( string.find ( user, 'خ' ) ) or ( string.find ( user, 'ح' ) ) or ( string.find ( user, 'ج' ) ) or ( string.find ( user, 'چ' ) ) or ( string.find ( user, 'ش' ) ) or ( string.find ( user, 'س' ) ) or ( string.find ( user, 'ی' ) ) or ( string.find ( user, 'ب' ) ) or ( string.find ( user, 'ل' ) ) or ( string.find ( user, 'ا' ) ) or ( string.find ( user, 'ت' ) ) or ( string.find ( user, 'ن' ) )  or ( string.find ( user, 'م' ) )  or ( string.find ( user, 'ک' ) )  or ( string.find ( user, 'گ' ) )  or ( string.find ( user, 'ظ' ) )  or ( string.find ( user, 'ط' ) )  or ( string.find ( user, 'ز' ) )  or ( string.find ( user, 'ر' ) )  or ( string.find ( user, 'ذ' ) )  or ( string.find ( user, 'د' ) )  or ( string.find ( user, 'ئ' ) )  or ( string.find ( user, 'و' ) ) or ( string.find ( user, 'ً' ) )  or ( string.find ( user, 'ٌ' ) )  or ( string.find ( user, 'ٍ' ) )  or ( string.find ( user, 'ريال' ) )  or ( string.find ( user, '،' ) )  or ( string.find ( user, '؛' ) )  or ( string.find ( user, 'َ' ) )  or ( string.find ( user, 'ُ' ) )  or ( string.find ( user, 'ِ' ) )  or ( string.find ( user, 'ّ' ) )  or ( string.find ( user, 'ۀ' ) )  or ( string.find ( user, 'آ' ) )  or ( string.find ( user, 'ـ' ) )  or ( string.find ( user, '«' ) )  or ( string.find ( user, '»' ) )  or ( string.find ( user, 'ة' ) )  or ( string.find ( user, 'ي' ) )  or ( string.find ( user, 'ژ' ) )  or ( string.find ( user, 'ؤ' ) )  or ( string.find ( user, 'إ' ) )  or ( string.find ( user, 'أ' ) )  or ( string.find ( user, 'ء' ) )  or ( string.find ( user, 'پ' ) )  or ( string.find ( user, '؟' ) ) then
			exports["[4L]Notification"]:addNotification("user Bayad Shamel Horof English Bashad!", "error")
		return false
	end
	-- To user Fasele Nabashe
	if ( string.find ( user, '%s' ) ) then
		exports["[4L]Notification"]:addNotification("Estefade Az Fasele (Space) Baraye user Sahih Nist!", "error")
		return false
	end
	
	-- To user Loading Nabashe
	if ( string.find ( user, 'Loading' ) ) or ( string.find ( user, 'loading' ) ) or ( string.find ( user, 'LOADING' ) )   then
		exports["[4L]Notification"]:addNotification("Estefade Az (Loading) Dar user Mojaz Nist!", "error")
		return false
	end
	---------------------
	
	-- pass Farsi Nabashe
	if ( string.find ( pass, 'ض' ) ) or ( string.find ( pass, 'ص' ) )  or ( string.find ( pass, 'ث' ) ) or ( string.find ( pass, 'ق' ) ) or ( string.find ( pass, 'ف' ) ) or ( string.find ( pass, 'غ' ) ) or ( string.find ( pass, 'ع' ) ) or ( string.find ( pass, 'ه' ) ) or ( string.find ( pass, 'خ' ) ) or ( string.find ( pass, 'ح' ) ) or ( string.find ( pass, 'ج' ) ) or ( string.find ( pass, 'چ' ) ) or ( string.find ( pass, 'ش' ) ) or ( string.find ( pass, 'س' ) ) or ( string.find ( pass, 'ی' ) ) or ( string.find ( pass, 'ب' ) ) or ( string.find ( pass, 'ل' ) ) or ( string.find ( pass, 'ا' ) ) or ( string.find ( pass, 'ت' ) ) or ( string.find ( pass, 'ن' ) )  or ( string.find ( pass, 'م' ) )  or ( string.find ( pass, 'ک' ) )  or ( string.find ( pass, 'گ' ) )  or ( string.find ( pass, 'ظ' ) )  or ( string.find ( pass, 'ط' ) )  or ( string.find ( pass, 'ز' ) )  or ( string.find ( pass, 'ر' ) )  or ( string.find ( pass, 'ذ' ) )  or ( string.find ( pass, 'د' ) )  or ( string.find ( pass, 'ئ' ) )  or ( string.find ( pass, 'و' ) ) or ( string.find ( pass, 'ً' ) )  or ( string.find ( pass, 'ٌ' ) )  or ( string.find ( pass, 'ٍ' ) )  or ( string.find ( pass, 'ريال' ) )  or ( string.find ( pass, '،' ) )  or ( string.find ( pass, '؛' ) )  or ( string.find ( pass, 'َ' ) )  or ( string.find ( pass, 'ُ' ) )  or ( string.find ( pass, 'ِ' ) )  or ( string.find ( pass, 'ّ' ) )  or ( string.find ( pass, 'ۀ' ) )  or ( string.find ( pass, 'آ' ) )  or ( string.find ( pass, 'ـ' ) )  or ( string.find ( pass, '«' ) )  or ( string.find ( pass, '»' ) )  or ( string.find ( pass, 'ة' ) )  or ( string.find ( pass, 'ي' ) )  or ( string.find ( pass, 'ژ' ) )  or ( string.find ( pass, 'ؤ' ) )  or ( string.find ( pass, 'إ' ) )  or ( string.find ( pass, 'أ' ) )  or ( string.find ( pass, 'ء' ) )  or ( string.find ( pass, 'پ' ) )  or ( string.find ( pass, '؟' ) ) then
			exports["[4L]Notification"]:addNotification("pass Bayad Shamel Horof English Bashad!", "error")
		return false
	end
	-- To pass Fasele Nabashe	
	if ( string.find ( pass, '%s' ) ) then
		exports["[4L]Notification"]:addNotification("Estefade Az Fasele (Space) Baraye pass Sahih Nist!", "error")
		return false
	end
	--------------------------
	
	-- To Email Alamate Ezafi Nabashe
	if ( string.find ( email, '~' ) ) or ( string.find ( email, '!' ) )  or ( string.find ( email, '#' ) ) or ( string.find ( email, '&' ) ) or ( string.find ( email, '*' ) ) or ( string.find ( email, '-' ) ) or ( string.find ( email, '=' ) ) or ( string.find ( email, '+' ) ) or ( string.find ( email, '\\' ) ) or ( string.find ( email, '|' ) ) or ( string.find ( email, '{' ) ) or ( string.find ( email, '}' ) ) or ( string.find ( email, ';' ) ) or ( string.find ( email, ':' ) ) or ( string.find ( email, '"' ) ) or ( string.find ( email, '<' ) ) or ( string.find ( email, '>' ) ) or ( string.find ( email, '/' ) ) or ( string.find ( email, '?' ) ) then	
		exports["[4L]Notification"]:addNotification("Email Vared Shode Sahih Nist!!", "error")
		return false	
	end
	-- Email Farsi Nabashe
	if ( string.find ( email, 'ض' ) ) or ( string.find ( email, 'ص' ) )  or ( string.find ( email, 'ث' ) ) or ( string.find ( email, 'ق' ) ) or ( string.find ( email, 'ف' ) ) or ( string.find ( email, 'غ' ) ) or ( string.find ( email, 'ع' ) ) or ( string.find ( email, 'ه' ) ) or ( string.find ( email, 'خ' ) ) or ( string.find ( email, 'ح' ) ) or ( string.find ( email, 'ج' ) ) or ( string.find ( email, 'چ' ) ) or ( string.find ( email, 'ش' ) ) or ( string.find ( email, 'س' ) ) or ( string.find ( email, 'ی' ) ) or ( string.find ( email, 'ب' ) ) or ( string.find ( email, 'ل' ) ) or ( string.find ( email, 'ا' ) ) or ( string.find ( email, 'ت' ) ) or ( string.find ( email, 'ن' ) )  or ( string.find ( email, 'م' ) )  or ( string.find ( email, 'ک' ) )  or ( string.find ( email, 'گ' ) )  or ( string.find ( email, 'ظ' ) )  or ( string.find ( email, 'ط' ) )  or ( string.find ( email, 'ز' ) )  or ( string.find ( email, 'ر' ) )  or ( string.find ( email, 'ذ' ) )  or ( string.find ( email, 'د' ) )  or ( string.find ( email, 'ئ' ) )  or ( string.find ( email, 'و' ) ) or ( string.find ( email, 'ً' ) )  or ( string.find ( email, 'ٌ' ) )  or ( string.find ( email, 'ٍ' ) )  or ( string.find ( email, 'ريال' ) )  or ( string.find ( email, '،' ) )  or ( string.find ( email, '؛' ) )  or ( string.find ( email, 'َ' ) )  or ( string.find ( email, 'ُ' ) )  or ( string.find ( email, 'ِ' ) )  or ( string.find ( email, 'ّ' ) )  or ( string.find ( email, 'ۀ' ) )  or ( string.find ( email, 'آ' ) )  or ( string.find ( email, 'ـ' ) )  or ( string.find ( email, '«' ) )  or ( string.find ( email, '»' ) )  or ( string.find ( email, 'ة' ) )  or ( string.find ( email, 'ي' ) )  or ( string.find ( email, 'ژ' ) )  or ( string.find ( email, 'ؤ' ) )  or ( string.find ( email, 'إ' ) )  or ( string.find ( email, 'أ' ) )  or ( string.find ( email, 'ء' ) )  or ( string.find ( email, 'پ' ) )  or ( string.find ( email, '؟' ) ) then
			exports["[4L]Notification"]:addNotification("Email Bayad Shamel Horof English Bashad!", "error")
		return false
	end
	-- To Email Fasele Nabashe
	if ( string.find ( email, '%s' ) ) then
		exports["[4L]Notification"]:addNotification("Estefade Az Fasele (Space) Baraye Email Sahih Nist!", "error")
		return false
	end
	-- To Email [@] Va [.com] Bashe
	
		
	
	if rules and rules == "1" then
		triggerServerEvent("accounts:onRegister", getLocalPlayer(),getLocalPlayer(), user, pass, email,rules)
	else
		exports["[4L]Notification"]:addNotification("Lotfan Tick'e 'I Have Read The Rules' Ra Bezanid!","error")
	end
end)

addEventHandler("accounts:forgotPassword",resourceRoot,function(user,pass)
	PlayClickSound()
	exports["[4L]Notification"]:addNotification("In Dokme Hanooz Faal Nashode","error")
end)

-- Login



--[[addEvent("showWelcomeScreen",true)
addEventHandler("showWelcomeScreen",getLocalPlayer(),function()
	if not isEventHandlerAdded("onClientRender",root,showwlc) then
		guiSetAlpha(welcomeBG,0.00)
		guiSetVisible(welcomeBG,true)
		addEventHandler("onClientRender",root,showwlc)
	end
end)

function showwlc()
	local nowAlpha = guiGetAlpha(welcomeBG)
	local nextAlpha = tonumber(nowAlpha) + 0.01
	guiSetAlpha(welcomeBG,nextAlpha)
	
	if nextAlpha >= 1.00 then
		if isEventHandlerAdded("onClientRender",root,showwlc) then
			removeEventHandler("onClientRender",root,showwlc)
		end
		guiSetAlpha(welcomeBG,1.00)
		
		setTimer(function()
			addEventHandler("onClientRender",root,hidewlc)
		end,1000,1)
	end
end


function hidewlc()
	local nowAlpha = guiGetAlpha(welcomeBG)
	local nextAlpha = tonumber(nowAlpha) - 0.01
	guiSetAlpha(welcomeBG,nextAlpha)
	
	if nextAlpha <= 0.00 then
		if isEventHandlerAdded("onClientRender",root,hidewlc) then
			removeEventHandler("onClientRender",root,hidewlc)
		end
		guiSetAlpha(welcomeBG,0.00)
		guiSetVisible(welcomeBG,false)
	end
end]]
welcomeBG = guiCreateStaticImage(0.25, 0.22, 0.49, 0.55, "assets/Welcome.png", true)    
guiSetVisible(welcomeBG,false)
function showwlc()
	local nowAlpha = guiGetAlpha(welcomeBG)
	local nextAlpha = tonumber(nowAlpha) + 0.01
	guiSetAlpha(welcomeBG,nextAlpha)
	
	if nextAlpha >= 1.00 then
		-- if isEventHandlerAdded("onClientRender",root,showwlc) then
			removeEventHandler("onClientRender",root,showwlc)
		-- end
		guiSetAlpha(welcomeBG,1.00)
		
		setTimer(function()
			addEventHandler("onClientRender",root,hidewlc)
		end,1000,1)
	end
end


function hidewlc()
	local nowAlpha = guiGetAlpha(welcomeBG)
	local nextAlpha = tonumber(nowAlpha) - 0.01
	guiSetAlpha(welcomeBG,nextAlpha)
	
	if nextAlpha <= 0.00 then
		-- if isEventHandlerAdded("onClientRender",root,hidewlc) then
			removeEventHandler("onClientRender",root,hidewlc)
		-- end
		guiSetAlpha(welcomeBG,0.00)
		guiSetVisible(welcomeBG,false)
	end
end

addEvent("showWelcomeScreen",true)
addEventHandler("showWelcomeScreen",getLocalPlayer(),function()
	-- if not isEventHandlerAdded("onClientRender",root,showwlc) then
		guiSetAlpha(welcomeBG,0.00)
		guiSetVisible(welcomeBG,true)
		addEventHandler("onClientRender",root,showwlc)
	-- end
end)
