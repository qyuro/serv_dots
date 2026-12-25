{
  config,
  lib,
  ...
}:
{
  services.forgejo = {
    enable = true;

    database.type = "postgres";

    lfs.enable = true;

    settings = {
      server = {
        DOMAIN = "git.4uall.ru";
        ROOT_URL = "https://git.4uall.ru/";

        PROTOCOL = "http";
        HTTP_ADDR = "127.0.0.1";
        HTTP_PORT = 3000;

        START_SSH_SERVER = true;
        BUILTIN_SSH_SERVER_USER = "git";
        SSH_DOMAIN = "git.4uall.ru";
        SSH_PORT = 2222;
        SSH_LISTER_HOST = "0.0.0.0";
        SSH_LISTEN_PORT = 2222;
      };
      service = {
        DISABLE_REGISTRATION = false;
        REGISTER_EMAIL_CONFIRM = false;

        ENABLE_CAPTCHA = true;
        CAPTCHA_TYPE = "image";
        EMAIL_DOMAIN_BLOCK_DISPOSABLE = true;
      };
      security = {
        MIN_PASSWORD_LENGTH = 8;
      };

      session.COOKIE_SECURE = true;
    };
  };
  networking.firewall.allowedTCPPorts = [ 2222 ];
  environment.systemPackages = [
    config.services.forgejo.package
  ];
}
