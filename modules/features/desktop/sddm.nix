{ inputs, ... }:
{
  flake-file.inputs.qylock.url = "github:Darkkal44/qylock";

  flake.modules.nixos.desktop = {
    imports = [ inputs.qylock.nixosModules.default ];
    services.displayManager.sddm = {
      enable = true;
      wayland.enable = true;
    };
    programs.qylock = {
      enable = true;
      theme = "clockwork/orbital"; # any directory name under themes/
      sddm.enable = true;
      quickshell.enable = false;
      themeOptions = {
        clockwork.orbital = {
          themeMode = "dark";
          enableWindup = true;
        };
      };
    };
  };
}
