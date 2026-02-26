local mp = require("mp")
local active = false

local function loop_chapter()
    local i = mp.get_property_number("chapter", 0) + 1
    local chapters = mp.get_property_native("chapter-list")
    chapters[#chapters + 1] = {
        time = mp.get_property_number("duration/full")
    }
    if active then
        local n = -1 * (2 ^ 63);
        mp.set_property_number("ab-loop-a", n)
        mp.set_property_number("ab-loop-b", n)
        mp.osd_message("Unlooping: " .. chapters[i].title)
        active = false
        return
    end
    mp.set_property_number("ab-loop-a", chapters[i    ].time)
    mp.set_property_number("ab-loop-b", chapters[i + 1].time)
    mp.osd_message("Looping: " .. chapters[i].title)
    active = true
end

mp.add_key_binding("Ctrl+l", "loop-chapter", loop_chapter)
