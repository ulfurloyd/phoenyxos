{ inputs, ... }: {
  flake.modules.nixos.openmw =
    { pkgs, ... }:
    let
      openmw-tools = inputs.openmw-tools-nix.packages.${pkgs.stdenv.hostPlatform.system};
    in
    {
      environment.systemPackages = [
        openmw-tools.openmw
        openmw-tools.gocoverify
        openmw-tools.lumenaire
        openmw-tools.openmw-validator
        openmw-tools.wraithguard-toolkit
        openmw-tools.momw-configurator
        openmw-tools.plox
        openmw-tools.delta-plugin
        openmw-tools.merged-lands
        openmw-tools.tes3cmd
        openmw-tools.vfstool
        openmw-tools.umo
      ];
    };

  flake.modules.homeManager.openmw = { ... }: {
    imports = [
      inputs.openmw-tools-nix.homeModules.umo
    ];
  };
}
