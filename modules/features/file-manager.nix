{
  flake.modules.nixos.file-manager = { pkgs, ... }: {

    # Activate thumbnailers by updating symlink
    environment.pathsToLink = [
      "share/thumbnailers"
    ];

    environment.systemPackages = with pkgs; [
      nautilus # File manager

      pkgs.f3d # 3D model thumbnailer
      pkgs.gdk-pixbuf # Image thumbnailer
      pkgs.ffmpeg-headless
      pkgs.ffmpegthumbnailer # Video thumbnailer
      rawtherapee # Using that for RAW thumbnails

      # Rawtherapee thumbnailer
      (pkgs.writeTextFile {
        name = "raw-embedded-jpeg-thumbnailer";
        destination = "/share/thumbnailers/raw-embedded-jpeg.thumbnailer";
        text = ''
          [Thumbnailer Entry]
          TryExec=${pkgs.rawtherapee}/bin/rawtherapee-cli
          Exec=${pkgs.rawtherapee}/bin/rawtherapee-cli -s -n -Y -f -o %o -c %i
          MimeType=image/x-canon-crw;image/x-canon-cr2;image/x-canon-cr3;image/x-adobe-dng;image/x-dng;
        '';
      })
    ];
  };
}
