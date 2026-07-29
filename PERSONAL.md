# Personal branch

This branch contains valaire's machine-specific configuration on top of
NyxNiri.

## Remotes and branches

- `upstream/main`: official `ech678/NyxNiri`
- `origin/main`: public fork mirror
- `origin/personal`: monitor, input, shell, editor, and theme customizations

Update the personal branch with:

```bash
git fetch upstream --tags
git switch main
git merge --ff-only upstream/main
git push origin main
git switch personal
git merge main
git push origin personal
```

Run the full local validation before committing or pushing:

```bash
./scripts/validate.sh
```

Recommended repository-local Git settings:

```bash
git config rerere.enabled true
git config merge.conflictstyle zdiff3
git config pull.ff only
```

## Local layout

The active configuration directories under `~/.config` point at this checkout:

- `v2/{fastfetch,fish,kitty,niri,noctalia}`
- `personal/nvim`
- `personal/environment.d`

The active Starship configuration is `v2/starship.toml`.
Personal wallpapers remain outside Git at `~/Pictures/Wallpapers`.

## Safe cache cleanup

Cache cleanup always shows a plan before deleting anything:

```bash
clean --dry-run       # Preview only
clean                 # Preview, then ask once before user-level cleanup
clean --yes           # Non-interactive user-level cleanup
clean --system        # Preview and explicitly include sudo/system cleanup
clean --system --yes  # Non-interactive user + system cleanup
```
