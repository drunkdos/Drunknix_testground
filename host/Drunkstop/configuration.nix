# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ inputs, config, hostSettings, lib, pkgs, pkgs-unstable, userSettings, ... }:
{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
      ../../modules/home-manager.nix
      ../../modules/users.nix
      ../../modules/hardware/nvidia.nix
      ../../modules/hardware/nfc.nix
      #desktopManager
      ../../modules/wm/umbriel.nix
      ../../modules/wm/sddm.nix
     ../../modules/style/stylix.nix
      #App
      ../../modules/app/packages.nix
      ../../modules/app/shell.nix
      ../../modules/app/flatpak.nix
      ../../modules/app/games.nix
      ../../modules/app/android.nix
      ../../modules/app/artcraft.nix
      #Services
      ../../modules/nh.nix
      ../../modules/xdg-mime.nix
      ../../modules/services/caddy.nix
      ../../modules/services/arr.nix
      ../../modules/services/homer.nix
      ../../modules/services/jellyfin.nix
      ../../modules/services/copyparty.nix
      ../../modules/services/roulette.nix
      ../../modules/services/sunshine.nix
      ../../modules/services/hamachi.nix
      ../../modules/services/gameserver.nix
      ../../modules/services/podman.nix
      ];

  fileSystems."/mnt/copyparty" = {
      device = "/dev/disk/by-uuid/dfd43c2f-1b25-45a9-bdc1-7d12ee6d6885";
      fsType = " btrfs";
    };
#  nixpkgs.config.permittedInsecurePackages = ["mbedtls-2.28.10"];



#nix Settings
  nixpkgs.config.allowUnfree = true;
  nix.settings.experimental-features = [ "nix-command" "flakes"];
  hardware.enableAllFirmware = true;
  hardware.bluetooth.enable = true;

  hardware.opentabletdriver={
    enable = true;
    daemon.enable = true;
  };

  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = hostSettings.hostname;
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Enable networking
  networking.networkmanager.enable = true;
  networking = {
    firewall = {
      enable = true;
      allowedTCPPorts = [ 4682 7777 8091];
      allowedUDPPorts = [ 4692 9];
      };
    interfaces = {
      enp42s0 = {
        wakeOnLan.enable = true;
      };
    };
  };
  # Set your time zone.
  time.timeZone = "Europe/Rome";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "it_IT.UTF-8";
    LC_IDENTIFICATION = "it_IT.UTF-8";
    LC_MEASUREMENT = "it_IT.UTF-8";
    LC_MONETARY = "it_IT.UTF-8";
    LC_NAME = "it_IT.UTF-8";
    LC_NUMERIC = "it_IT.UTF-8";
    LC_PAPER = "it_IT.UTF-8";
    LC_TELEPHONE = "it_IT.UTF-8";
    LC_TIME = "it_IT.UTF-8";
  };

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "us";
    variant = "intl";
  };

  # Configure console keymap
  console.keyMap = "us-acentos";

  # Enable CUPS to print documents.
  services.printing.enable = true;


  # Enable touchpad support (enabled default in most desktopManager).
  # services.xserver.libinput.enable = true;


  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = [
  pkgs-unstable.freerdp
  ];



  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "25.05"; # Did you read the comment?

}
