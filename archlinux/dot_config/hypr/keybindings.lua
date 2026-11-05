-- █▄▀ █▀▀ █▄█ █▄▄ █ █▄░█ █▀▄ █ █▄░█ █▀▀ █▀
-- █░█ ██▄ ░█░ █▄█ █ █░▀█ █▄▀ █ █░▀█ █▄█ ▄█

-- Main modifier
local mainMod = "Super" -- super / meta / windows key

-- Assign apps
local term = "kitty"
local editor = "neovide"
local file = "dolphin"
local browser = "firefox"

-- Window/Session actions
hl.bind("Super+Shift + P", hl.dsp.exec_cmd("hyprpicker -a"), { description = "Color Picker | 螢幕色彩選取器" })
hl.bind(mainMod .. " + Q", function()
    local win = hl.get_active_window()
    if win and win.class == "Steam" then
        hl.exec_cmd("xdotool windowunmap $(xdotool getactivewindow)")
    else
        hl.dispatch(hl.dsp.window.close())
    end
end, { description = "Close Window | 關閉作用中視窗" })
hl.bind(mainMod .. " + Delete", hl.dsp.exit(), { description = "Exit Hyprland | 結束桌面工作階段" })
hl.bind(mainMod .. " + W", hl.dsp.window.float({ action = "toggle" }), { description = "Toggle Floating | 切換視窗浮動模式" })
hl.bind(mainMod .. " + G", hl.dsp.group.toggle(), { description = "Toggle Group | 切換視窗分組模式" })
hl.bind(mainMod .. " + L", hl.dsp.exec_cmd("LC_TIME=\"zh_TW.UTF-8\" hyprlock"), { description = "Lock Screen | 鎖定螢幕" })
hl.bind("Super+Shift + F", hl.dsp.exec_cmd("/home/ywl/.local/share/bin/windowpin.sh"), { description = "Pin Window | 釘選視窗至所有工作區" })
hl.bind(mainMod .. " + Backspace", hl.dsp.exec_cmd("/home/ywl/.local/share/bin/logoutlaunch.sh"), { description = "Logout Menu | 登出與電源管理選單" })
hl.bind("Ctrl+Alt + W", hl.dsp.exec_cmd("killall waybar || waybar"), { description = "Restart Waybar | 重啟狀態列" })

-- Application shortcuts
hl.bind(mainMod .. " + T", hl.dsp.exec_cmd(term), { description = "Terminal Kitty | 啟動 Kitty 終端機" })
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(file), { description = "File Manager Dolphin | 啟動檔案管理員" })
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }), { description = "Toggle Fullscreen | 切換視窗全螢幕" })
hl.bind("Ctrl+Shift + Escape", hl.dsp.exec_cmd("/home/ywl/.local/share/bin/sysmonlaunch.sh"), { description = "System Monitor | 系統資源監視器" })

-- Rofi menus
hl.bind(mainMod .. " + A", hl.dsp.exec_cmd("pkill -x rofi || /home/ywl/.local/share/bin/rofilaunch.sh d"), { description = "App Launcher | 應用程式選單" })
hl.bind(mainMod .. " + Tab", hl.dsp.exec_cmd("pkill -x rofi || /home/ywl/.local/share/bin/rofilaunch.sh w"), { description = "Window Switcher | 視窗切換器" })
hl.bind("Super+Shift + E", hl.dsp.exec_cmd("pkill -x rofi || /home/ywl/.local/share/bin/rofilaunch.sh f"), { description = "File Browser | 檔案瀏覽選單" })

-- Audio control
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("/home/ywl/.local/share/bin/volumecontrol.sh -o m"), { locked = true, description = "Volume Mute | 揚聲器靜音切換" })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("/home/ywl/.local/share/bin/volumecontrol.sh -i m"), { locked = true, description = "Microphone Mute | 麥克風靜音切換" })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("/home/ywl/.local/share/bin/volumecontrol.sh -o d"), { locked = true, repeating = true, description = "Volume Down | 調低音量" })
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("/home/ywl/.local/share/bin/volumecontrol.sh -o i"), { locked = true, repeating = true, description = "Volume Up | 調高音量" })

-- Media control
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true, description = "Media Play/Pause | 播放或暫停多媒體" })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true, description = "Media Pause | 暫停多媒體" })
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true, description = "Media Next | 切換至下一首曲目" })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true, description = "Media Prev | 切換至上一首曲目" })

-- Brightness control
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("/home/ywl/.local/share/bin/brightnesscontrol.sh i"), { locked = true, repeating = true, description = "Brightness Up | 提高螢幕亮度" })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("/home/ywl/.local/share/bin/brightnesscontrol.sh d"), { locked = true, repeating = true, description = "Brightness Down | 降低螢幕亮度" })

