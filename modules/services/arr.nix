{ config, pkgs, pkgs-unstable, ... }:
{
  users.users.drunkserver = {
    isSystemUser = true;
    group = "drunkserver";
    description = "Utente dedicato per la suite Servarr e qBittorrent";
    # Impedisce il login interattivo per maggiore sicurezza
    shell = "/run/current-system/sw/bin/nologin";
    # Aggiungi l'utente al gruppo mediaaccess per i permessi di I/O
    extraGroups = [ "mediaaccess" "copyparty"];
  };

  users.groups.drunkserver = {};

  imports = [
    ../animesaturn.nix
  ];

  programs.animesaturn-downloader.enable = true;

  services.prowlarr = {
    enable = true;
    package = pkgs-unstable.prowlarr;
    openFirewall = false;
  };

  services.sonarr = {
    enable = true;
    openFirewall = false;
    user = "drunkserver";
    group = "drunkserver";
  };

  services.radarr = {
    enable = true;
    openFirewall = false;
    user = "drunkserver";
    group = "drunkserver";
  };

  services.lidarr = {
    enable = true;
    openFirewall = false;
    user = "drunkserver";
    group = "drunkserver";
    };

  services.bazarr = {
    enable = true;
    openFirewall = false;
    user = "drunkserver";
    group = "drunkserver";
    };

  services.seerr = {
    enable = true;
    openFirewall = false;
  };

  services.qbittorrent = {
    enable = true;
    openFirewall = false;
    user = "drunkserver";
    group = "drunkserver";
    };

  services.jackett = {
    enable = true;
    package = pkgs-unstable.jackett;
    openFirewall = false;
    user = "drunkserver";
    group = "drunkserver";
    port = 9117;
    };

  services.flaresolverr = {
    enable = true;
    openFirewall = false;
  };
}
