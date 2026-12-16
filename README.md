# dotfiles

i3 rice on Linux Mint: **i3 4.24 · Polybar (forest) · Rofi · Picom · Dunst · Alacritty**

| Folder | What |
|---|---|
| `config/i3` | Window manager config + `scripts/osd.sh` (volume/brightness popups) |
| `config/polybar` | adi1090x polybar-themes, 12 styles (`Alt + t` to pick) |
| `config/rofi` | Launchers, power menu, `scripts/i3-keys.sh` cheat sheet |
| `config/picom` | Compositor: shadows, blur, no rounded windows |
| `config/dunst` | Notifications |
| `config/alacritty` | Terminal |
| `config/zed` | Zed editor (Catppuccin Mocha) |
| `config/autorandr` | Monitor layouts per setup (office, home) |

## Install on a new machine
```bash
git clone <this repo> ~/dotfiles && ~/dotfiles/install.sh
```
Needs: `i3 polybar rofi picom dunst alacritty feh i3lock xss-lock`.

## Add a new config
```bash
mv ~/.config/<app> ~/dotfiles/config/ && ~/dotfiles/install.sh
cd ~/dotfiles && git add -A && git commit -m "add <app>" && git push
```

## Key shortcuts
`Alt + /` opens a searchable cheat sheet.
