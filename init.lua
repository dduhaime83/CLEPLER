--========================================================--
-- CLEPLER
-- init.lua
--
-- Project bootstrap
--========================================================--

local CLEPLER = {}

CLEPLER.Version = "0.1.0"

local modules = {
    'config.config',
    'core.state',
    'core.heartbeat',
    'core.commands',
}

function CLEPLER.Start()
    for _, module in ipairs(modules) do
        require(module)
    end

    print(string.format("[CLEPLER] v%s loaded.", CLEPLER.Version))
end

return CLEPLER
