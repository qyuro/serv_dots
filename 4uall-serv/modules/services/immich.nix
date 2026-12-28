{ unstable, ... }:
{
  services.immich = {
    enable = true;

    package = unstable.immich;

    host = "127.0.0.1";
    port = 2283;

    openFirewall = false;

    mediaLocation = "/srv/immich";
  };
  systemd.tmpfiles.rules = [
    "d /srv/immich 0750 immich immich -"
  ];
}
