-- Ported from herdr (dots/config/herdr/config.toml)
local P = "ctrl+a>"

-- Press ctrl+a twice to send one to the terminal
rex.bind(P .. "ctrl+a", "pane.send_key", { key = "ctrl+a" })

-- Sessions (herdr workspaces)
rex.bind(P .. "shift+n", "session.new")
rex.bind(P .. "k", "session.previous")
rex.bind(P .. "j", "session.next")

-- Tabs
rex.bind(P .. "n", "client.tab.new")
rex.bind(P .. "h", "client.tab.previous")
rex.bind(P .. "l", "client.tab.next")

-- for i = 1, 9 do
--   rex.bind(P .. i, "client.tab.goto", { index = i })
-- end

-- Panes
rex.bind("ctrl+h", "pane.focus.left")
rex.bind("ctrl+j", "pane.focus.down")
rex.bind("ctrl+k", "pane.focus.up")
rex.bind("ctrl+l", "pane.focus.right")

rex.bind(P .. "tab", "pane.focus_next")
rex.bind(P .. "shift+tab", "pane.focus_previous")

rex.bind(P .. "v", "pane.split", { direction = "right" })
rex.bind(P .. "s", "pane.split", { direction = "down" })
