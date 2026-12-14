{
  kind = "darwin";
  system = "aarch64-darwin";
  username = "ken";
  homeDirectory = "/Users/ken";
  sharedModules = [
    ../../profiles/developer.nix
    ../../profiles/desktop.nix
    ../../profiles/work.nix
  ];
  systemModules = [./darwin.nix];
}
