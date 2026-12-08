{
  programs.noctalia.settings.bar = {
    primary = {
      background_opacity = 0.5;

      end = [
        "clock"
        "date"
        "tray"
        "recorder"
        "w-engine"
        "wallpaper-station"
        "phone-connect"
        "weather"
        "volume"
      ];

      center = [
        "sys-summary"
      ];

      concave_edge_corners = false;
      margin_ends = 0;
      position = "top";
      radius = 0;
      scale = 1.0;

      start = [
        "notifications"
        "workspaces"
        "active_window"
      ];
    };
  };
}
