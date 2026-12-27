{ inputs, ... }: {
  flake.modules.nixos.home = { pkgs, pkgs-unstable, ... }: {
    environment.systemPackages =
      let
        system = pkgs.stdenv.hostPlatform.system;
        noctalia = inputs.noctalia.packages.${system}.default;
      in
      with pkgs;
      [
        chromium
        gcc
        git-crypt
        noctalia
        jellyfin-ffmpeg
        lazydocker
        man-pages.man
        man-pages-posix
        pkgs-unstable.jellyfin-media-player
        pkgs-unstable.mattermost-desktop
        tessen
        wiremix
      ];
  };
}
