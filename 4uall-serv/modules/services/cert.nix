{ pkgs, config, ... }:

let
  domain = "4uall.ru";
  email = "ur.qyuro@gmail.com";

  matrixDomain = "matrix.4uall.ru";
  livekitDomain = "livekit.matrix.4uall.ru";
  gitDomain = "git.4uall.ru";
  cloudDomain = "cloud.4uall.ru";
  mediaDomain = "media.4uall.ru";

  certDir = "/var/lib/nginx-certs";
  legoDir = "/var/lib/lego";

  nginxGroup = config.services.nginx.group;

  # Перед получением сертификата освобождаем порт 443.
  preHook = pkgs.writeShellScript "lego-pre-hook" ''
    set -eu

    ${pkgs.systemd}/bin/systemctl stop nginx.service
  '';

  # После успешного получения сертификата копируем его.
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

    # Prosody должен перечитать сертификат.
    ${pkgs.systemd}/bin/systemctl restart prosody.service
  '';

  # Выполняется после попытки обновления,
  # в том числе если выпуск сертификата завершился ошибкой.
  postHook = pkgs.writeShellScript "lego-post-hook" ''
    set -eu

    ${pkgs.systemd}/bin/systemctl start nginx.service
  '';

in
{
  environment.systemPackages = [
    pkgs.lego
  ];

  # Даём Prosody доступ к сертификату и приватному ключу.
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

      # Постоянное хранилище аккаунта ACME и сертификатов.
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
        --force-cert-domains \
        --accept-tos \
        --tls \
        --pre-hook ${preHook} \
        --deploy-hook ${deployHook} \
        --post-hook ${postHook}
    '';
  };

  # Ежедневно проверяем, требуется ли обновление.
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
