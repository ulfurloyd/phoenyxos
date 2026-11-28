{ inputs, ... }: {
  flake.modules.nixos.luciole = { pkgs, ... }: {
    xdg.portal = {
      extraPortals = [
        inputs.luciole.packages.${pkgs.stdenv.hostPlatform.system}.default
      ];

      config.umbriel = {
        "org.freedesktop.impl.portal.FileChooser" = [
          "luciole"
          "gtk"
        ];
      };
    };
  };

  flake.modules.homeManager.luciole = { ... }: {
    imports = [
      inputs.luciole.homeModules.default
    ];

    programs.luciole = {
      enable = true;

      settings = {
        browser = {
          always_show_status_bar = true;
          always_show_tab_bar = false;
          background_opacity = 0.7;
          chooser_show_preview = true;
          expandable_folders = true;
          remember_folder_views = true;
          show_permanent_deletion = true;
          sidebar_tree = true;
          single_window = true;
          view_mode = "miller";
        };
      };
    };
  };
}
