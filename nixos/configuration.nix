{
  pkgs,
  outputs,
  ...
}: {
  imports = [
    # ./vpn.nix
  ];
  nixpkgs = {
    config.allowUnfree = true;
    overlays = [
      outputs.overlays.unstable-packages
    ];
  };

  nix = {
    gc = {
      automatic = true;
      dates = "daily";
      options = "--delete-older-than 14d";
    };
    settings = {
      experimental-features = "nix-command flakes";
      auto-optimise-store = true;
      builders-use-substitutes = true;
      substituters = [
        "https://septias.cachix.org"
      ];
      trusted-public-keys = [
        "septias.cachix.org-1:49NwrE90/oHelsmAb1Ib7madbZtXoDzACAycBDWQ8Sw="
      ];
    };
  };

  boot = {
    loader = {
      systemd-boot.enable = true;
      systemd-boot.configurationLimit = 3;
      efi.canTouchEfiVariables = true;
    };
    supportedFilesystems = ["ntfs"];
  };

  # Configure Language
  time.timeZone = "Europe/Berlin";
  i18n = {
    defaultLocale = "en_US.UTF-8";
    extraLocaleSettings = {
      LC_ADDRESS = "de_DE.UTF-8";
      LC_IDENTIFICATION = "de_DE.UTF-8";
      LC_MEASUREMENT = "de_DE.UTF-8";
      LC_MONETARY = "de_DE.UTF-8";
      LC_NAME = "de_DE.UTF-8";
      LC_NUMERIC = "de_DE.UTF-8";
      LC_PAPER = "de_DE.UTF-8";
      LC_TELEPHONE = "de_DE.UTF-8";
      LC_TIME = "de_DE.UTF-8";
    };
  };
  console.keyMap = "neo";

  services = {
    pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
      audio.enable = true;
      jack.enable = true;
    };

    gnome.gnome-keyring.enable = true;

    xserver = {
      enable = true;
      xkb = {
        layout = "de";
        variant = "neo";
      };
    };

    displayManager.gdm.enable = true;

    # update firmeware
    fwupd.enable = true;

    # local network communication
    avahi = {
      enable = true;
      nssmdns4 = true;
      openFirewall = true;
    };

    openssh = {
      enable = true;
      settings = {
        PasswordAuthentication = false;
        KbdInteractiveAuthentication = false;
        PermitRootLogin = "no";
      };
    };
    blocky = {
      # https://github.com/0xERR0R/blocky/blob/main/docs/config.yml
      enable = true;
      settings = {
        upstreams.groups = {
          default = ["https://one.one.one.one/dns-query" "https://dns.quad9.net/dns-query" "https://dns.digitale-gesellschaft.ch/dns-query" "tcp-tls:fdns1.dismail.de:853"];
        };
        ports = {
          http = 4000;
        };
        bootstrapDns = [
          {
            upstream = "https://one.one.one.one/dns-query";
            ips = ["1.1.1.1" "1.0.0.1"];
          }
          {
            upstream = "https://dns.quad9.net/dns-query";
            ips = ["9.9.9.9" "149.112.112.112"];
          }
        ];
        blocking = {
          denylists = {
            ads = [
              "https://raw.githubusercontent.com/StevenBlack/hosts/master/hosts"
            ];
            social = [
              ''
                *.twitch.tv
                *.twitch.com
                *.chess.com
                *.youtube.com
                *.youtu.be
                *.yt.be
                *.ig.me
                *.instagram.com
                *.cdninstagram.com
              ''
            ];
          };
          allowlists = {
            social = [
              ''
                music.youtube.com
              ''
            ];
          };
          clientGroupsBlock = {
            default = ["ads" "social"];
          };
        };
        caching = {
          minTime = "5m";
          maxTime = "30m";
          prefetching = true;
        };
      };
    };
    # dbus service for storage devices
    udisks2.enable = true;
    hardware.bolt.enable = true;
  };

  hardware = {
    # Bluetooth
    bluetooth = {
      enable = true;
      powerOnBoot = true;
      # Enable A2DP
      settings.General = {
        Enable = "Source,Sink,Media,Socket";
        Experimental = true;
      };
    };

    graphics = {
      enable = true;
      enable32Bit = true;
    };
  };

  programs = {
    # Gnome password manager
    seahorse.enable = true;
    steam.enable = false;
    hyprland = {
      enable = true;
      package = pkgs.unstable.hyprland;
      portalPackage = pkgs.unstable.xdg-desktop-portal-hyprland;
    };
    dconf.enable = true;
  };

  networking = {
    firewall.enable = true;
    networkmanager.enable = true;
    resolvconf.useLocalResolver = true;
  };

  security = {
    polkit.enable = true;
    rtkit.enable = true;
  };

  environment = {
    shells = with pkgs; [nushell];
    sessionVariables = {
      NIXOS_OZONE_WL = "1";
      EDITOR = "hx";
      RUST_LOG = "info";
    };

    systemPackages = with pkgs; [
      home-manager
      git
      nodejs
      python3
      zip
      unzip
      killall
    ];
  };

  fonts.packages = with pkgs; [
    noto-fonts
    noto-fonts-cjk-sans
    noto-fonts-color-emoji
    liberation_ttf
    fira-code
    fira-code-symbols
    dina-font
    nerd-fonts.symbols-only
    inter-nerdfont
    proggyfonts
  ];
  users = {
    users.septias = {
      openssh.authorizedKeys.keys = [
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOyLeWspB/+3SfUaShdFFLeQNLy98vqrnBAiUGXapJU4 septias@nixos-laptop"
      ];
      isNormalUser = true;
      extraGroups = ["video" "networkmanager" "wheel"];
    };
    defaultUserShell = pkgs.nushell;
  };

  # https://nixos.wiki/wiki/FAQ/When_do_I_update_stateVersion
  system.stateVersion = "23.05";
}
