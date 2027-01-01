{
  config,
  lib,
  pkgs,
  ...
}:

{
  boot.initrd.systemd.enable = true;
  powerManagement.enable = true;
  swapDevices = [
    {
      device = "/var/lib/swapfile";
      size = 32 * 1024;
    }
  ];
}
