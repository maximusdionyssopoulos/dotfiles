-- THIS IS PURE SLOP BUT I HAVEN'T LOOKED AT IT YET
-- rex: a colorscheme that has no colors of its own.
--
-- Every highlight points at a terminal palette index instead of a hex value, so
-- whatever theme Rex is showing *is* the theme. Switch themes in Rex and running
-- Neovim instances recolor instantly — no reload, no files to keep in sync.
--
-- It leans on Rex's generated 256-color palette (enable "Use Extended Theme
-- Palette" for both the light and dark theme in Rex settings):
--   0-15     the theme's ANSI colors (accents)
--   16-231   a 6x6x6 cube blended from the background toward each accent and the
--            foreground: cube(r,g,b) with r,g,b in 0..5. cube(0,0,0) ≈ bg,
--            cube(1,0,0) ≈ bg tinted 20% red, cube(0,0,2) ≈ 40% blue …
--   232-255  a ramp from background (232) to foreground (255)
-- Because tints and surfaces are derived from the theme's own bg/fg, the same
-- indices work for light and dark themes alike.

vim.cmd("hi clear")
vim.g.colors_name = "rex"
-- Indexed colors only: truecolor would freeze today's hex values.
vim.o.termguicolors = false

local function cube(r, g, b) return 16 + 36 * r + 6 * g + b end
local function ramp(n) return 231 + n end -- 1 (near bg) .. 24 (near fg)

local red, green, yellow, blue, magenta, cyan = 1, 2, 3, 4, 5, 6
local br = { red = 9, green = 10, yellow = 11, blue = 12, magenta = 13, cyan = 14 }
local accent = vim.g.rex_accent or yellow -- ANSI index used for UI emphasis

local P = {
  surface1 = ramp(1), -- cursorline, floats
  surface2 = ramp(2), -- popup menu, statusline
  surface3 = ramp(4), -- selection-ish surfaces
  border = ramp(6),
  faint = ramp(9), -- line numbers, indent guides
  muted = ramp(13), -- comments
  subtle = ramp(17), -- punctuation, operators
  dim = ramp(21), -- secondary text
  tint = {
    red = cube(1, 0, 0),
    green = cube(0, 1, 0),
    yellow = cube(1, 1, 0),
    blue = cube(0, 0, 1),
    blue2 = cube(0, 0, 2),
    magenta = cube(1, 0, 1),
    cyan = cube(0, 1, 1),
  },
}

local function hl(name, spec)
  if spec.link then
    vim.api.nvim_set_hl(0, name, { link = spec.link })
    return
  end
  local attrs = {}
  for _, a in ipairs({ "bold", "italic", "underline", "undercurl", "reverse", "strikethrough" }) do
    if spec[a] then attrs[a] = true end
  end
  vim.api.nvim_set_hl(0, name, { ctermfg = spec.fg, ctermbg = spec.bg, cterm = attrs })
end

