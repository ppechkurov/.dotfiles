{ self, ... }: {
  flake.modules.homeManager.vicinae =
    { config, pkgs-unstable, ... }:
    {
      programs.vicinae = {
        enable = true;
        package = pkgs-unstable.vicinae;
        systemd = {
          enable = true;
          autoStart = true;
        };
      };

      xdg.configFile."vicinae/settings.json".source =
        config.lib.file.mkOutOfStoreSymlink
          "${config.home.homeDirectory}/.dotfiles/dendritic/modules/vicinae/settings.json";
    };
}
