local function getPlayerInFront()
    local px, py, pz = getElementPosition(localPlayer)
    local _, _, rz = getElementRotation(localPlayer)
    local rad = math.rad(rz)
    local fx, fy = -math.sin(rad), math.cos(rad)
    local best, bestScore
    for _, player in ipairs(getElementsByType("player", root, true)) do
        if player ~= localPlayer and getElementInterior(player) == getElementInterior(localPlayer)
            and getElementDimension(player) == getElementDimension(localPlayer) then
            local x, y, z = getElementPosition(player)
            local dx, dy = x - px, y - py
            local distance = getDistanceBetweenPoints3D(px, py, pz, x, y, z)
            if distance <= 4 then
                local length = math.sqrt(dx * dx + dy * dy)
                if length > 0 then
                    local dot = (dx * fx + dy * fy) / length
                    if dot > 0.55 and (not bestScore or dot - distance * 0.03 > bestScore) then
                        best, bestScore = player, dot - distance * 0.03
                    end
                end
            end
        end
    end
    return best
end

bindKey("mouse3", "down", function()
    local target = getPlayerInFront()
    if target then
        triggerServerEvent("cuff:requestTarget", resourceRoot, target)
    end
end)
