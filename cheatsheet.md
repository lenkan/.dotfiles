# Cheat sheet (q to close)

Open: prefix h in tmux, or `cheat`.

## Bash

/text  n N        search history, next / previous match
_                 insert last argument of the previous command
#                 comment out and save to history, without running
*                 expand the glob under the cursor (rm *.log, Esc *)
p P               paste what you deleted (not the clipboard)

## Editing commands

Ctrl+X Ctrl+E     edit the command line in nvim, :cq to cancel

## Text inputs (bash, fzf, nvim picker, macOS fields)

Ctrl+A  Ctrl+E    start / end of line
Ctrl+B  Ctrl+F    back / forward one character
Alt+Left/Right    back / forward one word (not bash in Ghostty on macOS)
Ctrl+W            delete word before cursor (not macOS)
Ctrl+U            delete to start of line (not macOS)
Ctrl+K            delete to end of line (not fzf: moves up)
Ctrl+Y            paste what Ctrl+W/U/K deleted (macOS: only Ctrl+K)

## History

hr                load other panes' history (for Ctrl+R)
fc                edit the last command in nvim and rerun it
fc curl           ... the last command starting with curl
fc -l             recent commands, numbered
!!  !$            previous command, its last argument
 cmd              leading space: not saved to history

## Git

git add -p          add hunk by hunk (y / n)
gd                  every changed file as a diff in nvim (git difftool -d)

## Search and replace

fastmod 'old' 'new'                               y / n / A (all the rest), then Enter
fastmod 'old' 'new' --glob '!package-lock.json'   skip files (more: '*.ts' '!*.test.ts')
fastmod 'old' 'new' -e ts,tsx                     only these extensions (not with --glob)
fastmod --accept-all 'old' 'new'                  no questions

rg -l0 'old' | xargs -0 sd -p 'old' 'new'         preview
rg -l0 'old' | xargs -0 sd 'old' 'new'            apply, rg -g / paths pick the files

Same regex as rg in both:
'console\.log\((.*)\)' 'logger.debug(${1})'   groups
'\bold\b'                                      whole word
-F                                             no regex, match the text as is

## Neovim search and replace

:%s/a/b/gc                 y / n, a (all the rest), l (this one, then stop), q
:%s/a//gn                  count matches, replace nothing
Flags                      g every match on line, c ask, i / I ignore / match case, e no error if none
:cdo s/a/b/ge | update     quickfix: only the matched lines
:cfdo %s/a/b/ge | update   quickfix: whole files, once per file

## Neovim :g (pick lines by pattern, run a command on each)

:g/pat/                    list the matching lines, change nothing
:g/pat/d   :v/pat/d        delete matching / non-matching lines
:g/pat/m$                  move them to the end, keeping their order
:g/pat/norm Iexport        type normal-mode keys on each (here: export and a space)
:g/TODO/s/a/b/g            replace a with b, only on lines with TODO
:g/^function \l/           \l lowercase, \u uppercase, \d digit, \w word char, \s space
                           [a-z] matches capitals too with ignorecase: use \l or \C[a-z]

## Neovim picker (Space ff files, Space fg grep)

F1                list this picker's keys
Ctrl+O            hide / show the preview
Alt+J  Alt+K      scroll preview down / up half a page
Shift+Down/Up     scroll preview forward / back a page
Ctrl+N Ctrl+P     next / previous result
Ctrl+V Ctrl+S     open in vertical / horizontal split (Ctrl+T tab)
Tab  Alt+A        mark one / all, Enter sends them to quickfix (]q [q, replace: see above)
Alt+H  Alt+I      files only: show hidden / gitignored
text -- *.ts      grep only: limit to a glob (!*.test.ts excludes)
Ctrl+G            grep only: switch to fuzzy filtering the results

Query syntax is the same as fzf in bash, below.

## fzf in bash

Ctrl+R            search history
Ctrl+T            insert a file path
Alt+C             cd into a subdirectory
vim **<Tab>       fuzzy-complete files (cd dirs, kill processes, ssh hosts)
cmd | fzf --preview 'git show --color {1}'   preview any list (here: git log --oneline)

lsp lua           both words, any order
'text             exact, not fuzzy
^text  text$      at the start / at the end (.lua$)
!text             exclude
a | b             either

## Keyboard (Swedish, no dead keys)

~  ^  `           AltGr+¨, Shift+¨, Shift+´ (no Space after)
é ü è ñ           Linux: Right Ctrl, then ´ e / ¨ u / ` e / ~ n
                  macOS: hold the letter and pick
