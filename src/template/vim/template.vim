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

let g:AlbaBlack = "{{ALBA_BLACK}}"
let g:AlbaGreen = "{{ALBA_GREEN}}"
let g:AlbaBlue = "{{ALBA_BLUE}}"
let g:AlbaWhite = "{{ALBA_WHITE}}"

" Editor

highlight CmpItemAbbrMatch guifg={{ALBA_WHITE}}
highlight ColorColumn guibg={{ALBA_GREY1}}
highlight Comment guifg={{ALBA_GREY6}} gui=italic
highlight CurSearch guifg={{ALBA_BLACK}} guibg={{ALBA_LUZ}}
highlight CursorColumn guibg={{ALBA_BLACK}}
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
highlight Error guifg={{ALBA_ROUGE}} guibg={{ALBA_BLACK}}
highlight ErrorMsg guifg={{ALBA_ROUGE}}
highlight FloatBorder guifg={{ALBA_GREY2}} guibg={{ALBA_BLACK}}
highlight FloatTitle guifg={{ALBA_GREY8}} guibg={{ALBA_BLACK}}
highlight FoldColumn guifg={{ALBA_GREY6}} guibg={{ALBA_BLACK}}
highlight Folded guifg={{ALBA_GREY7}} guibg={{ALBA_GREY1}}
highlight GitSignsAdd guifg={{ALBA_GREEN}}
highlight GitSignsChange guifg={{ALBA_GREY5}}
highlight GitSignsDelete guifg={{ALBA_ROUGE}}
highlight IncSearch guifg={{ALBA_BLACK}} guibg={{ALBA_LUZ}}
highlight LineNr guifg={{ALBA_GREY3}}
highlight MatchParen guibg={{ALBA_GREY3}} guifg={{ALBA_LUZ}}
highlight ModeMsg guibg={{ALBA_WHITE}}
highlight ModeMsg guifg={{ALBA_HAZE}}
highlight MoreMsg guifg={{ALBA_PEACH}}
highlight MoreMsg guifg={{ALBA_PINK}}
highlight MsgArea guifg={{ALBA_PEACH}}
highlight NonText guifg={{ALBA_GREY4}} gui=italic
if exists("g:AlbaTransparent") && g:AlbaTransparent
	highlight Normal guifg={{ALBA_HAZE}} guibg=none
else
	highlight Normal guifg={{ALBA_HAZE}} guibg={{ALBA_BLACK}}
endif
highlight NormalFloat guifg={{ALBA_HAZE}} guibg={{ALBA_BLACK}}
highlight Pmenu guifg={{ALBA_GREY6}} guibg={{ALBA_GREY1}}
highlight PmenuMatch guifg={{ALBA_WHITE}} guibg={{ALBA_GREY2}}
highlight PmenuSbar guibg={{ALBA_GREY1}}
highlight PmenuSel guifg={{ALBA_GREY8}} guibg={{ALBA_GREY2}}
highlight PmenuThumb guibg={{ALBA_GREY3}}
highlight Popup guifg={{ALBA_HAZE}} guibg={{ALBA_GREY1}}
highlight QuickFixLine guibg={{ALBA_GREY2}}
highlight Search guifg={{ALBA_HAZE}} guibg={{ALBA_GREY3}}
highlight SignColumn guibg={{ALBA_BLACK}}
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
highlight Todo guifg={{ALBA_BLACK}} guibg={{ALBA_GREY6}} gui=italic
highlight Underlined guifg={{ALBA_HAZE}} gui=underline
highlight VertSplit guifg={{ALBA_GREY6}} guibg={{ALBA_BLACK}}
highlight Visual guifg=NONE guibg={{ALBA_GREY2}}
highlight WarningMsg guifg={{ALBA_ORANGE}}
highlight WinBar guifg={{ALBA_GREY8}} guibg={{ALBA_GREY1}}
highlight WinBarNC guifg={{ALBA_GREY6}} guibg={{ALBA_GREY1}}
highlight WinSeparator guifg={{ALBA_GREY2}} guibg={{ALBA_BLACK}}
highlight diffAdded guifg={{ALBA_GREEN}}
highlight diffChanged guifg={{ALBA_PEACH}}
highlight diffRemoved guifg={{ALBA_ROUGE}}
highlight qfLineNr guifg={{ALBA_GREY5}}

" Syntax

let g:AlbaConstant = g:AlbaLuz
let g:AlbaFunction = g:AlbaRouge
let g:AlbaKeyword = g:AlbaOrange
let g:AlbaMisc = g:AlbaDusk
let g:AlbaProperty = g:AlbaCoral
let g:AlbaPunctuation = g:AlbaGrey7
let g:AlbaStorage = g:AlbaGrey7
let g:AlbaString = g:AlbaPeach
let g:AlbaType = g:AlbaPink
let g:AlbaVariable = g:AlbaHaze

