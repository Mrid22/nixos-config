{
  pkgs,
  inputs,
  ...
}: {
  imports = [
    # Include the results of the hardware scan.
    inputs.stylix.nixosModules.stylix
    ./hardware-configuration.nix
  ];

  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };
  stylix = {
    enable = true;
    image = ./Wallpaper.jpg;
    polarity = "dark";
    base16Scheme = "${pkgs.base16-schemes}/share/themes/tokyo-night-storm.yaml";
    opacity = let
      themeOpacity = 0.5;
    in {
      terminal = themeOpacity;
      applications = themeOpacity;
      popups = themeOpacity;
      desktop = themeOpacity;
    };
  };

  boot.loader.limine.enable = true;

  networking = {
    hostName = "nixos"; # Define your hostname.
    networkmanager.enable = true;
  };

  fonts = {
    enableDefaultPackages = true;
    packages = with pkgs; [
      nerd-fonts.fira-code
    ];
  };
  # Set your time zone.
  time.timeZone = "Asia/Nicosia";

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];
  hardware.nvidia = {
    open = true;
    modesetting.enable = true;
  };
  security.polkit = {
    enable = true;
    enablePkexecWrapper = true;
  };
  services = {
    howdy.enable = true;
    keyd = {
      enable = true;
      keyboards = {
        default = {
          ids = ["*"];
          settings.main = {
            capslock = "overload(control,escape)";
          };
        };
      };
    };
    xserver = {
      enable = true;
      videoDrivers = ["nvidia"];
    };
    flatpak = {
      enable = true;
      packages = ["org.vinegarhq.Sober"];
      remotes = [
        {
          name = "flathub";
          location = "https://dl.flathub.org/repo/flathub.flatpakrepo";
        }
      ];
    };
    displayManager.sddm.enable = true;

    printing.enable = true;

    pipewire = {
      enable = true;
      pulse.enable = true;
    };
  };
  users = {
    defaultUserShell = pkgs.zsh;
    users.mridula = {
      isNormalUser = true;
      extraGroups = [
        "wheel"
        "networkmanager"
      ]; # Enable ‘sudo’ for the user.
      description = "Mridul Agarwal";
      initialPassword = "123";
    };
  };

  home-manager = {
    extraSpecialArgs = {inherit inputs;};
    useGlobalPkgs = true;
    useUserPackages = true;
    users.mridula = import ./home.nix;
  };
  programs = {
    hyprland.enable = true;
    zsh.enable = true;
    localsend.enable = true;
    localsend.openFirewall = true;
  };

  nixpkgs.config.allowUnfree = true;
  environment.systemPackages = with pkgs; [
    vim
    kitty
    itch
    unrar
    bubblewrap
    proton-vpn
    wireguard-tools
    wl-clipboard
    godot
    pkgs.cudaPackages.cuda_nvcc
    inputs.llm-agents.packages.${pkgs.stdenv.hostPlatform.system}.chatgpt
  ];

  system.stateVersion = "27.05"; # Did you read the comment?
}
