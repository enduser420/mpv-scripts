for i = 0, 9 do
    mp.add_key_binding("KP"..i, "advance_"..i, function()
        mp.set_property_number("time-pos", mp.get_property_number("duration", 0) * (i * 0.1))
    end)
end
