{ config, pkgs, ... }:
{
  services.opencloud = {
    enable = true;

    package = pkgs.opencloud;

    url = "https://cloud.4uall.ru";

    address = "127.0.0.1";
    port = 9200;

    stateDir = "/srv/opencloud";

    environment = {
      PROXY_TLS = "false";
    };

    environmentFile = config.sops.templates."opencloud-admin.env".path;
  };
  sops.secrets."opencloud_admin_password" = { };
  sops.templates."opencloud-admin.env" = {
    content = ''
      IDM_ADMIN_PASSWORD=${config.sops.placeholder."opencloud_admin_password"}
    '';
    mode = "0400";
  };
  environment.systemPackages = [
    pkgs.opencloud
  ];
  systemd.services.opencloud = {
    bindsTo = [ "srv-opencloud.mount" ];
    after = [ "srv-opencloud.mount" ];
  };
}
