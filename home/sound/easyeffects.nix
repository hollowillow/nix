{
  lib,
  config,
  ...
}: {
  options = {
    modules.sound.easyeffects.enable = lib.mkEnableOption "Enable easyeffects";
  };

  config = lib.mkIf config.modules.sound.easyeffects.enable {
    services.easyeffects = {
      enable = true;
      preset.output = "default";
    };

    home.file.".local/share/easyeffects/output/default.json" = {
      source = ./easyeffects.json;
    };
  };
}
