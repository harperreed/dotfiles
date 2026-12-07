-- ABOUTME: Rex keybindings that mirror Doctor Biz's herdr setup (~/.config/herdr/config.toml).
-- ABOUTME: Prefix is ctrl+a, then herdr's default keys; herdr workspaces map to Rex sessions.

local P = "ctrl+a>"

-- Press the prefix twice to send ctrl+a to the terminal (shell line start, etc.).
rex.bind(P .. "ctrl+a", "pane.send_key", { key = "ctrl+a" })

-- General
rex.bind(P .. "shift+/", "client.palette.toggle") -- herdr help (?); palette is the closest Rex has
rex.bind(P .. "s", "client.settings")
rex.bind(P .. "shift+r", "client.config.reload")
rex.bind(P .. "b", "client.sidebar.toggle")
rex.bind(P .. "g", "pane.go_to")

-- Agents: herdr's agent panel becomes Rex's sidebar Activity view and the activity picker.
-- herdr binds no keys here by default; these two are additions.
rex.bind(P .. "a", "client.sidebar.activity.toggle")
rex.bind(P .. "shift+a", "pane.view_activity")

-- Workspaces -> sessions
rex.bind(P .. "shift+n", "session.new")
rex.bind(P .. "shift+w", "session.rename")
rex.bind(P .. "shift+d", "session.close")
rex.bind(P .. "w", "session.switch")

-- Tabs
rex.bind(P .. "c", "client.tab.new")
rex.bind(P .. "shift+t", "client.tab.rename")
rex.bind(P .. "p", "client.tab.previous")
rex.bind(P .. "n", "client.tab.next")
rex.bind(P .. "shift+x", "client.tab.close")
for i = 1, 9 do
  rex.bind(P .. i, "client.tab.goto", { index = i })
end

-- Panes
rex.bind(P .. "shift+p", "pane.rename")
rex.bind(P .. "[", "pane.copy_mode.enter")
rex.bind(P .. "h", "pane.focus.left")
rex.bind(P .. "j", "pane.focus.down")
rex.bind(P .. "k", "pane.focus.up")
rex.bind(P .. "l", "pane.focus.right")
rex.bind(P .. "shift+h", "pane.move.left") -- herdr swaps; Rex moves the pane that way
rex.bind(P .. "shift+j", "pane.move.down")
rex.bind(P .. "shift+k", "pane.move.up")
rex.bind(P .. "shift+l", "pane.move.right")
rex.bind(P .. "tab", "pane.focus_next")
rex.bind(P .. "shift+tab", "pane.focus_previous")
rex.bind(P .. "v", "pane.split", { direction = "right" })
rex.bind(P .. "-", "pane.split", { direction = "down" })
rex.bind(P .. "x", "pane.close")
rex.bind(P .. "z", "pane.zoom")

-- Resize mode: prefix+r, then h/j/k/l or arrows; enter or escape leaves.
rex.mode("resize", { exclusive = true })
rex.bind(P .. "r", "client.mode.enter", { name = "resize" })
rex.bind("resize/enter", "client.mode.exit")
rex.bind("resize/escape", "client.mode.exit")
for key, dir in pairs({ h = "left", j = "down", k = "up", l = "right",
                        left = "left", down = "down", up = "up", right = "right" }) do
  rex.bind("resize/" .. key, "pane.resize", { direction = dir })
end
