local mainMod = "Super"
local menu = "pkill -x rofi || rofi -show combi -modes combi -combi-modes run,ssh"
local terminal = "kitty"

hl.bind(mainMod .. " + R", hl.dsp.exec_cmd(menu), { description = "Rofi Combi Menu | 執行指令與 SSH 選單" })
hl.bind(mainMod .. " + CTRL + M", hl.dsp.exec_cmd("[floating] " .. terminal .. " pulsemixer"), { description = "Audio Mixer | Pulsemixer 終端音量控制" })
hl.bind(mainMod .. " + F1", hl.dsp.exec_cmd(terminal .. " -d ~/Workspace"), { description = "Workspace Directory | 開啟個人工作區目錄" })
hl.bind(mainMod .. " + F2", hl.dsp.exec_cmd("brave"), { description = "Brave Browser | 啟動 Brave 瀏覽器" })
hl.bind(mainMod .. " + SHIFT + F2", hl.dsp.exec_cmd("brave --user-data-dir=" .. os.getenv("HOME") .. "/.config/BraveSoftware/Brave-Browser/proxy-profile --proxy-server=socks://localhost:9090"), { description = "Brave Proxy 9090 | 啟動 Brave (Proxy 9090)" })
hl.bind(mainMod .. " + SHIFT + F3", hl.dsp.exec_cmd("brave --user-data-dir=" .. os.getenv("HOME") .. "/.config/BraveSoftware/Brave-Browser/proxy-profile-k232 --proxy-server=socks://localhost:29090"), { description = "Brave Proxy K232 | 啟動 Brave (Proxy K232)" })
hl.bind(mainMod .. " + F3", hl.dsp.exec_cmd("dolphin"), { description = "File Manager | 啟動 Dolphin 檔案管理員" })
hl.bind(mainMod .. " + F4", hl.dsp.exec_cmd(terminal .. " ranger"), { description = "Terminal Ranger | 啟動 Ranger 終端檔案管理" })
hl.bind(mainMod .. " + F5", hl.dsp.exec_cmd("logseq"), { description = "Logseq Notes | 啟動 Logseq 知識庫" })

-- Screen Snap
hl.bind("Print", hl.dsp.exec_cmd("grim -c -o \"$(hyprctl activeworkspace -j | jq -r '.monitor')\" - | feh --fullscreen - & grim -g \"$(slurp -d -w 0)\" - | wl-copy ; pkill -f 'feh --fullscreen -'"), { description = "Screen Snap Freeze | 凍結螢幕選區截圖複製" })

hl.config({
    input = {
        touchpad = {
            natural_scroll = true,
        },
    },
})

hl.on("hyprland.start", function()
    hl.exec_cmd("brave")
    hl.exec_cmd("fcitx5-remote -r")
    hl.exec_cmd("vesktop & telegram-desktop", { workspace = "7 silent" })
    hl.exec_cmd("/usr/bin/teams-for-linux --password-store=detect", { workspace = "9 silent" })
end)
