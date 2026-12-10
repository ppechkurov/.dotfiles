{
  flake.modules.homeManager.gram = { pkgs, config, ... }: {
    home.packages = [
      pkgs.rustup
    ];
    home.sessionPath = [ "${config.home.homeDirectory}/.cargo/bin" ];

    xdg.configFile.gram =
      let
        gram_config_dir = "${config.home.homeDirectory}/.dotfiles/dendritic/modules/home-manager/programs/gram";
      in
      {
        enable = true;
        recursive = true;
        source = config.lib.file.mkOutOfStoreSymlink "${gram_config_dir}/config";
      };
  };
}
