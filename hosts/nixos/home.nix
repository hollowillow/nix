{...}: {
  home = {
    username = "hollowillow";
    homeDirectory = "/home/hollowillow";
  };

  # home manager release, don't change
  home.stateVersion = "25.11";

  modules.sound.reaper.enable = true;

  # let home-manager manage itself
  programs.home-manager.enable = true;
}
