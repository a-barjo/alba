vim.cmd.syntax("clear")
vim.cmd.highlight("clear")

vim.g.colors_name = "alba"

vim.g.AlbaGrey1 = "{{ALBA_GREY1}}"
vim.g.AlbaGrey2 = "{{ALBA_GREY2}}"
vim.g.AlbaGrey3 = "{{ALBA_GREY3}}"
vim.g.AlbaGrey4 = "{{ALBA_GREY4}}"
vim.g.AlbaGrey5 = "{{ALBA_GREY5}}"
vim.g.AlbaGrey6 = "{{ALBA_GREY6}}"
vim.g.AlbaGrey7 = "{{ALBA_GREY7}}"
vim.g.AlbaGrey8 = "{{ALBA_GREY8}}"

vim.g.AlbaCoral = "{{ALBA_CORAL}}"
vim.g.AlbaDusk = "{{ALBA_DUSK}}"
vim.g.AlbaHaze = "{{ALBA_HAZE}}"
vim.g.AlbaLuz = "{{ALBA_LUZ}}"
vim.g.AlbaOrange = "{{ALBA_ORANGE}}"
vim.g.AlbaPeach = "{{ALBA_PEACH}}"
vim.g.AlbaPink = "{{ALBA_PINK}}"
vim.g.AlbaRouge = "{{ALBA_ROUGE}}"
vim.g.AlbaWave = "{{ALBA_WAVE}}"

vim.g.AlbaBlack = "{{ALBA_BLACK}}"
vim.g.AlbaEditor = vim.g.AlbaTransparent and "none" or vim.g.AlbaBlack
vim.g.AlbaGreen = "{{ALBA_GREEN}}"
vim.g.AlbaBlue = "{{ALBA_BLUE}}"
vim.g.AlbaWhite = "{{ALBA_WHITE}}"

-- Editor

