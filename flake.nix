{
  description = "Floating-window placement and scratchpad controller for Niri and niriusd";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs =
    { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
      niriFloatCtl = pkgs.stdenv.mkDerivation {
        pname = "niri-float-ctl";
        version = "0.1.0";
        src = ./src;

        nativeBuildInputs = [ pkgs.pkg-config ];
        buildInputs = [ pkgs.jansson ];

        dontConfigure = true;

        buildPhase = ''
          runHook preBuild
          cc -O2 -std=c11 -Wall -Wextra -Werror \
            -I. main.c ipc.c state.c \
            $(pkg-config --cflags --libs jansson) -lm \
            -o niri-float-ctl
          runHook postBuild
        '';

        installPhase = ''
          runHook preInstall
          install -Dm755 niri-float-ctl "$out/bin/niri-float-ctl"
          runHook postInstall
        '';

        meta = {
          description = "Floating-window placement and scratchpad controller for Niri and niriusd";
          license = pkgs.lib.licenses.mit;
          mainProgram = "niri-float-ctl";
          platforms = pkgs.lib.platforms.linux;
        };
      };
    in
    {
      packages.${system} = {
        default = niriFloatCtl;
        niri-float-ctl = niriFloatCtl;
      };

      overlays.default = _: _: {
        niri-float-ctl = self.packages.${system}.default;
      };

      checks.${system} = {
        default = pkgs.runCommand "niri-float-ctl-tests" { } ''
          ${pkgs.lib.getExe pkgs.python3} ${./tests/niri-float-ctl-test.py} \
            ${pkgs.lib.getExe niriFloatCtl} \
            | ${pkgs.gnugrep}/bin/grep -Fqx "NIRI_FLOAT_CTL_TESTS_PASSED"
          touch "$out"
        '';
        formatting = pkgs.runCommand "niri-float-ctl-formatting" { } ''
          ${pkgs.nixfmt}/bin/nixfmt --check ${./flake.nix}
          touch "$out"
        '';
      };

      formatter.${system} = pkgs.nixfmt;
    };
}
