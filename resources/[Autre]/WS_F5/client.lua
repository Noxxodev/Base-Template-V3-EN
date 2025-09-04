ESX = exports["es_extended"]:getSharedObject()

 
RegisterCommand(Config.Command, function()
    lib.showContext('f5menu')
end)

RegisterKeyMapping(Config.Command, 'Personal Menu', 'keyboard', Config.Key)

lib.registerContext({
    id = 'f5menu',
    title = 'F5 Menu',
    options = {
        {
            title = 'My Documents',
            description = 'Show your documents',
            icon = 'fa-regular fa-id-card',
            onSelect = function()
                lib.showContext('documentmenu')
            end,
        },
        {
            title = 'Vehicle Management',
            description = 'Manage vehicles',
            icon = 'fa-solid fa-car',
            onSelect = function()
                lib.showContext('vehiclemenu')
            end,
        },
        {
            title = 'Create an Invoice',
            description = 'Issue an invoice',
            icon = 'fa-regular fa-clipboard',
            onSelect = function()
                local input = lib.inputDialog('Create an Invoice', {
                  {type = 'input', label = 'Invoice Title', description = 'Text:', required = true},
                  {type = 'number', label = 'Invoice Amount', description = 'Number:', required = true},
                })
                if not input then return end

                local player, distance = ESX.Game.GetClosestPlayer()
                if player ~= -1 and distance <= 3.0 then
                    exports["ps-banking"]:createBill({
                        identifier = player,
                        description = input[1], 
                        type = "Expense",
                        amount = input[2],
                    })
                else
                    ESX.ShowNotification('No player nearby')
                end
            end,
        },
    }
})

lib.registerContext({
    id = 'documentmenu',
    title = 'Document Menu',
    menu = 'f5menu',
    options = {
        {
            title = 'Identity Card',
            description = 'Show your ID card',
            icon = 'fa-solid fa-address-card',
            onSelect = function()
                local player, distance = ESX.Game.GetClosestPlayer()

                if distance ~= -1 and distance <= 3.0 then
                    TriggerServerEvent('jsfour-idcard:open', GetPlayerServerId(PlayerId()), GetPlayerServerId(player))
                    TriggerServerEvent('jsfour-idcard:open', GetPlayerServerId(PlayerId()), GetPlayerServerId(PlayerId()))
                else
                    TriggerServerEvent('jsfour-idcard:open', GetPlayerServerId(PlayerId()), GetPlayerServerId(PlayerId()))
                    ESX.ShowNotification('No player nearby')
                end  
            end,
        },
        {
            title = 'Driver License',
            description = 'Show your driver license',
            icon = 'fa-solid fa-address-card',
            onSelect = function()
                local player, distance = ESX.Game.GetClosestPlayer()

                if distance ~= -1 and distance <= 3.0 then
                    TriggerServerEvent('jsfour-idcard:open', GetPlayerServerId(PlayerId()), GetPlayerServerId(player), 'driver')
                    TriggerServerEvent('jsfour-idcard:open', GetPlayerServerId(PlayerId()), GetPlayerServerId(PlayerId()), 'driver')
                else
                    TriggerServerEvent('jsfour-idcard:open', GetPlayerServerId(PlayerId()), GetPlayerServerId(PlayerId()), 'driver')
                    ESX.ShowNotification('No player nearby')
                end
            end,
        },
        {
            title = 'Weapon License',
            description = 'Show your weapon license',
            icon = 'fa-solid fa-address-card',
            onSelect = function()
                local player, distance = ESX.Game.GetClosestPlayer()

                if distance ~= -1 and distance <= 3.0 then
                    TriggerServerEvent('jsfour-idcard:open', GetPlayerServerId(PlayerId()), GetPlayerServerId(player), 'weapon')
                    TriggerServerEvent('jsfour-idcard:open', GetPlayerServerId(PlayerId()), GetPlayerServerId(PlayerId()), 'weapon')
                else
                    TriggerServerEvent('jsfour-idcard:open', GetPlayerServerId(PlayerId()), GetPlayerServerId(PlayerId()), 'weapon')
                    ESX.ShowNotification('No player nearby')
                end
            end,
        },
    }
})

