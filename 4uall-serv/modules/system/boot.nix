{ pkgs, ... }:
{
  boot = {
    kernelPackages = pkgs.cachyosKernels.linuxPackages-cachyos-server-lto;
    kernelParams = [
      "zswap.enabled=0"
    ];
    kernel.sysctl = {
      "vm.swapinness" = 100;
    };
  };
}
