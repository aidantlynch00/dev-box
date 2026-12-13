{ inputs, ... }:
{
  flake.nixosModules.cachy-kernel = { pkgs, ... }: {
    imports = [
      inputs.chaotic.nixosModules.default
    ];

    boot.kernelPackages = pkgs.linuxPackages_cachyos;
  };
}
