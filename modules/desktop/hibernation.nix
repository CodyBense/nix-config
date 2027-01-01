{
  config,
  lib,
  pkgs,
  ...
}:

{
  powerManagement.enable = true;
  swapDevices = [
    {
      device = "/var/lib/swapfile";
      size = 32 * 1024;
    }
  ];
}
