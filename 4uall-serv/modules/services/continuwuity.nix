{
  services.matrix-continuwuity = {
    enable = true;
    settings = {
      global = {
        server_name = "4uall.ru";
        well_known = {
          client = "https://matrix.4uall.ru";
          server = "matrix.example.com:443";
        };
      };
    };
  };
}
