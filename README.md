# pr-return-code

Prompt segment that shows the exit status of the last command, only when it is non-zero. Statuses above 128 are shown as the signal name (130 is `INT`, 137 is `KILL`, 143 is `TERM`). Alternative to `zpm-zsh/pr-return`.

Output variable: `pr_return_code` (empty or one leading space), for example ` ✘ 127`.

```sh
PROMPT='$pr_return_code ...REST OF PROMPT'
```

## Settings

Read on every prompt.

| Variable | Default | Description |
|---|---|---|
| `PR_RETURN_CODE_SYMBOL` | `✘` | Symbol before the status |
| `PR_RETURN_CODE_SIGNALS` | `1` | 1 shows signal names, 0 shows numbers |

Glyphs: `✘` U+2718 (plain Unicode, no Nerd Font needed).

## Installation

Add `zpm load zpm-zsh/pr-return-code` to your `.zshrc`. Requires zpm-zsh/colors.
