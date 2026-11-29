{
  inputs ? import ./.tack,
  personalInputs ? import ./pins/personal/.tack,
  revision ? null,
  hosts ? import ./hosts,
}: let
  inherit (inputs.nixpkgs) lib;
  overlays = import ./overlays {inherit inputs;};
  machineLib = import ./lib/machineLib.nix {inherit lib;};
  forHosts = kind: build:
    builtins.mapAttrs (_: host: build {
      inherit host overlays machineLib revision;
      inputs = inputs // lib.optionalAttrs (host.personalPins or false) {
        personal = personalInputs;
      };
    }) (lib.filterAttrs (_: host: host.kind == kind) hosts);
in {
  darwinConfigurations = forHosts "darwin" (import ./lib/mkDarwinHost.nix);
  homeConfigurations = forHosts "home" (import ./lib/mkHomeConfig.nix);
}