local groups = {
  -- Editor UI
  Normal = {},
  NormalNC = {},
  NormalFloat = { bg = P.surface1 },
  FloatBorder = { fg = P.border, bg = P.surface1 },
  FloatTitle = { fg = accent, bg = P.surface1, bold = true },
  Cursor = { reverse = true },
  CursorLine = { bg = P.surface1 },
  CursorColumn = { bg = P.surface1 },
  ColorColumn = { bg = P.surface1 },
  CursorLineNr = { fg = accent, bold = true },
  LineNr = { fg = P.faint },
  SignColumn = {},
  FoldColumn = { fg = P.faint },
  Folded = { fg = P.muted, bg = P.surface1 },
  WinSeparator = { fg = P.border },
  VertSplit = { link = "WinSeparator" },
  StatusLine = { fg = P.dim, bg = P.surface2 },
  StatusLineNC = { fg = P.muted, bg = P.surface1 },
  TabLine = { fg = P.muted, bg = P.surface1 },
  TabLineFill = { bg = P.surface1 },
  TabLineSel = { fg = accent, bold = true },
  WinBar = { fg = P.dim, bold = true },
  WinBarNC = { fg = P.muted },
  Pmenu = { bg = P.surface2 },
  PmenuSel = { bg = P.surface3, bold = true },
  PmenuSbar = { bg = P.surface2 },
  PmenuThumb = { bg = P.faint },
  PmenuKind = { fg = cyan, bg = P.surface2 },
  PmenuExtra = { fg = P.muted, bg = P.surface2 },
  Visual = { bg = P.tint.blue2 },
  VisualNOS = { link = "Visual" },
  Search = { bg = P.tint.yellow },
  CurSearch = { fg = 16, bg = accent, bold = true },
  IncSearch = { link = "CurSearch" },
  Substitute = { fg = 16, bg = red },
  MatchParen = { bg = P.surface3, bold = true },
  NonText = { fg = P.faint },
  Whitespace = { fg = P.border },
  EndOfBuffer = { fg = P.surface2 },
  SpecialKey = { fg = P.faint },
  Conceal = { fg = P.muted },
  Directory = { fg = blue },
  Title = { fg = accent, bold = true },
  Question = { fg = green },
  MoreMsg = { fg = green },
  ModeMsg = { fg = P.dim, bold = true },
  ErrorMsg = { fg = red, bold = true },
  WarningMsg = { fg = yellow },
  QuickFixLine = { bg = P.surface3 },
  SpellBad = { undercurl = true },
  SpellCap = { undercurl = true },
  SpellRare = { undercurl = true },
  SpellLocal = { undercurl = true },

  -- Syntax
  Comment = { fg = P.muted, italic = true },
  Constant = { fg = yellow },
  String = { fg = green },
  Character = { fg = green },
  Number = { fg = magenta },
  Boolean = { fg = magenta },
  Float = { link = "Number" },
  Identifier = {},
  Function = { fg = blue },
  Statement = { fg = magenta },
  Keyword = { fg = magenta },
  Conditional = { link = "Keyword" },
  Repeat = { link = "Keyword" },
  Label = { fg = magenta },
  Exception = { fg = red },
  Operator = { fg = P.subtle },
  PreProc = { fg = red },
  Include = { fg = red },
  Type = { fg = cyan },
  StorageClass = { fg = magenta },
  Structure = { fg = cyan },
  Special = { fg = br.red },
  SpecialChar = { fg = br.red },
  Tag = { fg = blue },
  Delimiter = { fg = P.subtle },
  Underlined = { underline = true },
  Todo = { fg = 16, bg = accent, bold = true },
  Error = { fg = red },
  Added = { fg = green },
  Changed = { fg = blue },
  Removed = { fg = red },

  -- Diffs
  DiffAdd = { bg = P.tint.green },
  DiffDelete = { fg = red, bg = P.tint.red },
  DiffChange = { bg = P.tint.blue },
  DiffText = { bg = P.tint.blue2, bold = true },

  -- Diagnostics
  DiagnosticError = { fg = red },
  DiagnosticWarn = { fg = yellow },
  DiagnosticInfo = { fg = blue },
  DiagnosticHint = { fg = cyan },
  DiagnosticOk = { fg = green },
  DiagnosticVirtualTextError = { fg = red, bg = P.tint.red },
  DiagnosticVirtualTextWarn = { fg = yellow, bg = P.tint.yellow },
  DiagnosticVirtualTextInfo = { fg = blue, bg = P.tint.blue },
  DiagnosticVirtualTextHint = { fg = cyan, bg = P.tint.cyan },
  DiagnosticUnderlineError = { undercurl = true },
  DiagnosticUnderlineWarn = { undercurl = true },
  DiagnosticUnderlineInfo = { undercurl = true },
  DiagnosticUnderlineHint = { undercurl = true },
  DiagnosticUnnecessary = { fg = P.muted },
  LspReferenceText = { bg = P.surface2 },
  LspReferenceRead = { bg = P.surface2 },
  LspReferenceWrite = { bg = P.surface2, underline = true },
  LspInlayHint = { fg = P.faint, italic = true },
  LspSignatureActiveParameter = { fg = accent, bold = true },

  -- Treesitter (most @groups already link to the legacy groups above)
  ["@variable"] = {},
  ["@variable.builtin"] = { fg = red },
  ["@variable.parameter"] = { italic = true },
  ["@variable.member"] = {},
  ["@property"] = {},
  ["@constant.builtin"] = { fg = magenta },
  ["@module"] = { fg = cyan },
  ["@constructor"] = { fg = cyan },
  ["@function.builtin"] = { fg = br.blue },
  ["@keyword.import"] = { fg = red },
  ["@keyword.return"] = { fg = magenta, bold = true },
  ["@string.escape"] = { fg = br.red },
  ["@string.regexp"] = { fg = br.red },
  ["@string.special.symbol"] = { fg = yellow },
  ["@punctuation"] = { fg = P.subtle },
  ["@tag"] = { fg = blue },
  ["@tag.attribute"] = { fg = cyan },
  ["@tag.delimiter"] = { fg = P.muted },
  ["@markup.heading"] = { fg = accent, bold = true },
  ["@markup.strong"] = { bold = true },
  ["@markup.italic"] = { italic = true },
  ["@markup.strikethrough"] = { strikethrough = true },
  ["@markup.link"] = { fg = blue, underline = true },
  ["@markup.link.label"] = { fg = blue },
  ["@markup.raw"] = { fg = green },
  ["@markup.list"] = { fg = accent },
  ["@markup.quote"] = { fg = P.dim, italic = true },
  ["@diff.plus"] = { fg = green },
  ["@diff.minus"] = { fg = red },
  ["@diff.delta"] = { fg = blue },

  -- Plugins
  MiniIndentscopeSymbol = { fg = P.faint },
  GitSignsAdd = { fg = green },
  GitSignsChange = { fg = blue },
  GitSignsDelete = { fg = red },
  OilDir = { fg = blue, bold = true },
}

