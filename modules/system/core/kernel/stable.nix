{
  flake.nixosModules.stable-kernel = { pkgs, ... }: {
    boot.kernelPackages = pkgs.linuxPackages;
  };
}
