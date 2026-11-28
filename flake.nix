{
  description = "DrunkNix flake";

  inputs = {
    nixpkgs.url = "nixpkgs/nixos-26.05";
    nixpkgs-unstable.url = "nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    stylix = {
      url = "github:danth/stylix/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-flatpak.url = "github:gmodena/nix-flatpak/latest";
    aerothemeplasma-nix = {
      url = "github:nyakase/aerothemeplasma-nix/26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    zen-browser.url = "github:0xc000022070/zen-browser-flake";
    zen-src.url = "github:joegoldin/zen-bonsai-browser/dev";
    copyparty.url = "github:9001/copyparty";

    noctalia = {
      url = "github:noctalia-dev/noctalia";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    umbriel.url = "git+https://github.com/noctalia-dev/umbriel";

    nix-craftapps = {
      url = "github:olafkfreund/nix-craftapps";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    serie-roulette = {
      url = "github:drunkdos/Serie-Roulette";
      inputs.nixpkgs.follows = "nixpkgs";
    };

  };

  outputs = inputs@{
    nixpkgs,
    nixpkgs-unstable,
    ...
  }:
  let
    lib = nixpkgs.lib;

    hosts = {
      Drunknix = import ./host/Drunknix/vars.nix;
      Drunkstop = import ./host/Drunkstop/vars.nix;
    };

    mkPkgs = source: system:
      import source {
        inherit system;
        config = {
          allowUnfree = true;
          allowUnfreePredicate = _: true;
        };
      };

    mkUserSettings = pkgs: user: {
      inherit (user) name username theme polarity;
      email = user.email or null;
      font = if user ? font then user.font.name else null;
      fontPkg = if user ? font then lib.getAttrFromPath user.font.packagePath pkgs else null;
      cursor = if user ? cursor then user.cursor.name else null;
      cursorPkg = if user ? cursor then lib.getAttrFromPath user.cursor.packagePath pkgs else null;
      cursorSize = if user ? cursor then user.cursor.size else null;
    };

    mkHost = hostName: hostSettings:
      let
        pkgs = mkPkgs nixpkgs hostSettings.system;
        pkgs-unstable = mkPkgs nixpkgs-unstable hostSettings.system;
        userSettingsByName = lib.mapAttrs (_: mkUserSettings pkgs) hostSettings.users;
        userSettings = userSettingsByName.${hostSettings.primaryUser};
        hostDir = ./host + "/${hostName}";
      in
      lib.nixosSystem {
        system = hostSettings.system;

        specialArgs = {
          inherit inputs hostSettings pkgs-unstable userSettings userSettingsByName;
        };

        modules = [
          (hostDir + "/configuration.nix")
        ];
      };
  in
  {
    nixosConfigurations = lib.mapAttrs mkHost hosts;
  };
}
