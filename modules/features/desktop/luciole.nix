{ inputs, ... }:
{
  flake.modules.nixos.luciole = { pkgs, ... }:
    let
      luciole = inputs.pollen.packages.${pkgs.stdenv.hostPlatform.system}.luciole;
    in
      {
        xdg.portal = {
          extraPortals = [
            luciole
          ];

          config.umbriel = {
            "org.freedesktop.impl.portal.FileChooser" = [
              "luciole"
              "gtk"
            ];
          };
        };
      };

  flake.modules.homeManager.luciole = { pkgs, ... }:
    let
      luciole = inputs.pollen.packages.${pkgs.stdenv.hostPlatform.system}.luciole;
    in
      {
        imports = [
          inputs.luciole.homeModules.default
        ];

        programs.luciole = {
          enable = true;
          package = luciole;

          settings = {
            browser = {
              always_show_status_bar = true;
              always_show_tab_bar = false;
              background_opacity = 0.7;
              center_tabs = true;
              chooser_directories_first = true;
              chooser_hidden_last = false;
              chooser_show_preview = true;
              chooser_sort_by = "modified";
              chooser_sort_descending = true;
              chooser_view_mode = "miller";
              directories_first = true;
              expandable_folders = true;
              remember_folder_views = true;
              show_folder_in_title = false;
              show_hidden = false;
              show_sidebar = true;
              show_permanent_deletion = true;
              sidebar_tree = true;
              single_window = true;
              sort_by = "name";
              sort_descending = false;
              terminal_command = "footclient";
              typing_mode = "typeahead";
              view_mode = "miller";
            };
          };
        };
      };
}
