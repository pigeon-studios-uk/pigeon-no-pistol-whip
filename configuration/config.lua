Config = {}

-- GTA's melee attack controls, blocked while a player is on foot holding a gun. Shooting (24) and
-- reloading (45) are separate controls and keep working.
-- See https://docs.fivem.net/docs/game-references/controls/
Config.BlockedControls = {
    140,    -- INPUT_MELEE_ATTACK_LIGHT (R)
    141,    -- INPUT_MELEE_ATTACK_HEAVY (Q)
    142,    -- INPUT_MELEE_ATTACK_ALTERNATE (left mouse button, close to someone)
    263,    -- INPUT_MELEE_ATTACK1 (R)
    264,    -- INPUT_MELEE_ATTACK2 (Q)
}

-- Update checks are controlled in server.cfg for every Pigeon Studios resource at once:
--     set pigeon_update_check "on"      (default)  |  "quiet"  |  "off"
