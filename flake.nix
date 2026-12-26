{
  description = "my nixos configs";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    nixpkgs-stable.url = "github:Nixos/nixpkgs/nixos-25.05";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    noctalia = {
      url = "github:noctalia-dev/noctalia-shell";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    yami = {
      url = "github:Trendorin/yami";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    umbriel.url = "github:noctalia-dev/umbriel/cachix";

    hyprland.url = "github:hyprwm/Hyprland";

    compose2nix = {
      url = "github:aksiksi/compose2nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixflix = {
      url = "github:kiriwalawren/nixflix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    cdl-stats.url = "github:CodyBense/cdl-stats";
    goeather.url = "github:CodyBense/goeather";
    project-create.url = "github:CodyBense/project-create";
    environment-tracker-darwin.url = "github:CodyBense/environment-tracker-darwin";

    # oxwm = {
    #   url = "github:tonybanters/oxwm";
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };
  };

  outputs =
    {
      self,
      nixpkgs,
      home-manager,
      hyprland,
      cdl-stats,
      goeather,
      project-create,
      umbriel,
      environment-tracker-darwin,
      sops-nix,
      nixflix,
      yami,
      # oxwm,
      ...
    }@inputs:
    let
      system = "x86_64-linux";
      username = "cody";
      overlays = [
      ];
    in
    {
      nixosConfigurations = {
        "revan" = nixpkgs.lib.nixosSystem {
          specialArgs = {
            inherit system;
            inherit inputs;
            inherit username;
          };
          modules = [
            ./hosts/revan/configuration.nix
            ./modules/desktop/noctalia.nix
            sops-nix.nixosModules.sops
            yami.nixosModules.default
            # oxwm.nixosModules.default
            # {
            #   services.xserver = {
            #     enable = true;
            #     displayManager.startx.enable = true;
            #     windowManager.oxwm.enable = true;
            #   };
            # }
            home-manager.nixosModules.home-manager
            {
              home-manager.extraSpecialArgs = {
                inherit inputs;
                inherit username;
              };
              home-manager.useGlobalPkgs = true;
              home-manager.useUserPackages = true;
              home-manager.backupFileExtension = "backup";
              home-manager.users."cody" = ./modules/home-manager;
            }
          ];
        };
      };
      nixosConfigurations = {
        "anakin" = nixpkgs.lib.nixosSystem {
          specialArgs = {
            inherit system;
            inherit inputs;
            inherit username;
          };
          modules = [
            ./hosts/anakin/configuration.nix
            ./modules/desktop/noctalia.nix
            sops-nix.nixosModules.sops
            home-manager.nixosModules.home-manager
            {
              home-manager.extraSpecialArgs = {
                inherit inputs;
                inherit username;
              };
              home-manager.useGlobalPkgs = true;
              home-manager.useUserPackages = true;
              home-manager.backupFileExtension = "backup";
              home-manager.users."cody" = ./modules/home-manager;
            }
          ];
        };
      };
      nixosConfigurations = {
        "pikachu" = nixpkgs.lib.nixosSystem {
          specialArgs = {
            inherit system;
            inherit inputs;
            inherit username;
          };
          modules = [
            ./hosts/pikachu/configuration.nix
            home-manager.nixosModules.home-manager
            {
              home-manager.extraSpecialArgs = {
                inherit inputs;
                inherit username;
              };
              home-manager.useGlobalPkgs = true;
              home-manager.useUserPackages = true;
              home-manager.backupFileExtension = "backup";
              home-manager.users.${username} = ./modules/home-manager;
            }
          ];
        };
      };
      nixosConfigurations = {
        "maul" = nixpkgs.lib.nixosSystem {
          specialArgs = {
            inherit system;
            inherit inputs;
            inherit username;
          };
          modules = [
            ./hosts/maul/configuration.nix
            goeather.nixosModules.default
            environment-tracker-darwin.nixosModules.default
            nixflix.nixosModules.default
            home-manager.nixosModules.home-manager
            {
              home-manager.extraSpecialArgs = {
                inherit inputs;
                inherit username;
              };
              home-manager.useGlobalPkgs = true;
              home-manager.useUserPackages = true;
              home-manager.backupFileExtension = "backup";
              home-manager.users.${username} = ./modules/home-manager;
            }
          ];
        };
      };
    };
}