highlight Constant guifg={{ALBA_LUZ}}
highlight Delimiter guifg={{ALBA_GREY7}}
highlight Float guifg={{ALBA_LUZ}}
highlight Function guifg={{ALBA_ROUGE}}
highlight Identifier guifg={{ALBA_CORAL}}
highlight Keyword guifg={{ALBA_ORANGE}}
highlight Operator guifg={{ALBA_GREY7}}
highlight PreProc guifg={{ALBA_CORAL}}
highlight Question guifg={{ALBA_PEACH}}
highlight Quote guifg={{ALBA_PEACH}}
highlight Special guifg={{ALBA_DUSK}}
highlight Statement guifg={{ALBA_ORANGE}}
highlight String guifg={{ALBA_PEACH}}
highlight Type guifg={{ALBA_PINK}}
highlight htmlTagName guifg={{ALBA_DUSK}}

" netrw

highlight netrwClassify guifg={{ALBA_CORAL}}


" 
" Language specific syntax
" 


" Ada

highlight adaAssignment guifg={{ALBA_GREY7}}
highlight adaAttribute guifg={{ALBA_CORAL}}
highlight adaBegin guifg={{ALBA_ORANGE}}
highlight adaInc guifg={{ALBA_CORAL}}
highlight adaOperator guifg={{ALBA_DUSK}}
highlight adaSpecial guifg={{ALBA_HAZE}}
highlight adaStatement guifg={{ALBA_ROUGE}}
highlight adaTypedef guifg={{ALBA_ORANGE}}


" Awk

highlight awkArrayElement guifg={{ALBA_LUZ}}
highlight awkBrktRegExp guifg={{ALBA_LUZ}}
highlight awkComma guifg={{ALBA_HAZE}}
highlight awkExpression guifg={{ALBA_DUSK}}
highlight awkOperator guifg={{ALBA_DUSK}}
highlight awkPatterns guifg={{ALBA_ROUGE}}
highlight awkSearch guifg={{ALBA_CORAL}}
highlight awkSemicolon guifg={{ALBA_HAZE}}
highlight awkVariables guifg={{ALBA_CORAL}}


" C

highlight cCharacter guifg={{ALBA_DUSK}}
highlight cOperator guifg={{ALBA_ROUGE}}
highlight cStorageClass guifg={{ALBA_ORANGE}}
highlight cStructure guifg={{ALBA_ORANGE}}
highlight cTypedef guifg={{ALBA_DUSK}}


" Clojure

highlight clojureParen guifg={{ALBA_GREY7}}
highlight clojureDefine guifg={{ALBA_ORANGE}}


" C++

highlight cppRawStringDelimiter guifg={{ALBA_LUZ}}
highlight cppStorageClass guifg={{ALBA_ORANGE}}
highlight cppStructure guifg={{ALBA_ORANGE}}


" CSharp

highlight csAsyncOperator guifg={{ALBA_DUSK}}
highlight csIsType guifg={{ALBA_DUSK}}
highlight csNew guifg={{ALBA_DUSK}}
highlight csNewType guifg={{ALBA_PINK}}
highlight csOpSymbols guifg={{ALBA_DUSK}}


" CSS

highlight cssAtKeyword guifg={{ALBA_DUSK}}
highlight cssAtRule guifg={{ALBA_ROUGE}}
highlight cssAttrComma guifg={{ALBA_HAZE}}
highlight cssAttributeSelector guifg={{ALBA_PINK}}
highlight cssBraces guifg={{ALBA_HAZE}}
highlight cssClassName guifg={{ALBA_DUSK}}
highlight cssClassNameDot guifg={{ALBA_DUSK}}
highlight cssCustomProp guifg={{ALBA_HAZE}}
highlight cssFunction guifg={{ALBA_ROUGE}}
highlight cssPseudoClass guifg={{ALBA_PINK}}
highlight cssPseudoClassId guifg={{ALBA_PINK}}
highlight cssSelectorOp guifg={{ALBA_HAZE}}
highlight cssUIProp guifg={{ALBA_CORAL}}

" CSS props

highlight cssAnimationProp guifg={{ALBA_CORAL}}
highlight cssAuralProp guifg={{ALBA_CORAL}}
highlight cssBackgroundProp guifg={{ALBA_CORAL}}
highlight cssBorderProp guifg={{ALBA_CORAL}}
highlight cssBoxProp guifg={{ALBA_CORAL}}
highlight cssCascadeProp guifg={{ALBA_CORAL}}
highlight cssColorProp guifg={{ALBA_CORAL}}
highlight cssContentForPagedMediaProp guifg={{ALBA_CORAL}}
highlight cssDimensionProp guifg={{ALBA_CORAL}}
highlight cssFlexibleBoxProp guifg={{ALBA_CORAL}}
highlight cssFontDescriptorProp guifg={{ALBA_CORAL}}
highlight cssFontProp guifg={{ALBA_CORAL}}
highlight cssGeneratedContentProp guifg={{ALBA_CORAL}}
highlight cssGridProp guifg={{ALBA_CORAL}}
highlight cssHyerlinkProp guifg={{ALBA_CORAL}}
highlight cssIEUIProp guifg={{ALBA_CORAL}}
highlight cssInteractProp guifg={{ALBA_CORAL}}
highlight cssKeyFrameProp guifg={{ALBA_CORAL}}
highlight cssLineboxProp guifg={{ALBA_CORAL}}
highlight cssListProp guifg={{ALBA_CORAL}}
highlight cssMarqueeProp guifg={{ALBA_CORAL}}
highlight cssMediaProp guifg={{ALBA_CORAL}}
highlight cssMobileTextProp guifg={{ALBA_CORAL}}
highlight cssMultiColumnProp guifg={{ALBA_CORAL}}
highlight cssObjectProp guifg={{ALBA_CORAL}}
highlight cssPageMarginProp guifg={{ALBA_CORAL}}
highlight cssPageProp guifg={{ALBA_CORAL}}
highlight cssPagedMediaProp guifg={{ALBA_CORAL}}
highlight cssPositioningProp guifg={{ALBA_CORAL}}
highlight cssPrintProp guifg={{ALBA_CORAL}}
highlight cssProp guifg={{ALBA_CORAL}}
highlight cssRenderProp guifg={{ALBA_CORAL}}
highlight cssRubyProp guifg={{ALBA_CORAL}}
highlight cssSpeechProp guifg={{ALBA_CORAL}}
highlight cssTableProp guifg={{ALBA_CORAL}}
highlight cssTextProp guifg={{ALBA_CORAL}}
highlight cssTransformProp guifg={{ALBA_CORAL}}
highlight cssTransitionProp guifg={{ALBA_CORAL}}
highlight cssUIProp guifg={{ALBA_CORAL}}


