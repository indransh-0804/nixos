{

  flake-file = {
  description = "Indransh Sharma's Nixos Configuration";
    nixConfig = {
      extra-trusted-public-keys = [
      "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
      ];
      extra-substituters = [  
      "https://nix-community.cachix.org"
      ];
    };
  };
}
