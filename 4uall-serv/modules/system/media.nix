{
  users.groups.media = { };

  users.users.qbittorrent.extraGroups = [ "media" ];
  users.users.jellyfin.extraGroups = [ "media" ];
  users.users.navidrome.extraGroups = [ "media" ];

  systemd.services.qbittorrent.serviceConfig.UMask = "0002";

  systemd.tmpfiles.rules = [
    "d /srv/media 2775 root media -"
    "d /srv/media/movies 2775 root media -"
    "d /srv/media/series 2775 root media -"
    "d /srv/media/music 2775 root media -"

    "d /srv/torrents/incomplete 2775 root media -"
    "d /srv/torrents 2775 root media"
  ];
}
