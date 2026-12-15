{
  flake.modules.nixos.amd = { lib, pkgs, ... }: {

  hardware = {
    cpu.amd.updateMicrocode = lib.mkDefault true;
    enableAllFirmware = true;
    enableRedistributableFirmware = true;
    amdgpu.initrd.enable = true;
    graphics = {
      enable = true;
      enable32Bit = true;
    };
  };
  boot.kernelParams = [ "amd_pstate=active" ];
};
}
