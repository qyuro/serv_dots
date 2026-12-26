{
  boot = {
    kernelParams = [
      "zswap.enabled=0"
    ];
    kernel.sysctl = {
      "vm.swapinness" = 100;
    };
  };
}
