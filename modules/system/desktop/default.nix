{ self, ... }:
{
  flake.nixosModules.desktop = { inputs, pkgs, ... }:
  {
    imports = with self.nixosModules; [
      browser
      files
      media
      messaging
      notifications
      printing
      time
      xdg
    ];

    services.libinput.enable = true;
  };
}
