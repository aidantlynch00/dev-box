{
  flake.nixosModules.messaging = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      discord
      signal-desktop
    ];
  };
}
