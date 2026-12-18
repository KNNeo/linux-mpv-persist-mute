local msg = require 'mp.msg'

-- Get the path of this script
local config_home = os.getenv("HOME") .. "/.config"
local mute_file = config_home .. "/celluloid/mute-status.txt"

-- Save mute status to file
local function save_mute(_, value)
    local mute = value and "yes" or "no"
    local file = io.open(mute_file, "w")
    if file then
        file:write(mute)
        file:close()
        msg.info("Saved mute status: " .. mute)
    else
        msg.error("Failed to write mute status")
    end
end

-- Read mute status from file
local function read_mute()
    local file = io.open(mute_file, "r")
    if file then
        local status = file:read("*l")
        file:close()
        if status == "yes" or status == "no" then
            mp.set_property_bool("mute", status == "yes")
            msg.info("Restored mute status: " .. status)            
        end
    end
    mp.osd_message("Muted: " .. tostring(mp.get_property_bool("mute") == true and "yes" or "no"), 1)
    -- Watch for changes
    mp.observe_property("mute", "bool", save_mute)
end

-- Restore on file load
mp.register_event("start-file", read_mute)


