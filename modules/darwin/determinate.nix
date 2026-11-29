{inputs, lib, ...}: {
  imports = [inputs.determinate.darwinModules.default];
  determinateNix = {
    enable = true;
    customSettings = {
      eval-cores = 0;
      show-trace = true;
      warn-dirty = false;
      trusted-users = ["@admin"];
      extra-experimental-features = ["pipe-operators"];
    };
    determinateNixd = {
      garbageCollector.strategy = "automatic";
      builder.state = "enabled";
      builder.memoryBytes = lib.mkDefault 8589934592;
    };
  };
}
