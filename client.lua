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
local menuAbierto = false
local pedCreado = nil
local isTextUIOpen = false
local currentTextUI = nil

-- [ES] Detectar Framework automáticamente | [EN] Detect Framework automatically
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
--  [2] NOTIFICACIONES & TEXT UI / NOTIFICATIONS & TEXT UI
-- =========================================================================================

-- [ES] Mostrar notificación genérica de ayuda (fallback) | [EN] Show generic help notification (fallback)
local function showHelpNotification(msg)
    BeginTextCommandDisplayHelp("STRING")
    AddTextComponentSubstringPlayerName(msg)
    EndTextCommandDisplayHelp(0, false, true, -1)
end

-- [ES] Sistema universal de Notificaciones | [EN] Universal Notification System
local function ShowNotify(msg, type)
    type = type or 'info'
    if Config.NotifySystem == 'zyra' then
        local nType = type or 'inform'
        local nTime = 5000
        exports['zyra_notify']:ShowNotification(msg, nType, nTime)
    elseif Config.NotifySystem == 'ox_lib' then
        exports.ox_lib:notify({type = type, description = msg})
    elseif Config.NotifySystem == 'okok' then
        exports['okokNotify']:Alert('Welcome', msg, 5000, type)
    elseif Config.NotifySystem == 'mythic' then
        exports['mythic_notify']:DoHudText(type, msg)
    elseif Config.NotifySystem == 'qb' then
        if Core then Core.Functions.Notify(msg, type) end
    elseif Config.NotifySystem == 'esx' then
        if Core then Core.ShowNotification(msg) end
    elseif Config.NotifySystem == 'custom' then
        -- [ES] PON AQUÍ TU CÓDIGO DE NOTIFICACIÓN PROPIO / [EN] PUT YOUR CUSTOM NOTIFY CODE HERE
        -- Ejemplo: exports['mi_notify']:Mensaje(msg, type)
    else
        SetNotificationTextEntry('STRING')
        AddTextComponentSubstringPlayerName(msg)
        DrawNotification(0, 1)
    end
end

-- [ES] Sistema universal de TextUI | [EN] Universal TextUI System
local function ShowTextUI(msg)
    if isTextUIOpen then return end
    isTextUIOpen = true
    
    if Config.TextUISystem == 'zyra' then
        local key = "E"
        local formattedText = msg or ""
        
        if string.find(formattedText, "%[.-%]") then
            key, formattedText = string.match(formattedText, "%[(.)%](.+)")
        end

        if currentTextUI then
            exports['zyra_notify']:RemoveHelp(currentTextUI)
        end
        
        currentTextUI = exports['zyra_notify']:CreateHelp(key, formattedText)
    elseif Config.TextUISystem == 'ox_lib' then
        exports.ox_lib:showTextUI(msg)
    elseif Config.TextUISystem == 'okok' then
        exports['okokTextUI']:Open(msg, 'lightblue', 'left')
    elseif Config.TextUISystem == 'qb' then
        exports['qb-core']:DrawText(msg, 'left')
    elseif Config.TextUISystem == 'esx' then
        if Core and Core.TextUI then 
            Core.TextUI({message = msg}) 
        else 
            showHelpNotification(msg) 
        end
    elseif Config.TextUISystem == 'custom' then
        -- [ES] PON AQUÍ TU CÓDIGO DE TEXTUI PROPIO / [EN] PUT YOUR CUSTOM TEXTUI CODE HERE
        -- Ejemplo: exports['mi_textui']:Abrir(msg)
    else
        -- Fallback a notification nativa (loop)
        -- No se invoca aquí, se invoca en el hilo para no parpadear
    end
end

local function HideTextUI()
    if not isTextUIOpen then return end
    isTextUIOpen = false
    
    if Config.TextUISystem == 'zyra' then
        if currentTextUI then
            exports['zyra_notify']:RemoveHelp(currentTextUI)
            currentTextUI = nil
        end
    elseif Config.TextUISystem == 'ox_lib' then
        exports.ox_lib:hideTextUI()
    elseif Config.TextUISystem == 'okok' then
        exports['okokTextUI']:Close()
    elseif Config.TextUISystem == 'qb' then
        exports['qb-core']:HideText()
    elseif Config.TextUISystem == 'esx' then
        if Core and Core.HideUI then Core.HideUI() end
    elseif Config.TextUISystem == 'custom' then
        -- [ES] PON AQUÍ TU CÓDIGO PARA CERRAR EL TEXTUI / [EN] PUT YOUR CUSTOM CLOSE TEXTUI CODE HERE
        -- Ejemplo: exports['mi_textui']:Cerrar()
    end
