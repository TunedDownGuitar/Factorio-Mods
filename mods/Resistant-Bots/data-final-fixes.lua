local shared = require("shared")

local known = {}
for _, damage_type in ipairs(shared.damage_types) do
    known[damage_type] = true
end

local function enabled(bot, damage_type)
    local key = known[damage_type] and damage_type or "other"
    return settings.startup[shared.setting_name(bot, key)].value
end

-- Set a resistance to 100%, replacing any existing entry for that type.
local function make_immune(resistances, damage_type)
    for _, resistance in pairs(resistances) do
        if resistance.type == damage_type then
            resistance.decrease = nil
            resistance.percent = 100
            return
        end
    end
    table.insert(resistances, { type = damage_type, percent = 100 })
end

for _, bot_type in ipairs(shared.bots) do
    local multiplier = settings.startup[shared.setting_name(bot_type, "health-multiplier")].value

    for _, bot in pairs(data.raw[bot_type]) do
        bot.max_health = (bot.max_health or 10) * multiplier
        bot.resistances = bot.resistances or {}

        for damage_type in pairs(data.raw["damage-type"]) do
            if enabled(bot_type, damage_type) then
                make_immune(bot.resistances, damage_type)
            end
        end
    end
end
