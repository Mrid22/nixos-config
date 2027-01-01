{
  pkgs,
  inputs,
  ...
}: {
  imports = [
    inputs.zen-browser.homeModules.twilight
    inputs.nvf.homeModules.default
    inputs.vicinae.homeManagerModules.default
  ];
  gtk.enable = true;
  stylix.targets.zen-browser = {
    enable = true;
    profileNames = ["mridula"];
  };
  wayland.windowManager.hyprland = {
    enable = true;
    extraLuaFiles = {
      "custom" = {
        content = ./hyprland-custom.lua;
        autoLoad = true;
      };
    };
  };
  programs = {
    delta = {
      enable = true;
      enableGitIntegration = true;
    };
    gh = {
      enable = true;
      settings.git_protocol = "ssh";
    };
    nh = {
      enable = true;
      flake = "/home/mridula/nixos-config";
    };
    vicinae = {
      enable = true;
      systemd.enable = true;
      settings = {
        pop_to_root_on_close = true;
      };
      extensions = with inputs.vicinae-extensions.packages.${pkgs.stdenv.hostPlatform.system}; [
        nix
        power-profile
      ];
    };
    waybar = {
      enable = true;
      systemd.enable = true;
      settings.mainbar = {
        position = "top";
        modules-left = [
          "hyprland/workspaces"
        ];
        modules-center = [
          "hyprland/window"
        ];
        modules-right = [
          "network"
          "pulseaudio"
          "battery"
          "clock"
        ];
        clock = {
          format = "<span>   </span>{:%H:%M}";
        };
        battery = {
          states = {
            warning = 30;
            critical = 15;
          };
          format = "<span size='13000'>{icon} </span> {capacity}%";
          format-warning = "<span size='13000'>{icon} </span> {capacity}%";
          format-critical = "<span size='13000'>{icon} </span> {capacity}%";
          format-charging = "<span size='13000'> </span>{capacity}%";
          format-plugged = "<span size='13000'> </span>{capacity}%";
          format-alt = "<span size='13000'>{icon} </span> {time}";
          format-full = "<span size='13000'> </span>{capacity}%";
          format-icons = [
            ""
            ""
            ""
            ""
            ""
          ];
          tooltip-format = "{time}";
        };
        network = {
          format-wifi = "<span size='13000'>  </span>{essid}";
          format-ethernet = "<span size='13000'>󰤭  </span> disconnected";
          format-linked = "{ifname} (no ip) ";
          format-disconnected = "<span size='13000'>  </span>disconnected";
          tooltip-format-wifi = "signal strenght: {signalstrength}%";
        };
        pulseaudio = {
          format = "{icon}  {volume}%";
          format-muted = "";
          format-icons = {
            default = [
              ""
              ""
              " "
            ];
          };
          on-click = "pavucontrol";
        };
      };
    };
    zsh = {
      enable = true;
      enableCompletion = true;
      autosuggestion.enable = true;
      syntaxHighlighting.enable = true;
      autocd = true;
      defaultKeymap = "emacs";
      oh-my-zsh = {
        enable = true;
        plugins = ["git" "sudo"];
      };
    };
    git = {
      enable = true;
      lfs.enable = true;
      settings = {
        user = {
          name = "mrid22";
          email = "mridulaga@outlook.com";
        };
        init.defaultBranch = "main";
        push.autoSetupRemote = true;
        branch.autoSetupMerge = true;
      };
    };
    zen-browser = {
      enable = true;
      profiles.mridula = {
        presets.arkenfox.enable = true;
        search = {
          force = true;
          default = "ddg";
          engines = {
            MyNixOS = {
              name = "My NixOS";
              urls = [
                {
                  template = "https://mynixos.com/search?q={searchterms}";
                  params = [
                    {
                      name = "query";
                      value = "searchterms";
                    }
                  ];
                }
              ];
              icon = "${pkgs.nixos-icons}/share/icons/hicolor/scalable/apps/nix-snowflake.svg";
              definedaliases = ["@nx"];
            };
          };
        };
        mods = [
          "642854b5-88b4-4c40-b256-e035532109df" # transparent zen
          "a6335949-4465-4b71-926c-4a52d34bc9c0" # better find bar
        ];
        keyboardShortcuts = [
          {
            id = "key_selectTab1";
            key = "1";
            modifiers.control = true;
          }
          {
            id = "key_selectTab2";
            key = "2";
            modifiers.control = true;
          }
          {
            id = "key_selectTab3";
            key = "3";
            modifiers.control = true;
          }
          {
            id = "key_selectTab4";
            key = "4";
            modifiers.control = true;
          }
          {
            id = "key_selectTab5";
            key = "5";
            modifiers.control = true;
          }
          {
            id = "key_selectTab6";
            key = "6";
            modifiers.control = true;
          }
          {
            id = "key_selectTab7";
            key = "7";
            modifiers.control = true;
          }
          {
            id = "key_selectTab8";
            key = "8";
            modifiers.control = true;
          }
          {
            id = "key_selectLastTab";
            key = "9";
            modifiers.control = true;
          }
        ];
        extensions.packages = with inputs.firefox-addons.packages.${pkgs.stdenv.hostPlatform.system}; [
          ublock-origin
          decentraleyes
          noscript
          proton-pass
          sponsorblock
          privacy-badger
          zen-internet
          duckduckgo-privacy-essentials
          consent-o-matic
          clearurls
          canvasblocker
          #improved-tube
        ];
      };
    };
    starship = {
      enable = true;
      enableZshIntegration = true;
    };
    pay-respects = {
      enable = true;
      enableZshIntegration = true;
    };
    fzf = {
      enable = true;
      enableZshIntegration = true;
    };
    zoxide = {
      enable = true;
      enableZshIntegration = true;
      options = [
        "--cmd cd"
      ];
    };
    eza = {
      enable = true;
      enableZshIntegration = true;
    };
    direnv = {
      enable = true;
      enableZshIntegration = true;
    };
    devenv = {
      package = pkgs.devenv.override {
        # https://github.com/nixos/nixpkgs/issues/606560
        nixVersions =
          pkgs.nixVersions
          // {
            nixComponents_git = pkgs.nixVersions.nixComponents_git.overrideScope (
              finalscope: prevscope: {libgit2 = pkgs.libgit2;}
            );
          };
      };
      enable = true;
      enableZshIntegration = true;
    };

    kitty.enable = true;

    nvf = {
      enable = true;
      settings.vim = {
        lineNumberMode = "none";
        options = {
          signcolumn = "yes";
          tabstop = 2;
          shiftwidth = 2;
        };
        spellcheck.enable = true;
        comments.comment-nvim.enable = true;
        terminal.toggleterm.enable = true;
        git.gitsigns.enable = true;
        globals.mapleader = " ";
        fzf-lua.enable = true;
        ui.colorizer.enable = true;
        visuals.nvim-web-devicons.enable = true;

        assistant.copilot = {
          enable = true;
          cmp.enable = true;
        };

        keymaps = [
          {
            key = "<leader>e";
            mode = "n";
            action = ":oil<cr>";
          }
          {
            key = "<leader>t";
            mode = "n";
            action = ":toggleterm<cr>";
          }
          {
            key = "<leader>ff";
            mode = "n";
            action = ":FzfLua git_files<cr>";
          }
          {
            key = "<leader>fg";
            mode = "n";
            action = ":FzfLua live_grep_native<cr>";
          }
          {
            key = "<leader>la";
            mode = "n";
            action = ":FzfLua lsp_code_actions<cr>";
          }
        ];
        utility.oil-nvim = {
          enable = true;
          gitStatus.enable = true;
        };
        formatter.conform-nvim = {
          enable = true;
          presets.alejandra.enable = true;
          presets.black.enable = true;
        };
        lsp = {
          enable = true;
          formatOnSave = true;
          mappings.codeAction = "<leader>ca";
          lspsaga.enable = true;
          servers.emmet-ls.filetypes = ["html"];
          presets = {
            emmet-ls.enable = true;
            tailwindcss-language-server.enable = true;
          };
          inlayHints.enable = true;
        };
        treesitter = {
          enable = true;
          indent.enable = false;
          autotagHtml = true;
        };
        languages = {
          enableFormat = true;
          enableDAP = true;
          nix.enable = true;
          json.enable = true;
          html.enable = true;
          css.enable = true;
          bash.enable = true;
          python.enable = true;
          typescript.enable = true;
          tsx.enable = true;
          markdown = {
            enable = true;
            extensions.markview-nvim.enable = true;
          };
        };
        statusline.lualine.enable = true;
        autopairs.nvim-autopairs.enable = true;
        autocomplete = {
          enableSharedCmpSources = true;
          nvim-cmp.enable = true;
        };
        snippets.luasnip.enable = true;
      };
    };

    home-manager.enable = true;
  };
  home = {
    username = "mridula";
    homeDirectory = "/home/mridula";
    stateVersion = "26.11"; # Please read the comment before changing.

    packages = [
    ];
  };
}
