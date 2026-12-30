{
  users.groups.media = { };

  users.users.qbittorrent.extraGroups = [ "media" ];
  users.users.jellyfin.extraGroups = [ "media" ];
  users.users.navidrome.extraGroups = [ "media" ];
  users.users.lidarr.extraGroups = [ "media" ];

  systemd.services.lidarr.serviceConfig.UMask = "0002";

  systemd.services.qbittorrent.serviceConfig.UMask = "0002";

  systemd.tmpfiles.rules = [
    ###BASE_MEDIA
    "d /srv/media 2775 root media -"
    "d /srv/media/movies 2775 root media -"
    "d /srv/media/series 2775 root media -"
    "d /srv/media/music 2775 root media -"
    ###TORRENTS
    "d /srv/torrents/incomplete 2775 root media -"
    "d /srv/torrents 2775 root media"
    ###LIDARR
    "d /srv/media/music/Lidarr 2775 root media -"
    "d /srv/media/.downloads 2775 root media -"
    "d /srv/media/.downloads/music 2775 root media -"
  ];
}
