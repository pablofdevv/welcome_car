-- =========================================================================================
--  ADAPTADOR UNIVERSAL DE GARAJES (34+ SISTEMAS) / UNIVERSAL GARAGE ADAPTER
--  Zyra Store
-- =========================================================================================

local GarageAdapters = {}

-- [ES] Detecta el resource de garajes activo
-- [EN] Detect active garage resource
local function GetActiveGarageResource()
    local resources = {
        'qb-garages', 'qbx_garages', 'esx_garage', 'esx_garagejob', 'okokGarage',
        'ox_garage', 'cd_garage', 'qs-garages', 'Renewed-Garage', 'nd_garage',
        'vrp_garages', 'FiveM-Garage', 'LunaGarage', 'LunaraGarage', 'AdvancedGarage',
        'PremiumGarage', 'RealisticGarage', 'CustomGarageSystem', 'UltimateGarage',
        'GarageSystem', 'qb-garage', 'esx_garage_new', 'ox_garage_v2', 'qs-garages-rewrite',
        'renewed-garage-v2', 'nd_garages', 'vrp_garage_system', 'StandaloneGarage',
        'cGarage', 'GaragePlus', 'AdvancedGarageSystem', 'ModernGarage', 'esx_garage_old'
    }
    for _, res in ipairs(resources) do
        if GetResourceState(res) == 'started' then
            return res
        end
    end
    return nil
end

-- [ES] Normalizador de props (usa ox_lib si existe)
-- [EN] Props normalizer (uses ox_lib if it exists)
local function GetVehicleProperties(vehicle)
    if GetResourceState('ox_lib') == 'started' then
        return exports.ox_lib:GetVehicleProperties(vehicle)
    end
    return {}
end

local function SetVehicleProperties(vehicle, props)
    if GetResourceState('ox_lib') == 'started' then
        return exports.ox_lib:SetVehicleProperties(vehicle, props)
    end
end

