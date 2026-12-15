" jblow.vim - A Vim color scheme based on Jonathan Blow's Emacs / Naysayer theme

set background=dark
hi clear
if exists("syntax_on")
  syntax reset
endif

let g:colors_name = "jblow"

" --- Palette (sampled from Jonathan Blow's Emacs) ---
" Background:   #082a29 (deep teal-green)
" Background+:  #0e3838 (subtle lighter teal for cursorline/menus)
" Foreground:   #d3b58d (warm tan/sand)
" Keywords:     #ffffff (crisp white)
" Comments:     #52d645 (bright green)
" Strings:      #2ec09c (turquoise/teal)
" Constants:    #8ce6d8 (bright aqua/cyan)
" Types/Macros: #8cde94 (light green)
" Muted Teal:   #1c4a4a (tildes, subtle UI)
" Line Numbers: #5ab0a6 (muted cyan-teal)
" Active Bar:   #d3b58d (warm tan, black text)
" Inactive Bar: #cccccc (light gray, dark text)
" Split Border: #cccccc (thick solid light-gray divider, matching inactive bar)
" Selection:    #0000ff (classic Emacs blue)

" --- UI Elements ---
hi Normal           guifg=#d3b58d guibg=#082a29 gui=NONE      ctermfg=180 ctermbg=234 cterm=NONE
hi Cursor           guifg=#082a29 guibg=#8cde94 gui=NONE      ctermfg=234 ctermbg=114 cterm=NONE
hi lCursor          guifg=#082a29 guibg=#8cde94 gui=NONE      ctermfg=234 ctermbg=114 cterm=NONE
hi CursorLine       guifg=NONE    guibg=#0e3838 gui=NONE      ctermfg=NONE ctermbg=235 cterm=NONE
hi CursorColumn     guifg=NONE    guibg=#0e3838 gui=NONE      ctermfg=NONE ctermbg=235 cterm=NONE
hi ColorColumn      guifg=NONE    guibg=#0e3838 gui=NONE      ctermfg=NONE ctermbg=235 cterm=NONE
hi LineNr           guifg=#5ab0a6 guibg=#082a29 gui=NONE      ctermfg=73  ctermbg=234 cterm=NONE
hi CursorLineNr     guifg=#d3b58d guibg=#082a29 gui=bold      ctermfg=180 ctermbg=234 cterm=bold
hi SignColumn       guifg=#5ab0a6 guibg=#082a29 gui=NONE      ctermfg=73  ctermbg=234 cterm=NONE
hi FoldColumn       guifg=#5ab0a6 guibg=#082a29 gui=NONE      ctermfg=73  ctermbg=234 cterm=NONE
hi Folded           guifg=#8ce6d8 guibg=#0e3838 gui=NONE      ctermfg=116 ctermbg=236 cterm=NONE

" Tildes / End of buffer / Special keys
hi NonText          guifg=#1c4a4a guibg=NONE    gui=NONE      ctermfg=238 ctermbg=NONE cterm=NONE
hi EndOfBuffer      guifg=#1c4a4a guibg=NONE    gui=NONE      ctermfg=238 ctermbg=NONE cterm=NONE
hi SpecialKey       guifg=#2a5f5f guibg=NONE    gui=NONE      ctermfg=239 ctermbg=NONE cterm=NONE
hi Conceal          guifg=#5ab0a6 guibg=#082a29 gui=NONE      ctermfg=73  ctermbg=234 cterm=NONE

" Selection & Search
hi Visual           guifg=#ffffff guibg=#0000ff gui=NONE      ctermfg=15  ctermbg=21  cterm=NONE
hi VisualNOS        guifg=#ffffff guibg=#0000ff gui=NONE      ctermfg=15  ctermbg=21  cterm=NONE
hi Search           guifg=#082a29 guibg=#d3b58d gui=NONE      ctermfg=234 ctermbg=180 cterm=NONE
hi IncSearch        guifg=#082a29 guibg=#8cde94 gui=NONE      ctermfg=234 ctermbg=114 cterm=NONE
hi CurSearch        guifg=#082a29 guibg=#8cde94 gui=bold      ctermfg=234 ctermbg=114 cterm=bold
hi MatchParen       guifg=#ffffff guibg=#1e5050 gui=bold      ctermfg=15  ctermbg=23  cterm=bold

" Status line (active: warm tan, inactive: light gray — matching Emacs mode-line)
hi StatusLine       guifg=#000000 guibg=#d3b58d gui=NONE      ctermfg=0   ctermbg=180 cterm=NONE
hi StatusLineNC     guifg=#1a1a1a guibg=#cccccc gui=NONE      ctermfg=234 ctermbg=252 cterm=NONE
hi StatusLineTerm   guifg=#000000 guibg=#8cde94 gui=NONE      ctermfg=0   ctermbg=114 cterm=NONE
hi StatusLineTermNC guifg=#1a1a1a guibg=#cccccc gui=NONE      ctermfg=234 ctermbg=252 cterm=NONE