-- Move between grouped windows
hl.bind(mainMod .. " + CTRL + H", hl.dsp.group.prev(), { description = "Previous Group Tab | 切換至前一個分組標籤" })
hl.bind(mainMod .. " + CTRL + L", hl.dsp.group.next(), { description = "Next Group Tab | 切換至後一個分組標籤" })

-- Screenshot/Screencapture
hl.bind(mainMod .. " + P", hl.dsp.exec_cmd("/home/ywl/.local/share/bin/screenshot.sh s"), { description = "Screenshot Area | 區域選取截圖" })
hl.bind("Super+Ctrl + P", hl.dsp.exec_cmd("/home/ywl/.local/share/bin/screenshot.sh sf"), { description = "Screenshot Window | 作用中視窗截圖" })
hl.bind("Super+Alt + P", hl.dsp.exec_cmd("/home/ywl/.local/share/bin/screenshot.sh m"), { description = "Screenshot Monitor | 全螢幕截圖" })

-- Custom scripts
hl.bind("Super+Alt + G", hl.dsp.exec_cmd("/home/ywl/.local/share/bin/gamemode.sh"), { description = "Game Mode | 切換遊戲效能模式" })
hl.bind("Super+Alt + Right", hl.dsp.exec_cmd("/home/ywl/.local/share/bin/swwwallpaper.sh -n"), { description = "Wallpaper Next | 切換至下一張桌布" })
hl.bind("Super+Alt + Left", hl.dsp.exec_cmd("/home/ywl/.local/share/bin/swwwallpaper.sh -p"), { description = "Wallpaper Prev | 切換至上一張桌布" })
hl.bind("Super+Alt + Up", hl.dsp.exec_cmd("/home/ywl/.local/share/bin/wbarconfgen.sh n"), { description = "Waybar Next Style | 切換至下一種 Waybar 風格" })
hl.bind("Super+Alt + Down", hl.dsp.exec_cmd("/home/ywl/.local/share/bin/wbarconfgen.sh p"), { description = "Waybar Prev Style | 切換至上一種 Waybar 風格" })
hl.bind("Super+Shift + R", hl.dsp.exec_cmd("pkill -x rofi || /home/ywl/.local/share/bin/wallbashtoggle.sh -m"), { description = "Wallbash Toggle | 切換 Wallbash 色彩主題" })
hl.bind("Super+Shift + T", hl.dsp.exec_cmd("pkill -x rofi || /home/ywl/.local/share/bin/themeselect.sh"), { description = "Theme Select | 桌面風格主題切換選單" })
hl.bind("Super+Shift + A", hl.dsp.exec_cmd("pkill -x rofi || /home/ywl/.local/share/bin/rofiselect.sh"), { description = "Rofi Style Select | Rofi 樣式切換選單" })
hl.bind("Super+Shift + W", hl.dsp.exec_cmd("pkill -x rofi || /home/ywl/.local/share/bin/swwwallselect.sh"), { description = "Wallpaper Select | 桌布選擇選單" })
hl.bind(mainMod .. " + V", hl.dsp.exec_cmd("pkill -x rofi || /home/ywl/.local/share/bin/cliphist.sh c"), { description = "Clipboard History | 剪貼簿歷史紀錄選單" })
hl.bind("Super+Shift + V", hl.dsp.exec_cmd("pkill -x rofi || /home/ywl/.local/share/bin/cliphist.sh"), { description = "Clipboard Manager | 剪貼簿管理選單" })
hl.bind(mainMod .. " + K", hl.dsp.exec_cmd("/home/ywl/.local/share/bin/keyboardswitch.sh"), { description = "Keyboard Switch | 切換鍵盤佈局" })
hl.bind(mainMod .. " + slash", hl.dsp.exec_cmd("pkill -x rofi || /home/ywl/.local/share/bin/keybinds_hint.sh c"), { description = "Keybinds Cheat Sheet | 快捷鍵速查提示" })
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd("pkill -x rofi || rofi-rbw --action=copy --clipboarder=wl-copy --selector=rofi --clear-after=15"), { description = "Bitwarden Vault | Bitwarden 密碼庫選單" })

-- Move/Change window focus
hl.bind(mainMod .. " + Left", hl.dsp.focus({ direction = "left" }), { description = "Focus Left | 焦點移至左側視窗" })
hl.bind(mainMod .. " + Right", hl.dsp.focus({ direction = "right" }), { description = "Focus Right | 焦點移至右側視窗" })
hl.bind(mainMod .. " + Up", hl.dsp.focus({ direction = "up" }), { description = "Focus Up | 焦點移至上方視窗" })
hl.bind(mainMod .. " + Down", hl.dsp.focus({ direction = "down" }), { description = "Focus Down | 焦點移至下方視窗" })

-- Switch workspaces
for i = 1, 9 do
    hl.bind(mainMod .. " + " .. i, hl.dsp.focus({ workspace = i }), { description = "Workspace " .. i .. " | 切換至工作區 " .. i })