end

RegisterNetEvent('welcomeveh:notify', function(msg, type)
    ShowNotify(msg, type)
end)

-- =========================================================================================
--  [3] FUNCIONES DE UTILIDAD / UTILITY FUNCTIONS
-- =========================================================================================

-- [ES] Cargar un modelo 3D en la memoria | [EN] Load a 3D model into memory
local function loadModel(model)
    local hash = GetHashKey(model)
    RequestModel(hash)
    while not HasModelLoaded(hash) do
        Wait(10)
    end
    return hash
end

-- [ES] Encender motor y dar llaves si el sistema de keys está disponible
-- [EN] Turn engine on and give keys if the keys system is available
local function setupSpawnedVehicle(vehicle, plate)
    SetVehicleNeedsToBeHotwired(vehicle, false)
    SetVehicleUndriveable(vehicle, false)
    SetVehicleEngineOn(vehicle, true, true, true)

    local keySys = Config.Keys.type
    
    if keySys == 'auto' then
        if GetResourceState('okokVehicleKeys') == 'started' then
            keySys = 'okok'
        elseif GetResourceState('ox_vehiclekeys') == 'started' then
            keySys = 'ox'
        elseif GetResourceState('qb-vehiclekeys') == 'started' or GetResourceState('qbx_vehiclekeys') == 'started' then
            keySys = 'qb'
        elseif GetResourceState('lj-vehiclekeys') == 'started' then
            keySys = 'lj'
        elseif GetResourceState('qs-vehiclekeys') == 'started' then
            keySys = 'qs'
        elseif GetResourceState('es_extended') == 'started' then
            keySys = 'esx'
        end
    end

    if keySys == 'okok' then
        exports['okokVehicleKeys']:GiveKeys(plate)
    elseif keySys == 'ox' then
        exports.ox_vehiclekeys:giveKey(plate, vehicle)
    elseif keySys == 'qb' then
        TriggerEvent('vehiclekeys:client:SetOwner', plate)
    elseif keySys == 'lj' then
        TriggerEvent('lj-vehiclekeys:client:SetOwner', plate)
    elseif keySys == 'esx' then
        -- Many ESX servers do it server side, but standard standalone trigger:
        TriggerServerEvent('esx_vehiclekeys:setVehicleOwner', plate)
    elseif keySys == 'qs' then
        exports['qs-vehiclekeys']:GiveKeys(plate, vehicle)
    elseif keySys == 'wasabi' then
        exports['wasabi_carlock']:GiveKey(plate)
    elseif keySys == 'cd' then
        TriggerEvent('cd_garage:AddKeys', plate)
    elseif keySys == 'custom' then
        -- [ES] PON AQUÍ TU SCRIPT DE LLAVES PROPIO / [EN] PUT YOUR CUSTOM KEYS SCRIPT HERE
        -- Ejemplo: exports['mis_llaves']:Dar(plate)
    end

    CreateThread(function()
        Wait(250)
        if DoesEntityExist(vehicle) and GetPedInVehicleSeat(vehicle, -1) == PlayerPedId() then
            SetVehicleEngineOn(vehicle, true, true, true)
        end
    end)
end

-- =========================================================================================
--  [4] SISTEMA DEL NPC Y EL MENÚ / NPC AND MENU SYSTEM
-- =========================================================================================

-- [ES] Crear el NPC y su Blip (Icono del mapa) | [EN] Create the NPC and its Blip (Map Icon)
local function spawnNPC()
    local hash = loadModel(Config.NPC.model)
    pedCreado = CreatePed(4, hash, Config.NPC.coords.x, Config.NPC.coords.y, Config.NPC.coords.z - 1.0, Config.NPC.heading, false, true)
    
    SetEntityHeading(pedCreado, Config.NPC.heading)
    FreezeEntityPosition(pedCreado, true)
    SetEntityInvincible(pedCreado, true)
    SetBlockingOfNonTemporaryEvents(pedCreado, true)

    local blip = AddBlipForCoord(Config.NPC.coords.x, Config.NPC.coords.y, Config.NPC.coords.z)
    SetBlipSprite(blip, 225)
    SetBlipDisplay(blip, 4)
    SetBlipScale(blip, 0.8)
    SetBlipColour(blip, 3)
    SetBlipAsShortRange(blip, true)
    BeginTextCommandSetBlipName("STRING")
    AddTextComponentString(_U('blip_name'))
    EndTextCommandSetBlipName(blip)
