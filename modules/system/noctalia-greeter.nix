{ inputs, ... }: {
  flake.modules.nixos.noctalia-greeter =
    { pkgs, ... }:
    let
      cursor = import ../_values/cursor.nix { inherit pkgs; };
      user = import ../_values/user.nix;
    in
    {
      imports = [
        inputs.noctalia-greeter.nixosModules.default
      ];

      services.displayManager.noctalia-greeter = {
        enable = false;
        settings = {
          appearance.hide_logo = true;

          clock = {
            enabled = true;
            position = "bottom-center";
          };

          cursor = {
            theme = cursor.name;
            size = cursor.size;
            path = cursor.package;
          };
          keyboard.layout = "us";
        };
        passwordless-sync-users = [ user.username ];
      };
    };
}
