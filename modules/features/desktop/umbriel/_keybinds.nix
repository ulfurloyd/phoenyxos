{
  programs.umbriel.settings.keybinds = {
    "Mod+Return" = "spawn footclient";
    "Mod+T" = "window-toggle-floating";
    "Mod+R" = "window-cycle-primary-extent";
    "Mod+Equal" = "window-modify-primary-extent +0.05";
    "Mod+Minus" = "window-modify-primary-extent -0.05";
    "Mod+Ctrl+Equal" = "window-modify-secondary-extent +0.05";
    "Mod+Ctrl+Minus" = "window-modify-secondary-extent -0.05";
    "Mod+F" = "window-toggle-maximize";
    "Mod+Shift+F" = "window-toggle-fullscreen";
    "Mod+W" = "window-close";
    "Mod+Shift+Slash" = "cheatsheet-toggle";
    "Mod+Space" = "spawn pollen-msg panel-toggle launcher";
    "Mod+Q" = "overview-toggle spread";
    "Mod+E" = "spawn emacsclient --create-frame";
    "Mod+B" = "spawn wlr-which-key";
    "Mod+S" = "scratchpad-toggle scratch";
    "Mod+M" = "scratchpad-toggle music";
    "Mod+Shift+S" = "window-move-to-scratchpad scratch";
    "Mod+Control+S" = "window-restore-from-scratchpad scratch";
    "Mod+Tab" = "window-switcher-open";

    "Mod+1" = "workspace-switch --index 1";
    "Mod+2" = "workspace-switch --index 2";
    "Mod+3" = "workspace-switch --index 3";
    "Mod+4" = "workspace-switch --index 4";
    "Mod+5" = "workspace-switch --index 5";
    "Mod+6" = "workspace-switch --index 6";
    "Mod+7" = "workspace-switch --index 7";
    "Mod+8" = "workspace-switch --index 8";
    "Mod+9" = "workspace-switch --index 9";

    "Mod+Shift+1" = "window-move-to-workspace --index 1";
    "Mod+Shift+2" = "window-move-to-workspace --index 2";
    "Mod+Shift+3" = "window-move-to-workspace --index 3";
    "Mod+Shift+4" = "window-move-to-workspace --index 4";
    "Mod+Shift+5" = "window-move-to-workspace --index 5";
    "Mod+Shift+6" = "window-move-to-workspace --index 6";
    "Mod+Shift+7" = "window-move-to-workspace --index 7";
    "Mod+Shift+8" = "window-move-to-workspace --index 8";
    "Mod+Shift+9" = "window-move-to-workspace --index 9";

    "Mod+U" = "workspace-next";
    "Mod+I" = "workspace-previous";
    "Mod+Shift+U" = "window-move-to-workspace-next";
    "Mod+Shift+I" = "window-move-to-workspace-previous";
    "Mod+Shift+H" = "column-move-left";
    "Mod+Shift+L" = "column-move-right";
    "Mod+Ctrl+Shift+H" = "window-move-to-output-left";
    "Mod+Ctrl+Shift+L" = "window-move-to-output-right";
    "Mod+H" = "window-focus-left";
    "Mod+J" = "window-focus-down";
    "Mod+K" = "window-focus-up";
    "Mod+L" = "window-focus-right";
    "Mod+WheelUp" = "window-focus-left";
    "Mod+WheelDown" = "window-focus-right";
    "Mod+Ctrl+H" = "output-focus-left";
    "Mod+Ctrl+L" = "output-focus-right";
    "Mod+C" = "window-center";
    "Mod+Shift+T" = "workspace-set-layout toggle";
    "Mod+Ctrl+I" = "workspace-move-up";
    "Mod+Ctrl+U" = "workspace-move-down";
    "Mod+BracketLeft" = "window-consume-or-expel-left";
    "Mod+BracketRight" = "window-consume-or-expel-right";

    # media controls
    "XF86AudioLowerVolume" = "spawn wpctl set-volume @DEFAULT_AUDIO_SINK@ 0.05-";
    "XF86AudioRaiseVolume" = "spawn wpctl set-volume @DEFAULT_AUDIO_SINK@ 0.05+ -l 1.0";
    "XF86AudioMute" = "spawn wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle";
    "XF86AudioMicMute" = "spawn wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle";

    "XF86AudioPlay" = "spawn pollen-msg media-toggle";
    "XF86AudioStop" = "spawn pollen-msg media-stop";
    "XF86AudioPrev" = "spawn pollen-msg media-previous";
    "XF86AudioNext" = "spawn pollen-msg media-next";

    # screen brightness
    "XF86MonBrightnessUp" = "spawn pollen-msg brightness-up";
    "XF86MonBrightnessDown" = "spawn pollen-msg brightness-down";

    # pollen desktop
    "Mod+Alt+S" = "spawn pollen-msg settings-toggle";
    "Mod+D" = "spawn pollen-msg panel-toggle control-center";
    "Mod+N" = "spawn pollen-msg panel-toggle control-center notifications";
    "Mod+Ctrl+N" = "spawn pollen-msg notification-dnd-toggle";
    "Mod+Ctrl+C" = "spawn pollen-msg panel-toggle clipboard";
    "Mod+Ctrl+M" = "spawn pollen-msg panel-toggle control-center media";
    "Mod+P" = "spawn pollen-msg panel-toggle session";
    "Mod+Ctrl+W" = "spawn pollen-msg panel-toggle wallpaper";

    "Mod+F12" = "spawn pollen-msg screenshot-region";
    "Mod+Shift+F12" = "spawn pollen-msg screenshot-all";
    "Mod+Ctrl+F12" = "spawn pollen-msg recording-toggle";
  };
}
