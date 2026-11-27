{ config, lib, pkgs, pkgs-unstable, ... }:

{
 services.jellyfin = {
    enable = true;
    openFirewall = false;
    user = "drunkserver";
    group = "drunkserver";
  };
  environment.systemPackages = [
    pkgs.jellyfin
    pkgs.jellyfin-web
    pkgs.jellyfin-ffmpeg
  ];
}
