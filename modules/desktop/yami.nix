{
  config,
  lib,
  pkgs,
  inputs,
  ...
}:
{
  imports = [ inputs.yami.nixosModules.default ];

  config = lib.mkIf (config.networking.hostName == "anakin") {
    programs.yami = {
      enable = true;
      loginScreen.enable = false;
    };
    environment.systemPackages = with pkgs; [
      brightnessctl
    ];
  };

}
