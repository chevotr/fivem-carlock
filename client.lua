RegisterCommand('carlock', function()
    TriggerServerEvent('orbit_carlock:toggle')
end, false)

RegisterKeyMapping('carlock', 'Toggle the lock on your nearest registered vehicle', 'keyboard', 'L')

RegisterNetEvent('orbit_carlock:notice', function(message)
    BeginTextCommandThefeedPost('STRING')
    AddTextComponentSubstringPlayerName(message)
    EndTextCommandThefeedPostTicker(false, false)
end)
