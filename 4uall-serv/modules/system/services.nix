{
  services = {
    fstrim = {
      enable = true;
      interval = "weekly";
    };
    irqbalance.enable = true;
    resolved = {
      enable = true;
    };
  };
}
