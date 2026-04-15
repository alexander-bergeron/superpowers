# Installing Superpowers for OpenCode

## Prerequisites

- [OpenCode.ai](https://opencode.ai) installed

## Installation

Add superpowers to the `plugin` array in your `opencode.json` (global or project-level):

```json
{
  "plugin": ["superpowers@git+https://github.com/obra/superpowers.git"]
}
```

Restart OpenCode. That's it — the plugin auto-installs and registers superpowers skills and agents.

Verify by asking: "Tell me about your superpowers"

## Use this local fork directly (development)

To run OpenCode against your local clone of this repository instead of remote plugin fetch:

```bash
export OPENCODE_CONFIG_DIR=/path/to/your/local/superpowers/.opencode
```

Run OpenCode from that local clone, and remove any remote `superpowers@git+...` plugin entry from your global or project OpenCode config to avoid loading two versions.

Verification:

```bash
opencode run --print-logs "list available skills" 2>&1 | grep -i superpowers
```

Expected: logs show a local file plugin path like `.opencode/plugins/superpowers.js`. If you still see `superpowers@git+...`, OpenCode is loading the remote plugin too.

Local mode exposes both custom skills and custom agents from this fork.

## Migrating from the old symlink-based install

If you previously installed superpowers using `git clone` and symlinks, remove the old setup:

```bash
# Remove old symlinks
rm -f ~/.config/opencode/plugins/superpowers.js
rm -rf ~/.config/opencode/skills/superpowers

# Optionally remove the cloned repo
rm -rf ~/.config/opencode/superpowers

# Remove skills.paths from opencode.json if you added one for superpowers
```

Then follow the installation steps above.

## Usage

Use OpenCode's native `skill` tool:

```
use skill tool to list skills
use skill tool to load brainstorming
```

## Updating

Superpowers updates when OpenCode refreshes the configured plugin source.

To pin a specific version:

```json
{
  "plugin": ["superpowers@git+https://github.com/obra/superpowers.git#v5.0.3"]
}
```

## Troubleshooting

### Plugin not loading

1. Check logs: `opencode run --print-logs "hello" 2>&1 | grep -i superpowers`
2. Verify the plugin line in your `opencode.json`
3. Make sure you're running a recent version of OpenCode

### Skills not found

1. Use `skill` tool to list what's discovered
2. Check that the plugin is loading (see above)

### Tool mapping

When skills reference Claude Code tools:
- `TodoWrite` → `todowrite`
- `Task` with subagents → `@mention` syntax
- `Skill` tool → OpenCode's native `skill` tool
- File operations → your native tools

## Getting Help

- Report issues: https://github.com/obra/superpowers/issues
- Full documentation: https://github.com/obra/superpowers/blob/main/docs/README.opencode.md
