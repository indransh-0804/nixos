{ inputs, ... }: {

  flake.nixosModules.nixos = {

    imports = with inputs.self.modules.nixos; [
      features
      filesystem
      system
      hardware
      user
      secrets
    ];

    networking.hostName = "vivobook";
    time.timeZone = "Asia/Kolkata";
    i18n.defaultLocale = "en_US.UTF-8";
    nix.settings = {
      auto-optimise-store = true;
      substituters = [
        "https://nix-community.cachix.org"
      ];
      trusted-public-keys = [
        "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
      ];
      experimental-features = [
        "nix-command"
        "flakes"
      ];
    };
    nixpkgs.hostPlatform = "x86_64-linux";
    environment.pathsToLink = [ "/share/fish" ];
    system.stateVersion = "26.05"; # <- Never Ever Change That
  };
}
