{
  users.users.pidor = {
    isNormalUser = true;
    extraGroups = [ "wheel" ]; # Enable ‘sudo’ for the user.

    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIGfUE7w7enyLuBAicSTup6HvlIK927EBBBQcEcK4QDTR ur.qyuro@gmail.com"
    ];
  };
}
