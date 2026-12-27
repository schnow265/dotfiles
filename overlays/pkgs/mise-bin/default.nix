{ inputs, ... }:
{
  nixpkgs.overlays = [
    (final: prev: {
      mise = final.callPackage ./_mise.nix { inherit inputs; };
    })
  ];
}
