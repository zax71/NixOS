{
  flake.modules.homeManager.openscad = { pkgs, ... }: {
    home.packages = with pkgs; [
      unstable.openscad
    ];

    # Source: https://github.com/asphaltbuffet/nix-config/blob/5f8fc3fe383d764ee27430430f4afd407281ae20/home/roles/maker.nix#L26
    # BOSL2 is a set of libs to make working with more complex objects on openscad less painful
    xdg.dataFile."OpenSCAD/libraries/BOSL2".source =
      "${pkgs.unstable.openscadPackages.bosl2}/share/openscad/libraries/BOSL2";
  };
}
