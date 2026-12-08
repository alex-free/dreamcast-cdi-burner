# dcdib-gui

A small window for [dcdib](https://github.com/alex-free/dreamcast-cdi-burner), which burns
Dreamcast CDI images to CD-R, plus a `dcdib` command that works from any folder.

## Install

On Debian 12 or later, or Ubuntu 24.04 or later, make a `.deb` from the repo's main folder
and install it:

```sh
./build
gui/build-deb dcdib-v1.1.1-x86_64 1.1.1
sudo apt install ./dcdib_1.1.1_amd64.deb
```

`cdrtools` doesn't compile with GCC 14 or later (Debian 13), so build on an older release.
The finished `.deb` works on newer ones. `gui/test-deb` checks it in a throwaway container.

### From this folder

For working on it, or on other distributions. Needs PySide6 or PyQt6 from your package
manager, and `pkexec`. Download and unzip a dcdib release, then, in this folder:

```sh
./install.sh path/to/dcdib-v1.1.1-x86_64
```

After editing anything here, run `./install.sh` again without the folder. This copy is used
instead of the `.deb` if you have both.

| Installed | What it is |
| --- | --- |
| `~/.local/opt/dcdib/` | dcdib itself, its settings, and the scripts below |
| `~/.local/bin/dcdib` | `dcdib-run`: goes to dcdib's folder and asks for sudo |
| `~/.local/bin/dcdib-gui` | the window |
| `~/.local/share/applications/dcdib-gui.desktop` | menu entry, and "Open with" for `.cdi` files |

## How it works

Choosing a file checks it without root: archives are unpacked to `/var/tmp`, and
`cdirip -info` reads the track layout. Burn runs `burn-helper` through `pkexec`, which
runs the `dcdib` script on the checked CDI. Dry Run does the same with `dcdib -d`, which
keeps the laser off and tests only the bigger session. The window keeps
its burner and speed in `~/.config/dcdib/`, separate from the ones `dcdib -b` and `dcdib -s` set.
