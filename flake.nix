{
  description = "os, but in effekt";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    effekt-nix = {
      url = "github:jiribenes/effekt-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, effekt-nix }:
    let
      systems = [ "x86_64-linux" ];
      forAllSystems = nixpkgs.lib.genAttrs systems;

      effektConfig = {
        version = null;
        backends = bs: [ bs.llvm ];
      };
    in {
      devShells = forAllSystems (system:
        let
          pkgs = import nixpkgs { inherit system; };
          effekt-lib = effekt-nix.lib.mkLib pkgs;
        in {
          default = effekt-lib.mkDevShell {
            effekt = effekt-lib.getEffekt effektConfig;
            inherit (effektConfig) backends;
            packages = with pkgs; [
              gnumake
              nasm
              gptfdisk
              mtools
              xorriso
              curl
              unzip
              qemu_kvm
              imagemagick
            ];
            hardeningDisable = [ "all" ];
          };
        });
    };
}
