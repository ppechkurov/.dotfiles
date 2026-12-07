{ ... }: {
  flake.modules.homeManager.tuios = { lib, osConfig, ... }: {
    config = lib.mkIf osConfig.programs.tuios.enable {
      programs.zsh.initContent =
        lib.mkBefore # bash
          ''
            if [[ -n "''${TUIOS_SESSION:-}"
              && -n "''${TUIOS_PANE_ID:-}"
              && -z "''${TMUX:-}" ]]; then
              exec ${osConfig.programs.tuios.package}/bin/tuios tmux-shim
            fi
          '';
    };
  };
}
