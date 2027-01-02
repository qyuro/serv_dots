{ unstable, ... }:
{
  services.lidarr = {
    enable = true;
    user = "lidarr";
    package = unstable.lidarr;
    openFirewall = false;
    settings = {
      server = {
        port = 8686;
        bindaddress = "127.0.0.1";
      };
    };
  };
}
