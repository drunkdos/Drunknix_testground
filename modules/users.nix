{ hostSettings, lib, ... }:

{
  users.users = lib.mapAttrs (_: user: {
    isNormalUser = true;
    description = user.name;
    extraGroups = user.extraGroups or [ ];
  }) hostSettings.users;
}
