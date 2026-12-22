-- whoosh.yazi 書籤與目錄歷史設定（保留 ranger 舊書籤並補齊常用工作目錄）
local bookmarks = {
	{ tag = "Home", path = "~", key = "~" },
	{ tag = "Downloads", path = "~/Downloads", key = "d" },
	{ tag = "Config", path = "~/.config", key = "c" },
	{ tag = "CDN Media", path = "~/Media/cdn", key = "n" },
	{ tag = "Workspace", path = "~/Workspace", key = "s" },
	{ tag = "Personal Notes", path = "~/Workspace/personal-notes", key = "p" },
	{ tag = "資策會 Mantis", path = "~/Documents/40-工作/12-05076416-資策會-kccc/11-mantis", key = "w" },
	{ tag = "易勝資訊", path = "~/Documents/40-工作/11-24775257-易勝資訊-Essences", key = "m" },
	{ tag = "new_survey_item views", path = "~/Workspace/php/new_survey_item/resources/views/company", key = "x" },
	{ tag = "ask views", path = "~/Workspace/php/ask/resources/views/company", key = "y" },
	{ tag = "CARDV Movie (外接)", path = "/mnt/sda1/CARDV/MOVIE", key = "o" },
	-- 原 ranger 書籤（目前本機路徑不存在，需要時可取消註解）
	-- { tag = "推しの子", path = "~/Nextcloud/home/ywl/Pictures/推しの子", key = "i" },
}

require("whoosh"):setup({
	bookmarks = bookmarks,
	jump_notify = false,
	keys = "0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ",
	special_keys = {
		create_temp = "<Enter>",
		fuzzy_search = "<Space>",
		history = "<Tab>",
		previous_dir = "<Backspace>",
		project_root = "-",
	},
	bookmarks_path = os.getenv("HOME") .. "/.local/state/yazi/whoosh_bookmarks",
	home_alias_enabled = true,
	history_size = 10,
})
