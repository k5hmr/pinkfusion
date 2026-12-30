-- stylua: ignore

-- An option is on when it is 1 or true, so `= 0` and `= false` both mean off.
local function on(name)
  local v = vim.g['pinkfusion_' .. name]
  return v == 1 or v == true
end
local bold, italic

-- Nearest xterm-256 index for a hex colour, so 256-colour terminals follow the palette below.
local function cterm(c)
  if not c or c == 'NONE' then return c end
  local r, g, b = tonumber(c:sub(2, 3), 16), tonumber(c:sub(4, 5), 16), tonumber(c:sub(6, 7), 16)
  local function idx(v) return v < 48 and 0 or v < 115 and 1 or math.floor((v - 35) / 40) end
  local function val(i) return i == 0 and 0 or 55 + 40 * i end
  local function dist(x, y, z) return (x - r) ^ 2 + (y - g) ^ 2 + (z - b) ^ 2 end
  local ir, ig, ib = idx(r), idx(g), idx(b)
  local gi = math.max(0, math.min(23, math.floor(((r + g + b) / 3 - 8) / 10 + 0.5)))
  local gv = 8 + 10 * gi
  if dist(gv, gv, gv) < dist(val(ir), val(ig), val(ib)) then return 232 + gi end
  return 16 + 36 * ir + 6 * ig + ib
end

local hl = function(group, opts)
  opts.ctermfg, opts.ctermbg = cterm(opts.fg), cterm(opts.bg)
  vim.api.nvim_set_hl(0, group, opts)
end

--stylua: ignore start
local ct = {
  white = '#ffb3b3',
  text = '#ffb3b3',
  textdark = '#ff99a8',
  bright = '#ffb3b3',
  fg = '#ff99a8',
  fg1 = '#ff99a8',
  fg2 = '#ff7a91',
  fg3 = '#ff5c7a',
  fg4 = '#ff4b66',

  black = '#070510',
  dark = '#1e1e2e',
  neardark = '#313244',
  neardarkb = '#313244',
  neardark2 = '#313244',
  neardark3 = '#45475a',
  neardark4 = '#45475a',
  neardark5 = '#585b70',
  neardark6 = '#585b70',
  neardark7 = '#9399b2',

  gray = '#9399b2',

  magenta1 = '#ffb3b3',
  magenta2 = '#ff99a8',
  magenta3 = '#ff7a91',
  magenta4 = '#ff5c7a',
  magenta5 = '#ff4b66',
  magenta6 = '#f84555',
  magenta7 = '#e04f5f',
  magenta8 = '#d73442',

  red = '#e04f5f',
  red1 = '#ff4b66',
  red2 = '#ff5c7a',
  red3 = '#ff7a91',
  red4 = '#e04f5f',
  red5 = '#e04f5f',
  red6 = '#e04f5f',
  red7 = '#ff4b66',
  red8 = '#ff5c7a',
  red9 = '#ff5c7a',
  reda = '#ff7a91',
  redb = '#e04f5f',
  redc = '#ff99a8',
  redd = '#ff7a91',
  rede = '#ff7a91',
  redf = '#ff4b66',
  redg = '#ff5c7a',

  gray1 = '#1e1e2e',
  gray2 = '#313244',
  gray3 = '#313244',
  gray4 = '#45475a',
  gray5 = '#45475a',
  gray6 = '#585b70',
  gray7 = '#9399b2',
  graya = '#ff99a8',
  grayb = '#ffb3b3',
  graye = '#ffb3b3',
  warmgray = '#ff7a91',
  darkgray = '#1e1e2e',
  grayaf = '#ff7a91',

  purple = '#ffb3b3',
  purple0 = '#ff99a8',
  purple1 = '#ff7a91',
  purple2 = '#ff7a91',
  purple3 = '#ff5c7a',
  purple4 = '#ff5c7a',
  purple5 = '#ff99a8',
  purple6 = '#ff7a91',
  darkpurple = '#45475a',
  darkpurple2 = '#313244',

  pink = '#ff5c7a',
  pinkpop = '#ff4b66',
  cyan = '#ffb3b3',
  br_cyan = '#ff99a8',
  br_white = '#ffb3b3',
  background = '#1e1e2e',
  mantle = '#181825',  -- one step under dark: inactive windows, folds
  muted = '#c26f85',   -- the pink ramp dimmed: comments
  tint = '#47293c',    -- pink over dark at 18%: added lines
  tint2 = '#623145',   -- pink over dark at 30%: search matches, changed text

  crimson = '#e04f5f',
  violet = '#ff99a8',
  emerald = '#ff7a91',

  pink0 = '#ffb3b3',
  pink1 = '#ff99a8',
  pink2 = '#ff7a91',
  pink3 = '#ff7a91',
  pink4 = '#45475a',
  pink5 = '#ff5c7a',
  pink6 = '#ff4b66',
  pink7 = '#ff7a91',
  pink8 = '#ff4b66',
  pink9 = '#ff5c7a',
}

