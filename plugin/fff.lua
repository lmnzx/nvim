vim.api.nvim_create_autocmd("PackChanged", {
  callback = function(ev)
    local name, kind = ev.data.spec.name, ev.data.kind
    if name == "fff" and (kind == "install" or kind == "update") then
      if not ev.data.active then
        vim.cmd.packadd("fff")
      end
      require("fff.download").download_or_build_binary()
    end
  end,
})

vim.pack.add({ "https://github.com/dmtrKovalenko/fff" })

vim.g.fff = {
  lazy_sync = true,
  debug = { enabled = true, show_scores = true },
}

vim.keymap.set("n", "ff", function()
  require("fff").find_files()
end, { desc = "FFFind files" })
vim.keymap.set("n", "fg", function()
  require("fff").live_grep()
end, { desc = "FFFind grep" })
vim.keymap.set("n", "fz", function()
  require("fff").live_grep({ grep = { modes = { "fuzzy", "plain" } } })
end, { desc = "Live fffuzy grep" })
