{host, inputs, overlays, machineLib, ...}:
inputs.home-manager.lib.homeManagerConfiguration {
  pkgs = import inputs.nixpkgs {
    inherit (host) system;
    inherit overlays;
    # The shared home includes 1Password CLI, as on the Darwin hosts.
    config.allowUnfree = true;
  };
  modules = [../modules/home];
  extraSpecialArgs = {inherit host inputs machineLib;};
}
