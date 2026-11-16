-- ローマ字の入力をMigemoの正規表現に変換して、日本語にもラベルでジャンプできるようにする
-- (参考: https://github.com/iimuz/dotfiles/blob/b40e565303b69c7a54d1193837366f528c1ae34d/.config/nvim/lua/plugins/flash.lua)

-- 入力をMigemoの正規表現に変換する
local function to_regex(str)
  -- 1文字のMigemoの正規表現は数KBになり照合が重い (画面1枚で200ms以上)。
  -- 1文字の間は素の文字で探す
  if vim.fn.strchars(str) < 2 then
    return [[\c\V]] .. vim.fn.escape(str, [[\]])
  end

  local ok, migemo = pcall(require, "luamigemo")
  if not ok then
    return [[\c\V]] .. vim.fn.escape(str, [[\]])
  end

  return [[\c]] .. migemo.query(str, migemo.RXOP_VIM)
end

-- matcher
-- 表示範囲 (range.from〜range.to) から、入力をMigemoの正規表現に変換して探した一致を返す
local function migemo_matcher(win, state, range)
  local str = state.pattern()

  if str == "" then
    return {}
  end

  local regex = to_regex(str)
  -- 一致の終わりの位置は、flash本体と同じく直前のsearchposの結果から求める
  -- (searchposで探し直すと、重い正規表現では照合の時間が倍近くになる)
  local get_end_pos = require("flash.hacks").get_end_pos

  local matches = {}
  vim.api.nvim_win_call(win, function()
    local view = vim.fn.winsaveview()

    vim.api.nvim_win_set_cursor(win, { range.from[1], range.from[2] })

    local flags = "cW"

    while true do
      local ok, pos = pcall(vim.fn.searchpos, regex, flags, range.to[1])

      if not ok or pos[1] == 0 then
        break
      end

      local start = { pos[1], pos[2] - 1 }

      matches[#matches + 1] = { win = win, pos = start, end_pos = get_end_pos(start) }
      flags = "W"
    end

    vim.fn.winrestview(view)
  end)

  return matches
end

local function jump()
  require("flash").jump({
    search = {
      -- 旧fuzzy-motionと同じく、今のウィンドウだけを対象にする
      multi_window = false,
      -- flashは一致が0件になると終了し、続けて打った文字がノーマルモードのコマンドとして実行されてしまう。
      -- 通常の検索のモード ("search") のときだけは終了しないため、このモードにしてMigemoでの照合はmatcherで行う
      -- (flashの内部の動作 (state.luaのstep) に依存している)
      mode = "search",
    },
    matcher = migemo_matcher,
    -- ラベルを外すための走査 (skip) は入力したローマ字そのもので行われ、日本語の一致の続きは見ない。
    -- 小文字のラベルはローマ字の続きと区別できないため、ラベルを大文字だけにし、小文字は検索語の入力に使う
    labels = "ASDFGHJKLQWERTYUIOPZXCVBNM",
    -- 既定のreuseは小文字のラベルだけを使い回すため、大文字のラベルが入力のたびに付け直されるのを防ぐ
    label = { reuse = "all" },
  })
end

return {
  -- Navigate your code with search labels, enhanced character motions and Treesitter integration
  -- https://github.com/folke/flash.nvim
  {
    "folke/flash.nvim",
    dependencies = {
      -- Pure Lua migemo engine for LuaJIT — romaji to regex converter for Japanese text search (ported from jsmigemo)
      -- https://github.com/delphinus/luamigemo
      { "delphinus/luamigemo", version = "*" },
    },
    opts = {
      modes = {
        -- 既定ではcharモードがf / F / t / T / ; / , を奪うので、Neovim標準の動きのまま残す
        char = { enabled = false },
      },
    },
    keys = {
      { "<Space><Space>", jump, mode = { "n", "x", "o" }, desc = "Flash (Migemo)" },
      { "sl", jump, mode = { "n", "x", "o" }, desc = "Flash (Migemo)" },
    },
  },
}
