fx_version 'cerulean'
game 'gta5'
lua54 'yes'

name 'pigeon-no-pistol-whip'
author 'Pigeon Studios'
description 'Stops players hitting people with the gun in their hand, by blocking melee attacks while they hold one.'
version '1.0.0'
repository 'https://github.com/pigeon-studios-uk/pigeon-no-pistol-whip'

-- Pigeon Studios version registry entry, read by server/version_check.lua.
pigeon_slug 'pigeon-no-pistol-whip'

client_scripts {
    'configuration/config.lua',
    'client/main.lua',
}

server_scripts {
    'server/version_check.lua',
}
