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
```

## Local layout

The active configuration directories under `~/.config` point at this checkout:

- `v2/{fastfetch,fish,kitty,niri,noctalia}`
- `personal/nvim`
- `personal/environment.d`

The active Starship configuration is `v2/starship.toml`.
Personal wallpapers remain outside Git at `~/Pictures/Wallpapers`.
