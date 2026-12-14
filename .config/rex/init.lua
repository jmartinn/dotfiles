-- Prefix passthrough: ctrl+b alone no longer reaches the terminal
rex.bind("ctrl+b>ctrl+b", "pane.send_key", { key = "ctrl+b" })

-- Repeat mode (tmux bind -r)
rex.mode("repeat", { exclusive = true })
rex.bind("ctrl+b>ctrl+r", "client.mode.enter", { name = "repeat" })
rex.bind("repeat/enter", "client.mode.exit")
rex.bind("repeat/escape", "client.mode.exit")

-- tmux resize
rex.bind("ctrl+b>-", "pane.resize", { amount = 2, direction = "down" })
rex.bind("repeat/-", "pane.resize", { amount = 2, direction = "down" })
rex.bind("ctrl+b>=", "pane.resize", { amount = 2, direction = "up" })
rex.bind("repeat/=", "pane.resize", { amount = 2, direction = "up" })
rex.bind("ctrl+b>]", "pane.resize", { amount = 2, direction = "right" })
rex.bind("repeat/]", "pane.resize", { amount = 2, direction = "right" })
rex.bind("ctrl+b>[", "pane.resize", { amount = 2, direction = "left" })
rex.bind("repeat/[", "pane.resize", { amount = 2, direction = "left" })

-- tmux splits
rex.bind("ctrl+b>shift+'", "pane.split", { direction = "down" })
rex.bind("ctrl+b>shift+5", "pane.split", { direction = "right" })

-- tmux reload
rex.bind("ctrl+b>r", "client.config.reload")

-- tmux window navigation
rex.bind("alt+shift+h", "client.tab.previous")
rex.bind("alt+shift+l", "client.tab.next")
