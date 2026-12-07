{ ... }: {
  flake.modules.nixos.tuios =
    {
      config,
      lib,
      pkgs-unstable,
      ...
    }:
    let
      cfg = config.programs.tuios;
    in
    {
      options.programs.tuios = {
        enable = (lib.mkEnableOption "TUIOS") // {
          default = true;
        };
        package = lib.mkPackageOption pkgs-unstable "tuios" { };
      };

      config = lib.mkIf cfg.enable {
        environment.systemPackages = [ cfg.package ];
      };
    };
}
