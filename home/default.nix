{lib, ...}: {
  imports = [
    ./browser/librewolf.nix
    ./browser/engines.nix
    ./browser/bookmarks.nix
    ./cli/git.nix
    ./other/xdgDirs.nix
    ./other/theme.nix
    ./sound/easyeffects.nix
    ./sound/reaper.nix
    ./reading/calibre.nix
    ./reading/manga.nix
  ];

  modules.browser.librewolf.enable = lib.mkDefault true;
  modules.browser.engines.enable = lib.mkDefault true;
  modules.browser.bookmarks.enable = lib.mkDefault true;
  modules.cli.git.enable = lib.mkDefault true;
  modules.other.xdgDirs.enable = lib.mkDefault true;
  modules.other.theme.enable = lib.mkDefault true;
  modules.sound.easyeffects.enable = lib.mkDefault true;
  modules.sound.reaper.enable = lib.mkDefault false;
  modules.reading.calibre.enable = lib.mkDefault false;
  modules.reading.manga.enable = lib.mkDefault false;
}
