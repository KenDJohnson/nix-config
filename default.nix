{
  inputs,
  revision ? null,
  hosts ? import ./hosts,
}: let
  inherit (inputs.nixpkgs) lib;
  overlays = import ./overlays {inherit inputs;};
  machineLib = import ./lib/machineLib.nix {inherit lib;};
  forHosts = kind: build:
    builtins.mapAttrs (_: host: build {
      inherit host inputs overlays machineLib revision;
    }) (lib.filterAttrs (_: host: host.kind == kind) hosts);
in {
  darwinConfigurations = forHosts "darwin" (import ./lib/mkDarwinHost.nix);
  homeConfigurations = forHosts "home" (import ./lib/mkHomeConfig.nix);
}