vim.api.nvim_set_hl(0, "CmpItemAbbrMatch", { fg = vim.g.AlbaWhite })
vim.api.nvim_set_hl(0, "ColorColumn", { bg = vim.g.AlbaGrey1 })
vim.api.nvim_set_hl(0, "Comment", { fg = vim.g.AlbaGrey6, italic = true })
vim.api.nvim_set_hl(0, "CurSearch", { fg = vim.g.AlbaBlack, bg = vim.g.AlbaLuz })
vim.api.nvim_set_hl(0, "CursorColumn", { bg = vim.g.AlbaEditor })
vim.api.nvim_set_hl(0, "CursorLine", { bg = vim.g.AlbaGrey1 })
vim.api.nvim_set_hl(0, "CursorLineFold", { fg = vim.g.AlbaGrey6 })
vim.api.nvim_set_hl(0, "CursorLineNr", { fg = vim.g.AlbaWhite, bold = true })
vim.api.nvim_set_hl(0, "CursorLineSign", { fg = vim.g.AlbaGrey6 })
vim.api.nvim_set_hl(0, "DiagnosticError", { fg = vim.g.AlbaRouge })
vim.api.nvim_set_hl(0, "DiagnosticHint", { fg = vim.g.AlbaPink })
vim.api.nvim_set_hl(0, "DiagnosticInfo", { fg = vim.g.AlbaOrange })
vim.api.nvim_set_hl(0, "DiagnosticUnderlineError", { sp = vim.g.AlbaRouge, undercurl = true })
vim.api.nvim_set_hl(0, "DiagnosticUnderlineHint", { sp = vim.g.AlbaPink, undercurl = true })
vim.api.nvim_set_hl(0, "DiagnosticUnderlineInfo", { sp = vim.g.AlbaOrange, undercurl = true })
vim.api.nvim_set_hl(0, "DiagnosticUnderlineWarn", { sp = vim.g.AlbaPeach, undercurl = true })
vim.api.nvim_set_hl(0, "DiagnosticWarn", { fg = vim.g.AlbaPeach })
vim.api.nvim_set_hl(0, "DiffAdd", { bg = vim.g.AlbaGrey2 })
vim.api.nvim_set_hl(0, "DiffChange", { bg = vim.g.AlbaGrey2 })
vim.api.nvim_set_hl(0, "DiffDelete", { fg = vim.g.AlbaGrey2 })
vim.api.nvim_set_hl(0, "DiffFile", { fg = vim.g.AlbaPeach })
vim.api.nvim_set_hl(0, "DiffText", { bg = vim.g.AlbaGrey4 })
vim.api.nvim_set_hl(0, "Directory", { fg = vim.g.AlbaOrange })
vim.api.nvim_set_hl(0, "EndOfBuffer", { fg = vim.g.AlbaGrey3 })
vim.api.nvim_set_hl(0, "Error", { fg = vim.g.AlbaRouge, bg = vim.g.AlbaEditor })
vim.api.nvim_set_hl(0, "ErrorMsg", { fg = vim.g.AlbaRouge })
vim.api.nvim_set_hl(0, "FloatBorder", { fg = vim.g.AlbaGrey2, bg = vim.g.AlbaEditor })
vim.api.nvim_set_hl(0, "FloatTitle", { fg = vim.g.AlbaGrey8, bg = vim.g.AlbaEditor })
vim.api.nvim_set_hl(0, "FoldColumn", { fg = vim.g.AlbaGrey6, bg = vim.g.AlbaEditor })
vim.api.nvim_set_hl(0, "Folded", { fg = vim.g.AlbaGrey7, bg = vim.g.AlbaGrey1 })
vim.api.nvim_set_hl(0, "GitSignsAdd", { fg = vim.g.AlbaGreen })
vim.api.nvim_set_hl(0, "GitSignsChange", { fg = vim.g.AlbaGrey5 })
vim.api.nvim_set_hl(0, "GitSignsDelete", { fg = vim.g.AlbaRouge })
vim.api.nvim_set_hl(0, "IncSearch", { fg = vim.g.AlbaBlack, bg = vim.g.AlbaLuz })
vim.api.nvim_set_hl(0, "LineNr", { fg = vim.g.AlbaGrey3 })
vim.api.nvim_set_hl(0, "MatchParen", { bg = vim.g.AlbaGrey3, fg = vim.g.AlbaLuz })
vim.api.nvim_set_hl(0, "ModeMsg", { fg = vim.g.AlbaPeach })
vim.api.nvim_set_hl(0, "MoreMsg", { fg = vim.g.AlbaPink })
vim.api.nvim_set_hl(0, "MsgArea", { fg = vim.g.AlbaPeach })
vim.api.nvim_set_hl(0, "NonText", { fg = vim.g.AlbaGrey4, italic = true })
vim.api.nvim_set_hl(0, "Normal", { fg = vim.g.AlbaHaze, bg = vim.g.AlbaTransparent and "none" or vim.g.AlbaEditor })
vim.api.nvim_set_hl(0, "NormalFloat", { fg = vim.g.AlbaHaze, bg = vim.g.AlbaEditor })
vim.api.nvim_set_hl(0, "Pmenu", { fg = vim.g.AlbaGrey6, bg = vim.g.AlbaGrey1 })
vim.api.nvim_set_hl(0, "PmenuMatch", { fg = vim.g.AlbaWhite, bg = vim.g.AlbaGrey2 })
vim.api.nvim_set_hl(0, "PmenuSbar", { bg = vim.g.AlbaGrey1 })
vim.api.nvim_set_hl(0, "PmenuSel", { fg = vim.g.AlbaGrey8, bg = vim.g.AlbaGrey2 })
vim.api.nvim_set_hl(0, "PmenuThumb", { bg = vim.g.AlbaGrey3 })
vim.api.nvim_set_hl(0, "Popup", { fg = vim.g.AlbaHaze, bg = vim.g.AlbaGrey1 })
vim.api.nvim_set_hl(0, "Question", { fg = vim.g.AlbaString })
vim.api.nvim_set_hl(0, "QuickFixLine", { bg = vim.g.AlbaGrey2 })
vim.api.nvim_set_hl(0, "Search", { fg = vim.g.AlbaHaze, bg = vim.g.AlbaGrey3 })
vim.api.nvim_set_hl(0, "SignColumn", { bg = vim.g.AlbaEditor })
vim.api.nvim_set_hl(0, "SpecialKey", { fg = vim.g.AlbaOrange })
vim.api.nvim_set_hl(0, "SpellBad", { fg = vim.g.AlbaRouge, undercurl = true })
vim.api.nvim_set_hl(0, "SpellCap", { fg = vim.g.AlbaPeach, undercurl = true })
vim.api.nvim_set_hl(0, "SpellLocal", { fg = vim.g.AlbaPink, undercurl = true })
vim.api.nvim_set_hl(0, "SpellRare", { fg = vim.g.AlbaHaze, undercurl = true })
vim.api.nvim_set_hl(0, "StatusLine", { fg = vim.g.AlbaGrey8, bg = vim.g.AlbaGrey1 })
vim.api.nvim_set_hl(0, "StatusLineNC", { fg = vim.g.AlbaGrey6, bg = vim.g.AlbaGrey1 })
vim.api.nvim_set_hl(0, "StatusLineTerm", { fg = vim.g.AlbaGrey8, bg = vim.g.AlbaGrey2 })
vim.api.nvim_set_hl(0, "StatusLineTermNC", { fg = vim.g.AlbaGrey6, bg = vim.g.AlbaGrey2 })
vim.api.nvim_set_hl(0, "StderrMsg", { fg = vim.g.AlbaPink })
vim.api.nvim_set_hl(0, "StdoutMsg", { fg = vim.g.AlbaHaze })
vim.api.nvim_set_hl(0, "Substitute", { fg = vim.g.AlbaBlack, bg = vim.g.AlbaLuz })
vim.api.nvim_set_hl(0, "TabLine", { fg = vim.g.AlbaGrey5, bg = vim.g.AlbaGrey1 })
vim.api.nvim_set_hl(0, "TabLineFill", { bg = vim.g.AlbaGrey1 })
vim.api.nvim_set_hl(0, "TabLineSel", { fg = vim.g.AlbaGrey8, bg = vim.g.AlbaGrey2 })
vim.api.nvim_set_hl(0, "Title", { fg = vim.g.AlbaOrange })
vim.api.nvim_set_hl(0, "Todo", { fg = vim.g.AlbaGrey6, bg = vim.g.AlbaGrey2, italic = true })
vim.api.nvim_set_hl(0, "Underlined", { fg = vim.g.AlbaHaze, underline = true })
vim.api.nvim_set_hl(0, "VertSplit", { fg = vim.g.AlbaGrey6, bg = vim.g.AlbaEditor })
vim.api.nvim_set_hl(0, "Visual", { fg = "NONE", bg = vim.g.AlbaGrey2 })
vim.api.nvim_set_hl(0, "WarningMsg", { fg = vim.g.AlbaOrange })
vim.api.nvim_set_hl(0, "WinBar", { fg = vim.g.AlbaGrey8, bg = vim.g.AlbaGrey1 })
vim.api.nvim_set_hl(0, "WinBarNC", { fg = vim.g.AlbaGrey6, bg = vim.g.AlbaGrey1 })
vim.api.nvim_set_hl(0, "WinSeparator", { fg = vim.g.AlbaGrey2, bg = vim.g.AlbaEditor })
vim.api.nvim_set_hl(0, "diffAdded", { fg = vim.g.AlbaGreen })
vim.api.nvim_set_hl(0, "diffChanged", { fg = vim.g.AlbaPeach })
vim.api.nvim_set_hl(0, "diffRemoved", { fg = vim.g.AlbaRouge })
vim.api.nvim_set_hl(0, "qfLineNr", { fg = vim.g.AlbaGrey5 })

