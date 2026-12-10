{ inputs, ... }:
{
  flake.modules.nixos.comin =
    { config, pkgs, ... }:
    let
      discordNotify = pkgs.writeShellScript "comin-discord-notify" ''
        ${pkgs.curl}/bin/curl -fsS --max-time 15 \
          -H "Content-Type: application/json" \
          -d "$(${pkgs.jq}/bin/jq -n \
            --arg content "Comin on ${config.networking.hostName}: $COMIN_PHASE — $COMIN_STATUS ($COMIN_GIT_SHA)" \
            '{content: $content}')" \
          "$(cat /run/secrets/comin-discord-webhook)"
      '';
    in
    {
      imports = [
        inputs.comin.nixosModules.comin
      ];

      services.comin = {
        enable = true;
        postBuildCommand = discordNotify;
        postDeploymentCommand = discordNotify;

        remotes = [
          {
            name = "phoenyxos";
            url = "https://github.com/ulfurloyd/phoenyxos.git";

            branches = {
              main = {
                name = "main";
                operation = "switch";
              };

              testing = {
                name = "testing-${config.networking.hostName}";
                operation = "test";
              };
            };
          }
        ];
      };
    };
}
