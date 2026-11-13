fx_version 'cerulean'
game 'gta5'

author 'Zyra Store'
description 'Vehículo de bienvenida'
version '1.0.1'

lua54 'yes'

ui_page 'html/index.html'

files {
    'html/index.html',
    'html/evogria-font.css',
    'html/style.css',
    'html/script.js',
    'html/nui-bridge.js',
    'html/fonts/*.otf',
    'html/fonts/*.*',
    'html/sounds/*.*'
}

shared_scripts {
    'config.lua',
    'locales/locales.lua',
    'locales/en.lua',
    'locales/es.lua',
    'locales/pt.lua',
    'locales/fr.lua',
    'locales/de.lua',
    'locales/ru.lua',
    'locales/pl.lua',
    'locales/tr.lua',
    'locales/it.lua',
    'locales/zh.lua',
    'locales/ar.lua',
    'locales/ko.lua',
    'locales/th.lua'
}

client_scripts {
    'client.lua'
}

server_scripts {
    '@oxmysql/lib/MySQL.lua', -- opcional
    'server/garage_adapter.lua',
    'server.lua'
}

escrow_ignore {
    'config.lua'
}
dependency '/assetpacks'
