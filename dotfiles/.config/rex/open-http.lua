-- http(s) のクリックを、右のペインの terminal-browser で開く。
-- rex.on は init.lua では呼ばれないので、rex do --all で動かし続ける。
-- クリック自体を取り消す API は無い。Rex が標準のブラウザも開くかは、このスクリプトとは別に決まる。

rex.on("terminal.url_clicked", function(ctx, ev)
  local url = ev.url
  if type(url) ~= "string" or not url:match("^https?://") then
    return
  end

  rex.exec({
    "rex",
    "run",
    "-s",
    ctx.session_id,
    "-b",
    ctx.block_id,
    "--split=right",
    "--focus=false",
    "--shell=none",
    "--",
    "terminal-browser",
    "open",
    url,
  })
end)
