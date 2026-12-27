{ config, pkgs, ... }:

{
  imports = [
    ./audio.nix
    ./bluetooth.nix
    ./browsers.nix
    ./email.nix
    ./fonts.nix
    ./gaming.nix
    # ./gnome.nix
    ./hibernation.nix
    ./hyprland.nix
    ./kanata.nix
    ./networking.nix
    # ./niri.nix
    ./noctalia.nix
    ./storage.nix
    ./umbriel.nix
    ./virtualisation.nix
    ./yami.nix
  ];
}
