{
  config,
  lib,
  pkgs,
  ...
}:

{
  imports = [
    # ./actual.nix
    ./databases.nix
    ./environment-tracker-darwin.nix
    # ./freshrss.nix
    ./goeather.nix
    # ./grocy.nix
    ./home-assistant/docker-compose.nix
    ./immich.nix
    ./minecraft.nix
    ./n8n.nix
    ./netbird.nix
    ./nextcloud.nix
    # ./n8n/docker-compose.nix
    # ./nixarr.nix
    ./ollama.nix
    ./pihole/docker-compose.nix
    ./samba.nix
    ./syncthing.nix
    ./tailscale.nix
    # ./vaultwarden.nix
  ];

  environment.systemPackages = with pkgs; [
    wakeonlan
  ];

}
