#!/usr/bin/env -S just --justfile

default: test

stage-changes:
    git reset
    git add --all
check-flake:
    just --fmt
    just stage-changes
    nix fmt
    nix flake check
    just stage-changes
update-flake:
    nix flake update
    just stage-changes
upgrade-channel:
    nix-channel --update

rebuild operation:
    just check-flake
    nixos-rebuild --sudo --install-bootloader {{ operation }} --flake ".#$HOSTNAME"
build:
    just rebuild boot
test:
    just rebuild dry-run
run:
    just rebuild switch

eval option:
    nix eval ".#nixosConfigurations.$HOSTNAME.config.{{ option }}"
clean:
    sudo nix-collect-garbage --delete-old
    sudo nix store optimise
news:
    curl -Ls https://nixos.org/blog/announcements | pup 'h1, h2 text{}' | rg -v '^(Footer|Blog / Announcements)$' | tail
