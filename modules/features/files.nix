{ inputs, ... }: {
  flake-file.inputs.luciole.url = "github:noctalia-dev/luciole/cachix";

  flake.modules.nixos.files = {
    services.gvfs.enable = true;
    services.udisks2.enable = true;
    home-manager.sharedModules = [ inputs.self.modules.homeManager.files ];
  };

  flake.modules.homeManager.files = {
    imports = [ inputs.luciole.homeModules.default ];
    programs.luciole.enable = true;

    xdg.userDirs = {
      enable = true;
      createDirectories = true;
    };

    xdg.mimeApps = {
      enable = true;
      defaultApplications."inode/directory" = "dev.noctalia.luciole.desktop";
    };
  };
}
