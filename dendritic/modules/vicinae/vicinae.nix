{ self, ... }: {
  flake.modules.homeManager.vicinae = { pkgs-unstable, ... }: {
    programs.vicinae = {
      enable = true;
      package = pkgs-unstable.vicinae;
      settings.launcher_window.layer_shell.enabled = true;
      systemd = {
        enable = true;
        autoStart = true;
      };
    };
  };
}
