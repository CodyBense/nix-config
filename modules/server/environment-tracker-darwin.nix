{ ... }:
{
  services.environment-tracker-darwin = {
    enable = true;
    port = 8001;
    database.name = "darwin";
  };

  networking.firewall.allowedTCPPorts = [ 8001 ];
}
