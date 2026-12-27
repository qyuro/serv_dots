{ pkgs, config, ... }:

let
  domain = "4uall.ru";
  email = "ur.qyuro@gmail.com";

  matrixDomain = "matrix.4uall.ru";
  livekitDomain = "livekit.matrix.4uall.ru";
  gitDomain = "git.4uall.ru";
  cloudDomain = "cloud.4uall.ru";
  mediaDomain = "media.4uall.ru";
  musicDomain = "music.4uall.ru";

  certDir = "/var/lib/nginx-certs";
  legoDir = "/var/lib/lego";

  nginxGroup = config.services.nginx.group;
  systemctl = "${pkgs.systemd}/bin/systemctl";

  # Освобождаем TCP 443 для TLS-ALPN-01.
  preHook = pkgs.writeShellScript "lego-pre-hook" ''
    set -eu

    # Останавливаем публичный reverse proxy.
    ${systemctl} stop nginx.service

    # Отключаем Tailscale Serve, который тоже использует 443.
    if ! ${systemctl} stop tailscaled.service; then
      # Если Tailscale не удалось остановить,
      # возвращаем Nginx и прекращаем операцию.
      ${systemctl} start nginx.service || true
      exit 1
    fi
  '';

  # Устанавливаем сертификат после успешного получения.
  deployHook = pkgs.writeShellScript "lego-deploy-hook" ''
    set -eu

    cert="${legoDir}/certificates/${domain}.crt"
    key="${legoDir}/certificates/${domain}.key"

    test -s "$cert"
    test -s "$key"

    ${pkgs.coreutils}/bin/install \
      -d \
      -o root \
      -g ${nginxGroup} \
      -m 0750 \
      ${certDir}

    ${pkgs.coreutils}/bin/install \
      -o root \
      -g ${nginxGroup} \
      -m 0640 \
      "$cert" \
      ${certDir}/fullchain.pem

    ${pkgs.coreutils}/bin/install \
      -o root \
      -g ${nginxGroup} \
      -m 0640 \
      "$key" \
      ${certDir}/key.pem

    # Prosody перечитывает новый сертификат.
    ${systemctl} restart prosody.service
  '';

  # Возвращаем службы даже при ошибке выпуска сертификата.
  postHook = pkgs.writeShellScript "lego-post-hook" ''
    set -u

    status=0

    # Сначала восстанавливаем Tailscale.
    ${systemctl} start tailscaled.service || status=1

    # Затем восстанавливаем Nginx.
    ${systemctl} start nginx.service || status=1

    exit "$status"
  '';

in
{
  environment.systemPackages = [
    pkgs.lego
  ];

  # Даём Prosody доступ к сертификату.
  users.users.prosody.extraGroups = [
    nginxGroup
  ];

  services.prosody.ssl = {
    cert = "${certDir}/fullchain.pem";
    key = "${certDir}/key.pem";
  };

  # Получение и продление сертификата.
  systemd.services.lego-acme = {
    description = "Let's Encrypt TLS-ALPN-01 certificate for 4uall.ru";

    after = [
      "network-online.target"
    ];

    wants = [
      "network-online.target"
    ];

    serviceConfig = {
      Type = "oneshot";
      StateDirectory = "lego";
      StateDirectoryMode = "0700";
    };

    script = ''
      ${pkgs.lego}/bin/lego run \
        --path ${legoDir} \
        --email ${email} \
        -d ${domain} \
        -d ${matrixDomain} \
        -d ${livekitDomain} \
        -d ${gitDomain} \
        -d ${cloudDomain} \
        -d ${mediaDomain} \
        -d ${musicDomain} \
        --force-cert-domains \
        --accept-tos \
        --tls \
        --tls.address 192.168.0.138:443 \
        --pre-hook ${preHook} \
        --deploy-hook ${deployHook} \
        --post-hook ${postHook}
    '';
  };

  # Ежедневная проверка необходимости продления.
  systemd.timers.lego-acme = {
    wantedBy = [
      "timers.target"
    ];

    timerConfig = {
      OnCalendar = "daily";
      Persistent = true;
      RandomizedDelaySec = "1h";
    };
  };
}
