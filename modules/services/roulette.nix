{ inputs, ... }:

{
  imports = [ inputs.serie-roulette.nixosModules.default ];

  services.serieRoulette = {
    enable = true;
    port = 9010;
    host = "127.0.0.1";
    openFirewall = false;
    environmentFile = "/home/drunk/.ssh/serie-roulette.env";
  };

  services.caddy = {
    virtualHosts."serie.drunk.ddns.net".extraConfig = ''
        reverse_proxy 127.0.0.1:9010
            header {
        X-Content-Type-Options nosniff
        X-Frame-Options DENY
        Referrer-Policy strict-origin-when-cross-origin
        }
    '';
    };
}
