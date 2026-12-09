{
  programs.umbriel.settings.output = {
    "eDP-1".workspaces = "dynamic";
    "DP-1".workspaces = "dynamic";
    "HDMI-A-1".workspaces = "dynamic";
  };

  programs.umbriel.settings.workspace = [
    {
      name = "work";
      home_output = "DP-1";
      order = 1;
    }
    {
      name = "game";
      home_output = "DP-1";
      order = 2;
    }
    {
      name = "www";
      home_output = "HDMI-A-1";
      order = 1;
    }
    {
      name = "chat";
      home_output = "HDMI-A-1";
      order = 2;
    }
    {
      name = "music";
      home_output = "HDMI-A-1";
      order = 3;
    }
  ];

  programs.umbriel.settings.workspaces.back_and_forth = true;
}
