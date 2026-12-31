# NixOS Config

## Configurations

- Release: 26.11
- Architecture: x86_64-linux
- Bootloader: [AKGRUB](https://github.com/axelmychro/AKGRUB)
- Display Manager: [AKDM](https://github.com/axelmychro/AKDM)
- Ecosystems:
  - [COSMIC DE](https://system76.com/cosmic)
  - [GNOME](https://www.gnome.org)
  - [Hyprland](https://hypr.land)
  - [Niri](https://github.com/niri-wm/niri)
  - [Plasma](https://kde.org/plasma-desktop)
  - [Sway](https://swaywm.org)

### PRTS

- Hardware:
  - Nvme ext4 storage
  - Intel integrated GPU
  - Nvidia discrete GPU
- Font: [Go Mono](https://github.com/golang/image/tree/master/font/gofont/ttfs) [Nerd Font](https://www.nerdfonts.com)

<details>
  <summary>Screenshots</summary>
  <img src="https://raw.githubusercontent.com/axelmychro/assets/refs/heads/main/screenshots/screenshot-prts-cosmic-rose_pine_dawn_iris-term-2025.png" />
  <img src="https://raw.githubusercontent.com/axelmychro/assets/refs/heads/main/screenshots/screenshot-prts-cosmic-rose_pine_dawn_iris-2025.png" />
</details>

## Development

This is a flake-based system. Update by changing the input (for example):

```nix
nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
```

To:

```nix
nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
```

### Channels

- Upgrading guide: [manual](https://nixos.org/manual/nixos/stable/#sec-upgrading)
- NixOS channels: [list](https://channels.nixos.org)

  ```sh
  nix-channel --update
  ```
