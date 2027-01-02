{
  services.home-assistant = {
    enable = true;

    extraComponents = [
      "analytics"
      "google_translate"
      "met"
      "radio_browser"
      "shopping_list"
      "isal"
      "tuya"
      "wake_on_lan"
    ];
    config = {
      default_config = { };

      # http = {
      #   use_x_forwarded_for = true;
      #
      #   trusted_proxies = [
      #     "127.0.0.1"
      #   ];
      # };

      # Позволяет создавать автоматизации через UI
      "automation ui" = "!include automations.yaml";

      # Позволяет создавать скрипты через UI
      "script ui" = "!include scripts.yaml";

      # Позволяет создавать сцены через UI
      "scene ui" = "!include scenes.yaml";
    };
  };
  systemd.tmpfiles.rules = [
    "f /var/lib/hass/automations.yaml 0640 hass hass -"
    "f /var/lib/hass/scripts.yaml 0640 hass hass -"
    "f /var/lib/hass/scenes.yaml 0640 hass hass -"
  ];
  networking.firewall.allowedTCPPorts = [ 8123 ];
}
