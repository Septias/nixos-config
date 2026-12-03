<img width="1914" height="1188" alt="image" src="https://github.com/user-attachments/assets/dc51d118-00ba-4bda-9e4b-de09c12f00a4" />

## Septias' nixos config

- Terminal: Kitty
   - Search: fzf
   - Shell: nu
   - Prompt: starship
   - History: atuin
   - Theme: catppuccin frappe
- Editor:
   - helix
   - vscode (vscodium)
- Bar: wayle
   - theme: catppuccin frappe
- Window Manager: Hyprland
   - hypridle
   - hyprsunset
   - hyprlock
   - hyprpicker
- File Explorer
   - yazi
   - nautilus (gnome)
- Input mode (neo2.0)
   - Configured compose combinations
- Application launcher: anyrun
- Secrets: sops

## Layout
- `nixos/configuration.nix`: system config shared by all hosts
- `home-manager/home.nix`: user config shared by all hosts
- `hosts/<host>/default.nix`: per-host system config (hardware, nvidia, TLP, …)
- `hosts/<host>/home-manager.nix`: per-host user config (e.g. laptop brightness keys, battery aliases)

Apply changes with `nrs` (NixOS) and `hms` (home-manager).

## New Device
1. Get the nix iso (mini is fine)
2. Boot from USB
3. Load keyboard (`loadkeys neo`)
4. Follow install steps
5. Reboot into first generation and set the user password with `passwd` (it is not stored in this repo)
6. Add a host in `hosts/` and register it in `flake.nix` (`nixosConfigurations` and `homeConfigurations`)
7. Add nix-sops
   1. Generate age-key and add to `~/.config/sops/age/keys.txt`
   2. Add age-key in `home-manager/.sops.yaml`
   3. Rebuild sops file: `sops updatekeys home-manager/secrets/secret.yaml`
8. Add the device's SSH public key to `openssh.authorizedKeys` in `nixos/configuration.nix` (SSH is key-only)

## Quirks
> Things that should work but had to be fixed manually. Eventually, these might be fixed by upstream.

- Portals for setting gnome `color-scheme` had to be enabled manually in `home-manager > xdg.portal`.
  The hyprland portal is added there too, since home-manager's override doesn't work with the unstable portal.
- `SSH_AUTH_SOCK` from the gcr ssh-agent only reaches the systemd user environment, so Hyprland sets it via `hl.env`.
- Sioyek needs `QT_QPA_PLATFORM=xcb`.
- The anyrun `gh` plugin depends on anyrun's git crates; bump the tag in its `Cargo.toml` (and `cargo update -p anyrun-plugin`) when anyrun is updated.
