
addCommandHandler("myloc", function()
    local x, y, z = getElementPosition(localPlayer)
    local int = getElementInterior(localPlayer)
    local dim = getElementDimension(localPlayer)

    outputChatBox("========== MY LOCATION ==========", 0, 255, 0)
    outputChatBox("X: " .. string.format("%.4f", x), 255, 255, 0)
    outputChatBox("Y: " .. string.format("%.4f", y), 255, 255, 0)
    outputChatBox("Z: " .. string.format("%.4f", z), 255, 255, 0)
    outputChatBox("Interior: " .. int, 0, 200, 255)
    outputChatBox("Dimension: " .. dim, 0, 200, 255)
    outputChatBox("================================", 0, 255, 0)
end)
