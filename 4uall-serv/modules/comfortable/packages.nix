{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    fastfetch
    openssl
    btop
    htop
    ripgrep
    jq
    tcpdump
    dig
    smartmontools
    yazi
    neovim  
];
}