-- Syntax

vim.g.AlbaComment = vim.g.AlbaGrey6
vim.g.AlbaConstant = vim.g.AlbaLuz
vim.g.AlbaFunction = vim.g.AlbaRouge
vim.g.AlbaKeyword = vim.g.AlbaOrange
vim.g.AlbaMisc = vim.g.AlbaDusk
vim.g.AlbaNamespace = vim.g.AlbaWave
vim.g.AlbaProperty = vim.g.AlbaCoral
vim.g.AlbaPunctuation = vim.g.AlbaGrey6
vim.g.AlbaStorage = vim.g.AlbaGrey7
vim.g.AlbaString = vim.g.AlbaPeach
vim.g.AlbaType = vim.g.AlbaPink
vim.g.AlbaVariable = vim.g.AlbaHaze

-- Built-in Tree-sitter highlight groups

vim.api.nvim_set_hl(0, "@attribute", { fg = vim.g.AlbaProperty })
vim.api.nvim_set_hl(0, "@attribute.builtin", { fg = vim.g.AlbaNamespace })
vim.api.nvim_set_hl(0, "@boolean", { fg = vim.g.AlbaConstant })
vim.api.nvim_set_hl(0, "@character", { fg = vim.g.AlbaMisc })
vim.api.nvim_set_hl(0, "@character.special", { fg = vim.g.AlbaNamespace })
vim.api.nvim_set_hl(0, "@comment", { fg = vim.g.AlbaComment, italic = true })
vim.api.nvim_set_hl(0, "@comment.error", { fg = vim.g.AlbaRouge })
vim.api.nvim_set_hl(0, "@comment.note", { fg = vim.g.AlbaString })
vim.api.nvim_set_hl(0, "@comment.todo", { fg = vim.g.AlbaNamespace })
vim.api.nvim_set_hl(0, "@comment.warning", { fg = vim.g.AlbaLuz })
vim.api.nvim_set_hl(0, "@constant", { fg = vim.g.AlbaLuz })
vim.api.nvim_set_hl(0, "@constant.builtin", { fg = vim.g.AlbaNamespace })
vim.api.nvim_set_hl(0, "@constructor", { fg = vim.g.AlbaNamespace })
vim.api.nvim_set_hl(0, "@diff.delta", { fg = vim.g.AlbaPeach })
vim.api.nvim_set_hl(0, "@diff.minus", { fg = vim.g.AlbaRouge })
vim.api.nvim_set_hl(0, "@diff.plus", { fg = vim.g.AlbaGreen })
vim.api.nvim_set_hl(0, "@function", { fg = vim.g.AlbaFunction })
vim.api.nvim_set_hl(0, "@function.builtin", { fg = vim.g.AlbaNamespace })
vim.api.nvim_set_hl(0, "@keyword", { fg = vim.g.AlbaKeyword })
vim.api.nvim_set_hl(0, "@label", { fg = vim.g.AlbaProperty })
vim.api.nvim_set_hl(0, "@lsp.mod.deprecated", { fg = vim.g.AlbaStorage })
vim.api.nvim_set_hl(0, "@lsp.type.class", { fg = vim.g.AlbaType })
vim.api.nvim_set_hl(0, "@lsp.type.comment", { fg = vim.g.AlbaGrey6, italic = true })
vim.api.nvim_set_hl(0, "@lsp.type.decorator", { fg = vim.g.AlbaMisc })
vim.api.nvim_set_hl(0, "@lsp.type.enum", { fg = vim.g.AlbaNamespace })
vim.api.nvim_set_hl(0, "@lsp.type.enumMember", { fg = vim.g.AlbaProperty })
vim.api.nvim_set_hl(0, "@lsp.type.event", { fg = vim.g.AlbaMisc })
vim.api.nvim_set_hl(0, "@lsp.type.function", { fg = vim.g.AlbaFunction })
vim.api.nvim_set_hl(0, "@lsp.type.interface", { fg = vim.g.AlbaNamespace })
vim.api.nvim_set_hl(0, "@lsp.type.keyword", { fg = vim.g.AlbaKeyword })
vim.api.nvim_set_hl(0, "@lsp.type.macro", { fg = vim.g.AlbaMisc })
vim.api.nvim_set_hl(0, "@lsp.type.member", { fg = vim.g.AlbaFunction })
vim.api.nvim_set_hl(0, "@lsp.type.method", { fg = vim.g.AlbaFunction })
vim.api.nvim_set_hl(0, "@lsp.type.modifier", { fg = vim.g.AlbaMisc })
vim.api.nvim_set_hl(0, "@lsp.type.namespace", { fg = vim.g.AlbaNamespace })
vim.api.nvim_set_hl(0, "@lsp.type.number", { fg = vim.g.AlbaConstant })
vim.api.nvim_set_hl(0, "@lsp.type.operator", { fg = vim.g.AlbaPunctuation })
vim.api.nvim_set_hl(0, "@lsp.type.parameter", { fg = vim.g.AlbaVariable })
vim.api.nvim_set_hl(0, "@lsp.type.property", { fg = vim.g.AlbaProperty })
vim.api.nvim_set_hl(0, "@lsp.type.regexp", { fg = vim.g.AlbaMisc })
vim.api.nvim_set_hl(0, "@lsp.type.string", { fg = vim.g.AlbaString })
vim.api.nvim_set_hl(0, "@lsp.type.struct", { fg = vim.g.AlbaString })
vim.api.nvim_set_hl(0, "@lsp.type.type", { fg = vim.g.AlbaType })
vim.api.nvim_set_hl(0, "@lsp.type.typeParameter", { fg = vim.g.AlbaProperty })
vim.api.nvim_set_hl(0, "@lsp.type.variable", { fg = vim.g.AlbaVariable })
vim.api.nvim_set_hl(0, "@markup", { fg = vim.g.AlbaSpecial })
vim.api.nvim_set_hl(0, "@markup.heading", { fg = vim.g.AlbaKeyword })
vim.api.nvim_set_hl(0, "@markup.heading.1.delimiter.vimdoc", { fg = vim.g.AlbaKeyword })
vim.api.nvim_set_hl(0, "@markup.heading.2.delimiter.vimdoc", { fg = vim.g.AlbaKeyword })
vim.api.nvim_set_hl(0, "@markup.italic", { fg = vim.g.AlbaProperty, italic = true })
vim.api.nvim_set_hl(0, "@markup.link", { fg = vim.g.AlbaGrey5, underline = true })
vim.api.nvim_set_hl(0, "@markup.strikethrough", { fg = vim.g.AlbaStorage, strikethrough = true })
vim.api.nvim_set_hl(0, "@markup.strong", { fg = vim.g.AlbaProperty, bold = true })
vim.api.nvim_set_hl(0, "@markup.underline", { fg = vim.g.AlbaProperty, underline = true })
vim.api.nvim_set_hl(0, "@module", { fg = vim.g.AlbaKeyword })
vim.api.nvim_set_hl(0, "@module.builtin", { fg = vim.g.AlbaNamespace })
vim.api.nvim_set_hl(0, "@number", { fg = vim.g.AlbaConstant })
vim.api.nvim_set_hl(0, "@number.float", { fg = vim.g.AlbaConstant })
vim.api.nvim_set_hl(0, "@operator", { fg = vim.g.AlbaPunctuation })
vim.api.nvim_set_hl(0, "@property", { fg = vim.g.AlbaProperty })
vim.api.nvim_set_hl(0, "@punctuation", { fg = vim.g.AlbaPunctuation })
vim.api.nvim_set_hl(0, "@punctuation.special", { fg = vim.g.AlbaMisc })
vim.api.nvim_set_hl(0, "@string", { fg = vim.g.AlbaString })
vim.api.nvim_set_hl(0, "@string.escape", { fg = vim.g.AlbaMisc })
vim.api.nvim_set_hl(0, "@string.regexp", { fg = vim.g.AlbaNamespace })
vim.api.nvim_set_hl(0, "@string.special", { fg = vim.g.AlbaMisc })
vim.api.nvim_set_hl(0, "@string.special.url", { fg = vim.g.AlbaNamespace })
vim.api.nvim_set_hl(0, "@tag", { fg = vim.g.AlbaMisc })
vim.api.nvim_set_hl(0, "@tag.builtin", { fg = vim.g.AlbaNamespace })
vim.api.nvim_set_hl(0, "@type", { fg = vim.g.AlbaType })
vim.api.nvim_set_hl(0, "@type.builtin", { fg = vim.g.AlbaNamespace })
vim.api.nvim_set_hl(0, "@variable", { fg = vim.g.AlbaVariable })
vim.api.nvim_set_hl(0, "@variable.builtin", { fg = vim.g.AlbaNamespace })
vim.api.nvim_set_hl(0, "@variable.parameter.builtin", { fg = vim.g.AlbaNamespace })

