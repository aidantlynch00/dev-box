{
  flake.nixosModules.media = { pkgs, ... }:
  {
    services.pipewire = {
      enable = true;
      pulse.enable = true;
    };

    environment.systemPackages = with pkgs; [
      ffmpeg
      imv
      mpv
      playerctl
      wiremix
      spotify

      # gstreamer
      gst_all_1.gstreamer
      gst_all_1.gst-plugins-base
      gst_all_1.gst-plugins-good
      gst_all_1.gst-plugins-bad
      gst_all_1.gst-libav
    ];

    # open port for spotify connect
    networking.firewall.allowedUDPPorts = [ 5353 ];

    xdg.mime = {
      enable = true;
      defaultApplications = {
        # images
        "image/bmp" = "imv.desktop";
        "image/gif" = "imv.desktop";
        "image/heic" = "imv.desktop";
        "image/heic-sequence" = "imv.desktop";
        "image/heif" = "imv.desktop";
        "image/heif-sequence" = "imv.desktop";
        "image/jpeg" = "imv.desktop";
        "image/jxl" = "imv.desktop";
        "image/png" = "imv.desktop";
        "image/svg+xml" = "imv.desktop";
        "image/tiff" = "imv.desktop";
        "image/webp" = "imv.desktop";
        "image/avif" = "imv.desktop";

        # video
        "video" = "mpv.desktop";
        "video/3gpp" = "mpv.desktop";
        "video/3gpp2" = "mpv.desktop";
        "video/mp2t" = "mpv.desktop";
        "video/mpeg" = "mpv.desktop";
        "video/mp4" = "mpv.desktop";
        "video/ogg" = "mpv.desktop";
        "video/quicktime" = "mpv.desktop";
        "video/vnd.rn-realvideo" = "mpv.desktop";
        "video/webm" = "mpv.desktop";
        "video/x-flv" = "mpv.desktop";
        "video/x-m4v" = "mpv.desktop";
        "video/x-matroska" = "mpv.desktop";
        "video/x-ms-asf" = "mpv.desktop";
        "video/x-msvideo" = "mpv.desktop";
        "video/x-ms-wmv" = "mpv.desktop";

        # audio
        "audio" = "mpv.desktop";
        "audio/aac" = "mpv.desktop";
        "audio/flac" = "mpv.desktop";
        "audio/mpeg" = "mpv.desktop";
        "audio/mp4" = "mpv.desktop";
        "audio/ogg" = "mpv.desktop";
        "audio/opus" = "mpv.desktop";
        "audio/vnd.wave" = "mpv.desktop";
        "audio/wav" = "mpv.desktop";
        "audio/x-aiff" = "mpv.desktop";
        "audio/x-flac" = "mpv.desktop";
        "audio/x-matroska" = "mpv.desktop";
        "audio/x-musepack" = "mpv.desktop";
        "audio/x-ms-wma" = "mpv.desktop";
        "audio/x-wav" = "mpv.desktop";
        "audio/x-wavpack" = "mpv.desktop";
      };
    };
  };
}
