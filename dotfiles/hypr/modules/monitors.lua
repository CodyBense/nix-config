if Hostname == "revan" then
    hl.monitor({
        output = "eDP-1",
        position = "0x0",
        mode = "1920x1200@59.950",
        scale = "1",
    })

    hl.monitor({
        output = "DP-3",
        position = "1920x0",
        mode = "2560x1440@60",
        scale = "1",
        transform = 2,
    })
elseif Hostname == "anakin" then
    hl.monitor({
        output = "HDMI-A-1",
        position = "1920x0",
        mode = "2560x1440@60",
        scale = "1",
        transform = 2,
    })
else
    hl.monitor({
        output = "DP-2",
        position = "1920x0",
        mode = "2560x1440@60",
        scale = "1",
        transform = 2,
    })
end