lib.registerContext({
    id = 'vehiclemenu',
    title = 'Vehicle Menu',
    menu = 'f5menu',
    options = {
        {
            title = 'Lower Windows',
            icon = 'fa-solid fa-car',
            onSelect = function()
                lib.showContext('lowerwindows')
            end,
        },
        {
            title = 'Raise Windows',
            icon = 'fa-solid fa-car',
            onSelect = function()
                lib.showContext('raisewindows')
            end,
        },
        {
            title = 'Open Doors',
            icon = 'fa-solid fa-car',
            onSelect = function()
                lib.showContext('opendoors')
            end,
        },
        {
            title = 'Close Doors',
            icon = 'fa-solid fa-car',
            onSelect = function()
                lib.showContext('closedoors')
            end,
        },
        {
            title = 'Change Seat',
            icon = 'fa-solid fa-car',
            onSelect = function()
                lib.showContext('changeseat')
            end,
        },
        {
            title = 'Engine ON / OFF',
            icon = 'fa-solid fa-car',
            onSelect = function()
                local vehicle = GetVehiclePedIsIn(PlayerPedId(), false)
                if vehicle ~= nil and vehicle ~= 0 and GetPedInVehicleSeat(vehicle, 0) then
                    SetVehicleEngineOn(vehicle, (not GetIsVehicleEngineRunning(vehicle)), false, true)
                end
            end,
        },
    }
})





lib.registerMenu({
    id = 'voituremenu',
    title = 'Vehicle Menu',
    position = 'top-left',
    options = {
        {label = 'Engine ON / OFF', icon = 'fa-solid fa-car', description = 'Turn the engine on or off'},
    }
}, function(selected, scrollIndex, args)
    if selected == 1 then
        local playerPed = PlayerPedId()
        local vehicle = GetVehiclePedIsIn(playerPed, false)
        if vehicle ~= 0 and GetPedInVehicleSeat(vehicle, -1) == playerPed then
            local engineStatus = GetIsVehicleEngineRunning(vehicle)
            SetVehicleEngineOn(vehicle, not engineStatus, false, true)
        else
            ESX.ShowNotification("You must be the driver inside a vehicle.")
        end
    end
end)

lib.registerContext({
    id = 'fenetrevoiturebaisser',
    title = 'Window Menu - Roll Down',
    menu = 'voituremenu',
    options = {
        {
            title = 'Front Left',
            icon = 'fa-solid fa-car',
            onSelect = function()
                local playerPed = PlayerPedId()
                local vehicle = GetVehiclePedIsIn(playerPed, false)
                if vehicle ~= 0 then
                    RollDownWindow(vehicle, 0)
                else
                    ESX.ShowNotification("You are not inside a vehicle.")
                end
                lib.showContext('fenetrevoiturebaisser')
            end,
        },
        {
            title = 'Front Right',
            icon = 'fa-solid fa-car',
            onSelect = function()
                local playerPed = PlayerPedId()
                local vehicle = GetVehiclePedIsIn(playerPed, false)
                if vehicle ~= 0 then
                    RollDownWindow(vehicle, 1)
                else
                    ESX.ShowNotification("You are not inside a vehicle.")
                end
                lib.showContext('fenetrevoiturebaisser')
            end,
        },
        {
            title = 'Rear Left',
            icon = 'fa-solid fa-car',
            onSelect = function()
                local playerPed = PlayerPedId()
                local vehicle = GetVehiclePedIsIn(playerPed, false)
                if vehicle ~= 0 then
                    RollDownWindow(vehicle, 2)
                else
                    ESX.ShowNotification("You are not inside a vehicle.")
                end
                lib.showContext('fenetrevoiturebaisser')
            end,
        },
        {
            title = 'Rear Right',
            icon = 'fa-solid fa-car',
            onSelect = function()
                local playerPed = PlayerPedId()
                local vehicle = GetVehiclePedIsIn(playerPed, false)
                if vehicle ~= 0 then
                    RollDownWindow(vehicle, 3)
                else
                    ESX.ShowNotification("You are not inside a vehicle.")
                end
                lib.showContext('fenetrevoiturebaisser')
            end,
        },
        {
            title = 'All',
            icon = 'fa-solid fa-car',
            onSelect = function()
                local playerPed = PlayerPedId()
                local vehicle = GetVehiclePedIsIn(playerPed, false)
                if vehicle ~= 0 then
                    RollDownWindow(vehicle, 0)
                    RollDownWindow(vehicle, 1)
                    RollDownWindow(vehicle, 2)
                    RollDownWindow(vehicle, 3)
                else
                    ESX.ShowNotification("You are not inside a vehicle.")
                end
                lib.showContext('fenetrevoiturebaisser')
            end,
        },
    }
})

