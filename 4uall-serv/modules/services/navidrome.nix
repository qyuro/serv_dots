{ pkgs, ... }:
{
  services.navidrome = {
    enable = true;

    plugins = with pkgs.pkgsCross.wasi32.navidromePlugins; [
      apple-music
      lyrics-plugin
      listenbrainz-daily-playlist
    ];

    settings = {
      Address = "127.0.0.1";
      Port = 4533;
      MusicFolder = "/srv/media/music";
    };
  };
  systemd.services.navidrome = {
    bindsTo = [ "srv-media.mount" ];
    after = [ "srv-media.mount" ];
  };
}
