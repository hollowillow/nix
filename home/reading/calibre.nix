{
  lib,
  config,
  ...
}: {
  options = {
    modules.reading.calibre.enable = lib.mkEnableOption "Enable calibre";
  };

  config = lib.mkIf config.modules.reading.calibre.enable {
    programs.calibre = {
      enable = true;
      plugins = [./plugins];
    };
  };
}
