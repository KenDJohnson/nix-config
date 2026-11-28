{
  pkgs,
  lib,
  config,
  machineLib,
  ...
}: let
  machine = machineLib.forConfig config;
  homeDir = config.home.homeDirectory;
  in-home = path: "${homeDir}/${path}";
  tailscaleDarwinBin = pkgs.writeShellScriptBin "tailscale" ''
    #!/bin/sh
    export TAILSCALE_BE_CLI=1
    exec /Applications/Tailscale.app/Contents/MacOS/Tailscale "$@"
  '';
in {
  imports = [
    ./zsh.nix
    ./nushell.nix
    ./tmux.nix
  ];
  # programs.zellij = {
  #   enable = true;
  # };
  home.packages =
    []
    ++ lib.optionals (pkgs.stdenv.hostPlatform.isDarwin && machine.hasRole "desktop") [
      tailscaleDarwinBin
    ];
  home.shell.enableShellIntegration = true;
  home.shell.enableNushellIntegration = true;
  home.sessionPath =
    [
      "${config.home.homeDirectory}/.cargo/bin"
      "${config.xdg.configHome}/emacs/bin"
      "${config.home.homeDirectory}/.local/bin"
      "${config.home.homeDirectory}/.opencode/bin"
    ]
    ++ lib.optionals (pkgs.stdenv.hostPlatform.isDarwin && machine.hasRole "desktop") [
      "/Applications/cmux.app/Contents/MacOS/"
      "/Applications/Paseo.app/Contents/Resources/bin/"
    ];
  home.sessionVariables =
    {
      PAGER = "less -RF";
      CLICOLOR = 1;
    }
    // lib.optionalAttrs (machine.hasProfile "personal") {
      TASK_DIR = "${config.home.homeDirectory}/tasks/home";
    }
    // lib.optionalAttrs (pkgs.stdenv.hostPlatform.isDarwin) {
      NIX_CONFIG_DIR = "/etc/nix-darwin";
    };
  home.sessionSearchVariables = {
    MANPATH = [
      "/usr/share/man"
      "/usr/local/share/man"
      "${config.home.profileDirectory}/share/man"
    ];
  };
  home.shellAliases =
    {
      l = "ls -l";
      cat = "bat";
      pat = "bat --plain";
      bathelp = "bat --plain --language=help";
      rgb = "rg --no-line-number --no-filename";
    }
    // lib.optionalAttrs config.programs.emacs.enable {
      ec = "${lib.getExe' config.programs.emacs.finalPackage "emacsclient"} --tty";
      em = "${lib.getExe' config.programs.emacs.finalPackage "emacsclient"} --no-wait";
    };
}
