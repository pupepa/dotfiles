local prefix = "ctrl+t>"
--
rex.bind(prefix .. "ctrl+t", "pane.send_key", { key = "ctrl+t" })

-- sessions
rex.bind(prefix .. "w", "session.switch")
rex.bind(prefix .. "g", "session.switch")
rex.bind(prefix .. "shift+n", "session.new")
rex.bind(prefix .. "shift+r", "session.rename")
rex.bind(prefix .. "shift+d", "session.close")
rex.bind(prefix .. "[", "session.previous")
rex.bind(prefix .. "]", "session.next")

-- tabs
rex.bind(prefix .. "c", "client.tab.new")
rex.bind(prefix .. ",", "client.tab.rename")
rex.bind(prefix .. "p", "client.tab.previous")
rex.bind(prefix .. "n", "client.tab.next")
for i = 1, 9 do
  rex.bind(prefix .. i, "client.tab.goto", { index = i })
end
rex.bind(prefix .. "0", "client.tab.goto", { index = 10 })

-- panes
rex.bind(prefix .. "shift+p", "pane.rename")
rex.bind(prefix .. "o", "pane.focus_next")
rex.bind(prefix .. "shift+\\", "pane.split", { direction = "right" })
rex.bind(prefix .. "-", "pane.split", { direction = "down" })
rex.bind(prefix .. "x", "pane.close")
rex.bind(prefix .. "z", "pane.zoom")
rex.bind(prefix .. "=", "pane.balance")

-- resize panes
rex.mode("resize", { exclusive = true })
rex.bind("resize/enter", "client.mode.exit")
rex.bind("resize/escape", "client.mode.exit")
rex.bind(prefix .. "shift+h", "client.mode.enter", { name = "resize" })
rex.bind("resize/h", "pane.resize", { direction = "left" })
rex.bind("resize/j", "pane.resize", { direction = "down" })
rex.bind("resize/k", "pane.resize", { direction = "up" })
rex.bind("resize/l", "pane.resize", { direction = "right" })

-- copy mode
rex.bind(prefix .. "y", "pane.copy_mode.enter")

-- misc
rex.bind(prefix .. "shift+b", "client.sidebar.toggle")
rex.bind(prefix .. "shift+r", "client.config.reload")

-- Amber
local amber = dofile('/opt/homebrew/opt/amber-rex/libexec/amber.lua')

amber.setup({
  plugins = {
    { "rawnly/smart-splits-backend-rex", main = "smart-splits-rex", opts = { resize_amount = 3 } },
  },
})

-- smart_splits
for key, direction in pairs({ h = 'left', j = 'down', k = 'up', l = 'right' }) do
  rex.bind('ctrl+' .. key, 'smart_splits_focus', { direction = direction, key = 'ctrl+' .. key })
  rex.bind('alt+' .. key, 'smart_splits_resize', { direction = direction, key = 'alt+' .. key })
end
