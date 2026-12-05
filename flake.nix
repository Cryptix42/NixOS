{
  description = "A simple NixOS flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    nixpkgs-stable.url = "github:NixOS/nixpkgs/nixos-26.05";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    noctalia = {  url = "github:noctalia-dev/noctalia";  };
    zen-browser = {
      url = "github:youwen5/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    noctalia-greeter = {
      url = "github:noctalia-dev/noctalia-greeter";
    };
    luciole.url = "github:noctalia-dev/luciole";
    umbriel.url = "git+https://github.com/noctalia-dev/umbriel";
    nix-minecraft.url = "github:Infinidoge/nix-minecraft";

    xwayland-satellite.url = "github:Supreeeme/xwayland-satellite";
    xwayland-satellite.inputs.nixpkgs.follows = "nixpkgs";

  };
  
  outputs = inputs@{ self, nixpkgs, nixpkgs-stable, xwayland-satellite, ... }:
    let
      stable = import nixpkgs-stable { inherit system; };
      beam = stable.beam.packages.erlang_27;
      system = "x86_64-linux";
      mkHost = hostPath: nixpkgs.lib.nixosSystem {
        modules = [ hostPath {nixpkgs.overlays = [ self.overlays.default ];} ];
        specialArgs = { inherit self inputs stable beam; };
      };
    in {
      nixosConfigurations = {
        Seraphim = mkHost ./hosts/seraphim/default.nix; 
        Nephilim = mkHost ./hosts/nephilim/default.nix;
        AinSoph = mkHost ./hosts/ain_soph/default.nix;
      };

      overlays.default = final: prev: {
        nyxt = final.callPackage ./pkgs/nyxt/package.nix { };
      };
    # lets `nix build .#nyxt` keep working for testing updates
      packages.x86_64-linux.nyxt =
        (import nixpkgs {
          system = "x86_64-linux";
          overlays = [ self.overlays.default ];
        }).nyxt;
    };
}
