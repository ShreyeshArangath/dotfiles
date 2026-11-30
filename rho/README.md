# Rho shortcuts

Personal default bindings saved in [config.json](config.json).
**Super is Control + Option** in this configuration. The `fn` modifier in each
binding refers to the selected super key, rather than the physical Fn key.

| Shortcut | Action | App identifier |
| --- | --- | --- |
| Shift + Space | Backspace | Key remap |
| Super + B | Chrome | `com.google.Chrome` |
| Super + C | Codex | `com.openai.codex` |
| Super + D | Claude Desktop (Dario) | `com.anthropic.claudefordesktop` |
| Super + E | Cursor | `com.todesktop.230313mzl4w4u92` |
| Super + G | Ghostty | `com.mitchellh.ghostty` |
| Super + L | Linear | `com.linear` |
| Super + N | Notion | `notion.id` |
| Super + O | Obsidian | `md.obsidian` |
| Super + S | Slack | `com.tinyspeck.slackmacgap` |
| Super + Z | Zoom | `us.zoom.xos` |

The live config is `~/Library/Application Support/PrivateKeymapper/config.json`.
Run `rho shortcuts` to list the effective bindings and `rho status` to check
whether remapping is active.

To add the Claude Desktop shortcut while preserving other settings:

```sh
rho bind d com.anthropic.claudefordesktop
```

Binding changes reload Rho when it is running. If the selected super key changes,
all Super shortcuts use the new key.

The tracked JSON is a snapshot; the dotfiles installer does not apply it.
Rho replaces its config file on save, so a file symlink would be replaced too.
After changing shortcuts, refresh the snapshot from the live config and update
this table before committing.
