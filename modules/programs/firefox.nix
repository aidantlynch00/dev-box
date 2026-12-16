{
  flake.nixosModules.firefox = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      firefox
    ];

    xdg.mime.defaultApplications = {
      "application/pdf" = "firefox.desktop";
      "application/x-pdf" = "firefox.desktop";
    };
  };
}
