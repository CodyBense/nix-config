-- Get hostname from envvars or something

local handle = io.popen("hostname")
Hostname = "unknown" -- Default fallback

-- If there is a hostname at all
if handle then
    local result = handle:read("*l") -- Read the first line
    handle:close()
    if result then
        Hostname = result:gsub("%s+", "") -- Remove whitespace/newlines
    end
end

if Hostname == "anakin" then
    -- yami: its look, keys, window rules, colours and autostart (~/.config/yami/hypr).
    -- What you write below wins. `yami hypr disconnect` takes these lines out.
    do local c = os.getenv("XDG_CONFIG_HOME") if not c or c:sub(1, 1) ~= "/" then c = (os.getenv("HOME") or "") .. "/.config" end local ok, e = pcall(dofile, c .. "/yami/hypr/yami.lua") if not ok then hl.notification.create({ text = "yami: " .. tostring(e), timeout = 10000 }) end end
end

-- Import everything else
require("autoload")
