-- ============================================================
-- Graphite Dark
--
-- Custom Neovim colorscheme
-- Coordinated with Kitty, Starship, Zellij and Helix
--
-- No external dependencies
-- ============================================================

vim.opt.background = "dark"

vim.cmd("highlight clear")

if vim.fn.exists("syntax_on") == 1 then
  vim.cmd("syntax reset")
end

vim.g.colors_name = "graphite-dark"

-- ============================================================
-- COLOR PALETTE
--
-- All color adjustments should be made here.
-- ============================================================

local c = {
  none = "NONE",

  -- Primary colors
  background = "#1B1D1E",
  foreground = "#C2C4C4",

  -- Background bands
  band_dark = "#262A2C",
  band_medium = "#303436",
  band_light = "#3B4042",

  -- Normal ANSI colors
  black = "#141617",
  red = "#EB6957",
  green = "#75BE60",
  yellow = "#D7AB50",
  blue = "#489CE0",
  purple = "#9A79D8",
  cyan = "#53B8BE",
  white = "#C2C4C4",

  -- Bright ANSI colors
  bright_black = "#657073",
  bright_red = "#F47C64",
  bright_green = "#8ACD72",
  bright_yellow = "#E8BF66",
  bright_blue = "#68AEEB",
  bright_purple = "#AD8BEA",
  bright_cyan = "#6CC8CB",
  bright_white = "#E1E3E3",

  -- Additional Graphite accents
  orange = "#ED923F",
  steel = "#91A7AC",
  muted_teal = "#9CBDBE",
  slate = "#657073",

  -- Documentation and comments
  comment = "#779C89",
  comment_doc = "#8CB3A1",
}

-- ------------------------------------------------------------
-- Highlight helper functions
-- ------------------------------------------------------------

local function hl(group, opts)
  vim.api.nvim_set_hl(0, group, opts)
end

local function link(group, target)
  hl(group, { link = target })
end

-- ============================================================
-- EDITOR UI
-- ============================================================

local ui = {

  -- General appearance
  Normal = { fg = c.foreground, bg = c.background },
  NormalNC = { fg = c.foreground, bg = c.background },
  NormalFloat = { fg = c.foreground, bg = c.band_dark },

  FloatBorder = { fg = c.slate, bg = c.band_dark },
  FloatTitle = { fg = c.cyan, bg = c.band_dark, bold = true },
  FloatFooter = { fg = c.steel, bg = c.band_dark },

  -- Cursor
  Cursor = { fg = c.background, bg = c.foreground },
  lCursor = { fg = c.background, bg = c.foreground },
  CursorIM = { fg = c.background, bg = c.green },
  CursorLine = { bg = c.band_dark },
  CursorColumn = { bg = c.band_dark },
  ColorColumn = { bg = c.band_dark },

  -- Line numbers and gutters
  LineNr = { fg = c.slate },
  LineNrAbove = { fg = c.slate },
  LineNrBelow = { fg = c.slate },
  CursorLineNr = { fg = c.foreground, bold = true },

  SignColumn = { fg = c.slate, bg = c.background },
  CursorLineSign = { bg = c.band_dark },
  FoldColumn = { fg = c.slate, bg = c.background },
  CursorLineFold = { bg = c.band_dark },

  Folded = { fg = c.steel, bg = c.band_dark },

  -- Selection
  Visual = { bg = c.band_light },
  VisualNOS = { bg = c.band_medium },

  -- Search and matching
  Search = { fg = c.background, bg = c.yellow },
  IncSearch = { fg = c.background, bg = c.orange },
  CurSearch = { fg = c.background, bg = c.orange },
  Substitute = { fg = c.background, bg = c.orange },

  MatchParen = {
    fg = c.yellow,
    bg = c.band_light,
    bold = true,
  },

  -- Windows and separators
  WinSeparator = { fg = c.slate },
  VertSplit = { fg = c.slate },
  WinBar = { fg = c.cyan, bg = c.band_dark },
  WinBarNC = { fg = c.steel, bg = c.band_dark },

  -- Statusline
  StatusLine = { fg = c.foreground, bg = c.band_medium },
  StatusLineNC = { fg = c.steel, bg = c.band_dark },
  StatusLineTerm = { fg = c.foreground, bg = c.band_medium },
  StatusLineTermNC = { fg = c.steel, bg = c.band_dark },

  -- Tabline
  TabLine = { fg = c.steel, bg = c.band_dark },
  TabLineFill = { bg = c.band_dark },
  TabLineSel = {
    fg = c.cyan,
    bg = c.band_medium,
    bold = true,
  },

  -- Completion menus
  Pmenu = { fg = c.foreground, bg = c.band_dark },
  PmenuSel = {
    fg = c.bright_white,
    bg = c.band_light,
    bold = true,
  },

  PmenuSbar = { bg = c.band_dark },
  PmenuThumb = { bg = c.slate },
  PmenuKind = { fg = c.blue, bg = c.band_dark },
  PmenuKindSel = { fg = c.cyan, bg = c.band_light },
  PmenuExtra = { fg = c.steel, bg = c.band_dark },
  PmenuExtraSel = { fg = c.steel, bg = c.band_light },
  PmenuMatch = { fg = c.cyan, bold = true },
  PmenuMatchSel = { fg = c.cyan, bold = true },

  -- Messages and command line
  ErrorMsg = { fg = c.red, bold = true },
  WarningMsg = { fg = c.yellow },
  ModeMsg = { fg = c.cyan, bold = true },
  MoreMsg = { fg = c.green },
  Question = { fg = c.cyan },

  -- Miscellaneous
  Directory = { fg = c.orange },
  Title = { fg = c.cyan, bold = true },
  NonText = { fg = c.band_light },
  EndOfBuffer = { fg = c.band_light },
  Whitespace = { fg = c.band_light },
  SpecialKey = { fg = c.slate },
  Conceal = { fg = c.slate },
  QuickFixLine = { bg = c.band_medium },

  SpellBad = { sp = c.red, undercurl = true },
  SpellCap = { sp = c.yellow, undercurl = true },
  SpellLocal = { sp = c.cyan, undercurl = true },
  SpellRare = { sp = c.purple, undercurl = true },
}

