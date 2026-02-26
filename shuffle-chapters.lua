local mp = require("mp")
local active = false

local function shuffle_chapters()
    local chapters = mp.get_property_native("chapter-list")
    mp.set_property("time-pos/full", chapters[math.random(1, #chapters + 1)].time)
end

mp.add_key_binding("Ctrl+F10", "shuffle-chapters", function()
    if active then
        mp.unobserve_property(shuffle_chapters)
        mp.osd_message("Unshuffling chapters")
        active = false
    else
        mp.observe_property("chapter", nil, shuffle_chapters)
        mp.osd_message("Shuffling chapters")
        active = true
    end
end)
