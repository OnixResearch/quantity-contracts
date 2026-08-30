{
  description = "Nickel quantity authoring contracts";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    systems.url = "github:nix-systems/default-linux";
  };

  outputs =
    {
      self,
      nixpkgs,
      systems,
    }:
    let
      eachSystem =
        function: nixpkgs.lib.genAttrs (import systems) (system: function nixpkgs.legacyPackages.${system});
    in
    {
      checks = eachSystem (pkgs: {
        quantity-contracts =
          pkgs.runCommand "quantity-contracts-check"
            {
              nativeBuildInputs = [ pkgs.nickel ];
            }
            ''
              cp -R ${self} source
              chmod -R u+w source
              cd source

              nickel format --check contracts/*.ncl fixtures/valid/*.ncl fixtures/invalid/*.ncl
              nickel typecheck contracts/quantity.ncl

              for fixture in fixtures/valid/*.ncl; do
                nickel export --format json "$fixture" > /dev/null
              done

              for fixture in fixtures/invalid/*.ncl; do
                if nickel export --format json "$fixture" > /dev/null 2>&1; then
                  echo "invalid quantity fixture unexpectedly passed: $fixture" >&2
                  exit 1
                fi
              done

              touch "$out"
            '';
      });

      devShells = eachSystem (pkgs: {
        default = pkgs.mkShell {
          packages = [ pkgs.nickel ];
        };
      });

      formatter = eachSystem (
        pkgs:
        pkgs.writeShellApplication {
          name = "quantity-contracts-format";
          runtimeInputs = [
            pkgs.nickel
            pkgs.nixfmt
          ];
          text = ''
            nixfmt flake.nix
            nickel format contracts/*.ncl fixtures/valid/*.ncl fixtures/invalid/*.ncl
          '';
        }
      );
    };
}
