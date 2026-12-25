local maxflood = 10
local antiflood = { }
local currentflood = { }
local timer = { }

function antiFlood( mtaz )
    plr_source = source
    
    if isTimer( timer[source] ) then
        killTimer( timer[source] )
    end
    
    if not currentflood[source] then
        currentflood[source] = 0
    elseif currentflood[source] <= -1 then
        currentflood[source] = 0
    end 
    
    if currentflood[source] >= maxflood then
        kickPlayer(source, " PROIBIDO [FLOOD/SPAM] ")
    else
        if antiflood[source] == true then
            cancelEvent()
            currentflood[source] = currentflood[source] + 1
            outputChatBox("", source, 255, 0, 0, true)
        else
            currentflood[source] = currentflood[source] - 1
        end
        
        antiflood[source] = true
 
        timer[source] = setTimer ( function()
            antiflood[plr_source] = false
        end, 1000, 1 )   
    end
end
addEventHandler( "onPlayerChat", root, antiFlood )