local link_ts_v8 = function()
  hl('TSParameterReference', { fg = ct.cyan, bold = true })
  hl('TSDefinitionUsage', { fg = ct.red6 })
  hl('TSDefinition', { link = 'Define' })
  hl('TSCurrentScope', { bold = bold })
  hl('@annotation', { fg = ct.pink })
  hl('@attribute', { fg = ct.purple2 })
  hl('@comment', { link = 'Comment' })
  hl('@punctuation.delimiter', { fg = ct.white, bold = bold })
  hl('@punctuation.bracket', { fg = ct.pink3, bold = bold })
  hl('@punctuation.special', { fg = ct.red6 })
  hl('@constant', { link = 'Constant' })
  hl('@constant.builtin', { fg = ct.red4, italic = italic })
  hl('@constant.macro', { fg = ct.red3 })
  hl('@string', { link = 'String' })
  hl('@string.regex', { fg = ct.purple2 })
  hl('@string.escape', { fg = ct.cyan })
  hl('@string.special', { fg = ct.pink2 })
  hl('@number', { link = 'Number' })
  hl('@boolean', { link = 'Boolean' })
  hl('@float', { link = 'Float' })
  hl('@field', { fg = ct.purple2 })
  hl('@type', { link = 'Type' })
  hl('@type.builtin', { fg = ct.magenta2, bold = bold })
  hl('@type.qualifier', { link = 'Type' })
  hl('@type.definition', { link = 'Typedef' })
  hl('@property', { link = '@field' })
  hl('@parameter', { fg = ct.red2 })
  hl('@constructor', { fg = ct.pink3, bold = bold })
  hl('@function', { fg = ct.pink8, bold = bold })
  hl('@function.builtin', { fg = ct.pinkpop, bold = bold })
  hl('@function.macro', { fg = ct.purple, bold = bold })

  hl('@keyword', { link = 'Keyword' })
  hl('@keyword.function', { fg = ct.pinkpop, bold = bold })

  hl('@keyword.operator', { fg = ct.pink1, bold = bold })
  hl('@keyword.return', { fg = ct.pink6, bold = bold })
  hl('@keyword.coroutine', { fg = ct.pink2, bold = bold })

  hl('@parameter.reference', { fg = ct.cyan, bold = true })
  hl('@method', { link = 'Function' })
  hl('@method.call', { fg = ct.pink8 })
  hl('@conditional', { fg = ct.violet, bold = bold })
  hl('@repeat', { link = 'Repeat' })
  hl('@exception', { fg = ct.red, italic = italic })
  hl('@label', { link = 'Label' })
  hl('@operator', { link = 'Operator' })
  hl('@structure', { link = 'Structure' })
  hl('@include', { link = 'Include' })
  hl('@tag', { link = 'Tag' })
  hl('@tag.delimiter', { link = 'Delimiter' })
  hl('@tag.attribute', { link = 'Structure' })
  hl('@variable', { link = 'Identifier' })
  hl('@variable.builtin', { fg = ct.magenta7 })
  hl('@definition.usage', { fg = ct.red6 })
  hl('@definition', { link = 'Define' })
  hl('@strong', { fg = ct.red7, bold = bold })
  hl('@emphasis', { fg = ct.red3, bold = bold, undercurl = true, italic = italic })
  hl('@underline', { fg = ct.red, undercurl = true })
  hl('@title', { link = 'SpecialKey' })
  hl('@literal', { fg = ct.text })
  hl('@identifier', { fg = ct.text, bold = bold })

  hl('@character', { fg = ct.magenta2 })
  hl('@character.special', { link = 'SpecialChar' })

  -- Text {{{
  hl('@text', { link = 'Normal' })
  hl('@text.strong', { bold = true })
  hl('@text.emphasis', { italic = italic, bold = bold })
  hl('@text.underline', { underline = true })
  hl('@text.strike', { strikethrough = true })
  hl('@text.title', { link = 'Title' })
  hl('@text.literal', { link = 'String' })
  hl('@text.uri', { link = 'Underlined' })
  hl('@text.math', { link = 'Special' })
  hl('@text.environment', { link = 'Macro' })
  hl('@text.environment.name', { link = 'Type' })
  hl('@text.reference', { link = 'Constant' })

  hl('@text.todo', { link = 'Todo' })
  hl('@text.note', { link = 'SpecialComment' })
  hl('@text.warning', { link = 'WarningMsg' })
  hl('@text.danger', { link = 'ErrorMsg' })

  -- the names these two have had since Neovim 0.10
  hl('@variable.parameter', { link = '@parameter' })
  hl('@variable.member', { link = '@field' })
end

local lsp_v9 = function()
  hl('@lsp.type.modifier', { link = 'Special' })
  hl('@lsp.typemod.variable.readonly', { link = '@constant' })

  hl("@lsp.type.boolean", { link = "@boolean" })
  hl("@lsp.type.builtinType", { link = "@type.builtin" })
  hl("@lsp.type.comment", { link = "@comment" })
  hl("@lsp.type.decorator", { link = "@attribute" })
  hl("@lsp.type.deriveHelper", { link = "@attribute" })
  hl("@lsp.type.enum", { link = "@type" })
  hl("@lsp.type.enumMember", { link = "@constant" })
  hl("@lsp.type.escapeSequence", { link = "@string.escape" })
  hl("@lsp.type.formatSpecifier", { link = "@punctuation.special" })
  hl("@lsp.type.generic", { link = "@variable" })
  hl('@lsp.type.interface', { link = 'Identifier' })
  hl("@lsp.type.keyword", { link = "@keyword" })
  hl("@lsp.type.lifetime", { link = "StorageClass" })
  hl("@lsp.type.namespace", { link = "@module" })
  hl("@lsp.type.number", { link = "@number" })
  hl("@lsp.type.operator", { link = "@operator" })
  hl("@lsp.type.parameter", { link = "@parameter" })
  hl("@lsp.type.property", { link = "@property" })
  hl("@lsp.type.selfKeyword", { link = "@variable.builtin" })
  hl("@lsp.type.selfTypeKeyword", { link = "@variable.builtin" })
  hl("@lsp.type.string", { link = "@string" })
  hl("@lsp.type.typeAlias", { link = "@type.definition" })
  hl("@lsp.type.unresolvedReference", { undercurl = true, sp = ct.red })
  hl("@lsp.type.variable", { link = '@variable' })
  hl("@lsp.typemod.class.defaultLibrary", { link = "@type.builtin" })
  hl("@lsp.typemod.enum.defaultLibrary", { link = "@type.builtin" })
  hl("@lsp.typemod.enumMember.defaultLibrary", { link = "@constant.builtin" })
  hl("@lsp.typemod.function.defaultLibrary", { link = "@function.builtin" })
  hl("@lsp.typemod.keyword.async", { link = "@keyword.coroutine" })
  hl("@lsp.typemod.keyword.injected", { link = "@keyword" })
  hl("@lsp.typemod.macro.defaultLibrary", { link = "@function.builtin" })
  hl("@lsp.typemod.method.defaultLibrary", { link = "@function.builtin" })
  hl("@lsp.typemod.operator.injected", { link = "@operator" })
  hl("@lsp.typemod.string.injected", { link = "@string" })
  hl("@lsp.typemod.struct.defaultLibrary", { link = "@type.builtin" })
  hl("@lsp.typemod.type.defaultLibrary", { link = 'Include' })
  hl("@lsp.typemod.variable.callable", { link = "@function" })
  hl("@lsp.typemod.variable.defaultLibrary", { link = "@variable.builtin" })
  hl("@lsp.typemod.variable.injected", { link = "@variable" })
  hl("@lsp.typemod.variable.static", { link = "@constant" })

  hl('@markup', { link = '@none' })
  hl('@markup.list', { fg = ct.pink }) -- For special punctutation that does not fall in the catagories before)
  hl('@markup.list.markdown', { fg = ct.magenta7, bold = true })
  hl('@markup.link.url', { link = 'Underlined' })
  hl('@markup.link.label', { link = 'SpecialChar' })
  hl('@markup.link.label.symbol', { link = 'Identifier' })
  hl('@markup.environment', { link = 'Macro' })
  hl('@markup.environment.name', { link = 'Type' })
  hl('@markup.raw', { link = 'String' })
  hl('@markup.math', { link = 'Special' })
  hl('@markup.strong', { bold = true })
  hl('@markup.strikethrough', { strikethrough = true })
  hl('@markup.underline', { underline = true })
  hl('@markup.heading', { link = 'Title' })
end

return {
  colorscheme = function()
    bold, italic = on('bold'), on('italic')
    -- bg: editor. bg2: inactive windows, folds, side panels. bgfl: floats, popup menu, cursor line.
    local bg, bg2, bgfl = ct.dark, ct.mantle, ct.neardark
    if on('transparent') then
      bg, bg2 = 'NONE', 'NONE'
    elseif on('darker') then
      bg, bg2, bgfl = ct.black, ct.black, ct.dark
    end
    hl('Normal', { fg = ct.bright, bg = bg })
    hl('NormalFloat', { fg = ct.text, bg = bgfl, blend = 20 })
    hl('NormalNC', { fg = ct.fg, bg = bg2 })
    hl('FloatBorder', { fg = ct.pink1, bg = bgfl })
    hl('LineNr', { fg = ct.pinkpop })
    hl('LineNrAbove', { fg = ct.redg })
    hl('LineNrBelow', { link = 'LineNrAbove' })
    hl('CursorLine', { fg = 'NONE', bg = bgfl, bold = bold })
    hl('CursorLineSign', { fg = 'NONE', bg = bgfl, bold = bold })
    hl('CursorLineNr', { fg = ct.purple0, bg = bgfl, bold = bold })
    hl('ColorColumn', { fg = 'NONE', bg = ct.gray2 })
    hl('ScrollView', { fg = ct.pink4, bg = ct.pink4 })
    hl('Cursor', { bg = ct.bright })
    hl('CursorIM', { fg = ct.bright, bg = ct.pink })
    hl('CursorColumn', { bg = bgfl })
    hl('Directory', { fg = ct.pink })
    hl('DiffAdd', { bg = ct.tint })
    hl('DiffChange', { bg = ct.neardark })
    hl('DiffDelete', { fg = ct.neardark5, bg = ct.mantle })
    hl('DiffText', { bg = ct.tint2, bold = bold })
    hl('ErrorMsg', { fg = ct.crimson, undercurl = true, sp = ct.red, bold = bold })
    hl('Error', { link = 'ErrorMsg' })
    hl('VertSplit', { fg = ct.gray7 })
    hl('WinSeparator', { link = 'VertSplit' })
    hl('Folded', { fg = ct.gray7, bg = bg2 })
    hl('FoldColumn', { fg = ct.pink9 })
    hl('SignColumn', { fg = 'NONE' })
    hl('IncSearch', { fg = ct.dark, bg = ct.pink, bold = bold, italic = italic })
    hl('Substitute', { link = 'Search' })
    hl('MatchParen', { fg = ct.crimson, sp = ct.red6, bold = bold, underdouble = true })
    hl('Search', { fg = ct.white, bg = ct.tint2, sp = ct.violet, bold = bold, underdotted = true, italic = italic })
    if vim.fn.has('nvim-0.9') == 1 then lsp_v9() end
    hl('CurSearch', { link = 'IncSearch' })
    hl('QuickFixLine', { link = 'Visual' })
    hl('WinBar', { fg = ct.fg, bold = bold })
    hl('WinBarNC', { fg = ct.gray })
    hl('OkMsg', { fg = ct.white })
    hl('ModeMsg', { fg = ct.purple4 })
    hl('MoreMsg', { fg = ct.graya })
    hl('NonText', { fg = ct.gray4 })
    hl('PMenu', { fg = ct.fg2, bg = bgfl })
    hl('PMenuKind', { fg = ct.purple6, bg = bgfl })
    hl('PMenuExtra', { fg = ct.pink3, bg = bgfl })
    hl('PMenuSel', { fg = ct.white, bg = ct.neardark4, bold = bold, italic = italic })
    hl('PmenuSbar', { fg = 'NONE', bg = ct.gray4 })
    hl('PmenuThumb', { fg = 'NONE', bg = ct.graya })
    hl('MsgArea', { fg = ct.pink0 })
    hl('Question', { fg = ct.pink3 })
    hl('SpecialKey', { fg = ct.red })
    hl('SpellBad', { fg = ct.red5, sp = ct.red5, undercurl = true })
    hl('SpellCap', { fg = ct.pink2 })
    hl('SpellLocal', { sp = ct.pink1, undercurl = true })
    hl('SpellRare', { fg = ct.purple4, sp = ct.purple, undercurl = true })
    hl('Rare', { link = 'SpellRare' })
    hl('StatusLine', { fg = ct.bright, bg = ct.neardark4 })
    hl('StatusLineNC', { fg = ct.gray7, bg = ct.neardark })
    hl('TabLine', { fg = ct.pink8 })
    hl('TabLineFill', { fg = ct.gray3 })
    hl('TabLineSel', { fg = ct.pink9, underline = true })
    hl('Title', { fg = ct.pink9, bold = bold })
    hl('Visual', { bg = ct.neardark4 })
    hl('VisualNOS', { fg = ct.gray })
    hl('WarningMsg', { fg = ct.red3, sp = ct.red7, undercurl = true })
    hl('WildMenu', { fg = ct.gray7 })
    hl('EndOfBuffer', { fg = ct.gray4 })
    hl('Comment', { fg = ct.muted, italic = italic })
    hl('Constant', { fg = ct.red1 })
    hl('String', { fg = ct.purple5 })
    hl('Character', { fg = ct.purple })
    hl('Boolean', { fg = ct.red8, italic = italic })
    hl('Number', { fg = ct.magenta7 })
    hl('Float', { fg = ct.red3 })
    hl('Identifier', { fg = ct.white })
    hl('Function', { fg = ct.pink9, bold = bold })
    hl('Statement', { fg = ct.red3, bold = bold })
    hl('Conditional', { fg = ct.purple4 })
    hl('Repeat', { fg = ct.redg, italic = italic })
    hl('Label', { fg = ct.purple0, italic = italic })
    hl('Operator', { fg = ct.cyan, bold = bold })
    hl('Keyword', { fg = ct.pink9, bold = bold, italic = italic })
    hl('Exception', { fg = ct.pink9 })
    hl('PreProc', { fg = ct.violet })
    hl('Include', { fg = ct.pink7 })
    hl('Define', { fg = ct.red, italic = italic })
    hl('Macro', { fg = ct.red7 })
    hl('PreCondit', { fg = ct.redc })
    hl('Type', { fg = ct.magenta4, bold = bold })
    hl('StorageClass', { fg = ct.magenta7 })
    hl('Structure', { fg = ct.cyan, bold = bold })
    hl('Typedef', { fg = ct.pink8 })
    hl('Special', { fg = ct.pink5 })
    hl('SpecialChar', { fg = ct.red3 })
    hl('Tag', { fg = ct.purple })
    link_ts_v8()
    hl('SignifySignAdd', { link = 'GitGutterAdd' })
    hl('SignifySignDelete', { link = 'GitGutterDelete' })
    hl('SignifySignDeleteFirstLine', { link = 'SignifySignDelete' })
    hl('SignifySignChange', { link = 'GitGutterChange' })
    hl('SignifySignChangeDelete', { link = 'GitGutterChangeDelete' })
    hl('gitcommitBranch', { link = 'SpellCap' })
    hl('gitcommitDiscardedType', { fg = ct.red2 })
    hl('gitcommitSelectedType', { link = 'cssTagName' })
    hl('gitcommitHeader', { link = 'cssProp' })
    hl('gitcommitUntrackedFile', { link = 'jsonNumber' })
    hl('gitcommitDiscardedFile', { fg = ct.red1 })
    hl('gitcommitSelectedFile', { link = 'cssClassName' })
    hl('Added', { fg = ct.white })
    hl('Changed', { fg = ct.red3 })
    hl('Removed', { fg = ct.red })
    hl('GitSignsAdd', { link = 'GitGutterAdd' })
    hl('GitSignsDelete', { link = 'GitGutterDelete' })
    hl('GitSignsChange', { link = 'GitGutterChange' })
    hl('GitSignsStagedAdd', { fg = ct.pink4 })
    hl('GitSignsStagedDelete', { fg = ct.pink4 })
    hl('GitSignsStagedChange', { fg = ct.pink4 })
    hl('GitSignsAddInline', { sp = ct.purple, bold = bold, underdotted = true })
    hl('GitSignsDeleteInline', { sp = ct.red6, bold = bold, strikethrough = true })
    hl('GitSignsChangeInline', { sp = ct.purple5, bold = bold, underdotted = true })
    hl('GitGutterAdd', { link = 'Added' })
    hl('GitGutterChange', { link = 'Changed' })
    hl('GitGutterDelete', { link = 'Removed' })
    hl('GitGutterChangeDelete', { fg = ct.purple3 })
    hl('jsGlobalNodeObjects', { fg = ct.purple6, bold = bold })
    hl('ALEErrorSign', { fg = ct.red })
    hl('ALEWarningSign', { fg = ct.magenta8 })
    hl('ALEInfoSign', { fg = ct.purple })
    hl('plug2', { link = 'cssClassName' })
    hl('plugH2', { fg = ct.pink2, bold = bold })
    hl('plugNotLoaded', { fg = ct.red3 })
    hl('TelescopeNormal', { fg = ct.fg1 })
    hl('TelescopePromptBorder', { fg = ct.pink1 })
    hl('TelescopeResultsBorder', { fg = ct.purple6 })
    hl('TelescopePreviewBorder', { fg = ct.purple2 })
    hl('TelescopeSelectionCaret', { fg = ct.pink8 })
    hl('TelescopeSelection', { fg = ct.cyan, bg = ct.gray3 })
    hl('TelescopeMatching', { fg = ct.violet })
    hl('sqlStatement', { fg = ct.br_cyan })
    hl('sqlKeyword', { fg = ct.magenta1, bold = bold })
    hl('sqlSpecial', { fg = ct.crimson })
    hl('sqlType', { link = 'Question' })
    hl('sqlFunction', { fg = ct.red2 })
    hl('mysqlKeyword', { fg = ct.red7 })
    hl('mysqlOperator', { fg = ct.purple6 })
    hl('mysqlFunction', { fg = ct.emerald })
    hl('mysqlStatement', { fg = ct.cyan })
    hl('mysqlType', { fg = ct.pinkpop })
    hl('Quote', { link = 'Label' })
    hl('yamlFlowString', { fg = ct.red1 })
    hl('yamlFlowStringDelimiter', { link = 'cssAttr' })
    hl('yamlKeyValueDelimiter', { fg = ct.red1 })
    hl('markdownH1', { link = 'cssProp' })
    hl('markdownHeadingRule', { fg = ct.red1, bold = bold })
    hl('markdownHeadingDelimiter', { fg = ct.red1, bold = bold })
    hl('markdownListMarker', { link = 'jsonNumber' })
    hl('markdownBlockquote', { link = 'jsonNumber' })
    hl('markdownRule', { link = 'cssClassName' })
    hl('markdownLinkText', { link = 'cssClassName' })
    hl('markdownLinkTextDelimiter', { link = 'cssProp' })
    hl('markdownLinkDelimiter', { link = 'cssProp' })
    hl('markdownIdDeclaration', { link = 'cssTagName' })
    hl('markdownAutomaticLink', { link = 'SpellCap' })
    hl('markdownUrl', { link = 'SpellCap' })
    hl('markdownUrlTitle', { fg = ct.red1 })
    hl('markdownUrlDelimiter', { link = 'jsonNumber' })
    hl('markdownUrlTitleDelimiter', { fg = ct.red3 })
    hl('markdownCodeDelimiter', { link = 'SpellCap' })
    hl('markdownCode', { fg = ct.red1 })
    hl('markdownEscape', { link = 'SpellCap' })
    hl('markdownError', { link = 'cssImportant' })
    hl('ClapPreview', { bg = bg2 })
    hl('ClapMatches', { fg = ct.red7, bg = ct.neardark5, sp = ct.red1, bold = bold, undercurl = true, reverse = true })
    hl('ClapDisplay', { fg = ct.graya, sp = ct.red1, bold = bold, undercurl = true })

    hl('Hlargs', { link = '@parameter' })
    hl('HopNextKey', { fg = ct.violet, bold = bold })
    hl('HopNextKey1', { fg = ct.red, bold = bold, underline = true })
    hl('HopNextKey2', { fg = ct.pink, bold = bold, underline = true })
    hl('HopUnmatched', { fg = ct.gray7 })

    hl('LeapMatch', { link = 'HopNextKey' })
    hl('LeapLabelPrimary', { link = 'HopNextKey1' })
    hl('LeapLabelSecondary', { link = 'HopNextKey2' })
    hl('LeapBackDrop', { link = 'HopUnmatched' })

    hl('FlashBackdrop', { link = 'HopUnmatched' })
    hl('FlashMatch', { fg = ct.white, bg = ct.neardark6, bold = bold })
    hl('FlashCurrent', { link = 'IncSearch' })
    hl('FlashLabel', { link = 'HopNextKey' })

    hl('IblIndent', { fg = ct.pink, bold = bold })
    hl('IblScope', { fg = ct.purple, bold = bold })
    hl('IndentBlanklineIndent1', { fg = ct.purple })
    hl('IndentBlanklineIndent2', { fg = ct.pink })
    hl('IndentBlanklineIndent3', { fg = ct.purple })
    hl('IndentBlanklineIndent4', { fg = ct.red })
    hl('IndentBlanklineIndent5', { fg = ct.magenta8 })
    hl('IndentBlanklineIndent6', { fg = ct.red })
    hl('jsonEscape', { fg = ct.pink2 })
    hl('jsonNumber', { fg = ct.red2 })
    hl('jsonBraces', { link = 'cssAttr' })
    hl('jsonNull', { link = 'jsonNumber' })
    hl('jsonBoolean', { link = 'jsonNumber' })
    hl('jsonKeywordMatch', { link = 'cssImportant' })
    hl('jsonQuote', { link = 'cssAttr' })
    hl('jsonNoise', { link = 'cssImportant' })
    hl('DiagnosticError', { fg = ct.magenta6, bold = bold })
    hl('DiagnosticWarn', { fg = ct.red3 })
    hl('DiagnosticInfo', { fg = ct.pink1 })
    hl('DiagnosticHint', { fg = ct.gray })
    hl('DiagnosticOk', { fg = ct.white })
    hl('DiagnosticUnderlineError', { undercurl = true, sp = ct.magenta6 })
    hl('DiagnosticUnderlineWarn', { underline = true, sp = ct.red3 })
    hl('DiagnosticUnderlineInfo', { underdashed = true, sp = ct.pink1 })
    hl('DiagnosticUnderlineHint', { underdotted = true, sp = ct.gray })
    hl('DiagnosticUnderlineOk', { underline = true, sp = ct.white })
    hl('DiagnosticDeprecated', { strikethrough = true, sp = ct.gray })
    hl('LspCodeLens', { link = 'LspInlayHint' })
    hl('LspInlayHint', { fg = ct.gray7 })
    hl('LspReferenceText', { bg = ct.neardark4, sp = ct.magenta8, bold = bold, underline = true })
    hl('LspReferenceRead', { fg = ct.purple0, sp = ct.magenta8, bold = bold, underline = true })
    hl('LspReferenceWrite', { fg = ct.purple0, sp = ct.magenta8, bold = bold, underline = true })
    hl('LspFloatWinNormal', { fg = ct.text, bg = ct.neardarkb })
    hl('LspSignatureActiveParameter', { fg = 'NONE', bg = ct.darkpurple2, sp = ct.red2, bold = bold, underline = true, italic = italic })
    hl('cssVendor', { link = 'cssTagName' })
    hl('cssTagName', { fg = ct.purple2 })
    hl('cssAttrComma', { link = 'cssAttr' })
    hl('cssBackgroundProp', { link = 'cssProp' })
    hl('cssBorderProp', { link = 'cssProp' })
    hl('cssBoxProp', { link = 'SpellCap' })
    hl('cssDimensionProp', { link = 'SpellCap' })
    hl('cssFontProp', { link = 'cssProp' })
    hl('cssPositioningProp', { link = 'SpellCap' })
    hl('cssTextProp', { link = 'cssProp' })
    hl('cssValueLength', { link = 'cssAttr' })
    hl('cssValueInteger', { link = 'cssAttr' })
    hl('cssValueNumber', { link = 'cssAttr' })
    hl('cssIdentifier', { link = 'cssTagName' })
    hl('cssIncludeKeyword', { link = 'Keyword' })
    hl('cssImportant', { fg = ct.red1 })
    hl('cssClassName', { fg = ct.purple1 })
    hl('cssClassNameDot', { link = 'cssAttr' })
    hl('cssProp', { fg = ct.pink1 })
    hl('cssAttr', { fg = ct.text })
    hl('cssUnitDecorators', { link = 'cssAttr' })
    hl('cssNoise', { link = 'cssImportant' })
    hl('goBuiltins', { fg = ct.magenta7, bold = bold, italic = italic })
    hl('stylusImport', { link = 'jsonNumber' })
    hl('CocErrorSign', { fg = ct.red1 })
    hl('CocWarningSign', { fg = ct.red1 })
    hl('CocHintSign', { fg = ct.pink2 })
    hl('CocInfoSign', { link = 'DiagnosticInfo' })
    hl('CocLine', { sp = ct.magenta8, undercurl = true })
    hl('CocUnderline', { sp = ct.magenta8, undercurl = true })
    hl('CocErrorline', { sp = ct.crimson, undercurl = true })
    hl('FugitiveblameHash', { link = 'cssProp' })
    hl('FugitiveblameUncommitted', { link = 'cssImportant' })
    hl('FugitiveblameTime', { link = 'cssClassName' })
    hl('FugitiveblameNotCommittedYet', { link = 'jsonNumber' })
    hl('htmlTag', { link = 'Tag' })
    hl('htmlEndTag', { link = 'htmlTag' })
    hl('Delimiter', { fg = ct.cyan })
    hl('SpecialComment', { fg = ct.gray })
    hl('Debug', { fg = ct.pink7 })
    hl('debugPC', { link = 'Debug' })
    hl('Underlined', { fg = ct.magenta4, underline = true })
    hl('Ignore', { fg = ct.gray4 })
    hl('Todo', { fg = ct.dark, bg = ct.pink2, bold = bold })
    hl('Conceal', { link = 'Keyword' })
    hl('pugJavascriptOutputChar', { link = 'jsonNumber' })
    hl('fzf1', { fg = ct.red, bg = bg2 })
    hl('fzf2', { fg = ct.magenta8, bg = bg2 })
    hl('fzf3', { fg = ct.crimson, bg = bg2 })
    hl('diffRemoved', { fg = ct.red, bold = bold })
    hl('diffChanged', { fg = ct.red3, bold = bold })
    hl('diffAdded', { fg = ct.white, bold = bold })
    hl('diffLine', { fg = ct.red3, bold = bold })
    hl('diffSubname', { fg = ct.purple2, bold = bold })
    hl('diffComment', { fg = ct.pink })
    hl('BufferLineIndicatorSelected', { fg = ct.neardark3, bg = ct.pink4 })
    hl('BufferLineBuffer', { link = 'Comment' })
    hl('BufferLineBufferVisible', { link = 'Comment' })
    hl('BufferLineFill', { fg = ct.neardark3, bg = bg2 })
    hl('BuffetCurrentBuffer', { fg = ct.neardark5, bg = ct.pink4 })
    hl('BuffetActiveBuffer', { fg = ct.neardark3, bg = ct.pink4 })
    hl('BuffetBuffer', { bg = ct.textdark })
    hl('BuffetModCurrentBuffer', { fg = ct.neardark5, bg = ct.pink4 })
    hl('BuffetModActiveBuffer', { fg = ct.neardark4, bg = ct.pink4 })
    hl('BuffetModBuffer', { fg = ct.neardark4, bg = ct.pink4 })
    hl('BuffetTrunc', { bg = ct.pink })
    hl('BuffetTab', { bg = ct.purple })
    hl('CmpItemAbbrDeprecated', { fg = ct.fg2 })
    hl('CmpItemAbbrMatch', { link = 'CocHintSign' })
    hl('CmpItemAbbrMatchFuzzy', { fg = ct.pink6 })
    hl('CmpItemKindVariable', { fg = ct.cyan })
    hl('CmpItemKindInterface', { fg = ct.purple2 })
    hl('CmpItemKindText', { fg = ct.text })
    hl('CmpItemKindFunction', { fg = ct.pinkpop })
    hl('CmpItemKindMethod', { fg = ct.pink9 })
    hl('CmpItemKindKeyword', { fg = ct.pinkpop })
    hl('helpHyperTextEntry', { link = 'cssClassName' })
    hl('helpHeadline', { link = 'SpellCap' })
    hl('helpSectionDelim', { fg = ct.neardark5 })
    hl('helpNote', { link = 'cssImportant' })
    hl('xmlNamespace', { link = 'jsonNumber' })
    hl('xmlAttribPunct', { link = 'cssImportant' })
    hl('xmlProcessingDelim', { link = 'cssImportant' })

    hl('NotifyBackground', { bg = ct.dark })
  end,
}

--stylua: ignore end
