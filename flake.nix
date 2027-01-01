{
  description = "Home Manager configuration";

  outputs =
    {
      ...
    }@args:
    let
      tack = import ./.tack;
      overrides = args.tackOverrides or { };
      pins = tack { inherit overrides; };

      # tack's `fetch` pins are bare store paths, but nvf-nix reads
      # `neovim.shortRev` like on a `flake = false` flake input, so add it back
      neovim = {
        outPath = pins.neovim;
        shortRev = builtins.substring 0 7 pins._meta.neovim.rev;
      };

      inputs = tack { overrides = { inherit neovim; } // overrides; };
      inherit (inputs.nixpkgs) lib;

      mkHome =
        {
          system,
          username,
          modules,
          extraSpecialArgs ? { },
        }:
        inputs.home-manager.lib.homeManagerConfiguration {
          pkgs = import inputs.nixpkgs {
            inherit system;
          };

          modules = [
            ./overlays

            ./homes/common.nix
            ./apps/sets/git.nix
            inputs.nvf-nix.homeModules.default
            ./apps/editors/neovide.nix
            ./apps/sets/mise.nix
            ./apps/sets/shell_tools.nix

            # meta file where nonfrees get registered
            ./apps/nonfree/nonfree.nix
          ]
          ++ modules;

          extraSpecialArgs = {
            enableGuiTools = false;
            enableMiseInstall = true;

            inherit
              inputs
              username
              system
              ;
          }
          // extraSpecialArgs;
        };

      supportedSystems = [
        "x86_64-linux"
        "aarch64-linux"
        "aarch64-darwin"
      ];

      forEachSupportedSystem = f: lib.genAttrs supportedSystems (system: f { inherit system; });
    in
    {
      homeConfigurations = {
        "scaletto" = mkHome {
          system = "aarch64-darwin";
          username = "scaletto";
          modules = [
            ./homes/macpro.nix
            ./apps/sets/markdown.nix
            ./apps/editors/zed.nix
            ./apps/aria2.nix
            ./apps/yt-dlp.nix

            ./apps/nonfree/obsidian.nix
          ];
          extraSpecialArgs = {
            enableGuiTools = true;
          };
        };
        "schnow265" = mkHome {
          system = "x86_64-linux";
          username = "schnow265";
          modules = [
            ./homes/steamdeck.nix
          ];

          extraSpecialArgs = {
            enableGuiTools = true;
          };
        };
        # "lite" user profile.
        "scal" = mkHome {
          system = "x86_64-linux";
          username = "scal";
          modules = [
            ./homes/lite.nix
          ];
          extraSpecialArgs = { };
        };
        # the aarch64-linux one
        "sn0w" = mkHome {
          system = "aarch64-linux";
          username = "sn0w";
          modules = [
            ./homes/lite.nix
          ];
          extraSpecialArgs = {
            enableMiseInstall = false;
          };
        };
      };

      # Tools for working on this repo: `nix develop`
      devShells = forEachSupportedSystem (
        { system }:
        let
          pkgs = inputs.nixpkgs.legacyPackages.${system};
        in
        {
          default = pkgs.mkShellNoCC {
            packages = [
              (inputs.nvf-nix.lib.mkNeovim {
                inherit system;
                path = ./.nvim;
              })
            ];
          };
        }
      );
    };
}
