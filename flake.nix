{
  description = "My NixOS config flake";

  inputs = {
    nixpkgs.url = "nixpkgs/nixos-26.11";
    nixpkgs-unstable.url = "nixpkgs/nixos-unstable";

    home-manager.url = "github:nix-community/home-manager/release-26.11";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";

    agenix.url = "github:ryantm/agenix";
    agenix.inputs.nixpkgs.follows = "nixpkgs";

    minimal-tmux.url = "github:niksingh710/minimal-tmux-status";

    mailserver.url = "gitlab:simple-nixos-mailserver/nixos-mailserver/nixos-26.11";
    mailserver.inputs.nixpkgs.follows = "nixpkgs";

    deploy-rs.url = "github:serokell/deploy-rs";
    deploy-rs.inputs.nixpkgs.follows = "nixpkgs-unstable";

    flake-parts.url = "github:hercules-ci/flake-parts";
    import-tree.url = "github:vic/import-tree";

    noctalia.url = "github:noctalia-dev/noctalia-shell/v4.7.7";
    noctalia.inputs.nixpkgs.url = "github:NixOS/nixpkgs/da5ad661ba4e5ef59ba743f0d112cbc30e474f32";

    tuicr.url = "github:agavra/tuicr/v0.30.0";
    tuicr.inputs.nixpkgs.follows = "nixpkgs-unstable";

    fievel.url = "github:MontyTheSoftwareEngineer/fievel";
    fievel.inputs.nixpkgs.follows = "nixpkgs-unstable";
  };

  outputs =
    { flake-parts, ... }@inputs:
    flake-parts.lib.mkFlake { inherit inputs; } (
      inputs.import-tree [
        ./dendritic
        ./deploy
      ]
    );
}
