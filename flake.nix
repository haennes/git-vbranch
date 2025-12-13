{
  description = "git vbranch - merge topic branches easily";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs";
  };

  outputs =
    { nixpkgs, ... }:
    let
      pkgs = nixpkgs.legacyPackages.x86_64-linux;
    in
    {

      packages.x86_64-linux = rec {
        vbranch = pkgs.callPackage ./package.nix { };
        default = vbranch;
      };
      formatter.x86_64-linux = pkgs.nixfmt-rfc-style;
    };
}
