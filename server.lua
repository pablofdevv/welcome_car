-- =========================================================================================
--                                    ZYRA STORE
-- =========================================================================================
--  [ES] ¡Gracias por adquirir este script en Zyra Store!
--  [EN] Thank you for purchasing this script from Zyra Store!
--  Discord: https://discord.gg/zyrastore
-- =========================================================================================

-- =========================================================================================
--  [1] VARIABLES GLOBALES & DETECCIÓN DE FRAMEWORK / GLOBAL VARIABLES & FRAMEWORK DETECTION
-- =========================================================================================
local Core = nil
local CurrentFramework = Config.Framework

-- [ES] Detección Automática de Framework | [EN] Automatic Framework Detection
CreateThread(function()
    if CurrentFramework == 'auto' then
        if GetResourceState('es_extended') == 'started' then
            CurrentFramework = 'esx'
        elseif GetResourceState('qbx_core') == 'started' then
            CurrentFramework = 'qbox'
        elseif GetResourceState('qb-core') == 'started' then
            CurrentFramework = 'qb'
        else
            CurrentFramework = 'standalone'
        end
    end

    -- [ES] Inicializar Framework | [EN] Initialize Framework
    if CurrentFramework == "esx" then
        if exports and exports.es_extended and exports.es_extended.getSharedObject then
            Core = exports.es_extended:getSharedObject()
        end
        if not Core then
            TriggerEvent("esx:getSharedObject", function(obj) Core = obj end)
        end
    elseif CurrentFramework == "qb" or CurrentFramework == "qbox" then
        if exports['qb-core'] then
            Core = exports['qb-core']:GetCoreObject()
        end
    end
end)

-- =========================================================================================
--  [2] FUNCIONES PRINCIPALES Y UTILIDADES / MAIN FUNCTIONS AND UTILITIES
-- =========================================================================================

-- [ES] Obtiene los identificadores y el trabajo del jugador sin importar el framework
-- [EN] Gets the player identifiers and job regardless of the framework
function getPlayerIdentifiersAndJob(playerId)
    if CurrentFramework == "qb" or CurrentFramework == "qbox" then
        if Core then
            local Player = Core.Functions.GetPlayer(playerId)
            if Player and Player.PlayerData then
                return Player.PlayerData.citizenid, CurrentFramework, Player, nil
            end
        end
    elseif CurrentFramework == "esx" then
        local xPlayer = nil
        if Core and Core.GetPlayerFromId then
            xPlayer = Core.GetPlayerFromId(playerId)
        end
        
        local identifier = nil
        if xPlayer then
            identifier = xPlayer.identifier
        end
        
        local jobName = nil
        if xPlayer and xPlayer.job then
            jobName = xPlayer.job.name
        end
        
        -- [ES] Si ESX no tiene el identifier cargado o es null, lo buscamos manualmente
        -- [EN] If ESX doesn't have the identifier loaded or is null, we search manually
        if not identifier then
            for i = 0, GetNumPlayerIdentifiers(playerId) - 1 do
                local id = GetPlayerIdentifier(playerId, i)
                if string.find(id, "license2:") or string.find(id, "license:") or string.find(id, "steam:") or string.find(id, "fivem:") then
                    identifier = id
                    break
                end
            end
        end
        return identifier, "esx", nil, jobName
    else
        -- [ES] Standalone / Otro Framework | [EN] Standalone / Other Framework
        local identifier = nil
        for i = 0, GetNumPlayerIdentifiers(playerId) - 1 do
            local id = GetPlayerIdentifier(playerId, i)
            if string.find(id, "license2:") or string.find(id, "license:") or string.find(id, "steam:") or string.find(id, "fivem:") then
                identifier = id
                break
            end
        end
        return identifier, "standalone", nil, nil
    end
    
    return nil, nil, nil, nil
end

-- [ES] Envía un log a Discord | [EN] Sends a log to Discord
function sendDiscordLog(name, description)
    if not Config.DiscordWebhook or Config.DiscordWebhook == "" then return end
    
    PerformHttpRequest(Config.DiscordWebhook, function(err, text, headers) end, "POST", json.encode({
        username = name or _U('discord_log_title'),
        embeds = {{
            title = _U('discord_log_title'),
            description = description,
            color = 65280 -- [ES] Color Verde | [EN] Green Color
        }}
    }), {["Content-Type"] = "application/json"})
end

-- =========================================================================================
--  [4] BASE DE DATOS (OXMYSQL) / DATABASE (OXMYSQL)
-- =========================================================================================

