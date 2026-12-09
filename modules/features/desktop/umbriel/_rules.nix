{
  programs.umbriel.settings.window_rule = [
    {
      blur = true;
      blur_optimized = false;
      blur_ignore_alpha = 0.2;
    }
    {
      match.app_id = "^dev.noctalia.Noctalia$";
      default_floating = false;
    }
    {
      match.app_id = "^dev.noctalia.UmbrielSharePicker$";
      default_floating = true;
      default_floating_size_px = {
        width = 800;
        height = 600;
      };
    }
    {
      match.app_id = "^dev.noctalia.luciole-chooser$";
      default_floating = true;
      default_floating_size_px = {
        width = 1280;
        height = 720;
      };
    }

    {
      match.app_id = "^steam$";
      default_workspace = "game";
      default_output = "DP-1";
      default_maximize = true;
    }
    {
      match.app_id = "^moe.launcher.an-anime-game-launcher$";
      default_workspace = "game";
      default_output = "DP-1";
    }
    {
      match.app_id = "^vesktop$";
      default_workspace = "chat";
      default_output = "HDMI-A-1";
      default_maximize = true;
    }
    {
      match.app_id = "^feishin$";
      default_workspace = "music";
      default_output = "HDMI-A-1";
      default_maximize = true;
    }
  ];

  programs.umbriel.settings.layer_rule = [
    {
      match.namespace = "^noctalia-(bar-[^\"]+|notification|dock|panel|attached-panel|osd|desktop-widget-[^\"]*)$";
      blur = true;
      blur_ignore_alpha = 0.4;
      blur_popups = true;
    }
    {
      match.namespace = "^noctalia-(notification|dock|panel|attached-panel|osd)$";
      blur_optimized = false;
    }
  ];
}