" Dart

highlight dartNumber guifg={{ALBA_LUZ}}
highlight dartRepeat guifg={{ALBA_ORANGE}}


" Erlang

highlight erlangAtom guifg={{ALBA_PINK}}
highlight erlangAttribute guifg={{ALBA_CORAL}}
highlight erlangBracket guifg={{ALBA_HAZE}}
highlight erlangGlobalFuncCall guifg={{ALBA_CORAL}}
highlight erlangLocalFuncCall guifg={{ALBA_ROUGE}}
highlight erlangModifier guifg={{ALBA_PINK}}
highlight erlangPipe guifg={{ALBA_HAZE}}
highlight erlangRightArrow guifg={{ALBA_DUSK}}
highlight erlangVariable guifg={{ALBA_HAZE}}


" Fortran

highlight fortranStorageClass guifg={{ALBA_CORAL}}
highlight fortranUnitHeader guifg={{ALBA_ORANGE}}
highlight fortranUnitName guifg={{ALBA_HAZE}}


" Go

highlight goBuiltins guifg={{ALBA_ROUGE}}
highlight goDeclType guifg={{ALBA_DUSK}}


" Groovy

highlight groovyClassDecl guifg={{ALBA_ORANGE}}
highlight groovyCommentTitle guifg={{ALBA_GREY7}}
highlight groovyJDKBuiltin guifg={{ALBA_ORANGE}}


" Haskell

highlight ConId guifg={{ALBA_PINK}}
highlight hsConSym guifg={{ALBA_DUSK}}
highlight hsImport guifg={{ALBA_CORAL}}
highlight hsImportModuleName guifg={{ALBA_PEACH}}
highlight hsModule guifg={{ALBA_CORAL}}
highlight hsStructure guifg={{ALBA_ORANGE}}
highlight hsVarSym guifg={{ALBA_CORAL}}


" HTML

highlight htmlArg guifg={{ALBA_CORAL}}
highlight link htmlEndTag htmltag
highlight htmlH1 guifg={{ALBA_HAZE}}
highlight htmlH2 guifg={{ALBA_HAZE}}
highlight htmlH3 guifg={{ALBA_HAZE}}
highlight htmlH4 guifg={{ALBA_HAZE}}
highlight htmlH5 guifg={{ALBA_HAZE}}
highlight htmlH6 guifg={{ALBA_HAZE}}
highlight htmlSpecialChar guifg={{ALBA_ROUGE}}
highlight htmlTag guifg={{ALBA_GREY7}}
highlight htmlTitle guifg={{ALBA_HAZE}}


" Java

highlight javaClassDecl guifg={{ALBA_ORANGE}}
highlight javaConceptKind guifg={{ALBA_DUSK}}
highlight javaImportDeclBlock guifg={{ALBA_PEACH}}
highlight javaLabel guifg={{ALBA_CORAL}}
highlight javaLabelRegion guifg={{ALBA_DUSK}}
highlight javaOperator guifg={{ALBA_DUSK}}
highlight javaScopeDecl guifg={{ALBA_ORANGE}}
highlight javaStorageClass guifg={{ALBA_CORAL}}


" JavaScript

highlight javaScript guifg={{ALBA_HAZE}}
highlight javaScriptBraces guifg={{ALBA_HAZE}}
highlight javaScriptMember guifg={{ALBA_CORAL}}
highlight javaScriptMessage guifg={{ALBA_HAZE}}
highlight javaScriptOperator guifg={{ALBA_DUSK}}
highlight javaScriptStatement guifg={{ALBA_ORANGE}}


" Julia

highlight juliaConstEnv guifg={{ALBA_DUSK}}
highlight juliaFunctionCall guifg={{ALBA_ROUGE}}
highlight juliaFunctionName guifg={{ALBA_HAZE}}
highlight juliaOperator guifg={{ALBA_CORAL}}
highlight juliaStringVarDelim guifg={{ALBA_DUSK}}