for group, opts in pairs(ui) do
  hl(group, opts)
end

-- ============================================================
-- TRADITIONAL SYNTAX HIGHLIGHTING
-- ============================================================

local syntax = {

  -- Comments
  Comment = { fg = c.comment, italic = true },
  SpecialComment = { fg = c.comment_doc, italic = true },

  -- Constants
  Constant = { fg = c.orange },
  Boolean = { fg = c.orange },
  Number = { fg = c.orange },
  Float = { fg = c.orange },

  -- Strings
  String = { fg = c.green },
  Character = { fg = c.green },
  SpecialChar = { fg = c.yellow },

  -- Identifiers
  Identifier = { fg = c.foreground },
  Function = { fg = c.blue },

  -- Keywords
  Statement = { fg = c.purple },
  Conditional = { fg = c.purple },
  Repeat = { fg = c.purple },
  Keyword = { fg = c.purple },
  Exception = { fg = c.purple },

  -- Operators and punctuation
  Operator = { fg = c.foreground },
  Delimiter = { fg = c.steel },

  -- Types
  Type = { fg = c.cyan },
  StorageClass = { fg = c.purple },
  Structure = { fg = c.cyan },
  Typedef = { fg = c.cyan },

  -- Preprocessor
  PreProc = { fg = c.purple },
  Include = { fg = c.purple },
  Define = { fg = c.purple },
  Macro = { fg = c.blue },
  PreCondit = { fg = c.purple },

  -- Special elements
  Label = { fg = c.orange },
  Special = { fg = c.orange },
  Tag = { fg = c.blue },
  Debug = { fg = c.purple },

  Underlined = { fg = c.blue, underline = true },
  Ignore = { fg = c.slate },
  Error = { fg = c.red },

  Todo = { fg = c.yellow, bold = true },
}

for group, opts in pairs(syntax) do
  hl(group, opts)
end

-- ============================================================
-- TREE-SITTER SYNTAX HIGHLIGHTING
-- ============================================================

