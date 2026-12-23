{
  systemd.services = {
    NetworkManager-wait-online.enable = false;
    fstrim.enable = true;
  };
}