" JSON

highlight jsonNoise guifg={{ALBA_GREY7}}
highlight jsonKeywordMatch guifg={{ALBA_GREY7}}


" Kotlin

highlight ktArrow guifg={{ALBA_DUSK}}
highlight ktComplexInterpolationBrace guifg={{ALBA_DUSK}}
highlight ktConditional guifg={{ALBA_ORANGE}}
highlight ktModifier guifg={{ALBA_DUSK}}
highlight ktOperator guifg={{ALBA_GREY7}}
highlight ktSimpleInterpolation guifg={{ALBA_DUSK}}
highlight ktStructure guifg={{ALBA_ORANGE}}


" Lua



" Markdown



" Objective-C

highlight objcEnumValue guifg={{ALBA_CORAL}}
highlight objcFastEnumKeyword guifg={{ALBA_GREY7}}
highlight objcHiddenArgument guifg={{ALBA_GREY7}}
highlight objcMethodCall guifg={{ALBA_HAZE}}
highlight objcObjDef guifg={{ALBA_DUSK}}
highlight objcProperty guifg={{ALBA_CORAL}}
highlight objcProtocol guifg={{ALBA_DUSK}}


" OCaml

highlight ocamlAnyVar guifg={{ALBA_GREY7}}
highlight ocamlArrow guifg={{ALBA_DUSK}}
highlight ocamlCons guifg={{ALBA_CORAL}}
highlight ocamlConstructor guifg={{ALBA_PINK}}
highlight ocamlEmptyConstructor guifg={{ALBA_GREY7}}
highlight ocamlEncl guifg={{ALBA_GREY7}}
highlight ocamlEqual guifg={{ALBA_HAZE}}
highlight ocamlInfixOp guifg={{ALBA_DUSK}}
highlight ocamlKeyChar guifg={{ALBA_CORAL}}
highlight ocamlModule guifg={{ALBA_HAZE}}
highlight ocamlModPath guifg={{ALBA_DUSK}}


" Odin

highlight odinMacro guifg={{ALBA_DUSK}}
highlight odinOperator guifg={{ALBA_GREY7}}
highlight odinProcedure guifg={{ALBA_HAZE}}


" Pascal

highlight pascalOperator guifg={{ALBA_DUSK}}
highlight pascalPreProc guifg={{ALBA_DUSK}}
highlight pascalPredefined guifg={{ALBA_CORAL}}


" Perl

highlight perlConditional guifg={{ALBA_GREY7}}
highlight perlMatchStartEnd guifg={{ALBA_DUSK}}
highlight perlOperator guifg={{ALBA_ORANGE}}
highlight perlSharpBang guifg={{ALBA_GREY7}}
highlight perlStatementInclude guifg={{ALBA_CORAL}}
highlight perlStatementList guifg={{ALBA_ROUGE}}
highlight perlStatementRegexp guifg={{ALBA_ROUGE}}
highlight perlSubName guifg={{ALBA_HAZE}}
highlight perlVarPlain guifg={{ALBA_HAZE}}


" PHP

highlight phpClasses guifg={{ALBA_PINK}}
highlight phpComparison guifg={{ALBA_PINK}}
highlight phpComparison guifg={{ALBA_HAZE}}
highlight phpCoreConstant guifg={{ALBA_PINK}}
highlight phpDefine guifg={{ALBA_ORANGE}}
highlight phpDocTags guifg={{ALBA_DUSK}}
highlight phpException guifg={{ALBA_ROUGE}}
highlight phpIdentifier guifg={{ALBA_HAZE}}
highlight phpInterfaces guifg={{ALBA_PINK}}
highlight phpLabel guifg={{ALBA_CORAL}}
highlight phpMemberSelector guifg={{ALBA_DUSK}}
highlight phpOperator guifg={{ALBA_HAZE}}
highlight phpParent guifg={{ALBA_HAZE}}
highlight phpRelation guifg={{ALBA_GREY7}}
highlight phpSpecialFunction guifg={{ALBA_ROUGE}}
highlight phpStorageClass guifg={{ALBA_CORAL}}
highlight phpStructure guifg={{ALBA_ORANGE}}
highlight phpVarSelector guifg={{ALBA_GREY7}}


" PowerShell

highlight ps1BuiltIn guifg={{ALBA_DUSK}}
highlight ps1Cmdlet guifg={{ALBA_HAZE}}
highlight ps1Exception guifg={{ALBA_ROUGE}}
highlight ps1Function guifg={{ALBA_HAZE}}
highlight ps1Label guifg={{ALBA_CORAL}}
highlight ps1Operator guifg={{ALBA_GREY7}}
highlight ps1Variable guifg={{ALBA_CORAL}}


" Python

highlight pythonAsync guifg={{ALBA_CORAL}}
highlight pythonAttribute guifg={{ALBA_CORAL}}
highlight pythonBuiltin guifg={{ALBA_ROUGE}}
highlight pythonClassVar guifg={{ALBA_DUSK}}
highlight pythonDecorator guifg={{ALBA_DUSK}}
highlight pythonDecoratorName guifg={{ALBA_DUSK}}
highlight pythonFunction guifg={{ALBA_HAZE}}
highlight pythonOperator guifg={{ALBA_GREY7}}


