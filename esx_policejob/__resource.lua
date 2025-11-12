resource_manifest_version '44febabe-d386-4d18-afbe-5e627f4af937'

description 'ESX Police Job'

version '1.0.0'

server_scripts {
  '@es_extended/locale.lua',
  'locales/en.lua',
  'locales/pl.lua',
  'config.lua',
  'server/main.lua'
}

ui_page 'web/dist/index.html'

files {
  'web/dist/index.html',
  'web/dist/style.css',
  'web/dist/script.js'
}

dependencies {
  'es_extended',
  'esx_society',
  'carkey',
  'illenium-appearance'
}

client_scripts {
  '@es_extended/locale.lua',
  'locales/en.lua',
  'locales/pl.lua',
  'config.lua',
  'client/main.lua'
}
