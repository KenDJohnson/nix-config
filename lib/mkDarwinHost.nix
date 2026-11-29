{host, inputs, overlays, machineLib, revision}:
inputs.nix-darwin.lib.darwinSystem {
  specialArgs = {inherit host inputs machineLib revision;};
  modules = [
    ../modules/machine.nix
    ../modules/darwin
    {
      nixpkgs.hostPlatform = host.system;
      nixpkgs.overlays = overlays;
      system.primaryUser = host.username;
      users.users.${host.username} = {
        name = host.username;
        home = host.homeDirectory;
      };
    }
  ] ++ host.sharedModules ++ host.systemModules;
}
