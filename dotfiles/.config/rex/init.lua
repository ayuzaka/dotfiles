-- 見た目（フォント、サイズ、選択時のコピー）は Rex の設定画面で合わせる。
-- Terminal font: Berkeley Mono、サイズ 14、Fallback fonts: Kosugi、Copy on selection: on。
-- このファイルはキーだけを持つ。rex.set は今の Rex では resume rule にしか効かない。

local function type_line(line)
  return function()
    rex.block.call("com.superlogical.terminal", "write", { data = line .. "\n" })
    return true
  end
end

local function reload_config()
  rex.exec({ "rex", "config", "reload" })
  return true
end

-- ctrl+s はシーケンスの先頭なので、単体ではターミナルへ届かない。
-- 2回押すと1回分を送る。
rex.bind("ctrl+s>ctrl+s", "pane.send_key", { key = "ctrl+s" })

-- フォントサイズ
rex.bind("ctrl+=", "client.font.increase")
rex.bind("ctrl+shift+=", "client.font.increase")
rex.bind("ctrl+-", "client.font.decrease")
rex.bind("ctrl+s>0", "client.font.reset")

-- 設定
rex.bind("ctrl+s>r", reload_config)
rex.bind("cmd+shift+,", reload_config)

-- 分割とフォーカス。| は shift+\。
rex.bind("ctrl+s>shift+\\", "pane.split", { direction = "right" })
rex.bind("ctrl+s>-", "pane.split", { direction = "down" })
rex.bind("ctrl+s>h", "pane.focus", { direction = "left" })
rex.bind("ctrl+s>j", "pane.focus", { direction = "down" })
rex.bind("ctrl+s>k", "pane.focus", { direction = "up" })
rex.bind("ctrl+s>l", "pane.focus", { direction = "right" })
rex.bind("ctrl+s>z", "pane.zoom")
rex.bind("ctrl+s>x", "pane.close")
rex.bind("ctrl+s>shift+h", "pane.resize", { direction = "left", amount = 5 })
rex.bind("ctrl+s>shift+j", "pane.resize", { direction = "down", amount = 5 })
rex.bind("ctrl+s>shift+k", "pane.resize", { direction = "up", amount = 5 })
rex.bind("ctrl+s>shift+l", "pane.resize", { direction = "right", amount = 5 })

-- タブ
rex.bind("ctrl+s>t", "client.tab.new")
rex.bind("ctrl+s>[", "client.tab.previous")
rex.bind("ctrl+s>]", "client.tab.next")
rex.bind("ctrl+s>shift+w", "client.tab.close")
rex.bind("ctrl+s>,", "client.tab.rename")
rex.bind("ctrl+s>1", "client.tab.goto", { index = 1 })
rex.bind("ctrl+s>2", "client.tab.goto", { index = 2 })
rex.bind("ctrl+s>3", "client.tab.goto", { index = 3 })
rex.bind("ctrl+s>4", "client.tab.goto", { index = 4 })
rex.bind("ctrl+s>5", "client.tab.goto", { index = 5 })
rex.bind("ctrl+s>6", "client.tab.goto", { index = 6 })
rex.bind("ctrl+s>7", "client.tab.goto", { index = 7 })
rex.bind("ctrl+s>8", "client.tab.goto", { index = 8 })

-- 検索
rex.bind("cmd+f", "client.find.open")
rex.bind("cmd+shift+f", "client.find.next")

-- ghq / worktree。fzf はペインのシェルで動かす。
rex.bind("ctrl+s>g", type_line("rex_ghq"))
rex.bind("ctrl+s>w", type_line("rex_worktree"))
