{
  services.jellyfin = {
    enable = true;
    openFirewall = false;
  };
  systemd.services.jellyfin = {
    bindsTo = [ "srv-media.mount" ];
    after = [ "srv-media.mount" ];
  };
}