" Tab line
hi TabLine          guifg=#1a1a1a guibg=#cccccc gui=NONE      ctermfg=234 ctermbg=252 cterm=NONE
hi TabLineSel       guifg=#000000 guibg=#d3b58d gui=bold      ctermfg=0   ctermbg=180 cterm=bold
hi TabLineFill      guifg=#cccccc guibg=#e6e6e6 gui=NONE      ctermfg=252 ctermbg=254 cterm=NONE

" Splits (solid full-cell light-gray bar matching inactive statusline)
hi VertSplit        guifg=#cccccc guibg=#cccccc gui=NONE      ctermfg=252 ctermbg=252 cterm=NONE

" Popup & Wild menu
hi Pmenu            guifg=#d3b58d guibg=#0e3838 gui=NONE      ctermfg=180 ctermbg=236 cterm=NONE
hi PmenuSel         guifg=#082a29 guibg=#d3b58d gui=NONE      ctermfg=234 ctermbg=180 cterm=NONE
hi PmenuSbar        guifg=NONE    guibg=#0b3030 gui=NONE      ctermfg=NONE ctermbg=235 cterm=NONE
hi PmenuThumb       guifg=NONE    guibg=#5ab0a6 gui=NONE      ctermfg=NONE ctermbg=73  cterm=NONE
hi WildMenu         guifg=#000000 guibg=#d3b58d gui=bold      ctermfg=0   ctermbg=180 cterm=bold

" Messages, Titles & Directories
hi Title            guifg=#ffffff guibg=NONE    gui=bold      ctermfg=15  ctermbg=NONE cterm=bold
hi Directory        guifg=#7ad0c6 guibg=NONE    gui=NONE      ctermfg=116 ctermbg=NONE cterm=NONE
hi ModeMsg          guifg=#d3b58d guibg=NONE    gui=bold      ctermfg=180 ctermbg=NONE cterm=bold
hi MoreMsg          guifg=#8cde94 guibg=NONE    gui=NONE      ctermfg=114 ctermbg=NONE cterm=NONE
hi Question         guifg=#8cde94 guibg=NONE    gui=NONE      ctermfg=114 ctermbg=NONE cterm=NONE
hi WarningMsg       guifg=#e5c07b guibg=NONE    gui=NONE      ctermfg=180 ctermbg=NONE cterm=NONE
hi ErrorMsg         guifg=#ffffff guibg=#b22222 gui=NONE      ctermfg=15  ctermbg=124 cterm=NONE

" Diff
hi DiffAdd          guifg=NONE    guibg=#0d3d2e gui=NONE      ctermfg=NONE ctermbg=22  cterm=NONE
hi DiffChange       guifg=NONE    guibg=#133a44 gui=NONE      ctermfg=NONE ctermbg=23  cterm=NONE
hi DiffDelete       guifg=#ff6b6b guibg=#3b1818 gui=NONE      ctermfg=203 ctermbg=52  cterm=NONE
hi DiffText         guifg=#ffffff guibg=#1f5c6b gui=bold      ctermfg=15  ctermbg=24  cterm=bold

" Spell
hi SpellBad         guifg=NONE    guibg=NONE    gui=undercurl guisp=#ff5555 cterm=underline
hi SpellCap         guifg=NONE    guibg=NONE    gui=undercurl guisp=#7ad0c6 cterm=underline
hi SpellRare        guifg=NONE    guibg=NONE    gui=undercurl guisp=#8cde94 cterm=underline
hi SpellLocal       guifg=NONE    guibg=NONE    gui=undercurl guisp=#2ec09c cterm=underline

" --- Syntax Highlighting ---
hi Comment          guifg=#52d645 guibg=NONE    gui=NONE      ctermfg=77  ctermbg=NONE cterm=NONE

hi Constant         guifg=#8ce6d8 guibg=NONE    gui=NONE      ctermfg=116 ctermbg=NONE cterm=NONE
hi String           guifg=#2ec09c guibg=NONE    gui=NONE      ctermfg=43  ctermbg=NONE cterm=NONE
hi Character        guifg=#2ec09c guibg=NONE    gui=NONE      ctermfg=43  ctermbg=NONE cterm=NONE
hi Number           guifg=#8ce6d8 guibg=NONE    gui=NONE      ctermfg=116 ctermbg=NONE cterm=NONE
hi Boolean          guifg=#8ce6d8 guibg=NONE    gui=NONE      ctermfg=116 ctermbg=NONE cterm=NONE
hi Float            guifg=#8ce6d8 guibg=NONE    gui=NONE      ctermfg=116 ctermbg=NONE cterm=NONE

