# osaki Arch repo

Personal pacman repository, served with GitHub Pages from `docs/`.

## Packages

| Package | Description |
| --- | --- |
| `gnome-bluetooth-3.0` | Official 47.2 plus optional colored per-device tags in Settings > Bluetooth |

## Use it

Add to `/etc/pacman.conf` **above** `[core]`:

```ini
[osaki]
SigLevel = Optional TrustAll
Server = https://osakitsukiko.github.io/arch-repo/x86_64
```

Then `sudo pacman -Syu`. The package is versioned `47.2-1.1`, so it wins over
the official `47.2-1`. When Arch ships a newer version, rebuild this one (below)
or it will be replaced.

## Build / publish

```sh
./build.sh                 # builds pkgbuilds/*, updates docs/x86_64
git add -A && git commit -m "Update packages" && git push
```

Update workflow after an Arch release: bump `pkgver`/`pkgrel` in the PKGBUILD
(keep it higher than the official one), refresh the patch if needed, rebuild.

Optional signing: set `SIGN=1` and use a real `SigLevel` in pacman.conf after
importing and locally signing your key (`pacman-key`).