lib.registerContext({
    id = 'fenetrevoituremonter',
    title = 'Window Menu - Roll Up',
    menu = 'voituremenu',
    options = {
        {
            title = 'Front Left',
            icon = 'fa-solid fa-car',
            onSelect = function()
                local playerPed = PlayerPedId()
                local vehicle = GetVehiclePedIsIn(playerPed, false)
                if vehicle ~= 0 then
                    RollUpWindow(vehicle, 0)
                else
                    ESX.ShowNotification("You are not inside a vehicle.")
                end
                lib.showContext('fenetrevoituremonter')
            end,
        },
        {
            title = 'Front Right',
            icon = 'fa-solid fa-car',
            onSelect = function()
                local playerPed = PlayerPedId()
                local vehicle = GetVehiclePedIsIn(playerPed, false)
                if vehicle ~= 0 then
                    RollUpWindow(vehicle, 1)
                else
                    ESX.ShowNotification("You are not inside a vehicle.")
                end
                lib.showContext('fenetrevoituremonter')
            end,
        },
        {
            title = 'Rear Left',
            icon = 'fa-solid fa-car',
            onSelect = function()
                local playerPed = PlayerPedId()
                local vehicle = GetVehiclePedIsIn(playerPed, false)
                if vehicle ~= 0 then
                    RollUpWindow(vehicle, 2)
                else
                    ESX.ShowNotification("You are not inside a vehicle.")
                end
                lib.showContext('fenetrevoituremonter')
            end,
        },
        {
            title = 'Rear Right',
            icon = 'fa-solid fa-car',
            onSelect = function()
                local playerPed = PlayerPedId()
                local vehicle = GetVehiclePedIsIn(playerPed, false)
                if vehicle ~= 0 then
                    RollUpWindow(vehicle, 3)
                else
                    ESX.ShowNotification("You are not inside a vehicle.")
                end
                lib.showContext('fenetrevoituremonter')
            end,
        },
        {
            title = 'All',
            icon = 'fa-solid fa-car',
            onSelect = function()
                local playerPed = PlayerPedId()
                local vehicle = GetVehiclePedIsIn(playerPed, false)
                if vehicle ~= 0 then
                    RollUpWindow(vehicle, 0)
                    RollUpWindow(vehicle, 1)
                    RollUpWindow(vehicle, 2)
                    RollUpWindow(vehicle, 3)
                else
                    ESX.ShowNotification("You are not inside a vehicle.")
                end
                lib.showContext('fenetrevoituremonter')
            end,
        },
    }
})

lib.registerContext({
    id = 'ouvrirporte',
    title = 'Door Opening Menu',
    menu = 'voituremenu',
    options = {
        {
            title = 'Front Left',
            icon = 'fa-solid fa-car',
            onSelect = function()
                local playerPed = PlayerPedId()
                local vehicle = GetVehiclePedIsIn(playerPed, false)
                if vehicle ~= 0 then
                    SetVehicleDoorOpen(vehicle, 0, false)
                else
                    ESX.ShowNotification("You are not inside a vehicle.")
                end
                lib.showContext('ouvrirporte')
            end,
        },
        {
            title = 'Front Right',
            icon = 'fa-solid fa-car',
            onSelect = function()
                local playerPed = PlayerPedId()
                local vehicle = GetVehiclePedIsIn(playerPed, false)
                if vehicle ~= 0 then
                    SetVehicleDoorOpen(vehicle, 1, false)
                else
                    ESX.ShowNotification("You are not inside a vehicle.")
                end
                lib.showContext('ouvrirporte')
            end,
        },
        {
            title = 'Rear Left',
            icon = 'fa-solid fa-car',
            onSelect = function()
                local playerPed = PlayerPedId()
                local vehicle = GetVehiclePedIsIn(playerPed, false)
                if vehicle ~= 0 then
                    SetVehicleDoorOpen(vehicle, 2, false)
                else
                    ESX.ShowNotification("You are not inside a vehicle.")
                end
                lib.showContext('ouvrirporte')
            end,
        },
        {
            title = 'Rear Right',
            icon = 'fa-solid fa-car',
            onSelect = function()
                local playerPed = PlayerPedId()
                local vehicle = GetVehiclePedIsIn(playerPed, false)
                if vehicle ~= 0 then
                    SetVehicleDoorOpen(vehicle, 3, false)
                else
                    ESX.ShowNotification("You are not inside a vehicle.")
                end
                lib.showContext('ouvrirporte')
            end,
        },
        {
            title = 'Hood',
            icon = 'fa-solid fa-car',
            onSelect = function()
                local playerPed = PlayerPedId()
                local vehicle = GetVehiclePedIsIn(playerPed, false)
                if vehicle ~= 0 then
                    SetVehicleDoorOpen(vehicle, 4, false)
                else
                    ESX.ShowNotification("You are not inside a vehicle.")
                end
                lib.showContext('ouvrirporte')
            end,
        },
        {
            title = 'Trunk',
            icon = 'fa-solid fa-car',
            onSelect = function()
                local playerPed = PlayerPedId()
                local vehicle = GetVehiclePedIsIn(playerPed, false)
                if vehicle ~= 0 then
                    SetVehicleDoorOpen(vehicle, 5, false)
                else
                    ESX.ShowNotification("You are not inside a vehicle.")
                end
                lib.showContext('ouvrirporte')
            end,
        },
        {
            title = 'All',
            icon = 'fa-solid fa-car',
            onSelect = function()
                local playerPed = PlayerPedId()
                local vehicle = GetVehiclePedIsIn(playerPed, false)
                if vehicle ~= 0 then
                    SetVehicleDoorOpen(vehicle, 0, false)
                    SetVehicleDoorOpen(vehicle, 1, false)
                    SetVehicleDoorOpen(vehicle, 2, false)
                    SetVehicleDoorOpen(vehicle, 3, false)
                    SetVehicleDoorOpen(vehicle, 4, false)
                    SetVehicleDoorOpen(vehicle, 5, false)
                else
                    ESX.ShowNotification("You are not inside a vehicle.")
                end
                lib.showContext('ouvrirporte')
            end,
        },
    }
})


