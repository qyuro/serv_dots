{
  description = "4uall-serv config";

  inputs = {
    # Stable NixOS
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

    # Unstable packages
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixvim = {
      url = "github:nix-community/nixvim";
      # inputs.nixpkgs.follows = "nixpkgs";
    };

    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    continuwuity = {
      url = "git+https://forgejo.ellis.link/continuwuation/continuwuity";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-cachyos-kernel.url = "github:xddxdd/nix-cachyos-kernel/release";
  };

  outputs =
    {
      self,
      nixpkgs,
      nixpkgs-unstable,
      nixvim,
      home-manager,
      sops-nix,
      continuwuity,
      nix-cachyos-kernel,
      ...
    }@inputs:

    let
      system = "x86_64-linux";

      # Stable package set
      stable = import nixpkgs {
        inherit system;
        config.allowUnfree = true;
      };

      # Unstable package set
      unstable = import nixpkgs-unstable {
        inherit system;
        config.allowUnfree = true;
      };

    in
    {
      nixosConfigurations."4uall-serv" = nixpkgs.lib.nixosSystem {
        inherit system;

        # Pass arguments to NixOS modules
        specialArgs = {
          inherit
            inputs
            system
            stable
            unstable
            ;
        };

        modules = [
          {
            nixpkgs.config.allowUnfree = true;
            nixpkgs.overlays = [
              nix-cachyos-kernel.overlays.default
            ];
          }

          ./4uall-serv/configuration.nix

          sops-nix.nixosModules.sops
          home-manager.nixosModules.home-manager
          {
            home-manager.sharedModules = [
              nixvim.homeModules.nixvim
            ];

            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;

            home-manager.extraSpecialArgs = {
              inherit
                inputs
                stable
                unstable
                system
                ;
            };

            home-manager.users.pidor = import ./4uall-serv/modules/home/default.nix;
            #{
            #              imports = [./4uall-serv/modules/home/default.nix];
            #	       home = {
            #            username = "pidor";
            #             homeDirectory = "/home/pidor";
            #              stateVersion="26.11";
            #              };
            #              programs.home-manager.enable = true;
            #            };
          }
        ];
      };
    };
}
