{
  flake.modules.nixos.firefox = { pkgs, ... }: {
    programs.firefox = {
      enable = true;

      autoConfig = ''
        unlockPref("browser.nova.enabled");
      '';
    };
  };
}
