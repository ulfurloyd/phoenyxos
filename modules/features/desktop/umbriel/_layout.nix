{
  programs.umbriel.settings.layout = {
    mode = "scrolling";
    gap = 10;
    extent_presets = [
      0.333
      0.5
      0.667
    ];
    scrolling = {
      default_extent_fraction = 0.5;
      center_underfull_strip = true;
      scroll_step = 60;
    };
  };

  programs.umbriel.settings.scratchpad = [
    {
      name = "scratch";
      layout.mode = "scrolling";
    }
    {
      name = "music";
      layout.mode = "scrolling";
    }
  ];
}
