local activeTexts = {}

-- 3D Text Zeichnen
local function DrawText3D(coords, text, color)
    local onScreen,_x,_y = World3dToScreen2d(coords.x, coords.y, coords.z)
    local px,py,pz = table.unpack(GetGameplayCamCoords())

    if onScreen then
        SetTextScale(0.35, 0.35)
        SetTextFont(4)
        SetTextProportional(1)
        SetTextColour(color[1], color[2], color[3], 215)
        SetTextEntry("STRING")
        SetTextCentre(1)
        AddTextComponentString(text)
        DrawText(_x,_y)
    end
end

RegisterNetEvent('uhrig_rp:display')
AddEventHandler('uhrig_rp:display', function(source, type, message, color)
    local player = GetPlayerFromServerId(source)
    if player == -1 then return end

    local ped = GetPlayerPed(player)
    local coords = GetEntityCoords(ped)

    table.insert(activeTexts, {
        coords = coords,
        message = message,
        color = color,
        time = GetGameTimer() + Config.DisplayTime
    })
end)

CreateThread(function()
    while true do
        Wait(0)

        for i=#activeTexts,1,-1 do
            local data = activeTexts[i]

            if GetGameTimer() > data.time then
                table.remove(activeTexts, i)
            else
                DrawText3D(data.coords + vector3(0,0,1.0), data.message, data.color)
            end
        end
    end
end)
