{
  hostname = "Drunk_nix";
  system = "x86_64-linux";
  primaryUser = "drunk";
  users = {
    drunk = (import ../../users/drunk/vars.nix) // {
      extraGroups = [ "networkmanager" "wheel" "openrazer" "audio" ];
      homeModules = [
        ../../users/drunk/home.nix
        ./home.nix
      ];
    };

    mino = (import ../../users/mino/vars.nix) // {
      extraGroups = [ "networkmanager" ];
      homeModules = [
        ../../users/mino/home.nix
      ];
    };
  };
}
