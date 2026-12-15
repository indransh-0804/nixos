{
  flake.modules.nixos.boot = { lib, ...}:{
    boot = {
      initrd = {
        luks.devices."nixos_root" = {
          device = "/dev/disk/by-label/NIXOS_LUKS";
          keyFile = "/etc/luks.key";
        };
        secrets = {
          "/etc/luks.key" = "/etc/luks.key";
        };
      };
      loader = {
        systemd-boot.enable = lib.mkDefault false;
        limine = {
          enable = true;
          resolution = "1920X1200X32";
          efiSupport = true;
          secureBoot.enable = false;
          maxGenerations = 5;
        };
        efi = {
          canTouchEfiVariables = true;
          efiSysMountPoint = "/boot";
        };
      };
      tmp.cleanOnBoot = true;
      plymouth = {
        enable = true;
      };
    };
  };
}
