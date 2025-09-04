if Config.Framework == "1" then
    ESX = exports['es_extended']:getSharedObject()
elseif Config.Framework == "2" then
    ESX = nil
    CreateThread(function()
        while ESX == nil do
            TriggerEvent("esx:getSharedObject", function(obj) ESX = obj end)
            Wait(100)
        end
    end)
elseif Config.Framework == "custom" then
    ESX = exports["osc"]:getSharedObject()
end


RegisterCommand('job2', function(source, args, rawCommand)
    local xPlayer = ESX.GetPlayerFromId(source)

    if xPlayer then
        local secondJob = xPlayer.getJob2() -- Get secondary job information

        if secondJob and secondJob.name ~= nil and secondJob.name ~= 'unemployed' then
            -- Notification with secondary job information
            TriggerClientEvent('ox_lib:notify', source, {
                type = 'info',
                description = string.format(
                    "Your Job 2: %s\nRank: %s (%d)",
                    secondJob.label or 'Unknown',
                    secondJob.grade_label or 'Unknown',
                    secondJob.grade or 0
                )
            })
        else
            -- If the player has no secondary job
            TriggerClientEvent('ox_lib:notify', source, {
                type = 'error',
                description = "You don't have a Job 2."
            })
        end
    else
        -- If the player was not found
        print("Error: Unable to find player with ID " .. source)
    end
end, false)

