
  { pkgs, src }:

  pkgs.buildNpmPackage {
    pname = "serie-roulette";
    version = "0.1.0";

    inherit src;

    npmDepsHash = pkgs.lib.fakeHash;
    npmBuildScript = "build";

    nativeBuildInputs = [ pkgs.makeWrapper ];

    installPhase = ''
      runHook preInstall

      mkdir -p $out/lib/serie-roulette
      cp -r dist server.mjs $out/lib/serie-roulette/

      makeWrapper ${pkgs.nodejs_22}/bin/node $out/bin/serie-roulette \
        --add-flags "$out/lib/serie-roulette/server.mjs"

      runHook postInstall
    '';
  }