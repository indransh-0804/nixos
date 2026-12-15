{ self, inputs, ... }: {

  flake.modules.nixos.filesystem = { config, lib, pkgs, modulesPath, ... }:
{
  imports =
    [ (modulesPath + "/installer/scan/not-detected.nix")
    ];


  fileSystems."/" =
    { device = "/dev/mapper/nixos_root";
      fsType = "btrfs";
      options = [ "subvol=@" "noatime" "compress=zstd" ];
    };


  fileSystems."/home" =
    { device = "/dev/mapper/nixos_root";
      fsType = "btrfs";
      options = [ "subvol=@home" "noatime" "compress=zstd" ];
    };

  fileSystems."/nix" =
    { device = "/dev/mapper/nixos_root";
      fsType = "btrfs";
      options = [ "subvol=@nix" "noatime" "compress=zstd" ];
    };

  fileSystems."/persist" =
    { device = "/dev/mapper/nixos_root";
      fsType = "btrfs";
      options = [ "subvol=@persist" "noatime" "compress=zstd" ];
    };

  fileSystems."/boot" =
    { device = "/dev/disk/by-uuid/D3F0-357D";
      fsType = "vfat";
      options = [ "fmask=0077" "dmask=0077" ];
    };

  swapDevices = [ ];

  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
};
}
