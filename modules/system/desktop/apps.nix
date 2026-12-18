{
  flake.nixosModules.desktop-apps = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      gnome-calculator
      gnome-calendar
      gnome-clocks
      gnome-font-viewer
      gnome-sound-recorder
      snapshot
    ];

    programs.localsend = {
      enable = true;
      openFirewall = true;
    };
  };
}