" Ruby

highlight rubyBlockParameterList guifg={{ALBA_CORAL}}
highlight rubyClass guifg={{ALBA_ORANGE}}
highlight rubyClassName guifg={{ALBA_HAZE}}
highlight rubyConstant guifg={{ALBA_PINK}}
highlight rubyControl guifg={{ALBA_ORANGE}}
highlight rubyDefine guifg={{ALBA_ORANGE}}
highlight rubyInterpolationDelimiter guifg={{ALBA_CORAL}}
highlight rubyKeyword guifg={{ALBA_DUSK}}
highlight rubyKeywordAsMethod guifg={{ALBA_ROUGE}}
highlight rubyMethodName guifg={{ALBA_HAZE}}
highlight rubyPredefinedConstant guifg={{ALBA_DUSK}}
highlight rubyStringDelimiter guifg={{ALBA_PEACH}}
highlight rubySymbol guifg={{ALBA_CORAL}}


" Rust

highlight rustArrowCharacter guifg={{ALBA_GREY7}}
highlight rustAttribute guifg={{ALBA_DUSK}}
highlight rustCommentLineDoc guifg={{ALBA_GREY7}}
highlight rustDerive guifg={{ALBA_DUSK}}
highlight rustDynKeyword guifg={{ALBA_CORAL}}
highlight rustEnumVariant guifg={{ALBA_CORAL}}
highlight rustFoldBraces guifg={{ALBA_GREY7}}
highlight rustFuncName guifg={{ALBA_HAZE}}
highlight rustIdentifier guifg={{ALBA_HAZE}}
highlight rustMacro guifg={{ALBA_DUSK}}
highlight rustModPath guifg={{ALBA_PEACH}}
highlight rustModPathSep guifg={{ALBA_GREY7}}
highlight rustOperator guifg={{ALBA_GREY7}}
highlight rustSelf guifg={{ALBA_CORAL}}
highlight rustSigil guifg={{ALBA_CORAL}}
highlight rustStorage guifg={{ALBA_CORAL}}


" Scala

highlight scalaAkkaSpecialWord guifg={{ALBA_ROUGE}}
highlight scalaAnnotation guifg={{ALBA_DUSK}}
highlight scalaCapitalWord guifg={{ALBA_CORAL}}
highlight scalaCaseFollowing guifg={{ALBA_HAZE}}
highlight scalaInstanceDeclaration guifg={{ALBA_HAZE}}
highlight scalaKeywordModifier guifg={{ALBA_GREY7}}
highlight scalaNameDefinition guifg={{ALBA_HAZE}}
highlight scalaOperator guifg={{ALBA_HAZE}}
highlight scalaSpecial guifg={{ALBA_GREY7}}
highlight scalaSquareBracketsBrackets guifg={{ALBA_GREY7}}
highlight scalaTypeOperator guifg={{ALBA_GREY7}}


" Shell

highlight bashSpecialVariables guifg={{ALBA_PINK}}
highlight shArithmetic guifg={{ALBA_LUZ}}
highlight shBracketExprDelim guifg={{ALBA_CORAL}}
highlight shCaseEsac guifg={{ALBA_CORAL}}
highlight shCaseLabel guifg={{ALBA_CORAL}}
highlight shCaseRange guifg={{ALBA_LUZ}}
highlight shCmdSubRegion guifg={{ALBA_DUSK}}
highlight shCommandSub guifg={{ALBA_CORAL}}
highlight shCurlyIn guifg={{ALBA_DUSK}}
highlight shDblBrace guifg={{ALBA_HAZE}}
highlight shDblParen guifg={{ALBA_PINK}}
highlight shDeref guifg={{ALBA_HAZE}}
highlight shDerefOffset guifg={{ALBA_LUZ}}
highlight shDerefSimple guifg={{ALBA_DUSK}}
highlight shDerefSpecial guifg={{ALBA_PINK}}
highlight shDerefVar guifg={{ALBA_CORAL}}
highlight shDerefVarArray guifg={{ALBA_DUSK}}
highlight shDo guifg={{ALBA_ORANGE}}
highlight shForPP guifg={{ALBA_HAZE}}
highlight shFunctionExpr guifg={{ALBA_HAZE}}
highlight shFunctionExprRegion guifg={{ALBA_HAZE}}
highlight shFunctionOne guifg={{ALBA_HAZE}}
highlight shFunctionTwo guifg={{ALBA_HAZE}}
highlight shLoop guifg={{ALBA_ORANGE}}
highlight shNoQuote guifg={{ALBA_DUSK}}
highlight shOperator guifg={{ALBA_HAZE}}
highlight shOption guifg={{ALBA_PINK}}
highlight shQuote guifg={{ALBA_PEACH}}
highlight shRange guifg={{ALBA_PINK}}
highlight shRedir guifg={{ALBA_DUSK}}
highlight shShellVariables guifg={{ALBA_PINK}}
highlight shSnglCase guifg={{ALBA_HAZE}}
highlight shStatement guifg={{ALBA_ROUGE}}
highlight shTestOpr guifg={{ALBA_DUSK}}
highlight shVar guifg={{ALBA_LUZ}}
highlight shVarAssign guifg={{ALBA_GREY7}}
highlight shVariable guifg={{ALBA_HAZE}}
highlight shWrapLineOperator guifg={{ALBA_GREY7}}


