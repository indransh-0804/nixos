{inputs, ...}:{
  flake.modules.nixos.hardware = {lib, ...}: { 
  imports = with inputs.self.modules.nixos; [
      audio
      amd
      network
      bluetooth
      battery
  ];
    services = {
    fstrim.enable = lib.mkDefault true;
    power-profiles-daemon.enable = true;
    upower.enable = true;
    };
    zramSwap.enable = true;
    hardware.asus.battery.chargeUpto = 70;
                    };
		    }

