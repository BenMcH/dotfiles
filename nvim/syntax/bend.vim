if exists('b:current_syntax')
  finish
endif

syntax keyword bendKeyword def type is for do
syntax keyword bendImport import as
syntax keyword bendConditional match case if elif else
syntax keyword bendBoolean true false
syntax match bendType /\<[A-Z]\w*/
syntax match bendFunction /\<[a-z_]\w*\ze\s*(/
syntax keyword bendKeyword law nextgroup=bendLaw skipwhite
syntax match bendLaw /\w\+/ contained
syntax match bendAnnotation /@\w\+/
syntax match bendOperator /->\|<-\|=>\|==\|!=\|[+*%&|^~<>\/=!-]/
syntax match bendNumber /\v<(0x\x+|0b[01]+|\d+(\.\d+)?)(n|[uif]\d+)?>/
syntax region bendString start=+"+ skip=+\\.+ end=+"+ oneline
syntax region bendCharacter start=+'+ skip=+\\.+ end=+'+ oneline
syntax keyword bendTodo TODO FIXME XXX contained
syntax match bendComment /#.*/ contains=bendTodo,@Spell

highlight default link bendKeyword Keyword
highlight default link bendImport Include
highlight default link bendConditional Conditional
highlight default link bendBoolean Boolean
highlight default link bendType Type
highlight default link bendFunction Function
highlight default link bendLaw Function
highlight default link bendAnnotation PreProc
highlight default link bendOperator Operator
highlight default link bendNumber Number
highlight default link bendString String
highlight default link bendCharacter Character
highlight default link bendTodo Todo
highlight default link bendComment Comment

let b:current_syntax = 'bend'
