{
  osConfig,
  inputs,
  lib,
  ...
}:
let
  colour_palette = "rose_pine_dawn";

  is_dark = colour_palette == "rose_pine_vanilla" || colour_palette == "rose_pine_moon";
  is_light = colour_palette == "rose_pine_dawn";

in
{
  imports = [ inputs.plasma-manager.homeModules.plasma-manager ];

  programs.plasma = {
    enable = osConfig.services.desktopManager.plasma6.enable;
    overrideConfig = true;

    session.sessionRestore.restoreOpenApplicationsOnLogin = "startWithEmptySession";
    workspace = {
      lookAndFeel =
        if is_dark then
          "org.kde.breezedark.desktop"
        else if is_light then
          "org.kde.breeze.desktop"
        else
          "";
      cursor = {
        size = 48;
        theme = if colour_palette == "rose-pine" then "BreezeX-RoséPine" else "BreezeX-RoséPineDawn";
      };
      colorScheme =
        if is_dark then
          "CosmicDark"
        else if is_light then
          "CosmicLight"
        else
          "";
      wallpaper = "${inputs.assets}/wallpapers/cyno.png";
    };
    kscreenlocker.appearance = {
      wallpaper = "${inputs.assets}/wallpapers/cyno.png";
      alwaysShowClock = true;
      showMediaControls = true;
    };
    kwin.effects = {
      hideCursor.hideOnTyping = true;
      wobblyWindows.enable = true;
    };
    fonts =
      let
        family = "GoMono Nerd Font";
        pointSize = 12;
      in
      lib.genAttrs [ "general" "fixedWidth" "small" "toolbar" "menu" "windowTitle" ] (_: {
        inherit family pointSize;
      });
    input.mice = [
      {
        vendorId = "046d";
        productId = "c077";
        name = "Logitech USB Optical Mouse";
        enable = true;
        acceleration = 0;
        accelerationProfile = "none";
        leftHanded = false;
        middleButtonEmulation = false;
        naturalScroll = false;
        scrollSpeed = 1;
      }
    ];
  };
}
