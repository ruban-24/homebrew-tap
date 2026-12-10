# Ruban's Homebrew tap

Homebrew formulae for tools maintained by Ruban.

## agex

[agex](https://github.com/ruban-24/agex) runs coding-agent tasks in isolated worktrees.

```
brew install ruban-24/tap/agex
```

Update it with:

```
brew upgrade agex
```

## Snoozy

[Snoozy](https://github.com/ruban-24/snoozy) is a macOS menu-bar robot pet that
keeps your Mac awake while coding agents work, and lets it sleep when they're
done.

```sh
brew install --cask ruban-24/tap/snoozy
```

This installs the app to `/Applications` and links the `snoozy` command. The app
updates itself, so `brew upgrade` leaves it alone once it has updated. Before
`brew uninstall --cask snoozy`, open **Settings → About → Uninstall Snoozy…** so
the app can remove its closed-lid service and agent hooks.

### Let It Brew

Let It Brew is now Snoozy. The `letitbrew` cask is deprecated and points to
`snoozy`. Uninstall Let It Brew from its **Settings → About** first, then run
`brew uninstall --cask letitbrew` and install Snoozy.

## Switchboard

[Switchboard](https://github.com/ruban-24/switchboard) chooses a coding model and
reasoning effort for Claude Code and Codex, using Jev and a personal policy.

```sh
brew install ruban-24/tap/switchboard
switchboard init
switchboard doctor
switchboard claude
# Or: switchboard codex
```

Update with `brew upgrade ruban-24/tap/switchboard`. Setup requires an installed,
logged-in coding agent and either a Jev API key or an experimental self-hosted
Laya server. See the project README for supported platforms and configuration.
