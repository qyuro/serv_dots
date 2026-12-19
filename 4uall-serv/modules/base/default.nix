{
  imports = [
    ./boot.nix
    ./user.nix
    ./network.nix
    ./openssh.nix
  ];
  time.timeZone = "Europe/Moscow";
  i18n.defaultLocale = "en_US.UTF-8";
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];
  system.stateVersion = "26.11";
}
