{ inputs, ... }: {
  flake = {
    modules.nixos.features.imports = with inputs.self.modules.nixos; [
      sddm
      media
      catppuccin
      noctalia
      umbriel
      font
      files
    ];
    modules.homeManager.indransh =
      {
        lib,
        ...
      }:
      {
        imports = with inputs.self.modules.homeManager; [
          terminal
          editor
          gtk
        ];
        home = {
          username = lib.mkDefault "indransh";
          homeDirectory = lib.mkDefault "/home/indransh";
          stateVersion = "26.11";
          shell.enableZshIntegration = true;
        };
        programs.home-manager.enable = true;
      };
  };
}
