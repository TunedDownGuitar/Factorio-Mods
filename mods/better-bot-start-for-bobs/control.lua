local kits = require("kits")

-- Give the starting kit on a player's first spawn, and on respawn if that setting is on.
-- The tier is read when the kit is given. In freeplay the character
-- only exists after the crash-site intro, so players wait in storage.pending until
-- they have one.

local function warn(message)
    log("[better-bot-start-for-bobs] " .. message)
end

---@param player LuaPlayer
---@return boolean done false if the player has no character yet
local function give_kit(player)
    local kit = kits[settings.global["better-bot-start-for-bobs-tier"].value]
    if not kit then
        return true
    end
    if not player.character then
        return false
    end

    if prototypes.item[kit.armor] then
        local slot = player.get_inventory(defines.inventory.character_armor)[1]
        -- Keep any armor the player already has.
        if slot.valid_for_read then
            player.insert(slot)
            slot.clear()
        end
        slot.set_stack({ name = kit.armor, count = 1 })

        local grid = slot.grid
        if grid then
            for _, entry in ipairs(kit.equipment) do
                local name, x, y = entry[1], entry[2], entry[3]
                if prototypes.equipment[name] then
                    local equipment = grid.put({ name = name, position = { x, y } })
                    if equipment then
                        equipment.energy = equipment.max_energy
                    else
                        warn("could not place " .. name .. " at " .. x .. "," .. y)
                    end
                else
                    warn("missing equipment " .. name)
                end
            end
        else
            warn(kit.armor .. " has no equipment grid")
        end
    else
        warn("missing armor " .. kit.armor)
    end

    if prototypes.item[kit.robot] then
        player.insert({ name = kit.robot, count = kit.robot_count })
    else
        warn("missing robot " .. kit.robot)
    end

    return true
end

---@param player_index uint
local function try(player_index)
    local player = game.get_player(player_index)
    if not player then
        storage.pending[player_index] = nil
    elseif give_kit(player) then
        storage.pending[player_index] = nil
    end
end

local function try_event(event)
    if storage.pending[event.player_index] then
        try(event.player_index)
    end
end

script.on_init(function()
    storage.pending = {}
end)

script.on_configuration_changed(function()
    storage.pending = storage.pending or {}
end)

script.on_event(defines.events.on_player_created, function(event)
    storage.pending[event.player_index] = true
    try(event.player_index)
end)

script.on_event(defines.events.on_player_respawned, function(event)
    if settings.global["better-bot-start-for-bobs-respawn"].value then
        storage.pending[event.player_index] = true
        try(event.player_index)
    end
end)

script.on_event(defines.events.on_cutscene_cancelled, try_event)
script.on_event(defines.events.on_cutscene_finished, try_event)

-- Fallback for any other way a character arrives later.
script.on_nth_tick(60, function()
    for player_index in pairs(storage.pending) do
        try(player_index)
    end
end)