-- Additional tree-sitter groups

vim.api.nvim_set_hl(0, "@conceal", { fg = vim.g.AlbaStorage })
vim.api.nvim_set_hl(0, "@constant.macro", { fg = vim.g.AlbaConstant })
vim.api.nvim_set_hl(0, "@function.macro", { fg = vim.g.AlbaFunction })
vim.api.nvim_set_hl(0, "@keyword.conditional", { fg = vim.g.AlbaKeyword })
vim.api.nvim_set_hl(0, "@keyword.debug", { fg = vim.g.AlbaMisc })
vim.api.nvim_set_hl(0, "@keyword.directive", { fg = vim.g.AlbaProperty })
vim.api.nvim_set_hl(0, "@keyword.exception", { fg = vim.g.AlbaRouge })
vim.api.nvim_set_hl(0, "@keyword.import", { fg = vim.g.AlbaKeyword })
vim.api.nvim_set_hl(0, "@keyword.modifier", { fg = vim.g.AlbaMisc })
vim.api.nvim_set_hl(0, "@keyword.repeat", { fg = vim.g.AlbaKeyword })
vim.api.nvim_set_hl(0, "@punctuation.delimiter", { fg = vim.g.AlbaPunctuation })
vim.api.nvim_set_hl(0, "@type.definition", { fg = vim.g.AlbaType })