" Solidity

highlight solContract guifg={{ALBA_ORANGE}}
highlight solContractName guifg={{ALBA_HAZE}}
highlight solOperator guifg={{ALBA_GREY7}}


" SQL

highlight sqlKeyword guifg={{ALBA_ORANGE}}
highlight sqlOperator guifg={{ALBA_DUSK}}
highlight sqlStatement guifg={{ALBA_ROUGE}}


" Swift

highlight swiftAttribute guifg={{ALBA_DUSK}}
highlight swiftDefinitionModifier guifg={{ALBA_DUSK}}
highlight swiftFuncDefinition guifg={{ALBA_ORANGE}}
highlight swiftImplicitVarName guifg={{ALBA_DUSK}}
highlight swiftImportModule guifg={{ALBA_PEACH}}
highlight swiftOperator guifg={{ALBA_HAZE}}
highlight swiftTypeDeclaration guifg={{ALBA_DUSK}}
highlight swiftTypeDefinition guifg={{ALBA_ORANGE}}
highlight swiftTypeName guifg={{ALBA_HAZE}}
highlight swiftVarDefinition guifg={{ALBA_ORANGE}}
highlight swiftVarName guifg={{ALBA_HAZE}}


" TSX

highlight tsxAttrib guifg={{ALBA_CORAL}}
highlight link tsxCloseString htmlTag


" TypeScript

highlight typescriptAliasDeclaration guifg={{ALBA_HAZE}}
highlight typescriptArrowFunc guifg={{ALBA_DUSK}}
highlight typescriptAssign guifg={{ALBA_GREY7}}
highlight typescriptAsyncFuncKeyword guifg={{ALBA_DUSK}}
highlight typescriptBinaryOp guifg={{ALBA_GREY7}}
highlight typescriptBraces guifg={{ALBA_GREY7}}
highlight typescriptCall guifg={{ALBA_HAZE}}
highlight typescriptCastKeyword guifg={{ALBA_DUSK}}
highlight typescriptClassExtends guifg={{ALBA_DUSK}}
highlight typescriptClassName guifg={{ALBA_HAZE}}
highlight typescriptConditionalType guifg={{ALBA_DUSK}}
highlight typescriptConstraint guifg={{ALBA_DUSK}}
highlight typescriptDestructureComma guifg={{ALBA_GREY7}}
highlight typescriptDocNotation guifg={{ALBA_CORAL}}
highlight typescriptDocTags guifg={{ALBA_CORAL}}
highlight typescriptDotNotation guifg={{ALBA_GREY7}}
highlight typescriptEndColons guifg={{ALBA_GREY7}}
highlight typescriptExceptions guifg={{ALBA_ORANGE}}
highlight typescriptFuncCallArg guifg={{ALBA_HAZE}}
highlight typescriptFuncName guifg={{ALBA_HAZE}}
highlight typescriptFuncType guifg={{ALBA_HAZE}}
highlight typescriptFuncTypeArrow guifg={{ALBA_DUSK}}
highlight typescriptGlobal guifg={{ALBA_PINK}}
highlight typescriptGlobalConsoleDot guifg={{ALBA_GREY7}}
highlight typescriptGlobalConsoleDot guifg={{ALBA_GREY7}}
highlight typescriptGlobalObjectDot guifg={{ALBA_GREY7}}
highlight typescriptIdentifier guifg={{ALBA_PINK}}
highlight typescriptIdentifierName guifg={{ALBA_CORAL}}
highlight typescriptInterfaceExtends guifg={{ALBA_DUSK}}
highlight typescriptInterfaceName guifg={{ALBA_HAZE}}
highlight typescriptKeywordOp guifg={{ALBA_DUSK}}
highlight typescriptMember guifg={{ALBA_CORAL}}
highlight typescriptMemberOptionality guifg={{ALBA_DUSK}}
highlight typescriptMixinComma guifg={{ALBA_GREY7}}
highlight typescriptObjectColon guifg={{ALBA_GREY7}}
highlight typescriptObjectSpread guifg={{ALBA_DUSK}}
highlight typescriptOperator guifg={{ALBA_DUSK}}
highlight typescriptParens guifg={{ALBA_GREY7}}
highlight typescriptProperty guifg={{ALBA_GREY7}}
highlight typescriptReadonlyModifier guifg={{ALBA_GREY7}}
highlight typescriptRegexpString guifg={{ALBA_DUSK}}
highlight typescriptRestOrSpread guifg={{ALBA_GREY7}}
highlight typescriptStringProperty guifg={{ALBA_PEACH}}
highlight typescriptTemplateSB guifg={{ALBA_DUSK}}
highlight typescriptTernary guifg={{ALBA_HAZE}}
highlight typescriptTernaryOp guifg={{ALBA_DUSK}}
highlight typescriptTypeAnnotation guifg={{ALBA_GREY7}}
highlight typescriptTypeBracket guifg={{ALBA_GREY7}}
highlight typescriptTypeBrackets guifg={{ALBA_GREY7}}
highlight typescriptTypeReference guifg={{ALBA_PINK}}
highlight typescriptUnaryOp guifg={{ALBA_GREY7}}

