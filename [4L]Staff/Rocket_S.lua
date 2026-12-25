maxRockets = 32
command = "cr1"

addCommandHandler("cr2", function(player)
        local x, y, z = getElementPosition(player)
        flare = createObject(1337, x, y, z)
        l1 = createMarker(x, y, z, "corona", 5, 255, 0, 0, 160, root)
        l2 = createMarker(x, y, z, "corona", 5, 255, 0, 0, 160, root)
        setElementCollisionsEnabled(flare, false)
        setTimer(destroyElement, 60000, 1, flare)
        setTimer(destroyElement, 60000, 1, l1)
        setTimer(destroyElement, 60000, 1, l2)
        setObjectScale(flare, 0.5)
    end)

addEventHandler("onResourceStart", resourceRoot, function()
        for i, thePlayer in ipairs(getElementsByType("player")) do
            setElementData(thePlayer, "rocket", 0)
        end
    end)

addEventHandler("onPlayerJoin", root, function()
    setElementData(source, "rocket", 0)
end)

function CreateCr1( player )  
end

addCommandHandler(tostring(command), function(player)
	CreateCr1( player )
end)      

function CreateCrClient( player , Type )  
	triggerClientEvent( "playBoom", player, Type )
end

addCommandHandler("cr3", function(player)
	CreateCrClient( player , 1 )
end)

addCommandHandler("cr4", function(player)
	CreateCrClient( player , 2 )
end)

addCommandHandler("cr5", function(player)
	CreateCrClient( player , 3 )
end)      
maxRockets = 32
command = "cr1"

addCommandHandler("cr2", function(player)
        local x, y, z = getElementPosition(player)
        flare = createObject(1337, x, y, z)
        l1 = createMarker(x, y, z, "corona", 5, 255, 0, 0, 160, root)
        l2 = createMarker(x, y, z, "corona", 5, 255, 0, 0, 160, root)
        setElementCollisionsEnabled(flare, false)
        setTimer(destroyElement, 60000, 1, flare)
        setTimer(destroyElement, 60000, 1, l1)
        setTimer(destroyElement, 60000, 1, l2)
        setObjectScale(flare, 0.5)
    end)

addEventHandler("onResourceStart", resourceRoot, function()
        for i, thePlayer in ipairs(getElementsByType("player")) do
            setElementData(thePlayer, "rocket", 0)
        end
    end)

addEventHandler("onPlayerJoin", root, function()
    setElementData(source, "rocket", 0)
end)

function CreateCrClient( player , Type )  
	triggerClientEvent( "BendazTaragheRe", resourceRoot , player, tonumber(Type) )
end

addCommandHandler("cr3", function(player)
	CreateCrClient( player , 1 )
end)

addCommandHandler("cr4", function(player)
	CreateCrClient( player , 2 )
end)

addCommandHandler("cr5", function(player)
	CreateCrClient( player , 3 )
end)      

addCommandHandler("cr6", function(player)
	CreateCrClient( player , 4 )
end)       