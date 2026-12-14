 local M = {}

function M.setup()
  require('base16-colorscheme').setup({
    base00 = '#131317',
    base01 = '#1f1f23',
    base02 = '#292a2e',
    base03 = '#90909b',
    base04 = '#c6c5d1',
    base05 = '#e4e1e7',
    base06 = '#e4e1e7',
    base07 = '#e4e1e7',
    base08 = '#ffb4ab',
    base09 = '#f4b1e8',
    base0A = '#c1c5e2',
    base0B = '#b9c3ff',
    base0C = '#f4b1e8',
    base0D = '#b9c3ff',
    base0E = '#c1c5e2',
    base0F = '#dee1ff',
  })

  local hi = function(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end

  -- telescope.nvim
  hi('TelescopeNormal',         { fg = '#e4e1e7',          bg = '#131317' })
  hi('TelescopeBorder',         { fg = '#90909b',             bg = '#131317' })
  hi('TelescopePromptNormal',   { fg = '#e4e1e7',          bg = '#131317' })
  hi('TelescopePromptBorder',   { fg = '#90909b',             bg = '#131317' })
  hi('TelescopePromptPrefix',   { fg = '#b9c3ff',             bg = '#131317' })
  hi('TelescopePromptCounter',  { fg = '#c6c5d1',  bg = '#131317' })
  hi('TelescopePromptTitle',    { fg = '#131317',             bg = '#b9c3ff' })
  hi('TelescopePreviewTitle',   { fg = '#131317',             bg = '#c1c5e2' })
  hi('TelescopeResultsTitle',   { fg = '#131317',             bg = '#f4b1e8' })
  hi('TelescopeSelection',      { fg = '#e4e1e7',          bg = '#292a2e' })
  hi('TelescopeSelectionCaret', { fg = '#b9c3ff',             bg = '#292a2e' })
  hi('TelescopeMatching',       { fg = '#b9c3ff',             bold = true })

  -- mini.pick
  hi('MiniPickNormal',         { fg = '#e4e1e7',          bg = '#131317' })
  hi('MiniPickBorder',         { fg = '#90909b',             bg = '#131317' })
  hi('MiniPickPrompt',   { fg = '#e4e1e7',          bg = '#131317' })
  hi('MiniPickPromptPrefix',   { fg = '#b9c3ff',             bg = '#131317' })
  hi('MiniPickBorderText',    { fg = '#131317',             bg = '#b9c3ff' })
  hi('MiniPickMatchCurrent',      { fg = '#e4e1e7',          bg = '#292a2e' })
  hi('MiniPickPromptCaret', { fg = '#b9c3ff',             bg = '#292a2e' })
  hi('MiniPickMatchRanges',       { fg = '#b9c3ff',             bold = true })
end

-- Register a signal handler for SIGUSR1 (matugen updates).
-- The handler re-requires this module, which re-runs the code below, so the
-- previous handle is stopped first; otherwise handlers double on every signal.
if _G.__matugen_signal then
  _G.__matugen_signal:stop()
  _G.__matugen_signal:close()
end

local signal = vim.uv.new_signal()
_G.__matugen_signal = signal
signal:start(
  'sigusr1',
  vim.schedule_wrap(function()
    package.loaded['matugen'] = nil
    require('matugen').setup()
  end)
)

return M
