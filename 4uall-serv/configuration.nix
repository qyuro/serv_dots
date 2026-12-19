{
  config,
  lib,
  pkgs,
  ...
}:

{
  imports = [
    ./modules/default.nix
    ./hardware-configuration.nix
  ];

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };
}
