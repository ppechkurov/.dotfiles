{ inputs, ... }: {
  flake.modules.nixos.kirillp = { pkgs, pkgs-unstable, ... }: {
    environment.systemPackages =
      let
        system = pkgs.stdenv.hostPlatform.system;
        noctalia = inputs.noctalia.packages.${system}.default;
      in
      with pkgs;
      [
        noctalia
        jellyfin-ffmpeg
        pkgs-unstable.jellyfin-media-player
        pkgs-unstable.mattermost-desktop
      ];
  };
}
