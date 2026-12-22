data:extend({
    {
        type = "string-setting",
        name = "better-bot-start-for-bobs-tier",
        setting_type = "runtime-global",
        default_value = "tier-1",
        allowed_values = { "off", "tier-1", "tier-2", "tier-3" },
        order = "a",
    },
    {
        type = "bool-setting",
        name = "better-bot-start-for-bobs-respawn",
        setting_type = "runtime-global",
        default_value = false,
        order = "b",
    },
})
