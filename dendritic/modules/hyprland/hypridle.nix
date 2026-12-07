{
  flake.modules.homeManager.hypridle = { pkgs, lib, ... }: {
    services.hypridle.enable = lib.mkDefault true;

    services.hypridle.settings = {
      general = {
        # after_sleep_cmd = "hyprctl dispatch dpms on";
        ignore_dbus_inhibit = false;
        lock_cmd = "noctalia msg session lock";
      };

      listener = lib.mkDefault [
        {
          timeout = 300;
          on-timeout = "noctalia msg session lock";
          # on-timeout = "${pkgs.hyprlock}/bin/hyprlock";
        }
        {
          timeout = 600;
          on-timeout = "hyprctl dispatch dpms off";
          on-resume = "hyprctl dispatch dpms on";
        }
      ];
    };
  };
}
