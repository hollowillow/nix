{
  lib,
  config,
  pkgs,
  ...
}: {
  options = {
    modules.sound.reaper.enable = lib.mkEnableOption "Enable Reaper DAW";
  };

  config = lib.mkIf config.modules.sound.easyeffects.enable {
    home.packages = with pkgs; [
      reaper
      # reaper-sws-extension
      # reaper-reapack-extension
    ];
  };
}
