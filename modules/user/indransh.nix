{ inputs, ... }: {
  flake.modules.nixos.user =
    { pkgs, ... }:  
    {
      users.users.indransh = {
        description = "Indransh Sharma";
        shell = pkgs.fish;
        createHome = true;
        isNormalUser = true;
        extraGroups = [
          "wheel"
          "networkmanager"
        ];
        packages = with pkgs ; [ fish vim git ];  
      };
      nix.settings.trusted-users = [ "indransh" "@wheel" ];
    };
    flake.nixosModules.homeManager = {
      imports = [
        inputs.home-manager.nixosModules.default
      ];
      home-manager = {
        useGlobalPkgs = true;
        useUserPackages = true;
        extraSpecialArgs = {inherit inputs; };
        backupFileExtension = "hm-backup";
        users.indransh = inputs.self.modules.homeManager.indransh;
      };
    };
               }
