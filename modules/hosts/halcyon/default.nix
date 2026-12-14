{ inputs, self, ... }:
{
  flake.nixosConfigurations.halcyon = inputs.nixpkgs.lib.nixosSystem {
    specialArgs = {
      inherit inputs;
    };

    modules = with self.nixosModules; [
      ./_hardware.nix
      halcyonConfiguration
    ];
  };

  flake.nixosModules.halcyonConfiguration = { lib, pkgs, ... }: {
    imports = with self.nixosModules; [
      cachy-kernel
      limine
      plymouth
      core
      bluetooth
      nvidia
      ly
      desktop
      wayland
      gaming
      mango
      alynch
    ];

    boot.loader.efi.canTouchEfiVariables = true;
    boot.loader.limine.efiSupport = true;

    networking.hostName = "halcyon";

    system.stateVersion = "26.05";
  };
}
