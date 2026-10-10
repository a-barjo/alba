syntax clear
highlight clear

let g:colors_name = "alba"

let g:AlbaGrey1 = "{{ALBA_GREY1}}"
let g:AlbaGrey2 = "{{ALBA_GREY2}}"
let g:AlbaGrey3 = "{{ALBA_GREY3}}"
let g:AlbaGrey4 = "{{ALBA_GREY4}}"
let g:AlbaGrey5 = "{{ALBA_GREY5}}"
let g:AlbaGrey6 = "{{ALBA_GREY6}}"
let g:AlbaGrey7 = "{{ALBA_GREY7}}"
let g:AlbaGrey8 = "{{ALBA_GREY8}}"

let g:AlbaCoral = "{{ALBA_CORAL}}"
let g:AlbaDusk = "{{ALBA_DUSK}}"
let g:AlbaHaze = "{{ALBA_HAZE}}"
let g:AlbaLuz = "{{ALBA_LUZ}}"
let g:AlbaOrange = "{{ALBA_ORANGE}}"
let g:AlbaPeach = "{{ALBA_PEACH}}"
let g:AlbaPink = "{{ALBA_PINK}}"
let g:AlbaRouge = "{{ALBA_ROUGE}}"
let g:AlbaWave = "{{ALBA_WAVE}}"

let g:AlbaBlack = "{{ALBA_BLACK}}"
let g:AlbaEditor = "none"
let g:AlbaGreen = "{{ALBA_GREEN}}"
let g:AlbaBlue = "{{ALBA_BLUE}}"
let g:AlbaWhite = "{{ALBA_WHITE}}"

" Editor

highlight CmpItemAbbrMatch guifg={{ALBA_WHITE}}
highlight ColorColumn guibg={{ALBA_GREY1}}
highlight Comment guifg={{ALBA_GREY6}} gui=italic
highlight CurSearch guifg={{ALBA_BLACK}} guibg={{ALBA_LUZ}}
highlight CursorColumn guibg=none
highlight CursorLine guibg={{ALBA_GREY1}}
highlight CursorLineFold guifg={{ALBA_GREY6}}
highlight CursorLineNr guifg={{ALBA_WHITE}} gui=bold
highlight CursorLineSign guifg={{ALBA_GREY6}}
highlight DiagnosticError guifg={{ALBA_ROUGE}}
highlight DiagnosticHint guifg={{ALBA_PINK}}
highlight DiagnosticInfo guifg={{ALBA_ORANGE}}
highlight DiagnosticUnderlineError guisp={{ALBA_ROUGE}} gui=undercurl
highlight DiagnosticUnderlineHint guisp={{ALBA_PINK}} gui=undercurl
highlight DiagnosticUnderlineInfo guisp={{ALBA_ORANGE}} gui=undercurl
highlight DiagnosticUnderlineWarn guisp={{ALBA_PEACH}} gui=undercurl
highlight DiagnosticWarn guifg={{ALBA_PEACH}}
highlight DiffAdd guibg={{ALBA_GREY2}}
highlight DiffChange guibg={{ALBA_GREY2}}
highlight DiffDelete guifg={{ALBA_GREY2}}
highlight DiffFile guifg={{ALBA_PEACH}}
highlight DiffText guibg={{ALBA_GREY4}}
highlight Directory guifg={{ALBA_ORANGE}}
highlight EndOfBuffer guifg={{ALBA_GREY3}}
highlight Error guifg={{ALBA_ROUGE}} guibg=none
highlight ErrorMsg guifg={{ALBA_ROUGE}}
highlight FloatBorder guifg={{ALBA_GREY2}} guibg=none
highlight FloatTitle guifg={{ALBA_GREY8}} guibg=none
highlight FoldColumn guifg={{ALBA_GREY6}} guibg=none
highlight Folded guifg={{ALBA_GREY7}} guibg={{ALBA_GREY1}}
highlight GitSignsAdd guifg={{ALBA_GREEN}}
highlight GitSignsChange guifg={{ALBA_GREY5}}
highlight GitSignsDelete guifg={{ALBA_ROUGE}}
highlight IncSearch guifg={{ALBA_BLACK}} guibg={{ALBA_LUZ}}
highlight LineNr guifg={{ALBA_GREY3}}
highlight MatchParen guibg={{ALBA_GREY3}} guifg={{ALBA_LUZ}}
highlight ModeMsg guifg={{ALBA_PEACH}}
highlight MoreMsg guifg={{ALBA_PINK}}
highlight MsgArea guifg={{ALBA_PEACH}}
highlight NonText guifg={{ALBA_GREY4}} gui=italic
if exists("g:AlbaTransparent") && g:AlbaTransparent
	highlight Normal guifg={{ALBA_HAZE}} guibg=none
else
	highlight Normal guifg={{ALBA_HAZE}} guibg={{ALBA_BLACK}}
