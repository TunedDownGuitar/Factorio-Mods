local shared = require("shared")

local settings = {}

for i, bot in ipairs(shared.bots) do
    local bot_name = { "entity-name." .. bot }
    local order = string.format("%02d", i)

    table.insert(settings, {
        type = "double-setting",
        name = shared.setting_name(bot, "health-multiplier"),
        setting_type = "startup",
        default_value = 1,
        minimum_value = 0.1,
        maximum_value = 100,
        order = order .. "-a",
        localised_name = { "resistant-bots.health-multiplier", bot_name },
        localised_description = { "resistant-bots.health-multiplier-description" },
    })

    for j, damage_type in ipairs(shared.damage_types) do
        table.insert(settings, {
            type = "bool-setting",
            name = shared.setting_name(bot, damage_type),
            setting_type = "startup",
            default_value = shared.defaults[bot][damage_type] == true,
            order = string.format("%s-b%02d", order, j),
            localised_name = { "resistant-bots.resistance", bot_name, { "damage-type-name." .. damage_type } },
        })
    end

    table.insert(settings, {
        type = "bool-setting",
        name = shared.setting_name(bot, "other"),
        setting_type = "startup",
        default_value = false,
        order = order .. "-c",
        localised_name = { "resistant-bots.resistance-other", bot_name },
        localised_description = { "resistant-bots.resistance-other-description" },
    })
end

data:extend(settings)
