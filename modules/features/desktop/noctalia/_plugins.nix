let
  user = import ../../../_values/user.nix;
in
{
  programs.noctalia.settings.plugins = {
    enabled = [
      "noctalia/translator"
      "noctalia/screen_recorder"
      "noctalia/wallhaven"
      "noctalia/kaomoji"
      "noctalia/mpvpaper"
      "noctalia/bitwarden"
      "icefish/phone-connect"
      "gustav0ar/drive-health"
      "tmelik/system-monitor"
      "lowcache/dropkitty"
      "barrulus/umbriel-shaders"
      "tadomika_ari/w-engine"
      "ashmitw/wallpaper-station"
   ];
  };
  programs.noctalia.settings.plugin_settings = {
    "noctalia/bitwarden".server_url = "https://vaultwarden.phoenyxlab.xyz";
    "noctalia/wallhaven".download_dir = "${user.homeDirectory}/Projects/phoenyx-wallpapers/wallpapers";
    "noctalia/screen_recorder".frame_rate = 30;
    "lowcache/dropkitty" = {
      hide_on_focus_loss = false;
      opacity = 0.6;
      size = "full";
    };
    "tadomika_ari/w-engine" = {
      grid_columns = 5;
      w-engine-panel_open_near_click = true;
      w-engine-panel_placement = "attached";
    };
    "ashmitw/wallpaper-station" = {
      convert_output_folder = "/home/wolf/Projects/phoenyx-wallpapers/wallpapers";
      library_folders = [
        "~/Wallpapers"
      ];
      notify_on_change = true;
      pause_gifs_fullscreen = true;
      save_folder = "/home/wolf/Projects/phoenyx-wallpapers/wallpapers";
    };
  };
}