local treesitter = {

  -- Variables
  ["@variable"] = { fg = c.foreground },
  ["@variable.builtin"] = { fg = c.purple },
  ["@variable.parameter"] = { fg = c.foreground },
  ["@variable.parameter.builtin"] = { fg = c.purple },
  ["@variable.member"] = { fg = c.foreground },

  -- Constants
  ["@constant"] = { fg = c.orange },
  ["@constant.builtin"] = { fg = c.orange },
  ["@constant.macro"] = { fg = c.orange },

  -- Modules
  ["@module"] = { fg = c.cyan },
  ["@module.builtin"] = { fg = c.cyan },
  ["@label"] = { fg = c.orange },

  -- Strings
  ["@string"] = { fg = c.green },
  ["@string.documentation"] = { fg = c.comment_doc },
  ["@string.regexp"] = { fg = c.yellow },
  ["@string.escape"] = { fg = c.yellow },
  ["@string.special"] = { fg = c.cyan },
  ["@string.special.symbol"] = { fg = c.orange },
  ["@string.special.path"] = { fg = c.green },
  ["@string.special.url"] = { fg = c.blue, underline = true },

  ["@character"] = { fg = c.green },
  ["@character.special"] = { fg = c.yellow },

  -- Numbers and booleans
  ["@boolean"] = { fg = c.orange },
  ["@number"] = { fg = c.orange },
  ["@number.float"] = { fg = c.orange },

  -- Types
  ["@type"] = { fg = c.cyan },
  ["@type.builtin"] = { fg = c.cyan },
  ["@type.definition"] = { fg = c.cyan },
  ["@attribute"] = { fg = c.yellow },
  ["@attribute.builtin"] = { fg = c.yellow },
  ["@property"] = { fg = c.foreground },

  -- Functions
  ["@function"] = { fg = c.blue },
  ["@function.builtin"] = { fg = c.blue },
  ["@function.call"] = { fg = c.blue },
  ["@function.macro"] = { fg = c.blue },
  ["@function.method"] = { fg = c.blue },
  ["@function.method.call"] = { fg = c.blue },

  ["@constructor"] = { fg = c.cyan },

  -- Operators
  ["@operator"] = { fg = c.foreground },

  -- Keywords
  ["@keyword"] = { fg = c.purple },
  ["@keyword.coroutine"] = { fg = c.purple },
  ["@keyword.function"] = { fg = c.purple },
  ["@keyword.operator"] = { fg = c.purple },
  ["@keyword.import"] = { fg = c.purple },
  ["@keyword.type"] = { fg = c.purple },
  ["@keyword.modifier"] = { fg = c.purple },
  ["@keyword.repeat"] = { fg = c.purple },
  ["@keyword.return"] = { fg = c.purple },
  ["@keyword.debug"] = { fg = c.purple },
  ["@keyword.exception"] = { fg = c.purple },
  ["@keyword.conditional"] = { fg = c.purple },
  ["@keyword.conditional.ternary"] = { fg = c.purple },
  ["@keyword.directive"] = { fg = c.purple },
  ["@keyword.directive.define"] = { fg = c.purple },

  -- Punctuation
  ["@punctuation.delimiter"] = { fg = c.steel },
  ["@punctuation.bracket"] = { fg = c.foreground },
  ["@punctuation.special"] = { fg = c.cyan },

  -- Comments: muted jade
  ["@comment"] = {
    fg = c.comment,
    italic = true,
  },

  ["@comment.documentation"] = {
    fg = c.comment_doc,
    italic = true,
  },

  ["@comment.error"] = { fg = c.red, bold = true },
  ["@comment.warning"] = { fg = c.yellow, bold = true },
  ["@comment.todo"] = { fg = c.orange, bold = true },
  ["@comment.note"] = { fg = c.cyan, bold = true },

  -- HTML/XML tags
  ["@tag"] = { fg = c.blue },
  ["@tag.builtin"] = { fg = c.blue },
  ["@tag.attribute"] = { fg = c.yellow },
  ["@tag.delimiter"] = { fg = c.steel },

  -- Markup
  ["@markup"] = { fg = c.foreground },
  ["@markup.strong"] = { fg = c.bright_white, bold = true },
  ["@markup.italic"] = { fg = c.foreground, italic = true },
  ["@markup.strikethrough"] = { fg = c.steel, strikethrough = true },
  ["@markup.underline"] = { underline = true },

  ["@markup.heading"] = { fg = c.cyan, bold = true },
  ["@markup.heading.1"] = { fg = c.cyan, bold = true },
  ["@markup.heading.2"] = { fg = c.blue, bold = true },
  ["@markup.heading.3"] = { fg = c.purple, bold = true },
  ["@markup.heading.4"] = { fg = c.cyan },
  ["@markup.heading.5"] = { fg = c.blue },
  ["@markup.heading.6"] = { fg = c.purple },

  ["@markup.quote"] = { fg = c.steel, italic = true },
  ["@markup.math"] = { fg = c.orange },

  ["@markup.link"] = { fg = c.cyan },
  ["@markup.link.label"] = { fg = c.cyan },
  ["@markup.link.url"] = { fg = c.blue, underline = true },

  ["@markup.raw"] = { fg = c.green },
  ["@markup.raw.block"] = { fg = c.foreground },

  ["@markup.list"] = { fg = c.orange },
  ["@markup.list.checked"] = { fg = c.green },
  ["@markup.list.unchecked"] = { fg = c.steel },

  -- Diff
  ["@diff.plus"] = { fg = c.green },
  ["@diff.minus"] = { fg = c.red },
  ["@diff.delta"] = { fg = c.blue },

  -- Miscellaneous
  ["@error"] = { fg = c.red },

  -- Configuration file keys
  ["@property.yaml"] = { fg = c.blue },
  ["@property.toml"] = { fg = c.blue },
  ["@property.json"] = { fg = c.blue },
}

