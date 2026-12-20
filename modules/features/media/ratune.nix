{ inputs, ... }: {
  flake.modules.homeManager.ratune =
    { pkgs, ... }:
    let
      tomlFormat = pkgs.formats.toml { };

      ratuneTemplate = tomlFormat.generate "ratune-template.toml" {
        server = {
          url = "https://navidrome.phoenyxlab.xyz";
          username = "wolf";
          password_command = "cat /run/secrets/ratune-password";
        };

        theme = {
          preset = "static";
          accent = "{{ colors.primary.default.hex }}";
          background = "{{ colors.surface.default.hex }}";
          tab_bar = "{{ colors.surface.default.hex }}";
          status_bar = "{{ colors.surface.default.hex }}";
          surface = "{{ colors.surface_container.default.hex }}";
          foreground = "{{ colors.on_surface.default.hex }}";
          dimmed = "{{ colors.outline.default.hex }}";
          border = "{{ colors.outline_variant.default.hex }}";
          border_active = "{{ colors.primary.default.hex }}";
        };
      };
    in
    {
      imports = [
        inputs.ratune.homeManagerModules.default
      ];

      programs.ratune.enable = true;

      xdg.configFile."noctalia/templates/ratune.toml".source = ratuneTemplate;
    };
}
