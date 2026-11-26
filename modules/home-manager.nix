{ hostSettings, inputs, lib, pkgs-unstable, userSettingsByName, ... }:

{
  imports = [
    inputs.home-manager.nixosModules.home-manager
  ];

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    backupFileExtension = "diocaneimpestato";
    extraSpecialArgs = {
      inherit inputs hostSettings pkgs-unstable userSettingsByName;
    };
    users = lib.mapAttrs (username: user: {
      _module.args.userSettings = userSettingsByName.${username};
      imports = user.homeModules;
    }) hostSettings.users;
  };
}
