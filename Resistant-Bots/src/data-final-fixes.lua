for _, bot in pairs(data.raw["construction-robot"]) do
    bot.resistances = bot.resistances or {}
    for _, rt in ipairs({"fire", "poison", "acid", "electric"}) do
        table.insert(bot.resistances, {type = rt, percent = 100})
    end
end