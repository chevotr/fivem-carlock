local vehicles = {}
local lastRequest = {}

-- Call from a trusted server-side garage after its own ownership checks.
exports('RegisterVehicle', function(vehicle, license)
    if type(vehicle) ~= 'number' or vehicle <= 0 or not DoesEntityExist(vehicle) then return false end
    if GetEntityType(vehicle) ~= 2 or type(license) ~= 'string' or not license:match('^license:%x+$') then
        return false
    end
    vehicles[vehicle] = license
    return true
end)

exports('UnregisterVehicle', function(vehicle)
    vehicles[vehicle] = nil
end)

AddEventHandler('entityRemoved', function(entity)
    vehicles[entity] = nil
end)

AddEventHandler('playerDropped', function()
    lastRequest[source] = nil
end)

RegisterNetEvent('orbit_carlock:toggle', function()
    local player = source
    local now = GetGameTimer()
    if lastRequest[player] and now - lastRequest[player] < Carlock.cooldownMs then return end
    lastRequest[player] = now

    local license = GetPlayerIdentifierByType(player, 'license')
    local ped = GetPlayerPed(player)
    if not license or ped == 0 or not DoesEntityExist(ped) then return end

    local position = GetEntityCoords(ped)
    local bucket = GetPlayerRoutingBucket(player)
    local nearest, distanceLimit = nil, Carlock.range
    for vehicle, owner in pairs(vehicles) do
        if owner == license and DoesEntityExist(vehicle) and GetEntityRoutingBucket(vehicle) == bucket then
            local distance = #(GetEntityCoords(vehicle) - position)
            if distance <= distanceLimit then
                nearest, distanceLimit = vehicle, distance
            end
        end
    end

    if not nearest then
        TriggerClientEvent('orbit_carlock:notice', player, 'No registered vehicle nearby.')
        return
    end

    local lock = GetVehicleDoorLockStatus(nearest) <= 1
    SetVehicleDoorsLocked(nearest, lock and 2 or 1)
    TriggerClientEvent('orbit_carlock:notice', player, lock and 'Vehicle locked.' or 'Vehicle unlocked.')
end)
