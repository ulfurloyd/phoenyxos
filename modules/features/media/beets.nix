{ ... }: {
  flake.modules.homeManager.beets =
    { pkgs, ... }:
    let
      beetsWithLyrics = pkgs.python3.pkgs.beets.override (prev: {
        pluginOverrides.lyrics.enable = true;
      });
      user = import ../../_values/user.nix;
    in
    {
      programs.beets = {
        enable = true;
        package = beetsWithLyrics;

        settings = {
          directory = "/media/music";
          library = "${user.homeDirectory}/.local/share/beets/library.db";

          plugins = [
            "lyrics"
            "musicbrainz"
          ];

          import = {
            move = true;
            copy = false;
            write = true;
          };

          lyrics = {
            auto = true;
            sources = [ "lrclib" ];
            synced = true;
          };
        };
      };
    };
}
