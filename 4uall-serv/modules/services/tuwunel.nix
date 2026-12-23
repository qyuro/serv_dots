{
  services.matrix-tuwunel = {
    enable = true;
    settings.global = {
      server_name = "4uall.ru";

      port = [ 6167 ];

      address = [
        "127.0.0.1"
        "::1"
      ];

      max_request_size = 20000000;

      # Регистрация
      allow_registration = true;
      new_user_displayname_suffix = "";
      registration.yes_i_am_very_very_sure_i_want_an_open_registration_server_prone_to_abuse = true;

      # Встроенный OAuth/OIDC для локальных Matrix-аккаунтов
      authentication.oidc.native_auth = true;

      # QR login: MSC4108 и MSC4388
      rendezvous = {
        enable = true;
        authenticated_only = false;
      };

      # Well-known
      well_known = {
        client = "https://matrix.4uall.ru";
        server = "matrix.4uall.ru:443";

        # URL твоего lk-jwt-service
        livekit_url = "https://livekit.matrix.4uall.ru";
      };
    };
  };
}
