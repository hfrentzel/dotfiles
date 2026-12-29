local wezterm = require('wezterm')
local config = {}

config.harfbuzz_features = { 'calt = 0', 'clig = 0', 'liga = 0' }
config.window_padding = { left = 0, right = 0, bottom = 0 }
config.font_size = 13.0
config.adjust_window_size_when_changing_font_size = false

if wezterm.target_triple:find('windows') ~= nil then
    config.default_prog = { os.getenv('USERPROFILE') .. '/.local/bin/nu.exe' }
end

local key_config = require('keys')
for k, v in pairs(key_config) do
    config[k] = v
end

local status_config = require('statusbar')
for k, v in pairs(status_config) do
    config[k] = v
end

return config