" TypeScript regexp

highlight typescriptGlobalRegExpDot guifg={{ALBA_DUSK}}
highlight typescriptRegExpMethod guifg={{ALBA_ROUGE}}
highlight typescriptRegExpProp guifg={{ALBA_CORAL}}
highlight typescriptRegExpStaticProp guifg={{ALBA_PINK}}
highlight typescriptRegexpBackRef guifg={{ALBA_ROUGE}}
highlight typescriptRegexpBoundary guifg={{ALBA_CORAL}}
highlight typescriptRegexpCharClass guifg={{ALBA_DUSK}}
highlight typescriptRegexpGroup guifg={{ALBA_PINK}}
highlight typescriptRegexpMod guifg={{ALBA_LUZ}}
highlight typescriptRegexpOr guifg={{ALBA_DUSK}}
highlight typescriptRegexpQuantifier guifg={{ALBA_LUZ}}
highlight typescriptRegexpString guifg={{ALBA_PEACH}}

" TypeScript globals

highlight typescriptCryptoGlobal guifg={{ALBA_DUSK}}
highlight typescriptEncodingGlobal guifg={{ALBA_DUSK}}
highlight typescriptGlobalMethod guifg={{ALBA_DUSK}}
highlight typescriptNodeGlobal guifg={{ALBA_DUSK}}
highlight typescriptTestGlobal guifg={{ALBA_ROUGE}}
highlight typescriptXHRGlobal guifg={{ALBA_DUSK}}

" TypeScript props

highlight typescriptBOMHistoryProp guifg={{ALBA_CORAL}}
highlight typescriptBOMLocationProp guifg={{ALBA_CORAL}}
highlight typescriptBOMNavigatorProp guifg={{ALBA_CORAL}}
highlight typescriptBOMNetworkProp guifg={{ALBA_CORAL}}
highlight typescriptBOMWindowProp guifg={{ALBA_CORAL}}
highlight typescriptComputedPropertyName guifg={{ALBA_CORAL}}
highlight typescriptCryptoProp guifg={{ALBA_CORAL}}
highlight typescriptDOMDocProp guifg={{ALBA_CORAL}}
highlight typescriptDOMEventProp guifg={{ALBA_CORAL}}
highlight typescriptDOMFormProp guifg={{ALBA_CORAL}}
highlight typescriptDOMNodeProp guifg={{ALBA_CORAL}}
highlight typescriptDOMStorageProp guifg={{ALBA_CORAL}}
highlight typescriptES6MapProp guifg={{ALBA_CORAL}}
highlight typescriptES6SetProp guifg={{ALBA_CORAL}}
highlight typescriptEncodingProp guifg={{ALBA_CORAL}}
highlight typescriptFileReaderProp guifg={{ALBA_CORAL}}
highlight typescriptMathStaticProp guifg={{ALBA_CORAL}}
highlight typescriptNumberStaticProp guifg={{ALBA_CORAL}}
highlight typescriptPaymentAddressProp guifg={{ALBA_CORAL}}
highlight typescriptPaymentProp guifg={{ALBA_CORAL}}
highlight typescriptPaymentResponseProp guifg={{ALBA_CORAL}}
highlight typescriptPaymentShippingOptionProp guifg={{ALBA_CORAL}}
highlight typescriptProp guifg={{ALBA_CORAL}}
highlight typescriptPropertyMemberDeclaration guifg={{ALBA_CORAL}}
highlight typescriptPropertyName guifg={{ALBA_CORAL}}
highlight typescriptRegExpProp guifg={{ALBA_CORAL}}
highlight typescriptRegExpStaticProp guifg={{ALBA_CORAL}}
highlight typescriptRequestProp guifg={{ALBA_CORAL}}
highlight typescriptResponseProp guifg={{ALBA_CORAL}}
highlight typescriptServiceWorkerProp guifg={{ALBA_CORAL}}
highlight typescriptSymbolStaticProp guifg={{ALBA_CORAL}}
highlight typescriptURLUtilsProp guifg={{ALBA_CORAL}}
highlight typescriptXHRProp guifg={{ALBA_CORAL}}

" TypeScript methods

