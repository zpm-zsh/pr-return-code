#!/usr/bin/env zsh

0="${${ZERO:-${0:#$ZSH_ARGZERO}}:-${(%):-%N}}"
0="${${(M)0:#/*}:-$PWD/$0}"

: ${PR_RETURN_CODE_SYMBOL:='✘'}
: ${PR_RETURN_CODE_SIGNALS:=1}

if (( $+functions[zpm] )); then
  zpm load zpm-zsh/colors
fi

typeset -g pr_return_code=''

function _pr_return_code() {
  local retval=$?

  if (( retval == 0 )); then
    pr_return_code=''
    return
  fi

  local shown=$retval
  if (( PR_RETURN_CODE_SIGNALS && retval > 128 )); then
    local name=${signals[retval-127]}
    [[ -n $name ]] && shown=$name
  fi

  pr_return_code=" %{${c[red]}${c[bold]}%}${PR_RETURN_CODE_SYMBOL//\%/%%} ${shown}%{${c[reset]}%}"
}

autoload -Uz add-zsh-hook
add-zsh-hook precmd _pr_return_code