end

-- [ES] Abrir el menú NUI (HTML) | [EN] Open the NUI (HTML) menu
local function openMenu()
    menuAbierto = true
    SetNuiFocus(true, true)
    SendNUIMessage({
        action = "open",
        vehiculo = Config.UIData
    })
    HideTextUI() -- Ocultamos la UI cuando abre el menú
end

-- [ES] Cerrar el menú NUI (HTML) | [EN] Close the NUI (HTML) menu
local function closeMenu()
    menuAbierto = false
    SetNuiFocus(false, false)
    SendNUIMessage({ action = "close" })
end

-- =========================================================================================
--  [5] HILOS PRINCIPALES (THREADS) / MAIN THREADS
-- =========================================================================================

-- [ES] Hilo inicial: Crear el NPC al arrancar el cliente | [EN] Initial thread: Create NPC on client start
CreateThread(function()
    spawnNPC()
end)

-- [ES] Hilo constante optimizado: Detectar si el jugador está cerca del NPC (0.00ms Idle)
-- [EN] Optimized constant thread: Detect if player is near NPC (0.00ms Idle)
CreateThread(function()
    local playerInZone = false
    while true do
        local sleep = 1500
        local pCoords = GetEntityCoords(PlayerPedId())
        local dist = #(pCoords - Config.NPC.coords)

        if dist < 15.0 then
            sleep = 500
            if dist < 3.0 then
                sleep = 0
                if not playerInZone then
                    playerInZone = true
                    if not menuAbierto then
                        ShowTextUI(_U('press_to_open'))
                    end
                end
                
                -- Fallback genérico para mostrar ayuda si usan "default"
                if Config.TextUISystem == 'default' and not menuAbierto then
                    showHelpNotification(_U('press_to_open'))
                end

                if not menuAbierto and IsControlJustReleased(0, 38) then -- 38 = Letra 'E'
                    openMenu()
                end
            else
                if playerInZone then
                    playerInZone = false
                    HideTextUI()
                end
            end
        else
            if playerInZone then
                playerInZone = false
                HideTextUI()
            end
        end

        Wait(sleep)
    end
end)

-- =========================================================================================
--  [6] NUI CALLBACKS (COMUNICACIÓN HTML -> LUA) / HTML -> LUA COMMUNICATION
-- =========================================================================================

RegisterNUICallback("recogerVehiculo", function(data, cb)
    closeMenu()
    TriggerServerEvent("welcomeveh:claim")
    cb("ok")
end)

RegisterNUICallback("cerrarMenu", function(data, cb)
    closeMenu()
    cb("ok")
end)

-- =========================================================================================
--  [7] EVENTOS DEL SERVIDOR HACIA EL CLIENTE / SERVER TO CLIENT EVENTS
-- =========================================================================================

-- [ES] Hacer aparecer el coche físico cuando el servidor lo ordena
-- [EN] Spawn the physical car when the server orders it
RegisterNetEvent("welcomeveh:spawn", function(plate)
    local hash = loadModel(Config.ModeloCoche)
    local vehicle = CreateVehicle(hash, Config.SpawnCar.coords.x, Config.SpawnCar.coords.y, Config.SpawnCar.coords.z, Config.SpawnCar.heading, true, false)
    
    SetVehicleNumberPlateText(vehicle, plate)
    SetEntityAsMissionEntity(vehicle, true, true)
    TaskWarpPedIntoVehicle(PlayerPedId(), vehicle, -1)
    setupSpawnedVehicle(vehicle, plate)
    
    -- [ES] Si estamos usando el fallback genérico de ESX para guardar (opcional)
    -- [EN] If we are using the generic ESX fallback to save (optional)
    if CurrentFramework == "esx" and Config.Persistence then
        local props = nil
        if GetResourceState('ox_lib') == 'started' then
            props = exports.ox_lib:GetVehicleProperties(vehicle)
        else
            if Core and Core.Game and Core.Game.GetVehicleProperties then
                props = Core.Game.GetVehicleProperties(vehicle)
            end
        end
        if props then
            props.plate = plate
            TriggerServerEvent("welcomeveh:saveProps", props)
        end
    end
end)
