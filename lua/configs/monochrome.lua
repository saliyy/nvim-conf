-- Monochrome overlay: forces every highlight group to white-on-black.
-- Re-applies on ColorScheme switch so NvChad/base46 reloads cannot reintroduce color.

local M = {}

local function flatten_to_mono()
  local W = { fg = '#ffffff', bg = '#000000', ctermfg = 15, ctermbg = 0 }
  local I = { fg = '#000000', bg = '#ffffff', ctermfg = 0,  ctermbg = 15 } -- inverted

  -- Groups that should be inverted to remain visible (selection, statusline, search, etc.)
  local invert = {
    StatusLine = true, StatusLineNC = true,
    TabLineSel = true,
    Visual = true, VisualNOS = true,
    Search = true, IncSearch = true, CurSearch = true, Substitute = true,
    PmenuSel = true, PmenuKindSel = true, PmenuExtraSel = true, WildMenu = true,
    Cursor = true, TermCursor = true, lCursor = true,
    MatchParen = true, ColorColumn = true,
    DiffText = true, Todo = true,
    -- common plugin "selected/active" groups
    TelescopeSelection = true, TelescopeMultiSelection = true,
    NvimTreeCursorLine = true, TroubleSelected = true,
    NeoTreeCursorLine = true, NeoTreeTitleBar = true,
  }

  -- Groups that should be italicized (comments, hints) — still white on black
  local italic = {
    Comment = true, ['@comment'] = true, ['@text.emphasis'] = true,
    DiagnosticHint = true,
    DiagnosticVirtualTextError = true, DiagnosticVirtualTextWarn = true,
    DiagnosticVirtualTextInfo  = true, DiagnosticVirtualTextHint = true,
    Folded = true, CopilotSuggestion = true,
  }

  -- Groups that should be bold (titles, errors, emphasis)
  local bold = {
    Title = true, Directory = true, ModeMsg = true, Question = true,
    CursorLineNr = true, FloatTitle = true, WinBar = true,
    DiagnosticError = true, DiagnosticWarn = true,
    DiagnosticSignError = true, DiagnosticSignWarn = true,
    Error = true, ErrorMsg = true, WarningMsg = true,
    DiffAdd = true, ['@text.strong'] = true, ['@text.title'] = true,
  }

  -- Groups that should be underlined
  local underline = {
    Underlined = true, ['@text.underline'] = true,
    StatusLineNC = false, -- already inverted
    DiffChange = true,
    SpellBad = true, SpellCap = true, SpellLocal = true, SpellRare = true,
    DiagnosticUnderlineError = true, DiagnosticUnderlineWarn = true,
    DiagnosticUnderlineInfo  = true, DiagnosticUnderlineHint = true,
    CursorLine = true,
  }

  -- Walk every existing highlight group and rewrite it
  local groups = vim.fn.getcompletion('', 'highlight')
  for _, name in ipairs(groups) do
    local base = invert[name] and I or W
    local def = {
      fg = base.fg, bg = base.bg,
      ctermfg = base.ctermfg, ctermbg = base.ctermbg,
      bold      = bold[name]      or nil,
      italic    = italic[name]    or nil,
      underline = underline[name] or nil,
    }
    -- Clear any 'link' so our colors actually apply
    pcall(vim.api.nvim_set_hl, 0, name, def)
  end

  -- Make sure Normal & friends are explicit (some terms render bg differently if unset)
  vim.api.nvim_set_hl(0, 'Normal',       W)
  vim.api.nvim_set_hl(0, 'NormalNC',     W)
  vim.api.nvim_set_hl(0, 'NormalFloat',  W)
  vim.api.nvim_set_hl(0, 'EndOfBuffer',  W)
  vim.api.nvim_set_hl(0, 'SignColumn',   W)
  vim.api.nvim_set_hl(0, 'LineNr',       W)

  vim.g.colors_name = 'mono'
end

function M.setup()
  -- Re-apply on every theme change (NvChad reloads base46 several times during startup)
  vim.api.nvim_create_autocmd('ColorScheme', {
    pattern = '*',
    callback = function()
      if vim.g.colors_name ~= 'mono' then
        vim.schedule(flatten_to_mono)
      end
    end,
  })

  -- Apply now and after VimEnter (covers plugins that paint highlights lazily)
  flatten_to_mono()
  vim.api.nvim_create_autocmd('VimEnter', {
    callback = function() vim.schedule(flatten_to_mono) end,
  })

  -- Manual re-apply
  vim.api.nvim_create_user_command('Mono', flatten_to_mono, { desc = 'Re-apply monochrome' })
end

return M
