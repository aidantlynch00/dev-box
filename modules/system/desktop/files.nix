{
  flake.nixosModules.files = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      nautilus
      libheif
      libheif.out
    ];

    services.gvfs.enable = true;
    environment.pathsToLink = [ "share/thumbnailers" ];
  };
}
