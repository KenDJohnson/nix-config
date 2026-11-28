{
  kind = "home";
  system = "x86_64-linux";
  username = "kjohnson";
  homeDirectory = "/home/kjohnson";
  sharedModules = [
    ../../profiles/personal.nix
    {
      machine.roles.server = true;
      devTools = {
        enable = true;
        languages = {
          nix = true;
          rust = true;
        };
      };
    }
  ];
}
