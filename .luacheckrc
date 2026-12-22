-- Factorio runs Lua 5.2 with its own globals. Type-level checks come from
-- lua-language-server (./dev check); luacheck catches unused vars, shadowing, etc.
std = "lua52"
max_line_length = 120
exclude_files = { "api/**", "dist/**" }

-- Stage globals. Writable ones are assigned by mods; read-only are engine-provided.
globals = { "data", "storage" }
read_globals = {
  "mods", "settings", "feature_flags", "helpers", "prototypes",
  "script", "game", "remote", "commands", "rendering", "rcon", "defines",
  "log", "localised_print", "table_size", "serpent", "util",
  "__DebugAdapter", "__Profiler",
}
