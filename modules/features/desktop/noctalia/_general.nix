{
  programs.noctalia.settings =
    let
      user = import ../../../_values/user.nix;
    in
    {
      audio.enable_sounds = true;
      control_center = {
        hidden_tabs = [
          "monitor"
          "screen-time"
        ];
        media.show_visualizer = false;
        width = 900;
      };
      dock = {
        enabled = true;
        pinned = [
          "helium"
          "vesktop"
          "steam"
          "anime-game-launcher"
        ];
        auto_hide = false;
        smart_auto_hide = true; 
        icon_size = 40;
        launcher_position = "end";
        reserve_space = false;
      };
      wallpaper.directory = "${user.homeDirectory}/Wallpapers";
      keybinds = {
        cancel = [
          "Escape"
        ];
        down = [
          "Ctrl+n"
          "Ctrl+j"
        ];
        left = [
          "Ctrl+h"
        ];
        right = [
          "Ctrl+l"
        ];
        up = [
          "Ctrl+p"
          "Ctrl+k"
        ];
        validate = [
          "Return"
        ];
      };
      location.auto_locate = true;
      notification = {
        background_opacity = 0.4;
        layer = "overlay";
      };
      osd = {
        background_opacity = 0.4;
        position = "bottom_center";
      };
      accessibility = {
        ui_scale = 1.1;
      };
    };
}
