{ inputs, ... }: {
  flake.modules.homeManager.ratune =
    { pkgs, ... }:
    let
      tomlFormat = pkgs.formats.toml {  };
      settings = {
        server = {
          url = "https://navidrome.phoenyxlab.xyz";
          username = "wolf";
          password_command = "cat /run/secrets/ratune-password";
        };
        theme = {
          preset = "terminal";
        };
      };
    in
      {
        imports = [
          inputs.ratune.homeManagerModules.default
        ];

        programs.ratune.enable = true;

        xdg.configFile."ratune/config.toml".source =
          tomlFormat.generate "ratune-config.toml" settings;
      };
}
