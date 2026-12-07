{
  flake.modules.nixos.e1s =
    { pkgs, ... }:
    let
      e1s = pkgs.buildGo126Module {
        pname = "e1s";
        version = "v2.1.0";

        src = pkgs.fetchFromGitHub {
          owner = "keidarcy";
          repo = "e1s";
          rev = "0d9074231b8288a0b9e9eb4376dd749a46f235ba";
          hash = "sha256-bOG6txoreiP/buYO3rvcxhL1yAxlECkbwf9FqvWLz9k=";
        };

        vendorHash = "sha256-vVUuoAsoxVKDGxLOQBjOx56IiPWBbtYBJbJNq+kPV7A=";
      };
    in
    {
      environment.systemPackages = [ e1s ];
    };
}
