{host, inputs, machineLib, ...}: {
  imports = [inputs.home-manager.darwinModules.home-manager];
  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    backupFileExtension = "backup";
    extraSpecialArgs = {inherit host inputs machineLib;};
    users.${host.username}.imports = [../home];
  };
}
