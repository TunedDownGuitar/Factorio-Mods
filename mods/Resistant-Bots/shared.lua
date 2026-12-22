-- Shared between the settings and data stages.
local shared = {}

shared.bots = { "construction-robot", "logistic-robot" }

-- Factorio's built-in damage types. Types added by other mods use the "other" setting.
shared.damage_types = { "physical", "impact", "fire", "acid", "poison", "explosion", "laser", "electric" }

-- Immunities that are on by default, matching the original mod.
shared.defaults = {
    ["construction-robot"] = { fire = true, acid = true, poison = true, electric = true },
    ["logistic-robot"] = {},
}

function shared.setting_name(bot, key)
    return "resistant-bots-" .. bot .. "-" .. key
end

return shared