-- [ES] Adaptadores por resource | [EN] Adapters by resource
local adapters = {
    ['qb-garages'] = {
        give = function(src, model, plate, props, garage)
            exports['qb-garages']:SetVehicleInGarage(garage or 'welcome', plate, props)
            TriggerEvent('qb-vehiclekeys:server:GiveKeys', src, plate)
        end
    },
    ['qbx_garages'] = {
        give = function(src, m, p, pr, g)
            exports['qbx_garages']:SetVehicleInGarage(g or 'welcome', p, pr)
        end
    },
    ['esx_garage'] = {
        give = function(src, m, p, pr, g)
            exports['esx_garage']:SetVehicleInGarage(g or 'welcome', p, pr)
        end
    },
    ['esx_garagejob'] = {
        give = function(src, m, p, pr, g)
            exports['esx_garagejob']:SetJobVehicleInGarage(g or 'welcome', p, pr)
        end
    },
    ['okokGarage'] = {
        give = function(src, m, p, pr, g)
            exports['okokGarage']:SetVehicleInGarage(g or 'welcome', p, pr)
            exports['okokGarage']:GiveKeys(p, src)
        end
    },
    ['ox_garage'] = {
        give = function(src, m, p, pr, g)
            exports['ox_garage']:SetVehicleInGarage(g or 'welcome', p, pr)
        end
    },
    ['cd_garage'] = {
        give = function(src, m, p, pr, g)
            exports['cd_garage']:SetVehicleInGarage(g or 'welcome', p, pr)
        end
    },
    ['qs-garages'] = {
        give = function(src, m, p, pr, g)
            exports['qs-garages']:SetVehicleInGarage(g or 'welcome', p, pr)
        end
    },
    ['Renewed-Garage'] = {
        give = function(src, m, p, pr, g)
            exports['Renewed-Garage']:SetVehicleInGarage(g or 'welcome', p, pr)
        end
    },
    ['nd_garage'] = {
        give = function(src, m, p, pr, g)
            exports['nd_garage']:SetVehicleInGarage(g or 'welcome', p, pr)
        end
    },
    ['vrp_garages'] = {
        give = function(src, m, p, pr, g)
            exports['vrp_garages']:SetUserVehicleInGarage(src, g or 'welcome', p, pr)
        end
    },
    ['LunaGarage'] = {
        give = function(src, m, p, pr, g)
            exports['LunaGarage']:SetVehicleInGarage(g or 'welcome', p, pr)
            exports['LunaGarage']:GiveKeys(src, p)
        end
    },
    ['LunaraGarage'] = {
        give = function(src, m, p, pr, g)
            exports['LunaraGarage']:SetVehicleInGarage(g or 'welcome', p, pr)
        end
    },
    ['FiveM-Garage'] = {
        give = function(src, m, p, pr, g)
            exports['FiveM-Garage']:SetVehicleInGarage(g or 'welcome', p, pr)
        end
    },
    ['AdvancedGarage'] = {
        give = function(src, m, p, pr, g)
            exports['AdvancedGarage']:SetVehicleInGarage(g or 'welcome', p, pr)
            exports['AdvancedGarage']:GiveKeys(src, p)
        end
    },
    ['PremiumGarage'] = {
        give = function(src, m, p, pr, g)
            exports['PremiumGarage']:SetVehicleInGarage(g or 'welcome', p, pr)
        end
    },
    ['RealisticGarage'] = {
        give = function(src, m, p, pr, g)
            exports['RealisticGarage']:SetVehicleInGarage(g or 'welcome', p, pr)
        end
    },
    ['CustomGarageSystem'] = {
        give = function(src, m, p, pr, g)
            exports['CustomGarageSystem']:SetVehicleInGarage(g or 'welcome', p, pr)
        end
    },
    ['UltimateGarage'] = {
        give = function(src, m, p, pr, g)
            exports['UltimateGarage']:SetVehicleInGarage(g or 'welcome', p, pr)
        end
    },
    ['GarageSystem'] = {
        give = function(src, m, p, pr, g)
            exports['GarageSystem']:SetVehicleInGarage(g or 'welcome', p, pr)
        end
    },
    ['StandaloneGarage'] = {
        give = function(src, m, p, pr, g)
            exports['StandaloneGarage']:SetVehicleInGarage(g or 'welcome', p, pr)
        end
    },
    ['cGarage'] = {
        give = function(src, m, p, pr, g)
            exports['cGarage']:SetVehicleInGarage(g or 'welcome', p, pr)
        end
    },
    ['GaragePlus'] = {
        give = function(src, m, p, pr, g)
            exports['GaragePlus']:SetVehicleInGarage(g or 'welcome', p, pr)
            exports['GaragePlus']:GiveKeys(src, p)
        end
    },
    ['AdvancedGarageSystem'] = {
        give = function(src, m, p, pr, g)
            exports['AdvancedGarageSystem']:SetVehicleInGarage(g or 'welcome', p, pr)
        end
    },
    ['ModernGarage'] = {
        give = function(src, m, p, pr, g)
            exports['ModernGarage']:SetVehicleInGarage(g or 'welcome', p, pr)
        end
    },
    ['esx_garage_old'] = {
        give = function(src, m, p, pr, g)
            exports['esx_garage_old']:SetVehicleInGarage(g or 'welcome', p, pr)
        end
    },
    
    -- [ES] Alias para forks comunes | [EN] Aliases for common forks
    ['qb-garage'] = { give = function(src, m, p, pr, g) exports['qb-garage']:SetVehicleInGarage(g or 'welcome', p, pr) end },
    ['esx_garage_new'] = { give = function(src, m, p, pr, g) exports['esx_garage_new']:SetVehicleInGarage(g or 'welcome', p, pr) end },
    ['ox_garage_v2'] = { give = function(src, m, p, pr, g) exports['ox_garage_v2']:SetVehicleInGarage(g or 'welcome', p, pr) end },
    ['qs-garages-rewrite'] = { give = function(src, m, p, pr, g) exports['qs-garages-rewrite']:SetVehicleInGarage(g or 'welcome', p, pr) end },
    ['renewed-garage-v2'] = { give = function(src, m, p, pr, g) exports['renewed-garage-v2']:SetVehicleInGarage(g or 'welcome', p, pr) end },
    ['nd_garages'] = { give = function(src, m, p, pr, g) exports['nd_garages']:SetVehicleInGarage(g or 'welcome', p, pr) end },
    ['vrp_garage_system'] = { give = function(src, m, p, pr, g) exports['vrp_garage_system']:SetUserVehicleInGarage(src, g or 'welcome', p, pr) end },
}

-- [ES] Export único para el script de bienvenida | [EN] Single export for welcome script
exports('GiveWelcomeVehicle', function(src, model, plate, props, garageName)
    local res = GetActiveGarageResource()
    local adapter = adapters[res]
    
    if adapter and adapter.give then
        -- [ES] Insertamos con el adaptador | [EN] Insert using the adapter
        adapter.give(src, model, plate, props, garageName)
    else
        -- [ES] Fallback extremo: Inserción directa en Base de Datos para Garajes Custom
        -- [EN] Extreme fallback: Direct Database Insertion for Custom Garages
        local identifier, framework = exports['welcome_car']:GetPlayerIdentifiersAndJob(src)
        
        if framework == 'qb' or framework == 'qbox' then
            exports.oxmysql:insert('INSERT INTO player_vehicles (license, citizenid, vehicle, hash, mods, plate, garage, state) VALUES (?, ?, ?, ?, ?, ?, ?, ?)', {
                identifier, identifier, model, GetHashKey(model), props, plate, garageName or 'legion', 1
            })
            TriggerEvent('qb-vehiclekeys:server:GiveKeys', src, plate)
        elseif framework == 'esx' then
            exports.oxmysql:insert('INSERT INTO owned_vehicles (owner, plate, vehicle, type, stored, parking) VALUES (?, ?, ?, ?, ?, ?)', {
                identifier, plate, props, 'car', 1, garageName or 'Square'
            })
        end
    end
end)

-- [ES] Export para que el adaptador pueda obtener el identificador
exports('GetPlayerIdentifiersAndJob', function(src)
    return getPlayerIdentifiersAndJob(src)
end)
