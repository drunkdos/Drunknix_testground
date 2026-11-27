{ inputs, pkgs, ... }:

{
  environment.systemPackages = [
    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
    (pkgs.wrapFirefox inputs.zen-src.packages.${pkgs.stdenv.hostPlatform.system}.zen-bonsai-browser-unwrapped { })
  ];
}
