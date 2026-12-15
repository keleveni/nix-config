{
  description = "Personal Nix config (macOS home-manager)";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, home-manager }: {
    # macOS（Apple Silicon）: home-manager 単体。パッケージのみ管理する
    homeConfigurations."kodai_kumatani_yume" = home-manager.lib.homeManagerConfiguration {
      pkgs = nixpkgs.legacyPackages.aarch64-darwin;
      modules = [
        ./home/common.nix
        ./home/darwin.nix
      ];
    };
  };
}
