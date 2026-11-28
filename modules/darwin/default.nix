{inputs, ...}: {
  imports = [
    inputs.agenix.darwinModules.default
    ./determinate.nix
    ./home-manager.nix
    ./core.nix
    ./defaults.nix
    ./build-env.nix
    ./hindsight.nix
    ./nockchain-peer.nix
  ];
}
