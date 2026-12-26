#!/usr/bin/env -S just --justfile

default: check

refresh-git:
    git reset
    git add --all
refresh:
    nix flake check
    nix fmt
    just refresh-git
rebuild operation:
    just refresh
    nixos-rebuild --sudo --install-bootloader {{ operation }} --flake ".#$HOSTNAME"

build:
    just rebuild boot
check:
    just --fmt
    just rebuild dry-run
run:
    just rebuild switch

clean:
    sudo nix-collect-garbage --delete-old
    sudo nix store optimise

update-flake:
    nix flake update
    just refresh-git
upgrade-channel:
    nix-channel --update

news:
    curl -Ls https://nixos.org/blog/announcements | pup 'h1, h2 text{}' | rg -v '^(Footer|Blog / Announcements)$' | tail