hi Identifier       guifg=#d3b58d guibg=NONE    gui=NONE      ctermfg=180 ctermbg=NONE cterm=NONE
hi Function         guifg=#d3b58d guibg=NONE    gui=NONE      ctermfg=180 ctermbg=NONE cterm=NONE

hi Statement        guifg=#ffffff guibg=NONE    gui=NONE      ctermfg=15  ctermbg=NONE cterm=NONE
hi Conditional      guifg=#ffffff guibg=NONE    gui=NONE      ctermfg=15  ctermbg=NONE cterm=NONE
hi Repeat           guifg=#ffffff guibg=NONE    gui=NONE      ctermfg=15  ctermbg=NONE cterm=NONE
hi Label            guifg=#ffffff guibg=NONE    gui=NONE      ctermfg=15  ctermbg=NONE cterm=NONE
hi Operator         guifg=#d3b58d guibg=NONE    gui=NONE      ctermfg=180 ctermbg=NONE cterm=NONE
hi Keyword          guifg=#ffffff guibg=NONE    gui=NONE      ctermfg=15  ctermbg=NONE cterm=NONE
hi Exception        guifg=#ffffff guibg=NONE    gui=NONE      ctermfg=15  ctermbg=NONE cterm=NONE

hi PreProc          guifg=#8cde94 guibg=NONE    gui=NONE      ctermfg=114 ctermbg=NONE cterm=NONE
hi Include          guifg=#8cde94 guibg=NONE    gui=NONE      ctermfg=114 ctermbg=NONE cterm=NONE
hi Define           guifg=#8cde94 guibg=NONE    gui=NONE      ctermfg=114 ctermbg=NONE cterm=NONE
hi Macro            guifg=#8cde94 guibg=NONE    gui=NONE      ctermfg=114 ctermbg=NONE cterm=NONE
hi PreCondit        guifg=#8cde94 guibg=NONE    gui=NONE      ctermfg=114 ctermbg=NONE cterm=NONE

hi Type             guifg=#8cde94 guibg=NONE    gui=NONE      ctermfg=114 ctermbg=NONE cterm=NONE
hi StorageClass     guifg=#8cde94 guibg=NONE    gui=NONE      ctermfg=114 ctermbg=NONE cterm=NONE
hi Structure        guifg=#8cde94 guibg=NONE    gui=NONE      ctermfg=114 ctermbg=NONE cterm=NONE
hi Typedef          guifg=#8cde94 guibg=NONE    gui=NONE      ctermfg=114 ctermbg=NONE cterm=NONE

hi Special          guifg=#8cde94 guibg=NONE    gui=NONE      ctermfg=114 ctermbg=NONE cterm=NONE
hi SpecialChar      guifg=#7ad0c6 guibg=NONE    gui=NONE      ctermfg=116 ctermbg=NONE cterm=NONE
hi Tag              guifg=#8cde94 guibg=NONE    gui=NONE      ctermfg=114 ctermbg=NONE cterm=NONE
hi Delimiter        guifg=#d3b58d guibg=NONE    gui=NONE      ctermfg=180 ctermbg=NONE cterm=NONE
hi SpecialComment   guifg=#52d645 guibg=NONE    gui=NONE      ctermfg=77  ctermbg=NONE cterm=NONE
hi Debug            guifg=#e5c07b guibg=NONE    gui=NONE      ctermfg=180 ctermbg=NONE cterm=NONE

hi Underlined       guifg=#8ce6d8 guibg=NONE    gui=underline ctermfg=116 ctermbg=NONE cterm=underline
hi Ignore           guifg=#1c4a4a guibg=NONE    gui=NONE      ctermfg=238 ctermbg=NONE cterm=NONE
hi Error            guifg=#ff5555 guibg=NONE    gui=NONE      ctermfg=203 ctermbg=NONE cterm=NONE
hi Todo             guifg=#082a29 guibg=#8cde94 gui=bold      ctermfg=234 ctermbg=114  cterm=bold

" --- Terminal Colors ---
hi Terminal         guifg=#b5a387 guibg=#082a29 gui=NONE      ctermfg=144 ctermbg=234 cterm=NONE

let g:terminal_ansi_colors = [
      \ '#0e3838', '#c2524e', '#44a840', '#b89b6e',
      \ '#4e8ea8', '#a07a96', '#2aa088', '#b5a387',
      \ '#4a6b6a', '#d96b68', '#6ec474', '#cbb082',
      \ '#6bb8b0', '#ba92b0', '#54a096', '#d3b58d',
      \ ]
