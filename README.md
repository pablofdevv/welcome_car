# welcome_car

Recurso para FiveM que entrega un vehículo de bienvenida a cada jugador desde un NPC. Cada identificador solo puede reclamarlo una vez. Según la configuración, el vehículo se guarda en el garaje del jugador y se le entregan las llaves.

El nombre de la carpeta debe ser `welcome_car`: el recurso exporta `GiveWelcomeVehicle` desde `server/garage_adapter.lua` y `server.lua` lo llama como `exports['welcome_car']`.

## Características

- NPC en `Config.NPC` que entrega el vehículo definido en `Config.ModeloCoche`.
- Un único reclamo por identificador, con una tabla `zyra_welcome_car` (`UNIQUE` sobre `owner_identifier`).
- Creación automática de la tabla al arrancar (`server.lua`, `MySQL.ready`).
- Aparición del vehículo en `Config.SpawnCar`.
- Guardado en garaje opcional (`Config.Persistence`) mediante un adaptador que detecta el garaje activo (`server/garage_adapter.lua`).
- Entrega de llaves según `Config.Keys.type` (`auto` detecta el sistema activo).
- Menú NUI en `html/` con título, descripción e imagen configurables en `Config.UIData`.
- Textos en varios idiomas (`locales/`), con `Config.Locale`.

## Dependencias

Declaradas en `fxmanifest.lua`:

- `@oxmysql/lib/MySQL.lua`, marcado como opcional en el manifiesto.

Usadas por el código:

- `oxmysql`: `server.lua` usa `MySQL.ready`, `MySQL.query` y `exports.oxmysql`. Es necesario aunque el manifiesto lo marque como opcional.
- `ox_lib`: opcional. Se usa para propiedades del vehículo y notificaciones si está iniciado.
- Framework: ESX, QBCore, Qbox o standalone (`Config.Framework = 'auto'`).
- Garaje y sistema de llaves: opcionales, detectados automáticamente. La lista de garajes soportados está en `README_INSTALL.md`.

## Requisitos previos

- Servidor FiveM con `oxmysql` y una base de datos MySQL.
- Un framework compatible (ESX, QBCore o Qbox) o standalone.

## Instalación

1. Copia la carpeta `welcome_car` en tu carpeta `resources` (sin cambiarle el nombre).
2. En `server.cfg`:

```
ensure oxmysql
ensure welcome_car
```

3. No hace falta importar SQL. La tabla `zyra_welcome_car` se crea al arrancar. `sql.sql` contiene el mismo esquema como referencia.
4. Si quieres cambiar el idioma, el modelo, la posición del NPC o la imagen, edita `config.lua`.

Para la compatibilidad de garajes, llaves e interfaz, consulta `README_INSTALL.md`.

## Configuración

En `config.lua`:

- `Config.Locale`: idioma (`es`, `en`, etc.).
- `Config.Framework`: `auto`, `esx`, `qb`, `qbx` o `standalone`.
- `Config.Persistence`: `true` guarda el vehículo en el garaje; `false` solo lo entrega para usarlo en el momento.
- `Config.ClaimsTable`: nombre de la tabla de reclamos (`zyra_welcome_car` por defecto).
- `Config.ModeloCoche`: modelo del vehículo.
- `Config.NPC` y `Config.SpawnCar`: modelo, coordenadas y orientación.
- `Config.Keys.type`: sistema de llaves (`auto`, `okok`, `ox`, `qb`, `esx`, `lj`, `qs`, `wasabi`, `cd`, `custom`, `none`).
- `Config.ESX` y `Config.QB`: tabla de vehículos y garaje por defecto.
- `Config.UIData`: textos del menú e imagen. La imagen por defecto es una URL externa de Gyazo.

## Uso

- Acércate al NPC y reclama el vehículo. El cliente envía `welcomeveh:claim` al servidor.
- El servidor comprueba en la tabla si el jugador ya lo reclamó. Si no lo ha hecho, lo registra y entrega el vehículo.

## Estructura

```
welcome_car/
├── config.lua            Configuración
├── client.lua            NPC, interacción, menú y spawn del vehículo
├── server.lua            Reclamo, base de datos y entrega
├── server/
│   └── garage_adapter.lua    Detección de garaje y llaves; export GiveWelcomeVehicle
├── locales/              Textos en varios idiomas
├── html/                 Interfaz NUI (index.html, script.js, style.css, nui-bridge.js, fonts/, sounds/)
├── sql.sql               Esquema de la tabla (referencia; no hace falta importarlo)
├── README_INSTALL.md     Guía de instalación de compatibilidad (texto original)
└── fxmanifest.lua
```

## Limitaciones y estado

- No se ha probado en un servidor FiveM. La instalación no está verificada.
- No se ha comprobado cada garaje y sistema de llaves de la lista de compatibilidad.
- La imagen del menú es una URL externa (Gyazo) que depende de un servicio de terceros.
- Hay una inconsistencia en el manifiesto: `oxmysql` aparece como opcional, pero el servidor lo usa directamente.

## Licencia

El propietario todavía no ha definido la licencia de este recurso.
