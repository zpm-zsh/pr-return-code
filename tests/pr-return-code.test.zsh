#!/usr/bin/env zsh
source "${PROMPT_BUILDER:?set PROMPT_BUILDER to a zpm-zsh/prompt-builder checkout}/ci/harness.zsh"

load_plugin colors
load_plugin pr-return-code

run_hooks 0
assert_eq '' "$pr_return_code" 'hidden on success'

run_hooks 127
assert_eq ' ✘ 127' "$(plain "$pr_return_code")" 'plain number'

run_hooks 130
assert_eq ' ✘ INT' "$(plain "$pr_return_code")" '130 is INT'
run_hooks 137
assert_eq ' ✘ KILL' "$(plain "$pr_return_code")" '137 is KILL'
run_hooks 143
assert_eq ' ✘ TERM' "$(plain "$pr_return_code")" '143 is TERM'

PR_RETURN_CODE_SIGNALS=0
run_hooks 130
assert_eq ' ✘ 130' "$(plain "$pr_return_code")" 'SIGNALS=0 set after load shows numbers'
PR_RETURN_CODE_SIGNALS=1

run_hooks 200
assert_eq ' ✘ 200' "$(plain "$pr_return_code")" 'unknown signal falls back to number'

PR_RETURN_CODE_SYMBOL='E'
run_hooks 1
assert_eq ' E 1' "$(plain "$pr_return_code")" 'symbol set after load'

PR_RETURN_CODE_SYMBOL='%'
run_hooks 1
assert_match '%' "$(plain "$pr_return_code")" 'a literal % is shown'
assert_eq 0 "$(plain "$pr_return_code" | grep -c '%{')" 'a literal % does not open a prompt escape'

harness_finish
