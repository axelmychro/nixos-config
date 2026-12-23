# NixOS Config

## Upgrading

This is a flake-based system, meaning one just change (for example):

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

## Current Configuration

- Release: 26.05 x86_64-linux
- Bootloader: [GRUB](https://www.gnu.org/software/grub) ([theme](https://github.com/Shelton786/Grub-Themes-Arknights_Priestess))

<details>
  <summary>Preview</summary>
  <img src="./assets/screenshot-cosmic-rose_pine_dawn_iris-term.png" />
  <img src="./assets/screenshot-cosmic-rose_pine_dawn_iris.png" />
</details>

- Host: PRTS
- Nvme ext4 storage
- Intel integrated GPU
- Nvidia discrete GPU
- Ecosystem: [Cosmic DE](https://system76.com/cosmic)
- Font: [Go Mono](https://github.com/golang/image/tree/master/font/gofont/ttfs) [Nerd Font](https://www.nerdfonts.com)

### Flake Inputs

- [Nixcord](https://github.com/4evy/nixcord)

## Development

How to check the value of an option:

```sh
nix eval .#nixosConfigurations.$HOSTNAME.config.services.pipewire.enable
```