-- [ES] Inyección automática de SQL al arrancar el servidor | [EN] Auto SQL injection on server start
MySQL.ready(function()
    local claimsTable = Config.ClaimsTable or "zyra_welcome_car"
    local sql = string.format([[
        CREATE TABLE IF NOT EXISTS `%s` (
          `id` INT NOT NULL AUTO_INCREMENT,
          `owner_identifier` VARCHAR(64) NOT NULL,
          `plate` VARCHAR(12) NOT NULL,
          `model` VARCHAR(50) NOT NULL,
          `claimed_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
          PRIMARY KEY (`id`),
          UNIQUE KEY `uniq_owner` (`owner_identifier`)
        ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
    ]], claimsTable)
    
    MySQL.query(sql, {}, function()
        print('^2[Zyra Store - Welcome Car] ^0Tabla SQL ('..claimsTable..') inyectada/verificada automáticamente.')
    end)
end)

-- [ES] Comprueba si el jugador ya reclamó su vehículo anteriormente
-- [EN] Checks if the player has already claimed their vehicle
function hasPlayerClaimed(identifier, cb)
    local claimsTable = Config.ClaimsTable or "zyra_welcome_car"
    exports.oxmysql:scalar(string.format("SELECT id FROM %s WHERE owner_identifier = ? LIMIT 1", claimsTable), {identifier}, function(result)
        cb(result ~= nil)
    end)
end

-- [ES] Registra que el jugador acaba de reclamar un vehículo
-- [EN] Registers that the player has just claimed a vehicle
function markPlayerClaimed(identifier, plate)
    local claimsTable = Config.ClaimsTable or "zyra_welcome_car"
    exports.oxmysql:insert(string.format("INSERT IGNORE INTO %s (owner_identifier, plate, model) VALUES (?, ?, ?)", claimsTable), {
        identifier, 
        plate, 
        Config.ModeloCoche
    })
end

-- =========================================================================================
--  [5] EVENTOS PRINCIPALES / MAIN EVENTS
-- =========================================================================================

-- [ES] Evento llamado cuando el jugador pulsa en "Reclamar"
-- [EN] Event called when the player clicks on "Claim"
RegisterNetEvent("welcomeveh:claim", function()
    local src = source
    local identifier, framework, Player, jobName = getPlayerIdentifiersAndJob(src)
    
    -- [ES] Si no pudimos obtener el identificador, cancelamos
    -- [EN] If we couldn't get the identifier, we cancel
    if not identifier then
        TriggerClientEvent("welcomeveh:notify", src, _U('error_no_identifier'), "error")
        return
    end
    
    -- [ES] Verificamos si ya ha reclamado | [EN] Check if already claimed
    hasPlayerClaimed(identifier, function(claimed)
        if claimed then
            TriggerClientEvent("welcomeveh:notify", src, _U('error_already_claimed'), "error")
            return
        end
        
        -- [ES] Generamos una matrícula aleatoria WLCXXX | [EN] Generate random plate WLCXXX
        local plate = string.format("WLC%s", math.random(100, 999))
        
        -- [ES] Lo marcamos en la base de datos | [EN] Mark in database
        markPlayerClaimed(identifier, plate)
        
        -- [ES] Si la opción de guardar en garaje está activa, usamos el ADAPTADOR UNIVERSAL
        -- [EN] If garage saving is active, we use the UNIVERSAL ADAPTER
        if Config.Persistence then
            local props = json.encode({model = Config.ModeloCoche, plate = plate})
            local garageName = (Config.QB and Config.QB.defaultGarage) or 'legion'
            
            -- [ES] Llamamos al export de nuestro adaptador (soporta 34+ garajes)
            -- [EN] Call our adapter export (supports 34+ garages)
            exports['welcome_car']:GiveWelcomeVehicle(src, Config.ModeloCoche, plate, props, garageName)
        end
        
        -- [ES] Le decimos al cliente que haga aparecer el coche delante del jugador
        -- [EN] Tell the client to spawn the car in front of the player
        TriggerClientEvent("welcomeveh:spawn", src, plate)

        if GetResourceState('qbx_vehiclekeys') == 'started' then
            TriggerClientEvent('vehiclekeys:client:SetOwner', src, plate)
        elseif GetResourceState('qb-vehiclekeys') == 'started' then
            TriggerClientEvent('vehiclekeys:client:SetOwner', src, plate)
        end

        TriggerEvent("esx_vehiclelock:registerkey", src, plate)
        
        -- [ES] Log a Discord | [EN] Discord Log
        local name = GetPlayerName(src) or "ID " .. src
        sendDiscordLog(_U('discord_log_title'), _U('discord_log_desc', name, plate))
    end)
end)
