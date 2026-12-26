{
  services = {
    fstrim = {
      enable = true;
      interval = "weekly";
    };
    irqbalance.enable = true;
  };
}
