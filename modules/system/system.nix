{ inputs, ... }: {
  flake.modules.nixos.system = { pkgs, ... }: {
    imports = with inputs.self.modules.nixos; [
      boot
      kernel
      security
      location
      nix
    ];
    services = {
      dbus.enable = true;
      gnome.gnome-keyring.enable = true;
      gvfs.enable = true;
    };
    programs = {
      firefox.enable = true;
      fish.enable = true;
      dconf.enable = true;
    };
    environment.systemPackages = with pkgs; [
      kitty
      sops
      age
      wget
      wl-clipboard
      btop
      powertop
      exfatprogs
      btrfs-progs
      mpv
      brightnessctl
      pavucontrol
      playerctl
      bluez
      blueman
      spotify
      python3
      libnotify
    ];
  };
}
