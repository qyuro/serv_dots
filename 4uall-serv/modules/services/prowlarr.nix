{unstable,...}:
{
  services.prowlarr = {
    enable = true;

    package = unstable.prowlarr;

    openFirewall = false;

    settings.server = {
      port = 9696;
      bindaddress = "127.0.0.1";
    };
  };
}
