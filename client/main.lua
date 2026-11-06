--[[
    Pigeon No Pistol Whip: client.

    In GTA, a player holding a gun can hit someone with it by pressing the melee keys close to them. That
    hit is fast, hard to avoid and does a lot of damage. While the player is on foot and holding a gun,
    the melee attack controls are blocked, so the only way to use a gun is to shoot it. Fists and melee
    weapons such as bats and knives work as normal, and reloading isn't affected.

    Outside that it only checks four times a second.
]]

local IDLE_MS = 250
local GUNS = 4 | 2             -- IsPedArmed: guns and throwables, not fists or melee weapons

CreateThread(function()
    while true do
        local ped = PlayerPedId()
        if IsPedOnFoot(ped) and IsPedArmed(ped, GUNS) then
            for _, control in ipairs(Config.BlockedControls) do
                DisableControlAction(0, control, true)
            end
            Wait(0)
        else
            Wait(IDLE_MS)
        end
    end
end)
