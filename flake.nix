{
  description = "Nix(OS) Configurations";
  nixConfig = {
    extra-substituters = [
      "https://nix-community.cachix.org"
      "https://gamoutatsumi-nix-config.cachix.org"
      "https://ryoppippi.cachix.org"
      "https://cache.numtide.com"
      "https://noctalia.cachix.org"
    ];
    extra-trusted-public-keys = [
      "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
      "gamoutatsumi-nix-config.cachix.org-1:5quoMby5QSByFx7JxJy75/JOkMmvbD314bwph5BToSw="
      "ryoppippi.cachix.org-1:b2LbtWNvJeL/qb1B6TYOMK+apaCps4SCbzlPRfSQIms="
      "niks3.numtide.com-1:DTx8wZduET09hRmMtKdQDxNNthLQETkc/yaX7M4qK0g="
      "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
    ];
  };
  inputs = {
    # keep-sorted start block=yes
    adroit = {
      url = "github:adroit-app/Adroit";
      inputs = {
        nixpkgs = {
          follows = "nixpkgs-unstable";
        };
      };
    };
    agenix = {
      url = "github:yaxitech/ragenix";
      inputs = {
        agenix = {
          follows = "agenix_orig";
        };
        nixpkgs = {
          follows = "nixpkgs-unstable";
        };
      };
    };
    agenix-rekey = {
      url = "github:oddlama/agenix-rekey";
      inputs = {
        pre-commit-hooks = {
          follows = "pre-commit-hooks";
        };
        nixpkgs = {
          follows = "nixpkgs-unstable";
        };
        flake-parts = {
          follows = "flake-parts";
        };
        treefmt-nix = {
          follows = "treefmt-nix";
        };
      };
    };
    agenix_orig = {
      url = "github:ryantm/agenix";
      inputs = {
        nixpkgs = {
          follows = "nixpkgs-unstable";
        };
      };
    };
    agent-skills = {
      url = "path:./flake/agent-skills";
      inputs = {
        nixpkgs = {
          follows = "nixpkgs";
        };
      };
    };
    arto = {
      url = "github:arto-app/Arto/v0.47.3";
    };
    brew-api = {
      url = "github:BatteredBunny/brew-api";
      flake = false;
    };
    brew-nix = {
      url = "github:BatteredBunny/brew-nix";
      inputs = {
        nixpkgs = {
          follows = "nixpkgs-unstable";
        };
        nix-darwin = {
          follows = "nix-darwin";
        };
        brew-api = {
          follows = "brew-api";
        };
      };
    };
    darwin-vz-nix = {
      url = "github:takeokunn/darwin-vz-nix/v0.1.0";
      inputs = {
        nixpkgs = {
          follows = "nixpkgs";
        };
        nixpkgs-linux = {
          follows = "nixpkgs";
        };
      };
    };
    den = {
      url = "github:denful/den";
    };
    deno-overlay = {
      url = "github:haruki7049/deno-overlay";
      inputs = {
        nixpkgs = {
          follows = "nixpkgs-unstable";
        };
      };
    };
    disko = {
      url = "github:nix-community/disko";
      inputs = {
        nixpkgs = {
          follows = "nixpkgs-unstable";
        };
      };
    };
    emacs-overlay = {
      url = "github:nix-community/emacs-overlay";
      inputs = {
        nixpkgs = {
          follows = "nixpkgs-unstable";
        };
        nixpkgs-stable = {
          follows = "nixpkgs";
        };
      };
    };
    felis = {
      url = "github:felis-terminal/felis/v0.4.1";
      inputs = {
        nixpkgs = {
          follows = "nixpkgs-unstable";
        };
      };
    };
    flake-checker = {
      url = "github:DeterminateSystems/flake-checker";
      inputs = {
        nixpkgs = {
          follows = "nixpkgs";
        };
      };
    };
    flake-parts = {
      url = "github:hercules-ci/flake-parts";
    };
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs = {
        nixpkgs = {
          follows = "nixpkgs";
        };
      };
    };
    import-tree = {
      url = "github:vic/import-tree";
    };
    kakehashi = {
      url = "github:atusy/kakehashi/v1.0.0";
      inputs = {
        nixpkgs = {
          follows = "nixpkgs-unstable";
        };
      };
    };
    llm-agents = {
      url = "github:numtide/llm-agents.nix";
    };
    luciole = {
      url = "github:noctalia-dev/luciole/v1.0.0";
    };
    mcp-servers-nix = {
      url = "github:natsukium/mcp-servers-nix";
      inputs = {
        nixpkgs = {
          follows = "nixpkgs-unstable";
        };
      };
    };
    mise = {
      url = "github:jdx/mise/v2026.12.15";
      inputs = {
        nixpkgs = {
          follows = "nixpkgs-unstable";
        };
      };
    };
    neovim-nightly-overlay = {
      url = "github:nix-community/neovim-nightly-overlay";
      inputs = {
        flake-parts = {
          follows = "flake-parts";
        };
        nixpkgs = {
          follows = "nixpkgs-unstable";
        };
      };
    };
    nix-darwin = {
      url = "github:nix-darwin/nix-darwin/nix-darwin-26.11";
      inputs = {
        nixpkgs = {
          follows = "nixpkgs";
        };
      };
    };
    nix-index-database = {
      url = "github:nix-community/nix-index-database";
      inputs = {
        nixpkgs = {
          follows = "nixpkgs";
        };
      };
    };
    nix-vscode-extensions = {
      url = "github:nix-community/nix-vscode-extensions";
      inputs = {
        nixpkgs = {
          follows = "nixpkgs";
        };
      };
    };
    nixpkgs = {
      url = "https://channels.nixos.org/nixos-26.11/nixexprs.tar.zst";
    };
    nixpkgs-unstable = {
      url = "https://channels.nixos.org/nixos-unstable/nixexprs.tar.zst";
    };
    pre-commit-hooks = {
      url = "github:cachix/git-hooks.nix";
      inputs = {
        nixpkgs = {
          follows = "nixpkgs-unstable";
        };
      };
    };
    systems = {
      url = "github:nix-systems/default";
    };
    treefmt-nix = {
      url = "github:numtide/treefmt-nix";
      inputs = {
        nixpkgs = {
          follows = "nixpkgs-unstable";
        };
      };
    };
    version-lsp = {
      url = "github:skanehira/version-lsp/v0.6.0";
      inputs = {
        nixpkgs = {
          follows = "nixpkgs-unstable";
        };
      };
    };
    vim-overlay = {
      url = "github:kawarimidoll/vim-overlay";
      inputs = {
        nixpkgs = {
          follows = "nixpkgs-unstable";
        };
        vim-src = {
          follows = "vim-src";
        };
      };
    };
    vim-src = {
      url = "github:vim/vim";
      flake = false;
    };
    xremap = {
      url = "github:xremap/xremap/v0.15.18";
      flake = false;
    };
    xremap-nix = {
      url = "github:xremap/nix-flake";
      inputs = {
        flake-parts = {
          follows = "flake-parts";
        };
        xremap = {
          follows = "xremap";
        };
        nixpkgs = {
          follows = "nixpkgs";
        };
      };
    };
    # keep-sorted end
  };
  outputs =
    {
      # keep-sorted start
      flake-parts,
      # keep-sorted end
      ...
    }@_inputs:
    flake-parts.lib.mkFlake
      {
        inputs = _inputs;
      }
      (
        {
          inputs,
          ...
        }:
        {
          systems = import inputs.systems;
          imports = [
            inputs.pre-commit-hooks.flakeModule
            inputs.treefmt-nix.flakeModule
            inputs.agenix-rekey.flakeModule
            inputs.den.flakeModule
            ./flake/parts/perSystem.nix
            ./flake/parts/apps.nix
            ./flake/parts/darwin.nix
            ./flake/parts/nixos.nix
          ];
          transposition = {
            lib = { };
          };
        }
      );
}
