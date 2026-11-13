# Zyra Store - Vehículo de Bienvenida (Welcome Car)

¡Gracias por adquirir nuestro sistema de Vehículo de Bienvenida!
Este recurso está diseñado para integrarse de forma **automática** con más de 34 sistemas de garajes diferentes y con cualquier framework (ESX, QBCore, Qbox o Standalone).

---

##  Instalación y Características (Plug & Play)

Este script ha sido diseñado para ser **Cero Configuración**. Olvídate de instalar tablas, buscar exports o pelear con frameworks. Todo es automático.

** Características Automáticas:**
- **Inyección SQL Automática:** El script crea la tabla necesaria en tu base de datos por sí solo. *¡No necesitas importar ningún archivo .sql!*
- **Auto-Detección de Framework:** Escanea tu servidor y se adapta a ESX, QBCore, Qbox o Standalone sin que tú toques nada.
- **Auto-Detección de Garajes:** Conecta nativamente con más de 34 garajes (okok, qs, cd, qb, ox...) sin requerir configuración extra.
- **Auto-Detección de Llaves:** Entrega las llaves usando el sistema que ya tengas instalado (okokVehicleKeys, ox_vehiclekeys, qb-vehiclekeys, etc.).

**Pasos de instalación:**
1. Descarga el recurso y ponlo en tu carpeta `resources`.
2. Renombra la carpeta si es necesario (se recomienda `welcome_car`).
3. (Opcional) Abre `config.lua` solo si quieres cambiar el idioma, el coche que regalas, o la imagen. Todo lo demás se auto-configura gracias a la variable `'auto'`.
4. Asegúrate de añadir `ensure welcome_car` en tu `server.cfg`.
5. Inicia el servidor. ¡Listo!

---

##  Compatibilidad de Garajes (Automática)

El recurso incluye un **Adaptador Universal** (`server/garage_adapter.lua`) que detectará automáticamente cuál de estos 34+ garajes estás usando y guardará el vehículo directamente en él, dándote también las llaves.

### Garajes Soportados Oficialmente:
| Framework / Tipo | Sistema |
|---|---|
| **QBCore** | `qb-garages`, `qb-garage` (y forks populares) |
| **QBX (Qbox)** | `qbx_garages` |
| **ESX** | `esx_garage`, `esx_garagejob`, `esx_garage_new`, `esx_garage_old` |
| **Standalone / Varios** | `okokGarage`, `ox_garage`, `ox_garage_v2`, `cd_garage`, `qs-garages`, `qs-garages-rewrite`, `Renewed-Garage`, `renewed-garage-v2`, `nd_garage`, `nd_garages`, `vrp_garages`, `vrp_garage_system`, `LunaGarage`, `LunaraGarage`, `FiveM-Garage`, `AdvancedGarage`, `PremiumGarage`, `RealisticGarage`, `CustomGarageSystem`, `UltimateGarage`, `GarageSystem`, `StandaloneGarage`, `cGarage`, `GaragePlus`, `AdvancedGarageSystem`, `ModernGarage` |

### ¿Tu garaje no está en la lista? (Añadir Custom)

Si usas un garaje completamente privado y distinto a todos estos, puedes añadirlo en 1 minuto:
1. Abre el archivo `server/garage_adapter.lua`.
2. En la lista `resources` (línea 10), añade el nombre de la carpeta de tu garaje (ej: `'mi_garaje_privado'`).
3. Baja hasta la tabla `adapters` (línea ~30) y añade el export o evento que usa tu garaje para guardar vehículos.
   ```lua
   ['mi_garaje_privado'] = {
       give = function(src, m, p, pr, g)
           -- Pon aquí el export de tu garaje
           exports['mi_garaje_privado']:SaveCar(p, pr, g)
       end
   },
   ```

---

##  Compatibilidad de UI (Notificaciones y TextUI)

El script detecta y utiliza de forma nativa los sistemas visuales más populares. Puedes configurarlo fácilmente en `config.lua`:

**Notificaciones Soportadas:**
- `zyra` (zyra_notify)
- `ox_lib`
- `okok` (okokNotify)
- `mythic` (mythic_notify)
- `qb` (QBCore nativo)
- `esx` (ESX nativo)
- `default` (GTA V nativo)

**TextUI Soportados (Textos en 3D/Pantalla):**
- `zyra` (zyra_textui)
- `ox_lib`
- `okok` (okokTextUI)
- `qb` (QBCore DrawText)
- `esx` (ESX TextUI)
- `default` (Texto de ayuda nativo de GTA V)
##  Cómo cambiar la imagen del Coche

Para que el menú HTML (NUI) cargue tu propia imagen:
1. Sube tu imagen transparente (formato `.png` recomendado) a una plataforma como [Gyazo](https://gyazo.com), [Imgur](https://imgur.com) o Discord.
2. Copia el **enlace directo** a la imagen (debe terminar en `.png` o `.jpg`).
3. Abre el archivo `config.lua` y pégalo en la variable `Config.UIData.imagen`:
   ```lua
   Config.UIData = {
       imagen = 'https://i.gyazo.com/TU_ENLACE_AQUI.png',
   ```

---

##  Compatibilidad de Llaves Automática (Top 20 Sistemas)

El script incluye un modo **`'auto'`** en el `config.lua` que escanea tu servidor y asigna las llaves automáticamente usando los sistemas más famosos de España. Soportamos de forma nativa:

| Top Sistemas de Llaves | Framework Principal |
|------------------------|---------------------|
| **okokVehicleKeys** | Standalone (El más usado en ES) |
| **ox_vehiclekeys** | OxLib / Standalone |
| **qb-vehiclekeys** | QBCore / QBox / QBX |
| **esx_vehiclekeys** | ESX Legacy |
| **lj-vehiclekeys** | QBCore |
| **qs-vehiclekeys** | Standalone |
| **wasabi_carlock** | Standalone |
| **cd_garage** | Standalone |

*Nota: También hay un bloque `'custom'` en el config por si utilizas llaves privadas de Zyra Store u otros creadores.*

---
*© Zyra Store - https://discord.gg/zyrastore*
