local ESX = exports['es_extended']:getSharedObject()

-- Helper Broadcast
local function sendToNearby(source, type, message, color)
    local players = ESX.GetPlayers()
    local srcCoords = GetEntityCoords(GetPlayerPed(source))

    for _, playerId in ipairs(players) do
        local ped = GetPlayerPed(playerId)
        local coords = GetEntityCoords(ped)

        if #(srcCoords - coords) <= Config.MaxDistance then
            TriggerClientEvent('uhrig_rp:display', playerId, source, type, message, color)
        end
    end
end

-- /me
RegisterCommand("me", function(source, args)
    local text = table.concat(args, " ")
    sendToNearby(source, "me", text, Config.Colors.me)
end)

-- /do
RegisterCommand("do", function(source, args)
    local text = table.concat(args, " ")
    sendToNearby(source, "do", text, Config.Colors.doo)
end)

-- /try
RegisterCommand("try", function(source, args)
    local text = table.concat(args, " ")
    local success = math.random(1,100) <= Config.TrySuccessChance

    local color = success and Config.Colors.try_success or Config.Colors.try_fail
    local result = success and "Erfolg" or "Fehlschlag"

    sendToNearby(source, "try", text .. " (" .. result .. ")", color)
end)

-- /roll
RegisterCommand("roll", function(source)
    local number = math.random(Config.RollMin, Config.RollMax)
    sendToNearby(source, "roll", "würfelt eine " .. number, Config.Colors.roll)
end)