highlight typescriptArrayMethod guifg={{ALBA_ROUGE}}
highlight typescriptArrayStaticMethod guifg={{ALBA_ROUGE}}
highlight typescriptBOMHistoryMethod guifg={{ALBA_ROUGE}}
highlight typescriptBOMLocationMethod guifg={{ALBA_ROUGE}}
highlight typescriptBOMNavigatorMethod guifg={{ALBA_ROUGE}}
highlight typescriptBOMWindowMethod guifg={{ALBA_ROUGE}}
highlight typescriptBlobMethod guifg={{ALBA_ROUGE}}
highlight typescriptCacheMethod guifg={{ALBA_ROUGE}}
highlight typescriptConsoleMethod guifg={{ALBA_ROUGE}}
highlight typescriptCryptoMethod guifg={{ALBA_ROUGE}}
highlight typescriptDOMDocMethod guifg={{ALBA_ROUGE}}
highlight typescriptDOMEventMethod guifg={{ALBA_ROUGE}}
highlight typescriptDOMEventTargetMethod guifg={{ALBA_ROUGE}}
highlight typescriptDOMFormMethod guifg={{ALBA_ROUGE}}
highlight typescriptDOMNodeMethod guifg={{ALBA_ROUGE}}
highlight typescriptDOMStorageMethod guifg={{ALBA_ROUGE}}
highlight typescriptDateMethod guifg={{ALBA_ROUGE}}
highlight typescriptDateStaticMethod guifg={{ALBA_ROUGE}}
highlight typescriptES6MapMethod guifg={{ALBA_ROUGE}}
highlight typescriptES6SetMethod guifg={{ALBA_ROUGE}}
highlight typescriptEncodingMethod guifg={{ALBA_ROUGE}}
highlight typescriptFileListMethod guifg={{ALBA_ROUGE}}
highlight typescriptFileMethod guifg={{ALBA_ROUGE}}
highlight typescriptFileReaderMethod guifg={{ALBA_ROUGE}}
highlight typescriptFunctionMethod guifg={{ALBA_ROUGE}}
highlight typescriptGeolocationMethod guifg={{ALBA_ROUGE}}
highlight typescriptGlobalMethod guifg={{ALBA_ROUGE}}
highlight typescriptHeadersMethod guifg={{ALBA_ROUGE}}
highlight typescriptIntlMethod guifg={{ALBA_ROUGE}}
highlight typescriptJSONStaticMethod guifg={{ALBA_ROUGE}}
highlight typescriptMathStaticMethod guifg={{ALBA_ROUGE}}
highlight typescriptMethod guifg={{ALBA_ROUGE}}
highlight typescriptNumberMethod guifg={{ALBA_ROUGE}}
highlight typescriptNumberStaticMethod guifg={{ALBA_ROUGE}}
highlight typescriptObjectMethod guifg={{ALBA_ROUGE}}
highlight typescriptObjectStaticMethod guifg={{ALBA_ROUGE}}
highlight typescriptPaymentMethod guifg={{ALBA_ROUGE}}
highlight typescriptPaymentResponseMethod guifg={{ALBA_ROUGE}}
highlight typescriptPromiseMethod guifg={{ALBA_ROUGE}}
highlight typescriptPromiseStaticMethod guifg={{ALBA_ROUGE}}
highlight typescriptReflectMethod guifg={{ALBA_ROUGE}}
highlight typescriptRegExpMethod guifg={{ALBA_ROUGE}}
highlight typescriptRequestMethod guifg={{ALBA_ROUGE}}
highlight typescriptResponseMethod guifg={{ALBA_ROUGE}}
highlight typescriptServiceWorkerMethod guifg={{ALBA_ROUGE}}
highlight typescriptStringMethod guifg={{ALBA_ROUGE}}
highlight typescriptStringStaticMethod guifg={{ALBA_ROUGE}}
highlight typescriptSubtleCryptoMethod guifg={{ALBA_ROUGE}}
highlight typescriptSymbolStaticMethod guifg={{ALBA_ROUGE}}
highlight typescriptURLStaticMethod guifg={{ALBA_ROUGE}}
highlight typescriptXHRMethod guifg={{ALBA_ROUGE}}
highlight typescriptXHRMethod guifg={{ALBA_ROUGE}}

" TypeScript labels

highlight typescriptDestructureLabel guifg={{ALBA_CORAL}}
highlight typescriptLabel guifg={{ALBA_CORAL}}
highlight typescriptObjectLabel guifg={{ALBA_CORAL}}


" Vim script

highlight vimFunctionBang guifg={{ALBA_GREY7}}
highlight vimSpecfile guifg={{ALBA_HAZE}}
highlight vimUserFunc guifg={{ALBA_ROUGE}}
highlight vimHLGroup guifg={{ALBA_DUSK}}
highlight link vimGroup vimHLGroup


" XML

highlight xmlTag guifg={{ALBA_GREY7}}
highlight xmlTagName guifg={{ALBA_DUSK}}


" YAML

highlight yamlBlockMappingDelimiter guifg={{ALBA_GREY7}}
highlight yamlBlockMappingKey guifg={{ALBA_ORANGE}}


" Zig

highlight zigBuiltinFn guifg={{ALBA_ROUGE}}
highlight zigComparatorWord guifg={{ALBA_ORANGE}}
highlight zigExecution guifg={{ALBA_ORANGE}}
highlight zigKeyword guifg={{ALBA_ORANGE}}
highlight zigMacro guifg={{ALBA_DUSK}}
highlight zigMultilineStringDelimiter guifg={{ALBA_DUSK}}
highlight zigVarDecl guifg={{ALBA_ORANGE}}
highlight zigVarDecl guifg={{ALBA_ORANGE}}


" Semantic LSP

