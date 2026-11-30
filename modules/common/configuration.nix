{
  flake.nixosModules.config = {
    pkgs,
    inputs,
    lib,
    ...
  }: let
    wrappedpkgs = inputs.self.packages.${pkgs.stdenv.hostPlatform.system};
  in {
    imports = with inputs; [
      stylix.nixosModules.stylix
      musnix.nixosModules.musnix
      flatpaks.nixosModules.default
    ];
    nix = {
      optimise = {
        automatic = true;
        dates = ["03:45"];
      };
      settings = {
        experimental-features = ["nix-command" "flakes"];
        substituters = ["https://hyprland.cachix.org" "https://vicinae.cachix.org"];
        trusted-substituters = ["https://hyprland.cachix.org"];
        trusted-public-keys = [
          "hyprland.cachix.org-1:a7pgxzMz7+chwVL3/pzj6jIBMioiJM7ypFP8PwtkuGc="
          "vicinae.cachix.org-1:1kDrfienkGHPYbkpNj1mWTr7Fm1+zcenzgTizIcI3oc="
        ];
      };
    };

    virtualisation = {
      docker.enable = true;
      virtualbox.host.enable = true;
    };

    hardware = {
      bluetooth = {
        enable = true;
        powerOnBoot = true;
      };
      graphics = {
        enable = true;
        enable32Bit = true;
      };
    };
    networking = {
      networkmanager.enable = true;
      firewall.checkReversePath = false;
    };

    musnix = {
      enable = true;
      soundcardPciId = "00:1f.3";
      rtirq.enable = false;
    };

    services = {
      flatpak = {
        enable = true;
        remotes.flathub = "https://dl.flathub.org/repo/flathub.flatpakrepo";
        packages = [
          "flathub:app/org.vinegarhq.Sober/x86_64/stable"
        ];
      };
      ntp.servers = ["1.cy.pool.ntp.org"];
      fwupd.enable = true;
      nohang.enable = true;
      tlp.enable = true;
      logiops = {
        enable = true;
        config.devices = [
          {
            name = "MX Master 3S";
            dpi = 10000;
            hiresscroll = {
              hires = true;
            };
          }
        ];
      };
      syncthing = {
        enable = true;
        user = "mridula";
        dataDir = "/home/mridula/.config/syncthing";
        configDir = "/home/mridula/.config/syncthing";
        openDefaultPorts = true;
      };
      hypridle = {
        enable = true;
        package = wrappedpkgs.hypridle;
      };
      pipewire = {
        enable = true;
        wireplumber.enable = true;
        alsa = {
          enable = true;
          support32Bit = true;
        };
        pulse.enable = true;
        # jack.enable = true;
      };
      udisks2.enable = true;
      upower.enable = true;
      playerctld.enable = true;
      gnome.gnome-keyring.enable = true;

      xserver.enable = true;

      keyd = {
        enable = true;
        keyboards.default = {
          ids = ["*"];
          settings.main.capslock = "overload(control,escape)";
        };
      };
      displayManager.sddm.enable = true;
    };

    stylix = {
      enable = true;
      base16Scheme = "${pkgs.base16-schemes}/share/themes/tokyo-night-dark.yaml";
      image = ./Wallpaper.jpg;
      polarity = "dark";
      opacity = {
        desktop = 0.5;
        terminal = 0.5;
        applications = 0.5;
        popups = 0.5;
      };
    };
    users = {
      defaultUserShell = wrappedpkgs.zsh;
      users.mridula = {
        isNormalUser = true;
        description = "Mridul Agarwal";
        extraGroups = ["wheel" "audio" "networkmanager" "vboxusers"];
      };
    };

    xdg.mime.defaultApplications = {
      "application/pdf" = "zen-twilight.desktop";
    };

    programs = {
      appimage = {
        enable = true;
        binfmt = true;
      };
      bat.enable = true;
      localsend.enable = true;
      nix-ld.enable = true;
      gamemode.enable = true;
      nh = {
        enable = true;
        flake = "/home/mridula/nixos-config";
        clean = {
          enable = true;
          extraArgs = "--keep 3";
        };
      };
      steam = {
        enable = true;
        gamescopeSession.enable = true;
      };
      hyprland = {
        enable = true;
        package = inputs.hyprland.packages."${pkgs.stdenv.hostPlatform.system}".hyprland;
      };
    };

    fonts.packages = with pkgs; [
      nerd-fonts.fira-code
      nerd-fonts.droid-sans-mono
      noto-fonts-color-emoji
      noto-fonts-cjk-sans
    ];
    nixpkgs = {
      overlays = [
        inputs.obsidian-extensions.overlays.default
        (
          final: prev: let
            src = prev.fetchFromGitHub {
              owner = "NixOS";
              repo = "nixpkgs";
              rev = "36ad827548eeb6c254289a3d427c17f78a139da7";
              sha256 = "sha256-AN+Jdi2y1yI6FRp6bFcWV2VAdlgJdehAmLSouxsreHA=";
            };
          in {
            jellyfin = final.callPackage (import "${src}/pkgs/by-name/je/jellyfin/package.nix") {};

            jellyfin-web = final.callPackage (import "${src}/pkgs/by-name/je/jellyfin-web/package.nix") {};

            jellyfin-ffmpeg = final.callPackage (import "${
              prev.fetchFromGitHub {
                owner = "NixOS";
                repo = "nixpkgs";
                rev = "f0bbf6065ee0779a042acebaa18b361a496af9f9";
                sha256 = "sha256-jY5K98BLpTMkqoMAcqa8hRwkyYmC7zd+wV1k5PPrXsk=";
              }
            }/pkgs/by-name/je/jellyfin-ffmpeg/package.nix") {};
          }
        )
      ];
      config.allowUnfreePredicate = pkg:
        builtins.elem (lib.getName pkg) [
          "steam"
          "steam-unwrapped"
          "nvidia-x11"
          "nvidia-settings"
          "unityhub"
          "corefonts"
          "obsidian"
          "code"
          "vscode"
          "reaper"
          "reaper-config-wrapper"
          "vscode-extension-VisualStudioToolsForUnity-vstuc"
          "copilot-language-server"
        ];
    };

    environment = {
      systemPackages = with pkgs; [
        wrappedpkgs.kitty
        wrappedpkgs.default # Neovim
        wrappedpkgs.git
        prismlauncher
        lm_sensors
        eza
        blender
        # reaper
        ffmpeg
        itch
        kdePackages.kdenlive
        alsa-utils
        alsa-tools
        pavucontrol
        openvino
        audacity
        qjackctl
        godot
        calf
        helm
        tap-plugins
        lmms
        adwaita-icon-theme
        x42-plugins
        nodejs
        pnpm
        opencode
        finamp
        hyprpicker
        picard
        vlc
        unityhub
        wl-clipboard
        android-tools
        proton-vpn
        wireguard-tools
        dotnet-sdk
        orca
        speechd
        devenv
      ];
    };
    system = {
      autoUpgrade = {
        enable = true;
        flake = inputs.self.outPath;
        flags = [
          "--print-build-logs"
        ];
        dates = "02:00";
        randomizedDelaySec = "45min";
        allowReboot = false; # Set to true if you want automatic reboots
      };
      stateVersion = "26.05";
    };
  };
}
