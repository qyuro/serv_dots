{ config, ... }:
{
  services.matrix-continuwuity = {
    enable = true;
    settings = {
      global = {
        server_name = "4uall.ru";
        port = [ 6167 ];
        address = [
          "127.0.0.1"
          "::1"
        ];

        allow_registration = true;
        suspend_on_register = false;
        recaptcha_site_key = "6Ldvxk4uAAAAANOs3VvOJ4e4BJlwNuHkCth-Awe5";
        # recaptcha_site_key = "6LfsvE4uAAAAAEsSjbxSx0x7OV5KLM5yEnMTZAGZ";
        new_user_displayname_suffix = "";

        max_request_size = 20000000;

        well_known = {
          client = "https://matrix.4uall.ru";
          server = "matrix.4uall.ru:443";
        };
      };
    };
  };
  # Приватный ключ из SOPS.
  sops.secrets."continuwuity/recaptcha/private_site_key" = {
    owner = "root";
    group = "root";
    mode = "0400";
  };

  # Передаём приватный ключ через EnvironmentFile.
  sops.templates."continuwuity-recaptcha.env" = {
    content = ''
      CONTINUWUITY_RECAPTCHA_PRIVATE_SITE_KEY=${
        config.sops.placeholder."continuwuity/recaptcha/private_site_key"
      }
    '';

    owner = "root";
    group = "root";
    mode = "0400";
  };

  # systemd загрузит переменную в окружение Continuwuity.
  systemd.services.continuwuity.serviceConfig.EnvironmentFile =
    config.sops.templates."continuwuity-recaptcha.env".path;
}
