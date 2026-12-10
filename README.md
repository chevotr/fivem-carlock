# FiveM Carlock

A OneSync vehicle lock with server-side ownership, distance, and routing-bucket checks.

## Requirements and installation

1. Use a FiveM server with OneSync and a trusted server-side garage or vehicle spawner.
2. Copy this directory to `resources/[orbit]/fivem-carlock`.
3. Add `ensure fivem-carlock` to `server.cfg` before the garage resource.
4. In the garage, register each spawned vehicle on the server after resolving its owner from trusted ownership data:

```lua
local license = GetPlayerIdentifierByType(ownerServerId, 'license')
local registered = exports['fivem-carlock']:RegisterVehicle(vehicleEntity, license)
```

`vehicleEntity` is a server entity handle. When transferring ownership, register the new owner or call `UnregisterVehicle(vehicleEntity)`. Registrations are in memory and are dropped on resource restart. Re-register live vehicles after restarting.

## Use and configuration

Press **L** or run `/carlock`. The server chooses the closest registered vehicle owned by the player within the configured range and routing bucket. Set the range and request cooldown in `config.lua`.

## Integration check

With two players on an FXServer, verify that the owner can toggle a nearby vehicle and that the other player, an out-of-range owner, and an owner in another routing bucket cannot. Check that lock state replicates to both clients, and check vehicle cleanup and resource restart behavior. Avoid running two lock resources over the same vehicles.

## Verification

Lua 5.4 syntax checks passed. With mocked FiveM natives, registration, nearest vehicle selection, owner checks, routing buckets, range, cooldown, toggling, and entity removal passed. Live OneSync behavior, GTA controls and notifications, and synchronization between clients were not tested.

## License

[MIT](LICENSE)
