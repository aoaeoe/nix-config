{ config, lib, pkgs, ... }:

{
  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
    # unzip
    chromium # google-chrome # chromium
    vim
    kdePackages.kate
    neovim
    glibcLocales
    linuxHeaders
    linux-firmware
    # flameshot
    (python3.withPackages (ps: with ps; [
      ipython
    ]))
    alacritty
    ghostty
    # tmux
    git # used by nix flakes
    # Disk
    # vlc
    # obs-studio
    # ffmpeg
    libepoxy
    appimage-run
    desktop-file-utils
    kdePackages.spectacle
  ];
}
