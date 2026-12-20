{
  description = "Home Manager configuration";

  outputs =
    {
      ...
    }@args:
    let
      inputs = (import ./.tack) { overrides = args.tackOverrides or { }; };
      mkHome =
        {
          system,
          username,
          modules,
          extraSpecialArgs ? { },
        }:
        let
          stablePkgs = inputs.nix-stable.legacyPackages.${system};
          mainlinePkgs = inputs.nix-mainline.legacyPackages.${system};
        in
        inputs.home-manager.lib.homeManagerConfiguration {
          pkgs = import inputs.nix-unstable {
            inherit system;
          };

          modules = [
            ./homes/common.nix
            ./apps/sets/git.nix
            ./apps/editors/nvim
            #./apps/dev/mise.nix
            ./apps/sets/shell_tools.nix

            # meta file where nonfrees get registered
            ./apps/nonfree/nonfree.nix
          ]
          ++ modules;

          extraSpecialArgs = {
            enableGuiTools = false;
            agenticTools = false;
            advancedTools = false;
            enableMiseInstall = true;
            aiAdditions = false; # funny haha ai stuff.

            inherit
              inputs
              username
              system
              stablePkgs
              mainlinePkgs
              ;
          }
          // extraSpecialArgs;
        };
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
            ./apps/dev/langs/nix.nix
            ./apps/aria2.nix
            ./apps/yt-dlp.nix

            ./apps/nonfree/obsidian.nix
          ];
          extraSpecialArgs = {
            enableGuiTools = true;
            agenticTools = false;
            aiAdditions = true;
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
    };
}
