# niri-float-ctl

Small C11 helper for managing ordinary floating windows and global `niriusd`
scratchpad windows in [Niri](https://github.com/YaLTeR/niri).

## Commands

- `niri-float-ctl float` — float the focused window on the current workspace with
  a default `60% x 70%` size and non-overlapping cascade placement on first float
  (skips browser PiP windows).
- `niri-float-ctl float-hide` — hide or restore ordinary floating windows belonging
  to the current workspace via `niriusd` without affecting PiP or global scratchpad
  windows.
- `niri-float-ctl scratchpad-toggle` — add the focused window to the global
  `niriusd` scratchpad (stashing it) or release an existing scratchpad window back
  to ordinary floating on the current workspace.
- `niri-float-ctl scratchpad-hide` — show or hide global scratchpad windows on any
  workspace, staggering summoned windows away from existing floating windows.

Pass `--state <path>` to override the local state file location.

## Building and testing

```sh
nix build
nix flake check
```
