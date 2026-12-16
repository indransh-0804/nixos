{ inputs, ... }: {
  flake-file = {
    inputs.noctalia.url = "github:noctalia-dev/noctalia/cachix";
  };
  flake.modules.nixos.desktop = {
    imports = [ inputs.noctalia.nixosModules.default ];
    programs.noctalia = {
      enable = true;
      recommendedServices.enable = true;
    };
  };
}
