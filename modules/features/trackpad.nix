{ inputs, ... }: {
  flake-file.inputs.edgepad = {
    url = "github:assembledev/edgepad";
    inputs.nixpkgs.follows = "nixpkgs";
  };

  flake.modules.nixos.trackpad = { pkgs, ... }: {
    imports = [ inputs.edgepad.nixosModules.default ];
    home-manager.sharedModules = [ inputs.self.modules.homeManager.trackpad ];
    services.edgepad.enable = true;

    boot.kernelModules = [ "uinput" ];

    services.udev.packages = [
      (pkgs.writeTextDir "lib/udev/rules.d/70-edgepad.rules" ''
        SUBSYSTEM=="input", KERNEL=="event*", ENV{ID_INPUT_TOUCHPAD}=="1", TAG+="uaccess"
        SUBSYSTEM=="misc", KERNEL=="uinput", OPTIONS+="static_node=uinput", TAG+="uaccess"
      '')
    ];
  };

  flake.modules.homeManager.trackpad = {
    imports = [ inputs.edgepad.homeManagerModules.default ];

    services.edgepad = {
      enable = true;
      sliders = [
        {
          zone = "left";
          up = [
            "wpctl"
            "set-volume"
            "-l"
            "0.95"
            "@DEFAULT_AUDIO_SINK@"
            "5%+"
          ];
          down = [
            "wpctl"
            "set-volume"
            "@DEFAULT_AUDIO_SINK@"
            "5%-"
          ];
        }
        {
          zone = "right";
          up = [
            "brightnessctl"
            "set"
            "5%+"
          ];
          down = [
            "brightnessctl"
            "set"
            "5%-"
          ];
        }
        {
          zone = "top";
          step = 0.03;
          left = [
            "playerctl"
            "position"
            "5-"
          ];
          right = [
            "playerctl"
            "position"
            "5+"
          ];
        }
      ];
      gestures = [
        {
          zone = "left";
          direction = "tap";
          action = [
            "wpctl"
            "set-mute"
            "@DEFAULT_AUDIO_SINK@"
            "toggle"
          ];
        }
        {
          zone = "top";
          direction = "tap";
          action = [
            "playerctl"
            "play-pause"
          ];
        }
      ];
    };
  };
}