for group, opts in pairs(treesitter) do
  hl(group, opts)
end

-- ============================================================
-- LSP SEMANTIC HIGHLIGHTING
--
-- Keep language server colors consistent with Tree-sitter.
-- ============================================================

local semantic = {

  ["@lsp.type.class"] = "@type",
  ["@lsp.type.struct"] = "@type",
  ["@lsp.type.interface"] = "@type",
  ["@lsp.type.enum"] = "@type",
  ["@lsp.type.type"] = "@type",
  ["@lsp.type.typeParameter"] = "@type",

  ["@lsp.type.enumMember"] = "@constant",

  ["@lsp.type.function"] = "@function",
  ["@lsp.type.method"] = "@function.method",
  ["@lsp.type.macro"] = "@function.macro",

  ["@lsp.type.variable"] = "@variable",
  ["@lsp.type.parameter"] = "@variable.parameter",
  ["@lsp.type.property"] = "@property",

  ["@lsp.type.namespace"] = "@module",
  ["@lsp.type.decorator"] = "@attribute",

  ["@lsp.type.keyword"] = "@keyword",
  ["@lsp.type.modifier"] = "@keyword.modifier",
  ["@lsp.type.operator"] = "@operator",

  ["@lsp.type.string"] = "@string",
  ["@lsp.type.number"] = "@number",
  ["@lsp.type.regexp"] = "@string.regexp",

  ["@lsp.type.comment"] = "@comment",

  ["@lsp.typemod.comment.documentation"] = "@comment.documentation",

  ["@lsp.typemod.variable.readonly"] = "@constant",

  ["@lsp.typemod.variable.defaultLibrary"] = "@variable.builtin",

  ["@lsp.typemod.function.defaultLibrary"] = "@function.builtin",

  ["@lsp.typemod.type.defaultLibrary"] = "@type.builtin",
}

for group, target in pairs(semantic) do
  link(group, target)
end

hl("@lsp.mod.deprecated", { strikethrough = true })

hl("LspReferenceText", { bg = c.band_medium })
hl("LspReferenceRead", { bg = c.band_medium })
hl("LspReferenceWrite", { bg = c.band_light })

hl("LspInlayHint", {
  fg = c.steel,
  italic = true,
})

hl("LspCodeLens", {
  fg = c.slate,
  italic = true,
})

hl("LspSignatureActiveParameter", {
  fg = c.orange,
  bold = true,
  underline = true,
})

hl("SnippetTabstop", {
  fg = c.cyan,
  bg = c.band_medium,
  underline = true,
})

-- ============================================================
-- DIAGNOSTICS
-- ============================================================

local diagnostics = {
  Error = c.red,
  Warn = c.yellow,
  Info = c.blue,
  Hint = c.steel,
  Ok = c.green,
}

