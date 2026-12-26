{
  lib,
  config,
  pkgs,
  ...
}: {
  options = {
    modules.reading.manga.enable = lib.mkEnableOption "Enable manga software";
  };

  config = lib.mkIf config.modules.reading.manga.enable {
    home.packages = with pkgs; [
      kcc
      mcomix
    ];
  };
}
