{inputs, ... }:
{
  flake-file = {
    inputs.nix-cachyos-kernel.url = "github:xddxdd/nix-cachyos-kernel";
    nixConfig = {
      extra-substituters = [ "https://cache.lantian.pub/lantian" ];
      extra-trusted-public-keys = [ "lantian:WVGO7vsRMSEN+h7Lp7kv6SAmrkEXgUGbbXm7jMDjBuQ=" ];
    };
  };
  flake.modules.nixos.kernel =
  {
    config,
    pkgs,
    lib,
    ...
  }: {
    nixpkgs.overlays = [ inputs.nix-cachyos-kernel.overlays.pinned ];
    boot = {
      initrd = {
        availableKernelModules = ["xhci_pci" "ahci" "nvme" "usb_storage" "sd_mod"];
        kernelModules = ["dm-snapshot" "cryptd" "tcp_bbr" "ntsync" ];
      };
      kernelPackages = pkgs.cachyosKernels.linuxPackages-cachyos-bore-lto-zen4;
      kernelModules = ["kvm-amd"];
      extraModulePackages = [];
    };
    nixpkgs.config.allowUnfree = true;
    nix.settings = {
      substituters = [
        "https://cache.lantian.pub/lantian"
      ];
      trusted-public-keys = [
        "lantian:WVGO7vsRMSEN+h7Lp7kv6SAmrkEXgUGbbXm7jMDjBuQ="
      ];
    };
  };
}