endif
highlight NormalFloat guifg={{ALBA_HAZE}} guibg=none
highlight Pmenu guifg={{ALBA_GREY6}} guibg={{ALBA_GREY1}}
highlight PmenuMatch guifg={{ALBA_WHITE}} guibg={{ALBA_GREY2}}
highlight PmenuSbar guibg={{ALBA_GREY1}}
highlight PmenuSel guifg={{ALBA_GREY8}} guibg={{ALBA_GREY2}}
highlight PmenuThumb guibg={{ALBA_GREY3}}
highlight Popup guifg={{ALBA_HAZE}} guibg={{ALBA_GREY1}}
highlight Question guifg=
highlight QuickFixLine guibg={{ALBA_GREY2}}
highlight Search guifg={{ALBA_HAZE}} guibg={{ALBA_GREY3}}
highlight SignColumn guibg=none
highlight SpecialKey guifg={{ALBA_ORANGE}}
highlight SpellBad guifg={{ALBA_ROUGE}} gui=undercurl
highlight SpellCap guifg={{ALBA_PEACH}} gui=undercurl
highlight SpellLocal guifg={{ALBA_PINK}} gui=undercurl
highlight SpellRare guifg={{ALBA_HAZE}} gui=undercurl
highlight StatusLine guifg={{ALBA_GREY8}} guibg={{ALBA_GREY1}}
highlight StatusLineNC guifg={{ALBA_GREY6}} guibg={{ALBA_GREY1}}
highlight StatusLineTerm guifg={{ALBA_GREY8}} guibg={{ALBA_GREY2}}
highlight StatusLineTermNC guifg={{ALBA_GREY6}} guibg={{ALBA_GREY2}}
highlight StderrMsg guifg={{ALBA_PINK}}
highlight StdoutMsg guifg={{ALBA_HAZE}}
highlight Substitute guifg={{ALBA_BLACK}} guibg={{ALBA_LUZ}}
highlight TabLine guifg={{ALBA_GREY5}} guibg={{ALBA_GREY1}}
highlight TabLineFill guibg={{ALBA_GREY1}} cterm=none
highlight TabLineSel guifg={{ALBA_GREY8}} guibg={{ALBA_GREY2}}
highlight Title guifg={{ALBA_ORANGE}}
highlight Todo guifg={{ALBA_GREY6}} guibg={{ALBA_GREY2}} gui=italic
highlight Underlined guifg={{ALBA_HAZE}} gui=underline
highlight VertSplit guifg={{ALBA_GREY6}} guibg=none
highlight Visual guifg=NONE guibg={{ALBA_GREY2}}
highlight WarningMsg guifg={{ALBA_ORANGE}}
highlight WinBar guifg={{ALBA_GREY8}} guibg={{ALBA_GREY1}}
highlight WinBarNC guifg={{ALBA_GREY6}} guibg={{ALBA_GREY1}}
highlight WinSeparator guifg={{ALBA_GREY2}} guibg=none
highlight diffAdded guifg={{ALBA_GREEN}}
highlight diffChanged guifg={{ALBA_PEACH}}
highlight diffRemoved guifg={{ALBA_ROUGE}}
highlight qfLineNr guifg={{ALBA_GREY5}}

" Syntax

let g:AlbaComment = g:AlbaGrey6
let g:AlbaConstant = g:AlbaLuz
let g:AlbaFunction = g:AlbaRouge
let g:AlbaKeyword = g:AlbaOrange
let g:AlbaMisc = g:AlbaDusk
let g:AlbaNamespace = g:AlbaWave
let g:AlbaProperty = g:AlbaCoral
let g:AlbaPunctuation = g:AlbaGrey6
let g:AlbaStorage = g:AlbaGrey7
let g:AlbaString = g:AlbaPeach
let g:AlbaType = g:AlbaPink
let g:AlbaVariable = g:AlbaHaze

" Built-in Tree-sitter highlight groups


" Additional tree-sitter groups


" Legacy Vimscript highlight group equivalents

highlight link Added @diff.plus
highlight link Boolean @boolean
highlight link Changed @diff.delta
highlight link Character @character
highlight link Comment @comment
highlight link Conditional @keyword.conditional
highlight link Constant @constant
highlight link Debug @keyword.debug
highlight link Define @constant.macro
highlight link Delimiter @punctuation.delimiter
highlight link Error @comment.error
highlight link Exception @keyword.exception
highlight link Float @number.float
highlight link Function @function
highlight link Identifier @variable
highlight link Ignore @conceal
highlight link Include @keyword.import
highlight link Keyword @keyword
highlight link Label @label
highlight link Macro @function.macro
highlight link Number @number
highlight link Operator @operator
highlight link PreCondit @keyword.directive
highlight link PreProc @keyword.directive
highlight link Removed @diff.minus
highlight link Repeat @keyword.repeat
highlight link Special @punctuation.special
highlight link SpecialChar @string.escape
highlight link SpecialComment @comment.todo
highlight link Statement @keyword
highlight link StorageClass @keyword.modifier
highlight link String @string
highlight link Structure @type
highlight link Tag @tag
highlight link Todo @comment.todo
highlight link Type @type
highlight link Typedef @type.definition
highlight link Underlined @markup.underline
