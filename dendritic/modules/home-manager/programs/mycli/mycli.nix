{
  flake.modules.homeManager.mycli = { pkgs-unstable, config, ... }: {
    home.packages = [
      (pkgs-unstable.mycli.overridePythonAttrs (old: {
        # FIXME: Remove once fixed upstream in nixpkgs.
        pythonRelaxDeps = (old.pythonRelaxDeps or [ ]) ++ [
          "pycryptodomex"
        ];
      }))
    ];

    home.file.".myclirc" = {
      enable = true;
      source = config.lib.file.mkOutOfStoreSymlink ./.myclirc;
    };
  };
}
