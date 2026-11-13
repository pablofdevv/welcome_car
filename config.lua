-- =========================================================================================
--                                    ZYRA STORE
-- =========================================================================================
--  [ES] ¡Gracias por adquirir este script en Zyra Store!
--       Soporte técnico y más scripts en: https://discord.gg/zyrastore
--
--  [EN] Thank you for purchasing this script from Zyra Store!
--       Technical support and more scripts at: https://discord.gg/zyrastore
--
--  [ES] Este archivo de configuración ha sido diseñado para que sea extremadamente
--       fácil de entender, incluso si no tienes experiencia en programación.
--  [EN] This configuration file has been designed to be extremely easy to understand,
--       even if you have no programming experience.
-- =========================================================================================

Config = {}

-- =========================================================================================
--  [1] MAIN SETTINGS / CONFIGURACIÓN PRINCIPAL
-- =========================================================================================

-- [ES] Idioma principal del script ('es' para Español, 'en' para Inglés, etc)
-- [EN] Main language of the script ('es' for Spanish, 'en' for English, etc)
Config.Locale = 'es'

-- [ES] Framework (Base del servidor). Opciones: 'auto' (detecta automáticamente), 'esx', 'qb', 'qbx', 'standalone'
-- [EN] Core Framework. Options: 'auto' (detects automatically), 'esx', 'qb', 'qbx', 'standalone'
Config.Framework = 'auto'

-- [ES] ¿Quieres que el coche se guarde en la base de datos (garaje del jugador) tras reclamarlo?
--      true = Se guarda | false = Solo se le da para usarlo en el momento
-- [EN] Do you want the car to be saved in the database (player's garage) after claiming it?
--      true = Saved | false = Only given for current use
Config.Persistence = true

-- [ES] Nombre de la tabla en tu base de datos donde se registran los que ya reclamaron
-- [EN] Name of the table in your database where claimed vehicles are registered
Config.ClaimsTable = 'zyra_welcome_car'

-- =========================================================================================
--  [2] VEHICLE & NPC SETTINGS / CONFIGURACIÓN DEL COCHE Y EL NPC
-- =========================================================================================

-- [ES] ¿Qué modelo de coche quieres regalar? (Busca modelos en wiki.rage.mp/index.php?title=Vehicles)
-- [EN] What car model do you want to give away? (Find models at wiki.rage.mp/index.php?title=Vehicles)
Config.ModeloCoche = 'panto'

-- [ES] Configuración del NPC (El personaje que te entrega el coche)
-- [EN] NPC Configuration (The character that gives you the car)
Config.NPC = {
    model = 'mp_m_waremech_01', -- [ES] Modelo del NPC | [EN] NPC Model
    coords = vector3(-517.4279, -251.7720, 35.6687), -- [ES] Dónde aparecerá (X,Y,Z) | [EN] Where it will spawn (X,Y,Z)
    heading = 212.1178 -- [ES] Hacia dónde mirará el NPC | [EN] Where the NPC will face
}

-- [ES] Configuración de dónde aparecerá el coche cuando lo reclamen
-- [EN] Configuration of where the car will spawn when claimed
Config.SpawnCar = {
    coords = vector3(-515.3444, -296.1553, 34.5628), -- [ES] Coordenadas (X,Y,Z) | [EN] Coordinates (X,Y,Z)
    heading = 22.0862 -- [ES] Hacia dónde apuntará el coche | [EN] Where the car will face
}

-- =========================================================================================
--  [3] KEYS SYSTEM / SISTEMA DE LLAVES
-- =========================================================================================

-- [ES] ¿Qué sistema de llaves usas en tu servidor?
--      Opciones: 'auto', 'okok', 'ox', 'qb', 'esx', 'lj', 'qs', 'wasabi', 'cd', 'custom', 'none'
-- [EN] What key system do you use on your server?
--      Options: 'auto', 'okok', 'ox', 'qb', 'esx', 'lj', 'qs', 'wasabi', 'cd', 'custom', 'none'
Config.Keys = {
    type = 'auto'
}

-- =========================================================================================
--  [4] DATABASE (ADVANCED) / BASE DE DATOS (AVANZADO)
-- =========================================================================================

-- [ES] Configuración de guardado para ESX
-- [EN] Save configuration for ESX
Config.ESX = {
    ownedVehiclesTable = 'owned_vehicles', -- [ES] Tabla de vehículos | [EN] Vehicles table
    fields = {
        owner    = 'owner',
        plate    = 'plate',
        vehicle  = 'vehicle',
        type     = 'type',
        job      = 'job',
        stored   = 'stored',
        parking  = 'parking',
        pound    = 'pound',
        mileage  = 'mileage',
        glovebox = 'glovebox',
        trunk    = 'trunk'
    },
    defaults = {
        typeValue     = 'car',
        jobValue      = 'civ',      
        storedValue   = 1,          -- [ES] 1 = Guardado en garaje | [EN] 1 = Stored in garage
        parkingValue  = 'central',  -- [ES] Nombre de tu garaje | [EN] Name of your garage
        poundValue    = 0,
        mileageValue  = 0,
        gloveboxValue = '{}',       
        trunkValue    = '{}'        
    }
}

-- [ES] Configuración de guardado para QB/Qbox
-- [EN] Save configuration for QB/Qbox
Config.QB = {
    defaultGarage = 'legion' -- [ES] Nombre del garaje por defecto | [EN] Default garage name
}

-- =========================================================================================
--  [5] VISUAL INTERFACE (HTML MENU) / INTERFAZ VISUAL (MENÚ HTML)
-- =========================================================================================

Config.UIData = {
    nombre = 'Vehículo de Bienvenida', -- [ES] Título principal | [EN] Main title
    descripcion = 'Vehículo cortesía del Ayuntamiento para nuevos ciudadanos.', -- [ES] Descripción | [EN] Description
    imagen = 'https://i.gyazo.com/34415de81304596b614a608681df3df8.png', -- [ES] Imagen del coche | [EN] Car image link
    prestaciones = {
        velocidad = '120 km/h',
        aceleracion = 'Media',
        consumo = 'Bajo'
    },
    nombre_server = {
        nombre = 'Zyra Store',
        informacion = '¡Bienvenido a la ciudad!'
    }
}

-- =========================================================================================
--  [6] UI COMPATIBILITY / COMPATIBILIDAD UI (NOTIFICATIONS & TEXTUI)
-- =========================================================================================

-- [ES] Sistema de Notificaciones. Opciones: 'zyra', 'ox_lib', 'okok', 'mythic', 'qb', 'esx', 'custom', 'default'
-- [EN] Notification System. Options: 'zyra', 'ox_lib', 'okok', 'mythic', 'qb', 'esx', 'custom', 'default'
Config.NotifySystem = 'zyra'

-- [ES] Sistema de TextUI (Texto en pantalla 3D o UI). Opciones: 'zyra', 'ox_lib', 'okok', 'qb', 'esx', 'custom', 'default'
-- [EN] TextUI System (3D on-screen text or UI). Options: 'zyra', 'ox_lib', 'okok', 'qb', 'esx', 'custom', 'default'
Config.TextUISystem = 'zyra'

-- =========================================================================================
--  [7] DISCORD LOGS
-- =========================================================================================

-- [ES] Si quieres enviar un mensaje a Discord cada vez que alguien reclame, pon aquí el Webhook. Si lo dejas vacío (''), no se enviarán logs.
-- [EN] If you want to send a Discord message every time someone claims, put the Webhook here. If you leave it empty (''), no logs will be sent.
Config.DiscordWebhook = ''
