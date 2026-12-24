---------------------
---- MY PROGRAMS ----
---------------------

-- Set programs that you use
local terminal    = "foot"
local fileManager = "dolphin"
local menu        = "qs ipc call launcher toggle"
local background  = "qs ipc call launcher wallpapers"

-- old wmenu style launchers
-- local menu        = "wmenu-pretty --run"
-- local background  = "ls $HOME/Pictures/wallpapers | wmenu-pretty -p 'select wallpaper' -l 10 -i | xargs -I {} set-background '{}'"

---------------------
---- KEYBINDINGS ----
---------------------

local mainMod = "SUPER" -- Sets "Windows" key as main modifier

-- Example binds, see https://wiki.hypr.land/Configuring/Basics/Binds/ for more
hl.bind(mainMod .. " + SHIFT + RETURN", hl.dsp.exec_cmd(terminal))
local closeWindowBind = hl.bind(mainMod .. " + SHIFT + C", hl.dsp.window.close())
hl.bind(mainMod .. " + SHIFT + Q", hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))
hl.bind(mainMod .. " + SHIFT + SPACE", hl.dsp.window.float({ action = "toggle" }))

-- Select region and copy to clipboard
hl.bind("SUPER + SHIFT + S", hl.dsp.exec_cmd([[grim -g "$(slurp)" - | wl-copy]]))

-- wallpaper change, b random, shift + b select
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd("set-background"))
hl.bind(mainMod .. " + SHIFT + B", hl.dsp.exec_cmd(background))
-- lock
hl.bind(mainMod .. " + L", hl.dsp.exec_cmd("waterbear-lock"))
-- focus
hl.bind(mainMod .. " + F", hl.dsp.exec_cmd("qs ipc call focus toggle"))
hl.bind(mainMod .. "+ semicolon", hl.dsp.exec_cmd("qs ipc call focus palette"))
-- open system centre
hl.bind(mainMod .. " + O", hl.dsp.exec_cmd("qs ipc call centre toggle"))
hl.bind(mainMod .. " + N", hl.dsp.exec_cmd("qs ipc call centre notifications"))
hl.bind(mainMod .. " + C", hl.dsp.exec_cmd("qs ipc call centre clipboard"))
-- open system clock
hl.bind(mainMod .. " + T", hl.dsp.exec_cmd("qs ipc call clock toggle"))
-- cycle power mode
hl.bind(mainMod .. " + M", hl.dsp.exec_cmd("qs ipc call power cycle"))
-- toggle caffeine mode (idle inhibit)
hl.bind(mainMod .. " + I", hl.dsp.exec_cmd("qs ipc call caffeine toggle"))
-- toggle wireguard 
hl.bind(mainMod .. " + W", hl.dsp.exec_cmd("qs ipc call wireguard toggle"))
-- selection oracle
hl.bind(mainMod .. " + S", hl.dsp.exec_cmd("selection-oracle"))
-- open a program
hl.bind(mainMod .. " + P", hl.dsp.exec_cmd(menu))

-- hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
hl.bind(mainMod .. " + D", hl.dsp.layout("togglesplit"))    -- dwindle only

-- Dwindle movement and swapping
hl.bind(mainMod .. " + H",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + K",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + J",  hl.dsp.focus({ direction = "down" }))

hl.bind(mainMod .. " + SHIFT + H",  hl.dsp.window.swap({ direction = "left" }))
hl.bind(mainMod .. " + SHIFT + L", hl.dsp.window.swap({ direction = "right" }))
hl.bind(mainMod .. " + SHIFT + K",    hl.dsp.window.swap({ direction = "up" }))
hl.bind(mainMod .. " + SHIFT + J",  hl.dsp.window.swap({ direction = "down" }))


-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
for i = 1, 10 do
  local key = i % 10 -- 10 maps to key 0
  hl.bind(mainMod .. " + " .. key,             hl.dsp.focus({ workspace = i}))
  hl.bind(mainMod .. " + SHIFT + " .. key,     hl.dsp.window.move({ workspace = i }))
end

-- Example special workspace (scratchpad), no need for scratchpad
-- hl.bind(mainMod .. " + S",         hl.dsp.workspace.toggle_special("magic"))
-- hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume and LCD brightness
-- hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("qs ipc call osd volumeUp"), { locked = true, repeating = true })
-- hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("qs ipc call osd volumeDown"),      { locked = true, repeating = true })
-- hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true, repeating = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("qs ipc call osd volumeMute"),     { locked = true, repeating = true })

hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true, repeating = true })

-- hl.bind("XF86MonBrightnessUp",  hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),                  { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",  hl.dsp.exec_cmd("qs ipc call osd brightnessUp"),                  { locked = true, repeating = true })
-- hl.bind("XF86MonBrightnessDown",hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),                  { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown",hl.dsp.exec_cmd("qs ipc call osd brightnessDown"),                  { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })

-- -- terminal
-- bind("SUPER SHIFT", "RETURN", function()
  --   exec("foot")
  -- end)
  --
  -- -- app launcher
  -- bind("SUPER", "P", function()
    --   exec("wmenu-pretty --run")
    -- end)
    --
    -- -- close window
    -- bind("SUPER SHIFT", "C", function()
      --   active.kill()
      -- end)
      --
      -- -- reload config
      -- bind("SUPER SHIFT", "R", function()
        --   hyprctl("reload")
        -- end)
        --
        -- -- exit hyprland
        -- bind("SUPER SHIFT", "Q", function()
          --   exec("hyprshutdown")
          -- end)
