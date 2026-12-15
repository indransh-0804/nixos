{ inputs, ... }: {
  flake-file = { 
    inputs.noctalia.url = "github:noctalia-dev/noctalia/cachix";
  };
  flake.modules.nixos.noctalia = { pkgs, ... }: {
  imports = [ inputs.noctalia.nixosModules.default ];
  programs.noctalia = { 
  enable = true;
  recommendedServices.enable = true;
  };
  };
}
