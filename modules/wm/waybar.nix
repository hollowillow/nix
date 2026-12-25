{
  pkgs,
  lib,
  config,
  ...
}: {
  options.modules.wm.waybar.enable = lib.mkEnableOption "Enables waybar";

  config = lib.mkIf config.modules.wm.waybar.enable {
    environment.systemPackages = with pkgs; [
      waybar
      waybar-mpris
    ];
  };
}
