{ config, pkgs, lib, ... } @ args:

{
  system.stateVersion = "26.11";

  time = {
    timeZone = "Asia/Shanghai";
    hardwareClockInLocalTime = true;
  };

  nixpkgs.config = {
    allowUnfree = lib.mkForce true;
    joypixels.acceptLicense = true;
  };
  services.openssh.enable = true;
  services.openssh.settings.PasswordAuthentication = true;
  programs.clash-verge.enable = true;
  programs.appimage = {
    enable = true;
    binfmt = true;
  };
}
