# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{
  # keep-sorted start
  config,
  lib,
  modulesPath,
  pkgs,
  upkgs,
  username,
  # keep-sorted end
  ...
}:
let
  mfcj7100cdw-cups = pkgs.callPackage ../../packages/mfcj7100cdw-cups.nix { };
in
{
  imports = [
    ./disko-config.nix
    ./secrets.nix
    (modulesPath + "/installer/scan/not-detected.nix")
  ];
  # keep-sorted start block=yes
  boot = {
    # keep-sorted start block=yes
    extraModulePackages = [ ];
    initrd = {
      availableKernelModules = [
        "vmd"
        "xhci_pci"
        "ahci"
        "nvme"
        "usbhid"
        "uas"
        "sd_mod"
        "sr_mod"
      ];
      kernelModules = [ "nvidia-uvm" ];
    };
    kernel = {
      sysctl = {
        "net.ipv6.conf.enp0s20f0u8u4.disable_ipv6" = true;
        "net.ipv6.conf.enp5s0.disable_ipv6" = true;
        "vm.swappiness" = 10;
      };
    };
    kernelModules = [ "kvm-intel" ];
    kernelPackages = pkgs.linuxPackages_zen;
    loader = {
      efi = {
        canTouchEfiVariables = true;
      };
      limine = {
        enable = true;
        secureBoot = {
          enable = true;
        };
        maxGenerations = 5;
        extraEntries = ''
          /Windows 11
            protocol: efi_chainload
            image_path: uuid(dd07d755-a79e-44c1-a8fc-3e2e575bd165):/EFI/Microsoft/Boot/bootmgfw.efi
        '';
      };
    };
    supportedFilesystems = [ "ntfs" ];
    # keep-sorted end
  };
  environment = {
    systemPackages =
      (with pkgs; [
        sbctl
        efitools
        cifs-utils
      ])
      ++ (with upkgs; [
        vim
      ]);
  };
  hardware = {
    keyboard = {
      qmk = {
        enable = true;
      };
    };
    graphics = {
      enable = true;
    };
    nvidia = {
      modesetting = {
        enable = true;
      };
      powerManagement = {
        enable = false;
        finegrained = false;
      };
      open = true;
      nvidiaSettings = true;
      package = config.boot.kernelPackages.nvidiaPackages.stable;
    };
    cpu = {
      intel = {
        updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
      };
    };
    bluetooth = {
      enable = true;
      powerOnBoot = true;
      settings = {
        General = {
          Experimental = true;
          KernelExperimental = true;
        };
      };
    };
  };
  networking = {
    hostName = "tat-nixos-desktop";
    resolvconf = {
      enable = true;
    };
    nftables = {
      enable = true;
    };
    networkmanager = {
      enable = false;
    };
    wireless = {
      enable = false;
    };
    useDHCP = lib.mkDefault true;
    interfaces = {
      enp7s0 = {
        useDHCP = true;
      };
      enp0s20f0u8u4 = {
        useDHCP = false;
      };
      enp5s0 = {
        useDHCP = false;
      };
      vlan20 = {
        useDHCP = true;
      };
    };
    vlans = {
      vlan20 = {
        id = 20;
        interface = "enp7s0";
      };
    };
  };
  nixpkgs = {
    hostPlatform = lib.mkDefault "x86_64-linux";
    config = {
      cudaSupport = true;
    };
  };
  programs = {
    gamescope = {
      enable = true;
      capSysNice = true;
    };
    steam = {
      enable = true;
      gamescopeSession = {
        enable = true;
      };
      extraCompatPackages = [ upkgs.proton-ge-bin ];
      fontPackages = with pkgs; [ plemoljp ];
    };
  };
  services = {
    # keep-sorted start block=yes
    avahi = {
      enable = true;
      settings = {
        server = {
          allow-interfaces = [ "enp7s0" ];
          deny-interfaces = [
            "enp0s20f0u8u4"
            "enp5s0"
            "vlan10@enp7s0"
            "tailscale0"
          ];
        };
      };
    };
    blueman = {
      enable = true;
    };
    howdy = {
      enable = false;
      package = upkgs.howdy;
      control = "sufficient";
      settings = {
        core = {
          abort_if_lid_closed = true;
          abort_if_ssh = true;
          detection_notice = false;
          disabled = false;
          no_confirmation = false;
          suppress_unknown = false;
          timeout_notice = true;
          use_cnn = false;
          workaround = "off";
        };
        debug = {
          end_report = false;
          gtk_stdout = false;
          verbose_stamps = false;
        };
        rubberstamps = {
          enabled = false;
          stamp_rules = "nod		5s		failsafe     min_distance=12";
        };
        snapshots = {
          save_failed = false;
          save_successful = false;
        };
        video = {
          certainty = 3.5;
          dark_threshold = 60;
          device_format = "v4l2";
          device_fps = -1;
          device_path = "/dev/video4";
          exposure = -1;
          force_mjpeg = false;
          frame_height = -1;
          frame_width = -1;
          max_height = 320;
          recording_plugin = "opencv";
          rotate = 0;
          timeout = 4;
          warn_no_device = true;
        };
      };
    };
    linux-enable-ir-emitter = {
      enable = false;
    };
    ollama = {
      package = pkgs.ollama-cuda;
      enable = false;
      loadModels = [ "hf.co/mmnga/webbigdata-ALMA-7B-Ja-V2-gguf:Q5_K_M" ];
      environmentVariables = {
        OLLAMA_FLASH_ATTENTION = "1";
        OLLAMA_KV_CACHE_TYPE = "q8_0";
      };
    };
    openssh = {
      settings = {
        PasswordAuthentication = false;
        PermitRootLogin = "no";
      };
    };
    pipewire = {
      extraConfig = {
        pipewire = {
          "11-clock-rate" = {
            default = {
              clock = {
                allowed-rates = [
                  192000
                  176400
                  96000
                  88200
                  48000
                  44100
                ];
                quantum = 4096;
              };
            };
          };
        };
      };
    };
    printing = {
      enable = true;
      drivers = [ mfcj7100cdw-cups ];
    };
    xserver = {
      videoDrivers = [ "nvidia" ];
      serverLayoutSection = ''
        Option "StandbyTime" "0"
        Option "SuspendTime" "0"
        Option "OffTime" "0"
        Option "BlankTime" "0"
        Option "OffTime" "0"
      '';
    };
    # keep-sorted end
  };
  system = {
    stateVersion = "26.11";
  };
  systemd = {
    timers = {
      "backup-pictures-truenas" = {
        wantedBy = [ "timers.target" ];
        timerConfig = {
          OnCalendar = "daily";
          Persistent = true;
          Unit = "backup-pictures-truenas.service";
        };
      };
      "fetch-music-truenas" = {
        wantedBy = [ "timers.target" ];
        timerConfig = {
          OnCalendar = "daily";
          Persistent = true;
          Unit = "fetch-music-truenas.service";
        };
      };
    };
    services = {
      "backup-pictures-truenas" = {
        wantedBy = [ "multi-user.target" ];
        wants = [ "network-online.target" ];
        after = [
          "network-online.target"
          "tailscaled.service"
        ];
        script = ''
          ${pkgs.rsync}/bin/rsync -r -e "${pkgs.openssh}/bin/ssh -i /home/gamoutatsumi/.ssh/rsync_id_ed25519" /home/gamoutatsumi/Pictures/ wakaryu@truenas::desktop
        '';
        serviceConfig = {
          Type = "oneshot";
          User = username;
        };
      };
      "fetch-music-truenas" = {
        wantedBy = [ "multi-user.target" ];
        wants = [ "network-online.target" ];
        after = [
          "network-online.target"
          "tailscaled.service"
        ];
        script = ''
          ${pkgs.rsync}/bin/rsync -r --update -avz --exclude "*.cue" --exclude "*(mp3)" --exclude "*(MP3)" --delete -e "${pkgs.openssh}/bin/ssh -i /home/gamoutatsumi/.ssh/rsync_id_ed25519" wakaryu@truenas::music /home/gamoutatsumi/Music/
        '';
        serviceConfig = {
          Type = "oneshot";
          User = username;
        };
      };
    };
  };
  users = {
    mutableUsers = false;
    extraGroups = {
      "plugdev" = {
        name = "plugdev";
        members = [ username ];
      };
    };
    users = {
      ${username} = {
        isNormalUser = true;
        extraGroups = [
          "users"
          "wheel"
          "video"
          "audio"
          "dialout"
        ];
        shell = pkgs.zsh;
        hashedPasswordFile = config.age.secrets.${username}.path;
      };
    };
  };
  # keep-sorted end
}
