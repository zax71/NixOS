{ inputs, ... }: {
  flake.modules.nixos.playit = { config, ... }: {
    imports = [ inputs.playit-nixos-module.nixosModules.default ];
    services.playit = {
      enable = true;
      secretPath = "/etc/playit/secret.toml";
    };
  };
}
