{
  config,
  lib,
  pkgs,
  ...
}:

{
  environment.systemPackages = with pkgs; [
    godef
    go
    gopls
    gotools
    gomodifytags
    gotests
    gore
    golangci-lint
    delve
    bootdev-cli
  ];

  nixpkgs.overlays = [
    (final: prev: {
      bootdev-cli = prev.bootdev-cli.overrideAttrs (previousAttrs: rec {
        version = "latest";
        src = prev.fetchFromGitHub {
          owner = "bootdotdev";
          repo = "bootdev";
          rev = "v1.33.1";
          hash = "sha256-6G6Dn43eDqqYpP27AuXKgVU+zasernfnT4acZdmwwDc=";
        };
      });
    })
  ];
}
