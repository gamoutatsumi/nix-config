{
  # keep-sorted start
  config,
  inputs',
  lib,
  pkgs,
  upkgs,
  # keep-sorted end
  ...
}:
let
  gpgKey = pkgs.fetchurl {
    url = "https://github.com/gamoutatsumi.gpg";
    sha256 = "0k6yrzb39ffrlql2akdq3lqxdsrh71l9hcl7da8m7d7mnnhrlnnv";
  };
  lspServers =
    (with pkgs; [
      nixd
    ])
    ++ (with upkgs; [
      # keep-sorted start
      bash-language-server
      docker-language-server
      efm-langserver
      gopls
      jinja-lsp
      lua-language-server
      nodejs_26
      prettierd
      pyright
      terraform-ls
      typos-lsp
      vscode-langservers-extracted
      yaml-language-server
      # keep-sorted end
    ])
    ++ (with inputs'.llm-agents.packages; [
      copilot-language-server
      herdr-core
    ]);
in
{
  imports = [
    # keep-sorted start
    ./alacritty.nix
    ./claude
    ./codex
    ./emacs
    ./vscode.nix
    ./zsh
    # keep-sorted end
  ];
  # keep-sorted start block=yes
  home = {
    packages =
      (with pkgs; [
        # keep-sorted start
        age-plugin-yubikey
        ast-grep
        bc
        binutils
        cacert
        coreutils-full
        file
        findutils
        gawk
        git-crypt
        gnugrep
        gnumake
        gnused
        gojq
        ibm-plex
        killall
        moreutils
        nix-diff
        nix-search-cli
        nix-tree
        noto-fonts-cjk-sans
        noto-fonts-cjk-serif
        noto-fonts-color-emoji
        openstackclient-full
        paperkey
        picocom
        plemoljp
        plemoljp-nf
        q-text-as-data
        s5cmd
        sheldon
        ssm-session-manager-plugin
        unar
        unzip
        viddy
        yubico-piv-tool
        yubikey-manager
        zbar
        # keep-sorted end
      ])
      ++ (with upkgs; [
        (wrapHelm kubernetes-helm {
          plugins = with kubernetes-helmPlugins; [
            helm-diff
            helm-secrets
            helm-git
          ];
        })
        # keep-sorted start
        curlFull
        deno
        docker-credential-helpers
        docker-slim
        doggo
        dust
        fd
        ghq
        google-cloud-sdk
        istioctl
        kubectl
        kubie
        magika
        ov
        rom
        s3cmd
        stern
        vim
        # keep-sorted end
      ])
      ++ (with inputs'.llm-agents.packages; [
        #keep-sorted start
        ccusage
        copilot-cli
        pi
        # keep-sorted end
      ])
      ++ lspServers;
  };
  programs = {
    # keep-sorted start block=yes
    awscli = {
      enable = true;
    };
    bat = {
      enable = true;
      config = {
        theme = "fly16";
      };
      themes = {
        fly16 = {
          src = pkgs.fetchFromGitHub {
            owner = "bluz71";
            repo = "fly16-bat";
            rev = "d13c2c2a03e84819b2df2c50bc824b74604b9844";
            hash = "sha256-QtZurXK6wNnyWiiQWfyAMFsV5ZWyi84jJNkTgZYoMCE=";
          };
          file = "fly16.tmTheme";
        };
      };
    };
    direnv = {
      enable = true;
      package = pkgs.direnv.overrideAttrs (_: {
        doCheck = false;
      });
      enableZshIntegration = true;
      enableGitIntegration = true;
      nix-direnv = {
        enable = true;
      };
      config = {
        global = {
          hide_env_diff = true;
        };
      };
    };
    fzf = {
      enable = true;
      defaultOptions = [
        "--sync"
      ];
      tmux = {
        enableShellIntegration = false;
      };
      enableZshIntegration = true;
      package = pkgs.fzf;
    };
    gh = {
      enable = true;
      package = upkgs.gh;
      extensions = with upkgs; [
        gh-stack
        gh-actions-lock
      ];
      gitCredentialHelper = {
        enable = true;
      };
      settings = {
        git_protocol = "https";
        editor = lib.getExe config.programs.neovim.finalPackage;
        prompt = "enabled";
        pager = lib.getExe' pkgs.ov "ov";
        aliases = {
          co = "pr checkout";
          is = ''!gh issue list -s all | fzf --prompt "issue preview>" --preview "echo {} | cut -f1 | xargs gh issue view " | cut -f1 | xargs --no-run-if-empty gh issue ''${@:-view -w}'';
          myissue = ''!gh issue list -s all -A gamoutatsumi | fzf --prompt "issue preview>" --preview "echo {} | cut -f1 | xargs gh issue view " | cut -f1 | xargs --no-run-if-empty gh issue ''${@:-view -w}'';
          assigned = ''!gh issue list -s all -a gamoutatsumi | fzf --prompt "issue preview>" --preview "echo {} | cut -f1 | xargs gh issue view " | cut -f1 | xargs --no-run-if-empty gh issue ''${@:-view -w}'';
          prs = ''!gh pr list -s all | fzf --prompt "PR preview>" --preview "echo {} | cut -f1 | xargs gh pr view " | cut -f1 | xargs --no-run-if-empty gh pr ''${@:-view -w}'';
          prv = "pr view -w";
          iv = "issue view -w";
        };
      };
    };
    git = {
      enable = true;
      ignores = [
        ".envrc"
        ".DS_Store"
        ".vscode"
      ];
      settings = {
        # keep-sorted start block=yes
        alias = {
          graph = ''log --graph --date-order -C -M --pretty=format:"<%h> %ad [%an] %Cgreen%d%Creset %s" --all --date=short'';
          pushf = "push --force-with-lease --force-if-includes";
        };
        color = {
          status = {
            added = "green";
            changed = "red";
            untracked = "yellow";
            unmerged = "magenta";
          };
        };
        commit = {
          gpgSign = true;
          verbose = true;
        };
        core = {
          untrackedCache = true;
          fsmonitor = true;
          autocrlf = false;
          quotepath = false;
        };
        diff = {
          tool = "${lib.getExe config.programs.neovim.finalPackage} -d";
          algorithm = "histogram";
        };
        difftool = {
          prompt = false;
        };
        fetch = {
          prune = true;
        };
        ghq = {
          user = "gamoutatsumi";
          root = "~/Repositories";
        };
        http = {
          postBuffer = 524288000;
        };
        init = {
          defaultBranch = "main";
        };
        pull = {
          rebase = false;
        };
        push = {
          default = "current";
          useForceWithLease = true;
        };
        rerere = {
          enabled = true;
        };
        status = {
          showUntrackedFiles = "all";
        };
        user = {
          email = "tatsumi@gamou.dev";
          name = "gamoutatsumi";
        };
        # keep-sorted end
      };
      lfs = {
        enable = true;
      };
      signing = {
        key = "8BABD254FC4AB38A";
      };
    };
    delta = {
      enable = true;
      enableGitIntegration = true;
      options = {
        features = "line-numbers decorations";
        plus-style = ''syntax "#012800"'';
        minus-style = ''syntax "#340001"'';
        hunk-header-style = "file line-number";
        side-by-side = true;
        tabs = 0;
        interactive = {
          keep-plus-minus-markers = false;
        };
      };
    };
    gpg = {
      enable = true;
      scdaemonSettings = {
        disable-ccid = true;
      };
      publicKeys = [
        {
          source = "${gpgKey}";
          trust = 5;
        }
      ];
    };
    home-manager = {
      enable = false;
    };
    jq = {
      enable = true;
    };
    lsd = {
      enable = true;
      enableZshIntegration = true;
    };
    neovim = {
      vimdiffAlias = true;
      enable = true;
      plugins = [
        (pkgs.callPackage ./denops.nix { })
        upkgs.vimPlugins.nvim-treesitter.withAllGrammars
      ];
      extraPackages =
        (with pkgs; [ nixd ])
        ++ (with upkgs; [
          tree-sitter
          nodejs
          gotestsum
          luajitPackages.busted
          delve
        ])
        ++ lib.optionals pkgs.stdenv.hostPlatform.isLinux [
          upkgs.gcc
        ];
      package = inputs'.neovim-nightly-overlay.packages.default;
      defaultEditor = true;
      vimAlias = false;
      viAlias = false;
      withNodeJs = false;
      withRuby = false;
      withPython3 = false;
    };
    rbw = {
      enable = true;
      settings = {
        email = "wryuto@gmail.com";
      };
    };
    ripgrep = {
      enable = true;
    };
    ssh = {
      enable = true;
      includes = [ "${config.home.homeDirectory}/.ssh/config_work" ];
      enableDefaultConfig = false;
      settings = {
        "Host *" = {
          ForwardAgent = false;
          AddKeysToAgent = "no";
          Compression = false;
          ServerAliveInterval = 0;
          ServerAliveCountMax = 3;
          HashKnownHosts = false;
          UserKnownHostsFile = "~/.ssh/known_hosts";
          ControlMaster = "auto";
          ControlPath = "~/.ssh/mux-%C";
          ControlPersist = "no";
        };
      };
    };
    tmux = {
      enable = true;
      sensibleOnTop = false;
      prefix = "C-s";
      terminal = "tmux-256color";
      extraConfig = lib.strings.concatLines [
        (builtins.readFile ../config/tmux/tmux.conf)
        (builtins.readFile ../config/tmux/tmuxline-nightfly.conf)
        ''run "''${TMUX_PLUGIN_MANAGER_PATH}/tpm/tpm"''
      ];
      mouse = true;
      baseIndex = 1;
      newSession = true;
      escapeTime = 10;
      historyLimit = 4096;
    };
    wezterm = {
      enable = false;
      extraConfig = builtins.readFile ../config/wezterm/wezterm.lua;
      colorSchemes = {
        nightfly = {
          background = "#011627";
          foreground = "#acb4c2";
          cursor_bg = "#9ca1aa";
          cursor_border = "#9ca1aa";
          cursor_fg = "#080808";
          selection_bg = "#b2ceee";
          selection_fg = "#080808";

          ansi = [
            "#1d3b53"
            "#fc514e"
            "#a1cd5e"
            "#e3d18a"
            "#82aaff"
            "#c792ea"
            "#7fdbca"
            "#a1aab8"
          ];
          brights = [
            "#7c8f8f"
            "#ff5874"
            "#21c7a8"
            "#ecc48d"
            "#82aaff"
            "#ae81ff"
            "#7fdbca"
            "#d6deeb"
          ];
        };
      };
    };
    zathura = {
      enable = false;
      options = {
        synctex = true;
        synctex-editor-command = "texlab inverse-search -i %{input} -l %{line}";
      };
    };
    nh = {
      enable = true;
      flake = "${config.xdg.configHome}/home-manager";
    };
    ghostty = {
      enable = true;
      enableZshIntegration = true;
      installBatSyntax = true;
      installVimSyntax = true;
      clearDefaultKeybinds = true;
      settings = {
        # keep-sorted start block=yes
        auto-update = "off";
        command = "zsh --login";
        cursor-style-blink = false;
        font-family = "PlemolJP Console NF";
        font-size = 14;
        theme = "nightfly";
        # keep-sorted end
      };
    };
    nix-index-database = {
      comma = {
        enable = true;
      };
    };
    nix-index = {
      enable = true;
    };
    felis = {
      enable = true;
      enableZshIntegration = true;
      enableSshIntegration = true;
      settings = {
        font-family = "PlemolJP Console NF";
        font = {
          size_px = 14.0;
        };
        theme = {
          background = "#011627";
          foreground = "#ffffff";
        };
      };
    };
    # herdr = {
    #   enable = true;
    #   settings = {
    #     keys = {
    #       command = [ ];
    #       prefix = "ctrl+s";
    #     };
    #     onboarding = false;
    #     terminal = {
    #       default_shell = "zsh";
    #       new_cwd = "follow";
    #       shell_mode = "auto";
    #     };
    #     ui = {
    #       agent_panel_sort = "priority";
    #       sidebar_width = 32;
    #       sound = {
    #         enabled = true;
    #       };
    #       toast = {
    #         delivery = "herdr";
    #       };
    #     };
    #     theme = {
    #       auto_switch = true;
    #       dark_name = "terminal";
    #       light_name = "terminal";
    #       name = "terminal";
    #     };
    #   };
    # };
    mise = {
      enable = false;
      package = inputs'.mise.packages.default;
    };
    # keep-sorted end
  };
  # keep-sorted end
}
