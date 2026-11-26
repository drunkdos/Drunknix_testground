{
  hostname = "Drunkstop";
  system = "x86_64-linux";
  primaryUser = "drunk";
  users.drunk = (import ../../users/drunk/vars.nix) // {
    extraGroups = [ "networkmanager" "wheel" "audio" "copyparty" "drunkserver" "adbusers" ];
    homeModules = [
      ../../users/drunk/home.nix
      ./home.nix
    ];
  };
}
