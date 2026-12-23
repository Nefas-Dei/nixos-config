{ ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./modules/boot.nix
    ./modules/desktop.nix
    ./modules/hardware.nix
    ./modules/fonts.nix
    ./services/rclone.nix
    ./packages/base.nix
    ./packages/cli.nix
    ./packages/desktop.nix
    ./packages/development.nix
    ./packages/con.nix
    ./packages/flakes.nix
    ./modules/spicetify.nix
    ./modules/network.nix
  ];

  networking.hostName = "nixos";
  networking.networkmanager.enable = true;
  programs.nix-ld.enable = true;

  time.timeZone = "Asia/Kathmandu";
  i18n.defaultLocale = "en_US.UTF-8";

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  system.stateVersion = "26.05";
  nix.settings = {
    http-connections = 8;
    max-substitution-jobs = 4;
    download-attempts = 10;
    stalled-download-timeout = 600;
  };
}
