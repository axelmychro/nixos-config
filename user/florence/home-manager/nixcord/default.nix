{ inputs, pkgs, ... }: {
  imports = [ inputs.nixcord.homeModules.default ];

  programs.nixcord = {
    enable = true;

    discord.phoenix = {
      enable = true;
      clientMod = "sunbird";
      sunbird.package =
        let
          rust_pkgs = pkgs.extend inputs.rust-overlay.overlays.default;
          rust_toolchain = rust_pkgs.rust-bin.stable.latest.default;
        in
        (pkgs.callPackage (inputs.nixcord + "/pkgs/sunbird") {
          rustPlatform = rust_pkgs.makeRustPlatform {
            cargo = rust_toolchain;
            rustc = rust_toolchain;
          };
        });
    };
    config = {
      frameless = true;
      plugins = {
        downloadAllAttachments.enable = true;
        viewRaw.enable = true;
        customRpc.enable = true;
        declutter.enable = true;
      };
    };
  };
}
