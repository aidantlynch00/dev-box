{
  flake.nixosModules.security = { inputs, pkgs, ... }:
  {
    programs.gnupg.agent.enable = true;
    services.gnome.gnome-keyring.enable = true;

    # polkit
    environment.systemPackages = [
      pkgs.polkit_gnome
    ];

    security.polkit.enable = true;

    systemd.user.services.polkit-gnome-authentication-agent-1 = {
      description = "Polkit authentication agent";
      wantedBy = [ "graphical-session.target" ];
      partOf = [ "graphical-session.target" ];
      serviceConfig = {
        Type = "simple";
        ExecStart = "${pkgs.polkit_gnome}/libexec/polkit-gnome-authentication-agent-1";
        Restart = "on-failure";
        RestartSec = 1;
        TimeoutStopSec = 10;
      };
    };

    # reject revoked CA certificates
    security.pki.caCertificateBlacklist = [
      "Comodo AAA Services root"
      "emSign ECC Root CA - G3"
    ];
  };
}
