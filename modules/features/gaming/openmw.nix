{ inputs, ... }: {
  flake.modules.nixos.openmw = { pkgs, ... }: {
    environment.systemPackages = [
      pkgs.openmw
      inputs.openmw-tools-nix.packages.${pkgs.stdenv.hostPlatform.system}.gocoverify
      inputs.openmw-tools-nix.packages.${pkgs.stdenv.hostPlatform.system}.lumenaire
      inputs.openmw-tools-nix.packages.${pkgs.stdenv.hostPlatform.system}.openmw-validator
      inputs.openmw-tools-nix.packages.${pkgs.stdenv.hostPlatform.system}.wraithguard-toolkit
      inputs.openmw-nix.packages.${pkgs.stdenv.hostPlatform.system}.momw-configurator
      inputs.openmw-nix.packages.${pkgs.stdenv.hostPlatform.system}.plox
      inputs.openmw-nix.packages.${pkgs.stdenv.hostPlatform.system}.delta-plugin
      inputs.openmw-nix.packages.${pkgs.stdenv.hostPlatform.system}.s3lightfixes
      inputs.openmw-nix.packages.${pkgs.stdenv.hostPlatform.system}.vfstool
    ];
  };

  flake.modules.homeManager.openmw = { ... }: {
    imports = [
      inputs.openmw-tools-nix.homeModules.umo
    ];
  };
}
