{
  imports = [
    ./sops.nix
    ./nginx.nix
    ./tailscale.nix
    ./prosody.nix
    ./systemd_services.nix
    ./coturn.nix
    ./cert.nix
    # ./continuwuity.nix
    ./livekit.nix
    ./tuwunel.nix
    ./i2p.nix
    ./forgejo.nix
    ./opencloud.nix
    ./jellyfin.nix
    ./qbittorrent.nix
    ./navidrome.nix
    ./uptime-kuma.nix
    ./beszel.nix
    ./immich.nix
    ./lidarr.nix
    ./prowlarr.nix
    ./home-assistant.nix
    # ./nextcloud.nix
    # ./caddy.nix
  ];
}
