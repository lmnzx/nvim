local function hl(name)
  return vim.api.nvim_get_hl(0, { name = name, link = false })
end

local function fg(...)
  for _, name in ipairs({ ... }) do
    local f = hl(name).fg
    if f then
      return f
    end
  end
end

local function set_hls()
  local stl = hl("StatusLine")
  vim.api.nvim_set_hl(0, "StlMode", { fg = fg("Function", "Statement", "Title"), bg = stl.bg, bold = true })
  vim.api.nvim_set_hl(0, "StlGit", { fg = fg("Directory"), bg = stl.bg })
  vim.api.nvim_set_hl(0, "StlAdd", { fg = fg("Added", "DiffAdd", "DiagnosticOk"), bg = stl.bg })
  vim.api.nvim_set_hl(0, "StlChange", { fg = fg("Changed", "DiffChange", "DiagnosticWarn"), bg = stl.bg })
  vim.api.nvim_set_hl(0, "StlDelete", { fg = fg("Removed", "DiffDelete", "DiagnosticError"), bg = stl.bg })
  for _, sev in ipairs({ "Error", "Warn", "Info", "Hint" }) do
    vim.api.nvim_set_hl(0, "StlDiag" .. sev, { fg = fg("Diagnostic" .. sev), bg = stl.bg })
  end
end
set_hls()

local modes = {
  n = "NORMAL",
  no = "O-PENDING",
  nt = "NORMAL",
  v = "VISUAL",
  V = "V-LINE",
  ["\22"] = "V-BLOCK",
  s = "SELECT",
  S = "S-LINE",
  ["\19"] = "S-BLOCK",
  i = "INSERT",
  R = "REPLACE",
  Rv = "V-REPLACE",
  c = "COMMAND",
  cv = "EX",
  r = "PROMPT",
  ["!"] = "SHELL",
  t = "TERMINAL",
}

local function mode_name()
  local m = vim.api.nvim_get_mode().mode
  return modes[m] or modes[m:sub(1, 2)] or modes[m:sub(1, 1)] or m:upper()
end

local has_git = vim.fn.executable("git") == 1

local function run(cmd, cwd, cb)
  vim.system(cmd, { cwd = cwd, text = true }, function(res)
    vim.schedule(function()
      cb(res.code == 0 and res.stdout or "")
    end)
  end)
end

local function parse_hunks(diff)
  local add, change, del = 0, 0, 0
  for old, new in ("\n" .. diff):gmatch("\n@@ %-%d+,?(%d*) %+%d+,?(%d*) @@") do
    local o = old == "" and 1 or tonumber(old)
    local n = new == "" and 1 or tonumber(new)
    local c = math.min(o, n)
    add, change, del = add + n - c, change + c, del + o - c
  end
  return add, change, del
end

local function update_git(buf)
  local file = vim.api.nvim_buf_get_name(buf)
  local dir = vim.fs.dirname(file)
  if not has_git or file == "" or vim.bo[buf].buftype ~= "" or vim.fn.isdirectory(dir) == 0 then
    vim.b[buf].stl_git = {}
    return
  end

  run({ "git", "rev-parse", "--show-toplevel" }, dir, function(out)
    if not vim.api.nvim_buf_is_valid(buf) then
      return
    end
    local root = vim.trim(out)
    if root == "" then
      vim.b[buf].stl_git = {}
      vim.b[buf].stl_path = vim.fn.fnamemodify(file, ":~")
      vim.cmd.redrawstatus({ bang = true })
      return
    end
    vim.b[buf].stl_path = file:sub(#root + 2)

    run({ "git", "branch", "--show-current" }, root, function(b)
      if not vim.api.nvim_buf_is_valid(buf) then
        return
      end
      local git = vim.b[buf].stl_git or {}
      git.branch = vim.trim(b)
      vim.b[buf].stl_git = git
      vim.cmd.redrawstatus({ bang = true })
    end)

    run({ "git", "diff", "-U0", "--no-color", "--no-ext-diff", "--", file }, root, function(d)
      if not vim.api.nvim_buf_is_valid(buf) then
        return
      end
      local git = vim.b[buf].stl_git or {}
      git.add, git.change, git.del = parse_hunks(d)
      vim.b[buf].stl_git = git
      vim.cmd.redrawstatus({ bang = true })
    end)
  end)
end

local diag_labels = { "E", "W", "I", "H" }
local diag_hls = { "StlDiagError", "StlDiagWarn", "StlDiagInfo", "StlDiagHint" }

function _G._statusline()
  local win = vim.g.statusline_winid or 0
  local buf = vim.api.nvim_win_get_buf(win)
  local active = win == vim.api.nvim_get_current_win()
  local git = vim.b[buf].stl_git or {}
  local left = {}

  -- mode (only on the active window)
  if active then
    left[#left + 1] = "%#StlMode# " .. mode_name() .. " %*"
  end

  -- git branch
  if git.branch and git.branch ~= "" then
    left[#left + 1] = "%#StlGit# " .. git.branch .. " %*"
  end

  -- git diff counts
  local diff = {}
  if (git.add or 0) > 0 then
    diff[#diff + 1] = "%#StlAdd#+" .. git.add .. "%*"
  end
  if (git.change or 0) > 0 then
    diff[#diff + 1] = "%#StlChange#~" .. git.change .. "%*"
  end
  if (git.del or 0) > 0 then
    diff[#diff + 1] = "%#StlDelete#-" .. git.del .. "%*"
  end
  if #diff > 0 then
    left[#left + 1] = " " .. table.concat(diff, " ")
  end

  -- file name (relative to git root when inside a repo)
  local path = vim.b[buf].stl_path
  path = (path and path ~= "") and path:gsub("%%", "%%%%") or "%f"
  left[#left + 1] = " " .. path .. "%m%r"

  -- diagnostics: E2 W1 I3 H4
  local diag = {}
  local counts = vim.diagnostic.count(buf)
  for i = 1, 4 do
    local n = counts[i]
    if n and n > 0 then
      diag[#diag + 1] = "%#" .. diag_hls[i] .. "#" .. diag_labels[i] .. n .. "%*"
    end
  end
  local right = (#diag > 0 and table.concat(diag, "  ") .. "    " or "") .. "%l:%c  "

  return table.concat(left) .. "%=" .. right
end

local group = vim.api.nvim_create_augroup("Statusline", { clear = true })

vim.api.nvim_create_autocmd({ "BufEnter", "BufWritePost", "FocusGained" }, {
  group = group,
  callback = function(ev)
    update_git(ev.buf)
  end,
})

vim.api.nvim_create_autocmd({ "DiagnosticChanged", "ModeChanged" }, {
  group = group,
  callback = function()
    vim.cmd.redrawstatus({ bang = true })
  end,
})

vim.api.nvim_create_autocmd("ColorScheme", { group = group, callback = set_hls })

vim.o.statusline = "%!v:lua._statusline()"
