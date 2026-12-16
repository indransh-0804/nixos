{ inputs, ... }: {
  flake-file = {
    inputs.noctalia.url = "github:noctalia-dev/noctalia/cachix";
  };
  flake.modules.nixos.desktop = {
    imports = [ inputs.noctalia.nixosModules.default ];
    home-manager.sharedModules = [ inputs.self.modules.homeManager.noctalia ];
    programs.noctalia = {
      enable = true;
      recommendedServices.enable = true;
    };
  };

  flake.modules.homeManager.noctalia = { config, ... }: {
    xdg.configFile."noctalia/config.toml" = {
      enable = true;
      source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/.nixos/config/noctalia/config.toml";
    };
  };
}
