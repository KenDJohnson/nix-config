{
  kind = "darwin";
  system = "aarch64-darwin";
  username = "kjohnson";
  homeDirectory = "/Users/kjohnson";
  personalPins = true;
  sharedModules = [
    ../../profiles/developer.nix
    ../../profiles/desktop.nix
    ../../profiles/personal-desktop.nix
    {machine.profiles.work = false;}
  ];
  systemModules = [./darwin.nix];
}