for severity, color in pairs(diagnostics) do
  hl("Diagnostic" .. severity, {
    fg = color,
  })

  hl("DiagnosticSign" .. severity, {
    fg = color,
  })

  hl("DiagnosticFloating" .. severity, {
    fg = color,
  })

  hl("DiagnosticVirtualText" .. severity, {
    fg = color,
    bg = c.band_dark,
  })

  hl("DiagnosticVirtualLines" .. severity, {
    fg = color,
  })

  hl("DiagnosticUnderline" .. severity, {
    sp = color,
    undercurl = true,
  })
end

hl("DiagnosticDeprecated", { strikethrough = true })
hl("DiagnosticUnnecessary", { fg = c.slate })

-- ============================================================
-- DIFF AND VERSION CONTROL
-- ============================================================

hl("DiffAdd", {
  fg = c.green,
  bg = c.band_dark,
})

hl("DiffDelete", {
  fg = c.red,
  bg = c.band_dark,
})

hl("DiffChange", {
  bg = c.band_medium,
})

hl("DiffText", {
  fg = c.blue,
  bg = c.band_light,
  bold = true,
})

hl("Added", { fg = c.green })
hl("Removed", { fg = c.red })
hl("Changed", { fg = c.blue })

hl("diffAdded", { fg = c.green })
hl("diffRemoved", { fg = c.red })
hl("diffChanged", { fg = c.blue })

-- ============================================================
-- PLUGIN INTEGRATIONS
--
-- These definitions are safe even if the plugins are absent.
-- ============================================================

-- ------------------------------------------------------------
-- Gitsigns
-- ------------------------------------------------------------

hl("GitSignsAdd", { fg = c.green })
hl("GitSignsChange", { fg = c.blue })
hl("GitSignsDelete", { fg = c.red })
hl("GitSignsTopdelete", { fg = c.red })
hl("GitSignsChangedelete", { fg = c.orange })
hl("GitSignsUntracked", { fg = c.steel })

hl("GitSignsCurrentLineBlame", {
  fg = c.comment,
  italic = true,
})

-- ------------------------------------------------------------
-- Telescope
-- ------------------------------------------------------------

hl("TelescopeNormal", {
  fg = c.foreground,
  bg = c.band_dark,
})

hl("TelescopeBorder", {
  fg = c.slate,
  bg = c.band_dark,
})

hl("TelescopePromptNormal", {
  fg = c.foreground,
  bg = c.band_medium,
})

hl("TelescopePromptBorder", {
  fg = c.slate,
  bg = c.band_medium,
})

hl("TelescopePromptTitle", {
  fg = c.background,
  bg = c.cyan,
  bold = true,
})

hl("TelescopeResultsTitle", {
  fg = c.cyan,
  bg = c.band_dark,
  bold = true,
})

hl("TelescopePreviewTitle", {
  fg = c.blue,
  bg = c.band_dark,
  bold = true,
})

hl("TelescopeSelection", {
  fg = c.bright_white,
  bg = c.band_light,
})

hl("TelescopeSelectionCaret", {
  fg = c.cyan,
  bg = c.band_light,
})

hl("TelescopeMatching", {
  fg = c.orange,
  bold = true,
})

hl("TelescopePromptPrefix", { fg = c.cyan })
hl("TelescopeMultiSelection", { fg = c.orange })

-- ------------------------------------------------------------
-- Which-key
-- ------------------------------------------------------------

hl("WhichKey", { fg = c.orange })
hl("WhichKeyGroup", { fg = c.cyan })
hl("WhichKeyDesc", { fg = c.foreground })
hl("WhichKeySeparator", { fg = c.slate })
hl("WhichKeyValue", { fg = c.steel })

hl("WhichKeyNormal", {
  fg = c.foreground,
  bg = c.band_dark,
})

hl("WhichKeyBorder", {
  fg = c.slate,
  bg = c.band_dark,
})

hl("WhichKeyTitle", {
  fg = c.cyan,
  bg = c.band_dark,
  bold = true,
})

-- ------------------------------------------------------------
-- nvim-cmp
-- ------------------------------------------------------------

hl("CmpItemAbbr", { fg = c.foreground })
hl("CmpItemAbbrDeprecated", { fg = c.slate, strikethrough = true })
hl("CmpItemAbbrMatch", { fg = c.cyan, bold = true })
hl("CmpItemAbbrMatchFuzzy", { fg = c.cyan, bold = true })
hl("CmpItemMenu", { fg = c.steel })

