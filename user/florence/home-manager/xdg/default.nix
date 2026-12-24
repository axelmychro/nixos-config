{ config, ... }:
let

  genAppAttrs =
    app: mimetypes:
    builtins.listToAttrs (
      map (type: {
        name = type;
        value = app;
      }) mimetypes
    );
  audio_app = genAppAttrs config.default_applications.audio_player.entry (
    import ./mimetypes/audio.nix
  );
  video_app = genAppAttrs config.default_applications.video_player.entry (
    import ./mimetypes/video.nix
  );
  image_app = genAppAttrs config.default_applications.image_viewer.entry (
    import ./mimetypes/image.nix
  );
in
{
  imports = [
    ./default-applications
    ./calendar.nix
    ./terminal-emulator.nix
    ./text-editor.nix
  ];
  xdg = {
    configFile."mimeapps.list".force = true;
    enable = true;
    mimeApps = {
      enable = true;
      defaultApplications = {
        "application/xhtml+xml" = config.default_applications.web_browser.entry;
        "text/html" = config.default_applications.web_browser.entry;
        "x-scheme-handler/chrome" = config.default_applications.web_browser.entry;
        "x-scheme-handler/http" = config.default_applications.web_browser.entry;
        "x-scheme-handler/https" = config.default_applications.web_browser.entry;
        "inode/directory" = config.default_applications.file_manager.entry;
        "x-scheme-handler/mailto" = config.default_applications.mail_client.entry;
        "text/calendar" = config.defaultApplications.calendar.entry;
        "application/x-terminal-emulator" = config.defaultApplications.terminalEmulator.entry;
        "x-scheme-handler/terminal" = config.defaultApplications.terminalEmulator.entry;
        "application/x-zerosize" = config.defaultApplications.textEditor.entry;
        "text/plain" = config.defaultApplications.textEditor.entry;
      }
      // audio_app
      // video_app
      // image_app;
    };
  };
}
