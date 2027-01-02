{ self, ... }: {
  flake.modules.nixos.workstation =
    { pkgs, ... }:
    let
      user = import ../_values/user.nix;
    in
    {
      imports = with self.modules.nixos; [
        home-manager
        noctalia-desktop
        noctalia-greeter
        comin
        keyd
        fonts
        nix-gc
        kdeconnect
        fcitx
        nh
        flyline
        overlays
        steam
        openssh
        tailscale
        sops
      ];

      nix.settings = {
        max-jobs = 2;
        cores = 4;

        experimental-features = [
          "nix-command"
          "flakes"
        ];
        substituters = [
          "https://cache.nixos.org"
          "https://noctalia.cachix.org"
          "https://ezkea.cachix.org"
          "https://nvf.cachix.org"
          "https://doom-emacs-unstraightened.cachix.org"
        ];
        trusted-public-keys = [
          "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
          "ezkea.cachix.org-1:ioBmUbJTZIKsHmWWXPe1FSFbeVe+afhfgqgTSNd34eI="
          "nvf.cachix.org-1:GMQWiUhZ6ux9D5CvFFMwnc2nFrUHTeGaXRlVBXo+naI="
          "doom-emacs-unstraightened.cachix.org-1:O5oOlRPnmQEvVaFyuMTmthCEooHbrg54WgSLR07tmg4="
        ];
        trusted-users = [
          "root"
          "@wheel"
        ];
      };

      # boot
      boot.loader.systemd-boot = {
        enable = true;
        configurationLimit = 10;
      };
      boot.loader.efi.canTouchEfiVariables = true;
      boot.kernelPackages = pkgs.linuxPackages_latest;

      networking.networkmanager.enable = true;

      # locale and timezone
      time.timeZone = "Asia/Kolkata";
      i18n.defaultLocale = "en_US.UTF-8";

      i18n.extraLocaleSettings = {
        LC_ADDRESS = "en_IN";
        LC_IDENTIFICATION = "en_IN";
        LC_MEASUREMENT = "en_IN";
        LC_MONETARY = "en_IN";
        LC_NAME = "en_IN";
        LC_NUMERIC = "en_IN";
        LC_PAPER = "en_IN";
        LC_TELEPHONE = "en_IN";
        LC_TIME = "en_IN";
      };

      services.gvfs.enable = true;

      # kde
      services.xserver.enable = true;
      services.desktopManager.plasma6.enable = true;

      services.xserver.xkb = {
        layout = "us";
        variant = "";
      };

      # printing
      services.printing.enable = true;

      # audio
      services.pulseaudio.enable = false;
      security.rtkit.enable = true;
      services.pipewire = {
        enable = true;
        alsa.enable = true;
        alsa.support32Bit = true;
        pulse.enable = true;
      };

      # user
      users.users.${user.username} = {
        isNormalUser = true;
        description = user.username;
        extraGroups = [
          "networkmanager"
          "wheel"
        ];
      };

      # packages
      programs.firefox.enable = true;
      nixpkgs.config.allowUnfree = true;

      environment.systemPackages = with pkgs; [
        vim
        wget
        xwayland
      ];
    };
}
