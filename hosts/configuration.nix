{ config, lib, pkgs, ... }:

{
  nixpkgs.config.allowUnfree = true;
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

  boot.isEfi = true;
  boot.loader.grub = {
    enable = true;
    efiSupport = true;
    efiInstallAsRemovable = true;
    useOSProber = true;
  };
  boot.loader.efi.canTouchEfiVariables = false;

  boot.loader.grub.extraEntries = ''
    menuentry "Arch Linux" {
        insmod part_gpt
        insmod fat
        search --no-floppy --file --set=root /EFI/ARCH/grubx64.efi
        chainloader /EFI/ARCH/grubx64.efi
    }
  '';

};

  networking.hostName = "evims";   # Define your hostname.
  networking.networkmanager.enable = true;  # Easiest to use and most distros use this by default.

  # Set your time zone.
  time.timeZone = "Asia/Shanghai";

  # Select internationalisation properties.
  i18n.defaultLocale = "zh_CN.UTF-8";
    console = {
      useXkbConfig = true; # use xkbOptions in tty.
    };
    i18n.extraLocaleSettings = {
      LC_ADDRESS = "zh_CN.UTF-8";
      LC_IDENTIFICATION = "zh_CN.UTF-8";
      LC_MEASUREMENT = "zh_CN.UTF-8";
      LC_MONETARY = "zh_CN.UTF-8";
      LC_NAME = "zh_CN.UTF-8";
      LC_NUMERIC = "zh_CN.UTF-8";
      LC_PAPER = "zh_CN.UTF-8";
      LC_TELEPHONE = "zh_CN.UTF-8";
      LC_TIME = "zh_CN.UTF-8";
    };

  # Enable the X11 windowing system. If use wayland, services.xserver.enable = false;
  services.xserver.enable = true;
  services.xserver.displayManager.sddm = {
    enable = true;
    theme = "astronaut";
  };
  environment.systemPackages = with pkgs; [
    sddm-astronaut
  ];

  # Enable sound.
  services.pulseaudio.enable = false;

  # Enable touchpad support (enabled default in most desktopManager).
  services.xserver.libinput.enable = false;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.evims = {
    name = "evims";
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager"]; # Enable ‘sudo’ for the user.
  };
  nix.settings = {
    substituters = lib.mkForce [ 
      "https://mirror.sjtu.edu.cn/nix-channels/store"
    ];
    experimental-features = ["nix-command" "flakes"];
  };

  # $ nix search wget
  environment.systemPackages = with pkgs; [
    git
    tree
    wget
    curl
    glibcLocales

    # nix utils
    nh
    nix-output-monitor

    # system tools
    sysstat
    pciutils
    usbutils

    # System Utils
    killall
    alsa-lib
    alsa-utils

    librime
    clash-verge-rev
  ];

  users.users.root.shell = pkgs.fish;
  # Enable the OpenSSH daemon.
  services.openssh.enable = true;
  services.openssh.settings.PasswordAuthentication = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  networking.firewall.allowedUDPPorts = [ 22 ];
  # Or disable the firewall altogether.
  networking.firewall.enable = false;
  # system.copySystemConfiguration = true;

  system.stateVersion = "26.11"; # Did you read the comment?

  time.hardwareClockInLocalTime = true;

