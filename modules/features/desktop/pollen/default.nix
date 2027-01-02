{ inputs, ... }: {
  flake.modules.nixos.pollen = { pkgs, ... }:
    let
      packages = inputs.pollen.packages.${pkgs.stdenv.hostPlatform.system};
    in
      {
        imports = [
          inputs.pollen.nixosModules.pollen-login
        ];

        programs.umbriel = {
          enable = true;
          package = packages.umbriel;
          portalPackage = packages.xdg-desktop-portal-umbriel;
        };

        environment.systemPackages = with packages; [
          pollen-session
          pollen-desktop
          pollen-settings
          pollen-greeter
          pollen-calc
        ];

        services.displayManager.pollen-login.enable = true;

        services.displayManager.sessionPackages = [
          packages.pollen-session
        ];

        systemd.packages = [
          packages.pollen-session
        ];

        xdg.portal.configPackages = [
          packages.pollen-session
        ];

        xdg.portal.extraPortals = [
          packages.pollen-desktop
        ];

        services = {
          pipewire.enable = true;
          gvfs.enable = true;
          udisks2.enable = true;
        };
      };
}