-- ------------------------------------------------------------
-- Completion item kinds
-- Shared by nvim-cmp and blink.cmp
-- ------------------------------------------------------------

local completion_kinds = {
  Text = c.foreground,
  Method = c.blue,
  Function = c.blue,
  Constructor = c.cyan,

  Field = c.foreground,
  Variable = c.foreground,
  Property = c.foreground,

  Class = c.cyan,
  Interface = c.cyan,
  Struct = c.cyan,
  TypeParameter = c.cyan,
  Module = c.cyan,

  Unit = c.orange,
  Value = c.orange,
  Constant = c.orange,
  Enum = c.cyan,
  EnumMember = c.orange,

  Keyword = c.purple,
  Operator = c.purple,

  Snippet = c.green,
  Color = c.yellow,

  File = c.blue,
  Folder = c.orange,
  Reference = c.steel,
  Event = c.orange,
}

for kind, color in pairs(completion_kinds) do
  hl("CmpItemKind" .. kind, { fg = color })
  hl("BlinkCmpKind" .. kind, { fg = color })
end

-- ------------------------------------------------------------
-- blink.cmp
-- ------------------------------------------------------------

link("BlinkCmpMenu", "Pmenu")
link("BlinkCmpMenuBorder", "FloatBorder")
link("BlinkCmpMenuSelection", "PmenuSel")
link("BlinkCmpLabel", "CmpItemAbbr")
link("BlinkCmpLabelDeprecated", "CmpItemAbbrDeprecated")
link("BlinkCmpLabelMatch", "CmpItemAbbrMatch")
link("BlinkCmpLabelDetail", "CmpItemMenu")
link("BlinkCmpLabelDescription", "CmpItemMenu")

link("BlinkCmpDoc", "NormalFloat")
link("BlinkCmpDocBorder", "FloatBorder")
link("BlinkCmpSignatureHelp", "NormalFloat")
link("BlinkCmpSignatureHelpBorder", "FloatBorder")
link("BlinkCmpSignatureHelpActiveParameter", "LspSignatureActiveParameter")

hl("BlinkCmpGhostText", {
  fg = c.slate,
  italic = true,
})

-- ------------------------------------------------------------
-- Indentation guides
-- ------------------------------------------------------------

hl("IblIndent", { fg = c.band_light })
hl("IblWhitespace", { fg = c.band_light })
hl("IblScope", { fg = c.slate })

hl("MiniIndentscopeSymbol", { fg = c.slate })

-- ------------------------------------------------------------
-- Mini.statusline
-- ------------------------------------------------------------

hl("MiniStatuslineModeNormal", {
  fg = c.background,
  bg = c.cyan,
  bold = true,
})

hl("MiniStatuslineModeInsert", {
  fg = c.background,
  bg = c.green,
  bold = true,
})

hl("MiniStatuslineModeVisual", {
  fg = c.background,
  bg = c.orange,
  bold = true,
})

hl("MiniStatuslineModeReplace", {
  fg = c.background,
  bg = c.red,
  bold = true,
})

hl("MiniStatuslineModeCommand", {
  fg = c.background,
  bg = c.purple,
  bold = true,
})

hl("MiniStatuslineModeOther", {
  fg = c.background,
  bg = c.steel,
  bold = true,
})

hl("MiniStatuslineDevinfo", {
  fg = c.foreground,
  bg = c.band_light,
})

hl("MiniStatuslineFileinfo", {
  fg = c.steel,
  bg = c.band_light,
})

hl("MiniStatuslineFilename", {
  fg = c.foreground,
  bg = c.band_medium,
})

hl("MiniStatuslineInactive", {
  fg = c.steel,
  bg = c.band_dark,
})

-- ============================================================
-- INTEGRATED TERMINAL
--
-- Match the Kitty Graphite Dark ANSI palette.
-- ============================================================

local terminal_colors = {
  c.black,
  c.red,
  c.green,
  c.yellow,
  c.blue,
  c.purple,
  c.cyan,
  c.white,

  c.bright_black,
  c.bright_red,
  c.bright_green,
  c.bright_yellow,
  c.bright_blue,
  c.bright_purple,
  c.bright_cyan,
  c.bright_white,
}

for i, color in ipairs(terminal_colors) do
  vim.g["terminal_color_" .. (i - 1)] = color
end
