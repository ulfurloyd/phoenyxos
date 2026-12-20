{
  programs.noctalia.settings.theme = {
    mode = "dark";
    source = "wallpaper";
    wallpaper_scheme = "m3-content";

    templates = {
      builtin_ids = [
        "btop"
        "emacs"
        "foot"
        "gtk3"
        "gtk4"
        "kcolorscheme"
        "luciole"
        "qt"
        "umbriel"
      ];
      community_ids = [
        "bat"
        "chromium-based"
        "discord"
        "fastfetch"
        "fcitx5"
        "feishin"
        "gimp"
        "lazygit"
        "neovim"
        "pywalfox"
        "steam"
        "yazi"
        "zathura"
        "zellij"
      ];
      user = {
        ratune = {
          input_path = "~/.config/noctalia/templates/ratune.toml";
          output_path = "~/.config/ratune/config.toml";
        };
        terminal-sequences = {
          input_path = "~/.config/noctalia/templates/sequences";
          output_path = "~/.cache/terminal-sequences";
          post_hook = "tee /dev/pts/[0-9]* < ~/.cache/terminal-sequences";
        };
        wlr-which-key = {
          input_path = "~/.config/noctalia/templates/wlr-which-key.yaml";
          output_path = "~/.config/wlr-which-key/config.yaml";
        };
      };
    };
  };
}
