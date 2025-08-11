

-- ██╗      ██████╗ ██╗    ██╗     ██████╗ ██████╗ ██████╗ ███████╗
-- ██║     ██╔═══██╗██║    ██║    ██╔════╝██╔═══██╗██╔══██╗██╔════╝
-- ██║     ██║   ██║██║ █╗ ██║    ██║     ██║   ██║██║  ██║█████╗  
-- ██║     ██║   ██║██║███╗██║    ██║     ██║   ██║██║  ██║██╔══╝  
-- ███████╗╚██████╔╝╚███╔███╔╝    ╚██████╗╚██████╔╝██████╔╝███████╗
-- ╚══════╝ ╚═════╝  ╚══╝╚══╝      ╚═════╝ ╚═════╝ ╚═════╝ ╚══════╝
-------------------------------------------------------------------------------------                                                                
--                                ครบจบในดิสเรา                                     
--                         https://discord.gg/Fm87nXQqfB                             
-------------------------------------------------------------------------------------

local debug = false

RegisterNetEvent('Lc.speedlimit:namecar')
AddEventHandler('Lc.speedlimit:namecar', function()
    debug = not debug
end)

local function tablelength(T)
    local count = 0
    for _ in pairs(T) do
        count = count + 1
    end
    return count
end

local function SpeedLimit()
    local vehicleLimitCount = tablelength(Config.car)

    while vehicleLimitCount > 0 do
        Wait(1000)
        local ped = PlayerPedId()
        SetPedCanLosePropsOnDamage(ped, false, 0)

        if IsPedInAnyVehicle(ped, false) then
            local vehicle = GetVehiclePedIsIn(ped, false)
            local entityModel = GetEntityModel(vehicle)
            local vehicleModel = GetDisplayNameFromVehicleModel(entityModel)
            local target = string.lower(vehicleModel)

            if debug then
                print(target)
            end

            if Config.car[target] ~= nil then
                SetEntityMaxSpeed(vehicle, Config.car[target] * 0.28)
            else
                SetEntityMaxSpeed(vehicle, 260 * 0.28)
            end
        end
    end
end

CreateThread(SpeedLimit)