end
hl.bind(mainMod .. " + 0", hl.dsp.focus({ workspace = 10 }), { description = "Workspace 10 | 切換至工作區 10" })

-- Move to the first empty workspace
hl.bind("Super+Ctrl + Down", hl.dsp.focus({ workspace = "empty" }), { description = "Empty Workspace | 切換至首個空白工作區" })

-- Resize windows
hl.bind("Super+Shift + Right", hl.dsp.window.resize({ x = 30, y = 0, relative = true }), { repeating = true, description = "Resize Expand Right | 向右擴展視窗大小" })
hl.bind("Super+Shift + Left", hl.dsp.window.resize({ x = -30, y = 0, relative = true }), { repeating = true, description = "Resize Shrink Left | 向左縮減視窗大小" })
hl.bind("Super+Shift + Up", hl.dsp.window.resize({ x = 0, y = -30, relative = true }), { repeating = true, description = "Resize Shrink Up | 向上縮減視窗大小" })
hl.bind("Super+Shift + Down", hl.dsp.window.resize({ x = 0, y = 30, relative = true }), { repeating = true, description = "Resize Expand Down | 向下擴展視窗大小" })

-- Move focused window to a workspace
for i = 1, 9 do
    hl.bind("Super+Shift + " .. i, hl.dsp.window.move({ workspace = i }), { description = "Move to Workspace " .. i .. " | 移動視窗至工作區 " .. i })
end
hl.bind("Super+Shift + 0", hl.dsp.window.move({ workspace = 10 }), { description = "Move to Workspace 10 | 移動視窗至工作區 10" })

-- Move focused window to a relative workspace
hl.bind("Super+Ctrl+Alt + Right", hl.dsp.window.move({ workspace = "r+1" }), { description = "Move to Next Workspace | 移動視窗至下一個相對工作區" })
hl.bind("Super+Ctrl+Alt + Left", hl.dsp.window.move({ workspace = "r-1" }), { description = "Move to Prev Workspace | 移動視窗至前一個相對工作區" })

-- Move active window around current workspace with mainMod + SHIFT + CTRL [←→↑↓]
local function move_active_window(dir, dx, dy)
    local win = hl.get_active_window()
    if win and win.floating then
        hl.dispatch(hl.dsp.window.move({ x = dx, y = dy, relative = true }))
    else
        hl.dispatch(hl.dsp.window.move({ direction = dir }))
    end
end
hl.bind("Super + Shift + Control + left", function() move_active_window("l", -30, 0) end, { repeating = true, description = "Move Window Left | 微調移動視窗至左側" })
hl.bind("Super + Shift + Control + right", function() move_active_window("r", 30, 0) end, { repeating = true, description = "Move Window Right | 微調移動視窗至右側" })
hl.bind("Super + Shift + Control + up", function() move_active_window("u", 0, -30) end, { repeating = true, description = "Move Window Up | 微調移動視窗至上方" })
hl.bind("Super + Shift + Control + down", function() move_active_window("d", 0, 30) end, { repeating = true, description = "Move Window Down | 微調移動視窗至下方" })

-- Scroll through existing workspaces
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }), { description = "Workspace Scroll Next | 滾輪切換至下一個工作區" })
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }), { description = "Workspace Scroll Prev | 滾輪切換至上一個工作區" })

-- Move/Resize focused window
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { description = "Drag Window | 滑鼠拖曳移動視窗" })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { description = "Resize Window | 滑鼠拖曳縮放視窗" })
hl.bind(mainMod .. " + Z", hl.dsp.window.drag(), { description = "Drag Window Key | 鍵盤輔助拖曳移動視窗" })
hl.bind(mainMod .. " + X", hl.dsp.window.resize(), { description = "Resize Window Key | 鍵盤輔助縮放視窗" })

-- Move/Switch to special workspace (scratchpad)
hl.bind("Super+Shift + S", hl.dsp.window.move({ workspace = "special", follow = false }), { description = "Move to Scratchpad | 移至暫存工作區" })
hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special(""), { description = "Toggle Scratchpad | 展開或收合暫存工作區" })

-- Toggle focused window split
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit"), { description = "Toggle Split | 切換平鋪分割方向" })

-- Move focused window to a workspace silently
for i = 1, 9 do
    hl.bind("Super+Alt + " .. i, hl.dsp.window.move({ workspace = i, follow = false }), { description = "Move Silently to Workspace " .. i .. " | 靜默移動視窗至工作區 " .. i })
end
hl.bind("Super+Alt + 0", hl.dsp.window.move({ workspace = 10, follow = false }), { description = "Move Silently to Workspace 10 | 靜默移動視窗至工作區 10" })

-- Toggle fcitx group
hl.bind(mainMod .. " + Space", hl.dsp.exec_cmd("toggle-fcitx-group.sh"), { description = "Toggle Input Method | 切換輸入法群組" })
