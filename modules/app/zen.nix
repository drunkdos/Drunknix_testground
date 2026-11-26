{ inputs, pkgs, ... }:

{
  environment.systemPackages = [
    inputs.zen-browser.packages.${pkgs.system}.default
    (pkgs.wrapFirefox inputs.zen-src.packages.${pkgs.system}.zen-bonsai-browser-unwrapped { })
  ];
}