for name, spec in pairs(groups) do
  hl(name, spec)
end

for i = 0, 15 do
  vim.g["terminal_color_" .. i] = nil -- :terminal inherits the real palette
end

-- Keep 'background' in step with the theme. Rex answers palette queries
-- (OSC 4) but not the bg query (OSC 11) Neovim uses, so compare palette 16 (≈
-- bg) with 231 (≈ fg) ourselves. Runs at startup and whenever the pane regains
-- focus, which is what happens after picking a theme in Rex.
local state = package.loaded["rex.colors.state"] or {}
package.loaded["rex.colors.state"] = state

local function luminance(r, g, b)
  local function ch(h) return tonumber(h, 16) / (16 ^ #h - 1) end
  return 0.2126 * ch(r) + 0.7152 * ch(g) + 0.0722 * ch(b)
end

local function detect_background()
  if vim.g.colors_name ~= "rex" or #vim.api.nvim_list_uis() == 0 then return end
  local seen = {}
  local id = vim.api.nvim_create_autocmd("TermResponse", {
    callback = function(ev)
      local seq = type(ev.data) == "table" and ev.data.sequence or ev.data
      local idx, r, g, b = (seq or ""):match("^\27%]4;(%d+);rgb:(%x+)/(%x+)/(%x+)")
      if not idx then return end
      seen[tonumber(idx)] = luminance(r, g, b)
      if seen[16] and seen[231] then
        local bg = seen[16] > seen[231] and "light" or "dark"
        if vim.o.background ~= bg then vim.o.background = bg end
        return true -- remove this autocmd
      end
    end,
  })
  vim.defer_fn(function() pcall(vim.api.nvim_del_autocmd, id) end, 1000)
  vim.api.nvim_ui_send("\27]4;16;?\27\\\27]4;231;?\27\\")
end

if not state.installed then
  state.installed = true
  local group = vim.api.nvim_create_augroup("RexColors", { clear = true })
  vim.api.nvim_create_autocmd({ "UIEnter", "FocusGained", "VimResume" }, {
    group = group,
    callback = detect_background,
  })
  -- Leaving rex for a truecolor scheme: turn truecolor back on.
  vim.api.nvim_create_autocmd("ColorSchemePre", {
    group = group,
    callback = function(ev)
      if ev.match ~= "rex" then vim.o.termguicolors = true end
    end,
  })
end
if vim.v.vim_did_enter == 1 then detect_background() end
