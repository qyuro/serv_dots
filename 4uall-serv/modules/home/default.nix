{
  imports = [
    ./nixvim.nix
    ./zsh.nix
  ];

  home = {
    username = "pidor";
    homeDirectory = "/home/pidor";
    stateVersion = "26.11";
  };

  programs.home-manager.enable = true;

}