lib.registerContext({
    id = 'fermerporte',
    title = 'Close Doors',
    menu = 'voituremenu',
    options = {
        {
            title = 'Front Left',
            icon = 'fa-solid fa-car',
            onSelect = function()
                local playerPed = PlayerPedId()
                local vehicle = GetVehiclePedIsIn(playerPed, false)
                SetVehicleDoorShut(vehicle, 0, false)
                lib.showContext('fermerporte')
            end,
        },
        {
            title = 'Front Right',
            icon = 'fa-solid fa-car',
            onSelect = function()
                local playerPed = PlayerPedId()
                local vehicle = GetVehiclePedIsIn(playerPed, false)
                SetVehicleDoorShut(vehicle, 1, false)
                lib.showContext('fermerporte')
            end,
        },
        {
            title = 'Rear Left',
            icon = 'fa-solid fa-car',
            onSelect = function()
                local playerPed = PlayerPedId()
                local vehicle = GetVehiclePedIsIn(playerPed, false)
                SetVehicleDoorShut(vehicle, 2, false)
                lib.showContext('fermerporte')
            end,
        },
        {
            title = 'Rear Right',
            icon = 'fa-solid fa-car',
            onSelect = function()
                local playerPed = PlayerPedId()
                local vehicle = GetVehiclePedIsIn(playerPed, false)
                SetVehicleDoorShut(vehicle, 3, false)
                lib.showContext('fermerporte')
            end,
        },
        {
            title = 'Hood',
            icon = 'fa-solid fa-car',
            onSelect = function()
                local playerPed = PlayerPedId()
                local vehicle = GetVehiclePedIsIn(playerPed, false)
                SetVehicleDoorShut(vehicle, 4, false)
                lib.showContext('fermerporte')
            end,
        },
        {
            title = 'Trunk',
            icon = 'fa-solid fa-car',
            onSelect = function()
                local playerPed = PlayerPedId()
                local vehicle = GetVehiclePedIsIn(playerPed, false)
                SetVehicleDoorShut(vehicle, 5, false)
                lib.showContext('fermerporte')
            end,
        },
        {
            title = 'All',
            icon = 'fa-solid fa-car',
            onSelect = function()
                local playerPed = PlayerPedId()
                local vehicle = GetVehiclePedIsIn(playerPed, false)
                SetVehicleDoorShut(vehicle, 0, false)
                SetVehicleDoorShut(vehicle, 1, false)
                SetVehicleDoorShut(vehicle, 2, false)
                SetVehicleDoorShut(vehicle, 3, false)
                SetVehicleDoorShut(vehicle, 4, false)
                SetVehicleDoorShut(vehicle, 5, false)
                lib.showContext('fermerporte')
            end,
        },
    }
})

lib.registerContext({
    id = 'changerplace',
    title = 'Change Seat',
    menu = 'voituremenu',
    options = {
        {
            title = 'Front Left',
            icon = 'fa-solid fa-car',
            onSelect = function()
                local playerPed = PlayerPedId()
                local vehicle = GetVehiclePedIsIn(playerPed, false)
                SetPedIntoVehicle(playerPed, vehicle, -1) -- driver seat
                lib.showContext('changerplace')
            end,
        },
        {
            title = 'Front Right',
            icon = 'fa-solid fa-car',
            onSelect = function()
                local playerPed = PlayerPedId()
                local vehicle = GetVehiclePedIsIn(playerPed, false)
                SetPedIntoVehicle(playerPed, vehicle, 0) -- front passenger
                lib.showContext('changerplace')
            end,
        },
        {
            title = 'Rear Left',
            icon = 'fa-solid fa-car',
            onSelect = function()
                local playerPed = PlayerPedId()
                local vehicle = GetVehiclePedIsIn(playerPed, false)
                SetPedIntoVehicle(playerPed, vehicle, 1)
                lib.showContext('changerplace')
            end,
        },
        {
            title = 'Rear Right',
            icon = 'fa-solid fa-car',
            onSelect = function()
                local playerPed = PlayerPedId()
                local vehicle = GetVehiclePedIsIn(playerPed, false)
                SetPedIntoVehicle(playerPed, vehicle, 2)
                lib.showContext('changerplace')
            end,
        },
    }
})