-- Legacy Vimscript highlight group equivalents

vim.api.nvim_set_hl(0, "Added", { link = "@diff.plus" })
vim.api.nvim_set_hl(0, "Boolean", { link = "@boolean" })
vim.api.nvim_set_hl(0, "Changed", { link = "@diff.delta" })
vim.api.nvim_set_hl(0, "Character", { link = "@character" })
vim.api.nvim_set_hl(0, "Comment", { link = "@comment" })
vim.api.nvim_set_hl(0, "Conditional", { link = "@keyword.conditional" })
vim.api.nvim_set_hl(0, "Constant", { link = "@constant" })
vim.api.nvim_set_hl(0, "Debug", { link = "@keyword.debug" })
vim.api.nvim_set_hl(0, "Define", { link = "@constant.macro" })
vim.api.nvim_set_hl(0, "Delimiter", { link = "@punctuation.delimiter" })
vim.api.nvim_set_hl(0, "Error", { link = "@comment.error" })
vim.api.nvim_set_hl(0, "Exception", { link = "@keyword.exception" })
vim.api.nvim_set_hl(0, "Float", { link = "@number.float" })
vim.api.nvim_set_hl(0, "Function", { link = "@function" })
vim.api.nvim_set_hl(0, "Identifier", { link = "@variable" })
vim.api.nvim_set_hl(0, "Ignore", { link = "@conceal" })
vim.api.nvim_set_hl(0, "Include", { link = "@keyword.import" })
vim.api.nvim_set_hl(0, "Keyword", { link = "@keyword" })
vim.api.nvim_set_hl(0, "Label", { link = "@label" })
vim.api.nvim_set_hl(0, "Macro", { link = "@function.macro" })
vim.api.nvim_set_hl(0, "Number", { link = "@number" })
vim.api.nvim_set_hl(0, "Operator", { link = "@operator" })
vim.api.nvim_set_hl(0, "PreCondit", { link = "@keyword.directive" })
vim.api.nvim_set_hl(0, "PreProc", { link = "@keyword.directive" })
vim.api.nvim_set_hl(0, "Removed", { link = "@diff.minus" })
vim.api.nvim_set_hl(0, "Repeat", { link = "@keyword.repeat" })
vim.api.nvim_set_hl(0, "Special", { link = "@punctuation.special" })
vim.api.nvim_set_hl(0, "SpecialChar", { link = "@string.escape" })
vim.api.nvim_set_hl(0, "SpecialComment", { link = "@comment.todo" })
vim.api.nvim_set_hl(0, "Statement", { link = "@keyword" })
vim.api.nvim_set_hl(0, "StorageClass", { link = "@keyword.modifier" })
vim.api.nvim_set_hl(0, "String", { link = "@string" })
vim.api.nvim_set_hl(0, "Structure", { link = "@type" })
vim.api.nvim_set_hl(0, "Tag", { link = "@tag" })
vim.api.nvim_set_hl(0, "Todo", { link = "@comment.todo" })
vim.api.nvim_set_hl(0, "Type", { link = "@type" })
vim.api.nvim_set_hl(0, "Typedef", { link = "@type.definition" })
vim.api.nvim_set_hl(0, "Underlined", { link = "@markup.underline" })
