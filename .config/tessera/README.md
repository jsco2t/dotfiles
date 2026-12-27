# Tessera keyboard reference

This configuration targets Tessera 0.1.0. **Leader** means press **Ctrl+Space**,
release it, then press the listed key. Uppercase letters mean Shift plus the
letter. Commands return to terminal input unless they enter a persistent mode.

**Ctrl+Shift+Space** toggles the help tooltip directly in every mode.
**Ctrl+Enter** passes through to the application for coding-agent newlines.
**Ctrl+]** also passes through, including Vim's jump-to-tag command.

The sidebar supplies contextual help. Entering leader mode opens the command
list, and returning to normal mode closes it. To try the bundled top tab bar,
start a session with `--new-session-with-layout tab-bar` or
`--new-session-with-layout tab-bar-simple`. All three layouts use the same
keybindings.

## Leader commands

| Key after Leader | Action |
| --- | --- |
| `h`, `j`, `k`, `l` or arrow keys | Focus pane left, down, up, right |
| `w` | Cycle pane focus |
| `;` | Return to the previously focused pane |
| `s` / `v` | Split below / to the right |
| `S` | Add a stacked pane |
| `x` / `X` | Close focused pane / current tab |
| `z` / `Z` | Toggle pane fullscreen / fullscreen without UI |
| `b` | Move focused pane into a new tab |
| `.` | Rename focused pane |
| `f` / `a` / `F` | Toggle floating panes / create one / convert tiled ↔ floating |
| `r` / `m` | Enter persistent resize / move mode |
| `c` | Create a tab |
| `n` / `p` | Next / previous tab |
| `Tab` | Alternate between current and previous tab |
| `1`–`9` | Select tab by number |
| `H` / `L` | Move current tab left / right |
| `,` | Rename current tab |
| `Space` / `Shift+Space` | Next / previous pane arrangement |
| `[` | Enter scroll mode |
| `/` | Enter search text |
| `e` | Open scrollback in `$EDITOR` (currently `hx` in the shell configs) |
| `o` | Open or focus the session navigator |
| `i` | Toggle the session manager |
| `Alt+b` | Toggle the interface bar |
| `Alt+c` | Open the configuration editor |
| `R` | Rename current session |
| `d` | Detach, leaving applications running |
| `q` | Open the quit confirmation |
| `Esc`, `Enter`, `Ctrl+c` | Cancel leader mode |
| `Ctrl+Space` | Send a literal Ctrl+Space to the application |

Press **Tab** in the session manager to switch between Sessions and Status.

## Persistent modes

In **resize mode**, use `h/j/k/l` or arrows to resize directionally, `+` or `=`
to increase size, and `-` to decrease it. In **move mode**, use `h/j/k/l` or
arrows to move the pane. `Esc`, `Enter`, `Ctrl+c`, or `Ctrl+Space` returns to
terminal input from either mode.

For **pane, tab, and session renaming**, type a replacement name and press
`Enter` to accept. `Esc` or `Ctrl+c` restores the previous name and returns to
terminal input. Session names must be valid and unique.

### Scrollback and search

| Key | Action in scroll and search modes |
| --- | --- |
| `j` / `k` or down/up arrows | Scroll one line |
| `Ctrl+d` / `Ctrl+u` | Scroll half a page down / up |
| `Ctrl+f` / `Ctrl+b` or PageDown/PageUp | Scroll a page down / up |
| `g` / `G` | Jump to top / bottom |
| `[` / `]` | Jump to previous / next shell prompt (requires shell integration) |
| `/` | Enter a new search |
| `q`, `Ctrl+c`, `Ctrl+Space` | Return to live output and terminal input |

In **scroll mode**, `y` copies the last command's output and returns to live
output and terminal input; it requires shell integration. `e` opens scrollback
in the editor. `Esc` or `Enter` returns to live output and terminal input.

In **search input**, type the query and press `Enter` to search. `Esc` or
`Ctrl+Space` returns to scroll mode; `Ctrl+c` returns to live output and terminal
input.

In **search mode**, `n` / `N` finds the next / previous match. `c` toggles case
sensitivity, `w` toggles wrapping, and `o` toggles whole-word matching. `Esc`
returns to scroll mode without moving the viewport.

## Pane arrangements

`sidebar.swap.kdl` provides **columns**, **rows**, and **main-and-stack**.
Every arrangement retains the sidebar and its contextual help. Main-and-stack
requires at least three terminal panes: a main pane on the left and a stack on
the right. Cycle arrangements with Leader then `Space` or `Shift+Space`.

## Terminal and SSH setup

Tessera enables the Kitty keyboard protocol so modified keys such as
`Ctrl+Shift+Space` and `Shift+Space` can be distinguished. The repository's Kitty
config also explicitly sends `Ctrl+Shift+Space` as `CSI 32;6u`, including over SSH
when protocol negotiation has not occurred. Reload Kitty's configuration after
updating it. Other terminals must support equivalent modified-key reporting;
legacy terminals can send these keys as plain Space.

Prompt navigation and copying the last command's output require the shell
**inside the pane** to emit OSC 133 (or compatible OSC 633) command markers.
The tracked Bash/Zsh configuration does not install those hooks. Kitty's shell
integration emits compatible markers; for remote hosts, use `kitten ssh host`
or install its shell integration scripts on that host following the
[Kitty shell integration instructions](https://sw.kovidgoyal.net/kitty/shell-integration/).
Launching Tessera from an integrated shell alone does not ensure newly created
pane shells have integration. See also
[Zellij's shell integration guide](https://zellij.dev/documentation/shell-integration.html).

To check this in a pane, run a command with distinctive output, then use Leader
`[`, `[` / `]` to navigate prompts, and `y` to copy its output. Without shell
markers, line/page scrolling, text search, and opening scrollback in the editor
still work.

## Applying and checking changes

Tessera reloads keybinding changes from its loaded config. Start a new session
to pick up plugin alias settings and the swap layouts, and reload Kitty's
configuration for the explicit Ctrl+Shift+Space mapping. Existing tabs in existing
sessions may retain their previous layout definitions.

Tessera reads `~/.config/tessera/config.kdl` by default. The `zj` shortcut
attaches to or creates a Tessera session named `dev` unless you supply a name.

Run the validation command from the repository root.

```sh
tessera --config-dir "$PWD/.config/tessera" setup --check
```

The same directory option starts a fresh session from this checkout.

```sh
tessera --config-dir "$PWD/.config/tessera" --session keyboard-check
```
