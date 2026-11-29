fx_version 'cerulean'
game 'gta5'
lua54 'yes'

name 'kora_peds'
description 'Kora android fox add-on peds (female kora_ped, male kora_ped_male) with animated tails'
author 'Crowley - MRC Scripts (https://mrcscripts.tebex.io, https://github.com/gononono64)'
version '1.0.0'

dependency 'kora_lib'

shared_scripts {
    '@kora_lib/init.lua',
    'config.lua',
}
client_script 'core/client.lua'
server_script 'core/server.lua'

files { 'stream/data/peds.meta' }
data_file 'PED_METADATA_FILE' 'stream/data/peds.meta'
data_file 'DLC_ITYP_REQUEST' 'stream/kora_peds.ytyp'
