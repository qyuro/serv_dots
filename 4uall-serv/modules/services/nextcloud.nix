{
  services.nextcloud = {
    enable = true;

    hostName = "cloud.4uall.ru";

    https = true;

    config = {
      dbtype = "pgsql";
      dbname = "nextcloud";
      dbuser = "nextcloud";
    };

    database.createLocally = true;

    configureRedis = true;

    settings = {
      default_phone_region = "RU";

      maintenance_window_start = 21;

      overwriteprotocol = "https";

      log_type = "systemd";
    };
  };
}
