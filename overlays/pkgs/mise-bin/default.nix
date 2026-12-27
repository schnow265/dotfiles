inputs: final: prev: {
  mise = final.callPackage ./mise.nix { inherit inputs; };
}
